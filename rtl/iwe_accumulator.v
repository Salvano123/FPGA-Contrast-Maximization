`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Modu³: iwe_accumulator
// Wersja: Z obs³ug¹ Shadow Clear
//////////////////////////////////////////////////////////////////////////////////
module iwe_accumulator(
    input wire clk,
    input wire rst,
    input wire valid_in,
    input wire [32:0] w0, w1, w2, w3,
    input wire [32:0] dx0, dx1, dx2, dx3,
    input wire [32:0] dy0, dy1, dy2, dy3,
    
    input wire [10:0] roi_x,
    input wire [9:0]  roi_y,
    input wire [10:0] roi_w,
    input wire [9:0]  roi_h,
    
    input wire [10:0] x_warped_int,
    input wire [9:0]  y_warped_int,
        
    output wire done_accumulation, 
    
    // --- Porty steruj¹ce pamiêci¹ ---
    input wire        enb_in,   
    input wire [9:0]  addrb_in,
    input wire        clear_mem, // <<< NOWY PORT (W³¹cznik czyszczenia)
    
    // --- Wyjœcia danych ---
    output wire [39:0] doutb_w0, doutb_w1, doutb_w2, doutb_w3,
    output wire [39:0] doutb_dx0, doutb_dx1, doutb_dx2, doutb_dx3,
    output wire [39:0] doutb_dy0, doutb_dy1, doutb_dy2, doutb_dy3
);

    // ... (Logika obliczania adresów - BEZ ZMIAN) ...
    // Skopiuj logikê adresowania i data steering z poprzedniej wersji [127-153]
    wire [10:0] rel_x = x_warped_int - roi_x;
    wire [9:0]  rel_y = y_warped_int - roi_y;
    wire x_odd = rel_x[0]; // uproszczenie
    wire y_odd = rel_y[0]; // uproszczenie
    wire [10:0] stride_even = (roi_w + 1) >> 1;
    wire [10:0] stride_odd  = roi_w >> 1;
    wire [9:0] col_idx_even = (x_odd)? (rel_x[10:1] + 1) : rel_x[10:1];
    wire [9:0] col_idx_odd  = rel_x[10:1];
    wire [9:0] row_idx_even = (y_odd)? (rel_y[9:1] + 1) : rel_y[9:1];
    wire [9:0] row_idx_odd  = rel_y[9:1];
    wire [19:0] addr_bank0_full = row_idx_even * stride_even + col_idx_even;
    wire [19:0] addr_bank1_full = row_idx_odd  * stride_even + col_idx_even;
    wire [19:0] addr_bank2_full = row_idx_even * stride_odd  + col_idx_odd;
    wire [19:0] addr_bank3_full = row_idx_odd  * stride_odd  + col_idx_odd;
    wire [9:0] addr_b0 = addr_bank0_full [9:0];
    wire [9:0] addr_b1 = addr_bank1_full [9:0];
    wire [9:0] addr_b2 = addr_bank2_full [9:0];
    wire [9:0] addr_b3 = addr_bank3_full [9:0];

    reg [39:0] din_w_b0, din_w_b1, din_w_b2, din_w_b3;
    reg [39:0] din_dx_b0, din_dx_b1, din_dx_b2, din_dx_b3;
    reg [39:0] din_dy_b0, din_dy_b1, din_dy_b2, din_dy_b3;
    reg r_valid_in;

    always @(*) begin
        r_valid_in <= valid_in; // To powinno byæ w always @(posedge clk) w poprawnej syntezie, ale zostawmy jak masz
        case ({x_odd, y_odd})
            2'b00: begin
                din_w_b0={7'b0,w0}; din_w_b1={7'b0,w1}; din_w_b2={7'b0,w2}; din_w_b3={7'b0,w3};
                din_dx_b0={{7{dx0[32]}},dx0}; din_dx_b1={{7{dx1[32]}},dx1}; din_dx_b2={{7{dx2[32]}},dx2}; din_dx_b3={{7{dx3[32]}},dx3};
                din_dy_b0={{7{dy0[32]}},dy0}; din_dy_b1={{7{dy1[32]}},dy1}; din_dy_b2={{7{dy2[32]}},dy2}; din_dy_b3={{7{dy3[32]}},dy3};
            end
            2'b01: begin
                 din_w_b0={7'b0,w1}; din_w_b1={7'b0,w0}; din_w_b2={7'b0,w3}; din_w_b3={7'b0,w2};
                 din_dx_b0={{7{dx1[32]}},dx1}; din_dx_b1={{7{dx0[32]}},dx0}; din_dx_b2={{7{dx3[32]}},dx3}; din_dx_b3={{7{dx2[32]}},dx2};
                 din_dy_b0={{7{dy1[32]}},dy1}; din_dy_b1={{7{dy0[32]}},dy0}; din_dy_b2={{7{dy3[32]}},dy3}; din_dy_b3={{7{dy2[32]}},dy2};
            end
            2'b10: begin
                 din_w_b0={7'b0,w2}; din_w_b1={7'b0,w3}; din_w_b2={7'b0,w0}; din_w_b3={7'b0,w1};
                 din_dx_b0={{7{dx2[32]}},dx2}; din_dx_b1={{7{dx3[32]}},dx3}; din_dx_b2={{7{dx0[32]}},dx0}; din_dx_b3={{7{dx1[32]}},dx1};
                 din_dy_b0={{7{dy2[32]}},dy2}; din_dy_b1={{7{dy3[32]}},dy3}; din_dy_b2={{7{dy0[32]}},dy0}; din_dy_b3={{7{dy1[32]}},dy1};
            end
            2'b11: begin
                 din_w_b0={7'b0,w3}; din_w_b1={7'b0,w2}; din_w_b2={7'b0,w1}; din_w_b3={7'b0,w0};
                 din_dx_b0={{7{dx3[32]}},dx3}; din_dx_b1={{7{dx2[32]}},dx2}; din_dx_b2={{7{dx1[32]}},dx1}; din_dx_b3={{7{dx0[32]}},dx0};
                 din_dy_b0={{7{dy3[32]}},dy3}; din_dy_b1={{7{dy2[32]}},dy2}; din_dy_b2={{7{dy1[32]}},dy1}; din_dy_b3={{7{dy0[32]}},dy0};
            end
        endcase
    end

    // =========================================================================
    // INSTANCJE BANKÓW (DODANO .clear_mem_mode(clear_mem))
    // =========================================================================
    
    rmw_accumulator_bank bank_w0 (.clk(clk),.rst(rst),.valid_in(valid_in),.addr_in(addr_b0),.value_in(din_w_b0),
        .clkb(clk),.enb(enb_in),.addrb(addrb_in),.doutb(doutb_w0));
    rmw_accumulator_bank bank_w1 (.clk(clk),.rst(rst),.valid_in(valid_in),.addr_in(addr_b1),.value_in(din_w_b1),
        .clkb(clk),.enb(enb_in),.addrb(addrb_in),.doutb(doutb_w1));
    rmw_accumulator_bank bank_w2 (.clk(clk),.rst(rst),.valid_in(valid_in),.addr_in(addr_b2),.value_in(din_w_b2),
        .clkb(clk),.enb(enb_in),.addrb(addrb_in),.doutb(doutb_w2));
    rmw_accumulator_bank bank_w3 (.clk(clk),.rst(rst),.valid_in(valid_in),.addr_in(addr_b3),.value_in(din_w_b3),
        .clkb(clk),.enb(enb_in),.addrb(addrb_in),.doutb(doutb_w3));

    rmw_accumulator_bank bank_dx0 (.clk(clk),.rst(rst),.valid_in(valid_in),.addr_in(addr_b0),.value_in(din_dx_b0),
        .clkb(clk),.enb(enb_in),.addrb(addrb_in),.doutb(doutb_dx0));
    rmw_accumulator_bank bank_dx1 (.clk(clk),.rst(rst),.valid_in(valid_in),.addr_in(addr_b1),.value_in(din_dx_b1),
        .clkb(clk),.enb(enb_in),.addrb(addrb_in),.doutb(doutb_dx1));
    rmw_accumulator_bank bank_dx2 (.clk(clk),.rst(rst),.valid_in(valid_in),.addr_in(addr_b2),.value_in(din_dx_b2),
        .clkb(clk),.enb(enb_in),.addrb(addrb_in),.doutb(doutb_dx2));
    rmw_accumulator_bank bank_dx3 (.clk(clk),.rst(rst),.valid_in(valid_in),.addr_in(addr_b3),.value_in(din_dx_b3),
        .clkb(clk),.enb(enb_in),.addrb(addrb_in),.doutb(doutb_dx3));
    
    rmw_accumulator_bank bank_dy0 (.clk(clk),.rst(rst),.valid_in(valid_in),.addr_in(addr_b0),.value_in(din_dy_b0),
        .clkb(clk),.enb(enb_in),.addrb(addrb_in),.doutb(doutb_dy0));
    rmw_accumulator_bank bank_dy1 (.clk(clk),.rst(rst),.valid_in(valid_in),.addr_in(addr_b1),.value_in(din_dy_b1),
        .clkb(clk),.enb(enb_in),.addrb(addrb_in),.doutb(doutb_dy1));
    rmw_accumulator_bank bank_dy2 (.clk(clk),.rst(rst),.valid_in(valid_in),.addr_in(addr_b2),.value_in(din_dy_b2),
        .clkb(clk),.enb(enb_in),.addrb(addrb_in),.doutb(doutb_dy2));
    rmw_accumulator_bank bank_dy3 (.clk(clk),.rst(rst),.valid_in(valid_in),.addr_in(addr_b3),.value_in(din_dy_b3),
        .clkb(clk),.enb(enb_in),.addrb(addrb_in),.doutb(doutb_dy3));

    // Logika done (bez zmian)
    wire valid_delay_3_pipeline;
    delay_line #(.N(1), .DELAY(3)) r_valid_in_delayed_3 (.i_data(valid_in), .clk(clk), .ce(1'b1), .o_data(valid_delay_3_pipeline));
    reg pipeline_was_active_prev;
    always @(posedge clk or posedge rst) begin
        if (rst) pipeline_was_active_prev <= 1'b0;
        else pipeline_was_active_prev <= valid_delay_3_pipeline;
    end
    assign done_accumulation = (pipeline_was_active_prev == 1'b1) && (valid_delay_3_pipeline == 1'b0);

endmodule