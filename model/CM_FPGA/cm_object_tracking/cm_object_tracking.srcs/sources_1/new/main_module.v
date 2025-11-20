`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.11.2025 18:24:37
// Design Name: 
// Module Name: main_module
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
module main_module(
    input wire pl_clk,  
    input wire pl_resetn,
    output wire led_alive, 
    output wire fan_en 
    );
    assign fan_en = 1'b1;

    wire sys_rst = !pl_resetn;
    
    // Licznik LED (Heartbeat)
    reg [27:0] led_cnt;
    always @(posedge pl_clk) begin
        if (sys_rst) led_cnt <= 0;
        else led_cnt <= led_cnt + 1;
    end
    assign led_alive = led_cnt[27];
    
    localparam BATCH_SIZE = 5000;
    

    localparam S_STARTUP      = 0; 
    localparam S_STREAM_B0    = 1; 
    localparam S_PROCESS_B0   = 2; 
    localparam S_UPDATE_ROI   = 3; 
    localparam S_STREAM_B1    = 4; 
    localparam S_PROCESS_B1   = 5; 
    localparam S_DONE         = 6; 
    
    reg [3:0] state;
    reg [13:0] bram_addr_cnt; 
    reg        raw_valid_in;  
    reg        use_batch_1;   
    
    reg [31:0] wait_cnt; 
    localparam WAIT_CYCLES = 32'd2000000; 

    always @(posedge pl_clk) begin
        if (sys_rst) begin
            state <= S_STARTUP;
            bram_addr_cnt <= 0;
            raw_valid_in <= 0;
            use_batch_1 <= 0;
            wait_cnt <= 0;
        end else begin
            case (state)
                S_STARTUP: begin
                    if (wait_cnt < 1000) wait_cnt <= wait_cnt + 1;
                    else begin
                        state <= S_STREAM_B0;
                        bram_addr_cnt <= 0;
                        use_batch_1 <= 0;
                    end
                end

                S_STREAM_B0: begin

                    if (bram_addr_cnt < BATCH_SIZE) begin
                        raw_valid_in <= 1;     
                        bram_addr_cnt <= bram_addr_cnt + 1;
                    end else begin
                        raw_valid_in <= 0;         
                        wait_cnt <= 0;
                        state <= S_PROCESS_B0;
                    end
                end

                S_PROCESS_B0: begin
                    if (wait_cnt < WAIT_CYCLES) begin
                        wait_cnt <= wait_cnt + 1;
                    end else begin
 
                        state <= S_STREAM_B1;
                        bram_addr_cnt <= 0;
                        use_batch_1 <= 1; 
                    end
                end


                S_STREAM_B1: begin
                    if (bram_addr_cnt < BATCH_SIZE) begin
                        raw_valid_in <= 1;
                        bram_addr_cnt <= bram_addr_cnt + 1;
                    end else begin
                        raw_valid_in <= 0;
                        wait_cnt <= 0;
                        state <= S_PROCESS_B1;
                    end
                end
                
                S_PROCESS_B1: begin
                    if (wait_cnt < WAIT_CYCLES) wait_cnt <= wait_cnt + 1;
                    else state <= S_DONE;
                end

                S_DONE: begin

                end
            endcase
        end
    end


    
    wire [53:0] dout_b0;
    wire [53:0] dout_b1;
    reg  [53:0] mux_data_out;


    batch_0 batch0 (
        .clka(pl_clk),
        .addra(bram_addr_cnt[12:0]),
        .douta(dout_b0)
    );

    batch_1 batch1 (
        .clka(pl_clk),
        .addra(bram_addr_cnt[12:0]),
        .douta(dout_b1)
    );


    always @(posedge pl_clk) begin
        if (use_batch_1) mux_data_out <= dout_b1;
        else             mux_data_out <= dout_b0;
    end

    wire [31:0] pe_t = mux_data_out[53:22];
    wire [10:0] pe_x = mux_data_out[21:11];
    wire [9:0]  pe_y = mux_data_out[10:1];
    wire        pe_p = mux_data_out[0];

    
    reg val_d1, val_d2, val_d3;
    always @(posedge pl_clk) begin
        val_d1 <= raw_valid_in;
        val_d2 <= val_d1;
        val_d3 <= val_d2;
    end
    wire valid_in_synced = val_d3; 

    
    process_events #(
        .BATCH_SIZE(BATCH_SIZE),
        .MAX_ITERATIONS(100)
    ) core (
        .clk(pl_clk),
        .rst(sys_rst),
        

        .valid_in(valid_in_synced), 
        .t_in(pe_t),
        .x_in(pe_x),
        .y_in(pe_y),
        .p_in(pe_p),
        
        .roi_x_init(11'd115), 
        .roi_y_init(10'd29), 
        .roi_w(11'd40), 
        .roi_h(10'd40)
    );

endmodule
