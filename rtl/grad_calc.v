`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.11.2025 19:34:45
// Design Name: 
// Module Name: grad_calc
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
module grad_calc (
    input clk,
    input rst,
    input wire start_read,      // Sygna³ startu (z iwe_accumulator.done_accumulation)
    input wire [31:0] stored_events, // Do obliczenia I_mean
    input wire new_flow,
    // Wejœcia danych z 12 banków BRAM (Port B)
    input wire [39:0] din_w0, din_w1, din_w2, din_w3,
    input wire [39:0] din_dx0, din_dx1, din_dx2, din_dx3,
    input wire [39:0] din_dy0, din_dy1, din_dy2, din_dy3,

    // Wyjœcia steruj¹ce odczytem BRAM (Port B)
    output reg        enb_out,    // Enable odczytu
    output reg [9:0]  addrb_out,  // Adres odczytu
    
    // Wyjœcia koñcowe (gradienty)
    output wire [39:0] grad_x,
    output wire [39:0] grad_y,
    output wire         calc_done   // Sygnalizuje koniec obliczeñ gradientu
);
    localparam MEM_SIZE = 1024;
    wire [39:0] iwe_mean;
    localparam [31:0] C_INV_N = 32'h0001_845d; // odwrotnoœæ 1/N (dla sensor shape 180x240)
    localparam [31:0] C_INV_N_MUL_2 = 32'h0003_08b9;
    wire [63:0] iwe_mean_full;
    
    mult_gen_7 image_mean(
        .CLK(clk),
        .A(stored_events),
        .B(C_INV_N),
        .P(iwe_mean_full));
    
    assign iwe_mean = iwe_mean_full[39:0];
    
    reg reading;
    reg [9:0] addr_read_reg;
    reg fsm_done;
    reg r_reading;
    wire r_reading_to_accumulate_sum_1;
    
    always @(posedge clk) begin
        r_reading <= reading;
        if (rst) begin
            addr_read_reg <= 0;
            reading       <= 0;
            enb_out       <= 0;
            addrb_out     <= 0;
            fsm_done      <= 0;
        end else begin
            fsm_done <= 0; // Domyœlnie 0
            
            if (start_read && !reading) begin
                addr_read_reg <= 0;
                reading       <= 1;
                enb_out       <= 1;
                addrb_out     <= 0;
            
            end else if (reading) begin
                if (addr_read_reg < MEM_SIZE - 1) begin
                    addr_read_reg <= addr_read_reg + 1;
                    addrb_out     <= addr_read_reg + 1;
                    enb_out       <= 1;
                
                end else begin
                    reading   <= 0;
                    enb_out   <= 0;
                    fsm_done  <= 1; // FSM skoñczy³ czytaæ
                end
            end 
        end
    end
    
    wire signed [39:0] bank_0_diff;
    wire signed [39:0] bank_1_diff;
    wire signed [39:0] bank_2_diff;
    wire signed [39:0] bank_3_diff;

    sub_pixel_val_and_mean bank_0(
        .A(din_w0),
        .B(iwe_mean),
        .CLK(clk),
        .CE(r_reading),
        .S(bank_0_diff));

    sub_pixel_val_and_mean bank_1(
        .A(din_w1),
        .B(iwe_mean),
        .CLK(clk),
        .CE(r_reading),
        .S(bank_1_diff));

    sub_pixel_val_and_mean bank_2(
        .A(din_w2),
        .B(iwe_mean),
        .CLK(clk),
        .CE(r_reading),
        .S(bank_2_diff));

    sub_pixel_val_and_mean bank_3(
        .A(din_w3),
        .B(iwe_mean),
        .CLK(clk),
        .CE(r_reading),
        .S(bank_3_diff));   
        
    wire signed [39:0] dx0_del;
    wire signed [39:0] dx1_del;
    wire signed [39:0] dx2_del;
    wire signed [39:0] dx3_del;
    wire signed [39:0] dy0_del;
    wire signed [39:0] dy1_del;
    wire signed [39:0] dy2_del;
    wire signed [39:0] dy3_del;

delay_line #(.N(40), .DELAY(2)) dx0_delay (
        .i_data(din_dx0), .clk(clk), .ce(1'b1), .o_data(dx0_del)
    );
delay_line #(.N(40), .DELAY(2)) dx1_delay (
        .i_data(din_dx1), .clk(clk), .ce(1'b1), .o_data(dx1_del)
    );
delay_line #(.N(40), .DELAY(2)) dx2_delay (
        .i_data(din_dx2), .clk(clk), .ce(1'b1), .o_data(dx2_del)
    );
delay_line #(.N(40), .DELAY(2)) dx3_delay (
        .i_data(din_dx3), .clk(clk), .ce(1'b1), .o_data(dx3_del)
    );
delay_line #(.N(40), .DELAY(2)) dy0_delay (
        .i_data(din_dy0), .clk(clk), .ce(1'b1), .o_data(dy0_del)
    );
delay_line #(.N(40), .DELAY(2)) dy1_delay (
        .i_data(din_dy1), .clk(clk), .ce(1'b1), .o_data(dy1_del)
    );
delay_line #(.N(40), .DELAY(2)) dy2_delay (
        .i_data(din_dy2), .clk(clk), .ce(1'b1), .o_data(dy2_del)
    );
delay_line #(.N(40), .DELAY(2)) dy3_delay (
        .i_data(din_dy3), .clk(clk), .ce(1'b1), .o_data(dy3_del)
    );    
    
delay_line #(.N(1), .DELAY(11)) reading_signal_for_accumulation (
        .i_data(r_reading), .clk(clk), .ce(1'b1), .o_data(r_reading_to_accumulate_sum_1)
    );    
    
wire signed [79:0] w0_mult_dx0;
wire signed [79:0] w1_mult_dx1; 
wire signed [79:0] w2_mult_dx2; 
wire signed [79:0] w3_mult_dx3; 
wire signed [79:0] w0_mult_dy0; 
wire signed [79:0] w1_mult_dy1; 
wire signed [79:0] w2_mult_dy2;
wire signed [79:0] w3_mult_dy3;      

wire signed [39:0] w0_mult_dx0_reduced;
wire signed [39:0] w1_mult_dx1_reduced; 
wire signed [39:0] w2_mult_dx2_reduced; 
wire signed [39:0] w3_mult_dx3_reduced; 
wire signed [39:0] w0_mult_dy0_reduced; 
wire signed [39:0] w1_mult_dy1_reduced; 
wire signed [39:0] w2_mult_dy2_reduced;
wire signed [39:0] w3_mult_dy3_reduced;      
                          
    prod_iwe_diff_dI bank_0_mult_dx(
        .CLK(clk),
        .A(bank_0_diff),
        .B(dx0_del),
        .P(w0_mult_dx0));
        
    prod_iwe_diff_dI bank_1_mult_dx(
        .CLK(clk),
        .A(bank_1_diff),
        .B(dx1_del),
        .P(w1_mult_dx1));
        
    prod_iwe_diff_dI bank_2_mult_dx(
        .CLK(clk),
        .A(bank_2_diff),
        .B(dx2_del),
        .P(w2_mult_dx2));
        
    prod_iwe_diff_dI bank_3_mult_dx(
        .CLK(clk),
        .A(bank_3_diff),
        .B(dx3_del),
        .P(w3_mult_dx3));
        
    prod_iwe_diff_dI bank_0_mult_dy(
        .CLK(clk),
        .A(bank_0_diff),
        .B(dy0_del),
        .P(w0_mult_dy0));

    prod_iwe_diff_dI bank_1_mult_dy(
        .CLK(clk),
        .A(bank_1_diff),
        .B(dy1_del),
        .P(w1_mult_dy1));
        
    prod_iwe_diff_dI bank_2_mult_dy(
        .CLK(clk),
        .A(bank_2_diff),
        .B(dy2_del),
        .P(w2_mult_dy2));
        
    prod_iwe_diff_dI bank_3_mult_dy(
        .CLK(clk),
        .A(bank_3_diff),
        .B(dy3_del),
        .P(w3_mult_dy3));
        
    assign w0_mult_dx0_reduced = {w0_mult_dx0[79], w0_mult_dx0[70:32]};     
    assign w1_mult_dx1_reduced = {w1_mult_dx1[79], w1_mult_dx1[70:32]};
    assign w2_mult_dx2_reduced = {w2_mult_dx2[79], w2_mult_dx2[70:32]};
    assign w3_mult_dx3_reduced = {w3_mult_dx3[79], w3_mult_dx3[70:32]}; 
    assign w0_mult_dy0_reduced = {w0_mult_dy0[79], w0_mult_dy0[70:32]}; 
    assign w1_mult_dy1_reduced = {w1_mult_dy1[79], w1_mult_dy1[70:32]};
    assign w2_mult_dy2_reduced = {w2_mult_dy2[79], w2_mult_dy2[70:32]}; 
    assign w3_mult_dy3_reduced = {w3_mult_dy3[79], w3_mult_dy3[70:32]};  
    
    wire signed [47:0] accumulated_sum_w0_dx;
    wire signed [47:0] accumulated_sum_w1_dx;
    wire signed [47:0] accumulated_sum_w2_dx;
    wire signed [47:0] accumulated_sum_w3_dx;
    
    wire signed [47:0] accumulated_sum_w0_dy;
    wire signed [47:0] accumulated_sum_w1_dy;
    wire signed [47:0] accumulated_sum_w2_dy;
    wire signed [47:0] accumulated_sum_w3_dy;
    
    accumulate_mul_res bank0_dx(
        .B(w0_mult_dx0_reduced),
        .CLK(clk),
        .CE(r_reading_to_accumulate_sum_1),
        .SCLR(new_flow),
        .Q(accumulated_sum_w0_dx));
        
    accumulate_mul_res bank1_dx(
        .B(w1_mult_dx1_reduced),
        .CLK(clk),
        .CE(r_reading_to_accumulate_sum_1),
        .SCLR(new_flow),
        .Q(accumulated_sum_w1_dx));
        
    accumulate_mul_res bank2_dx(
        .B(w2_mult_dx2_reduced),
        .CLK(clk),
        .CE(r_reading_to_accumulate_sum_1),
        .SCLR(new_flow),
        .Q(accumulated_sum_w2_dx));
        
    accumulate_mul_res bank3_dx(
        .B(w3_mult_dx3_reduced),
        .CLK(clk),
        .CE(r_reading_to_accumulate_sum_1),
        .SCLR(new_flow),
        .Q(accumulated_sum_w3_dx));
        
    accumulate_mul_res bank0_dy(
        .B(w0_mult_dy0_reduced),
        .CLK(clk),
        .CE(r_reading_to_accumulate_sum_1),
        .SCLR(new_flow),
        .Q(accumulated_sum_w0_dy));
        
    accumulate_mul_res bank1_dy(
        .B(w1_mult_dy1_reduced),
        .CLK(clk),
        .CE(r_reading_to_accumulate_sum_1),
        .SCLR(new_flow),
        .Q(accumulated_sum_w1_dy));
        
    accumulate_mul_res bank2_dy(
        .B(w2_mult_dy2_reduced),
        .CLK(clk),
        .CE(r_reading_to_accumulate_sum_1),
        .SCLR(new_flow),
        .Q(accumulated_sum_w2_dy));
        
    accumulate_mul_res bank3_dy(
        .B(w3_mult_dy3_reduced),
        .CLK(clk),
        .CE(r_reading_to_accumulate_sum_1),
        .SCLR(new_flow),
        .Q(accumulated_sum_w3_dy));

    wire signed [47:0] sub_sum_bank0_bank1_dx;
    wire signed [47:0] sub_sum_bank2_bank3_dx;    
    wire signed [47:0] sub_sum_bank0_bank1_dy;    
    wire signed [47:0] sub_sum_bank2_bank3_dy;    
    
    wire signed [47:0] sum_grad_x;
    wire signed [47:0] sum_grad_y;
        
    grad_sum sub_sum_grad_x_1(
        .A(accumulated_sum_w0_dx),
        .B(accumulated_sum_w1_dx),
        .CLK(clk),
        .CE(1'b1),
        .S(sub_sum_bank0_bank1_dx));

    grad_sum sub_sum_grad_x_2(
        .A(accumulated_sum_w2_dx),
        .B(accumulated_sum_w3_dx),
        .CLK(clk),
        .CE(1'b1),
        .S(sub_sum_bank2_bank3_dx));
        
    grad_sum sub_sum_grad_y_1(
        .A(accumulated_sum_w0_dy),
        .B(accumulated_sum_w1_dy),
        .CLK(clk),
        .CE(1'b1),
        .S(sub_sum_bank0_bank1_dy));        
        
    grad_sum sub_sum_grad_y_2(
        .A(accumulated_sum_w2_dy),
        .B(accumulated_sum_w3_dy),
        .CLK(clk),
        .CE(1'b1),
        .S(sub_sum_bank2_bank3_dy));        

    grad_sum sub_sum_grad_x_overall(
        .A(sub_sum_bank0_bank1_dx),
        .B(sub_sum_bank2_bank3_dx),
        .CLK(clk),
        .CE(1'b1),
        .S(sum_grad_x));
        
    grad_sum sub_sum_grad_y_owerall(
        .A(sub_sum_bank0_bank1_dy),
        .B(sub_sum_bank2_bank3_dy),
        .CLK(clk),
        .CE(1'b1),
        .S(sum_grad_y));
        
wire signed [79:0] grad_x_full;   
wire signed [79:0] grad_y_full;  

    grad_final gradient_x(
        .CLK(clk),
        .A(C_INV_N_MUL_2),
        .B(sum_grad_x),
        .P(grad_x_full));
    
    grad_final gradient_y(
        .CLK(clk),
        .A(C_INV_N_MUL_2),
        .B(sum_grad_y),
        .P(grad_y_full));    
        
    delay_line #(.N(1), .DELAY(26)) gradient_calculation_ended (
        .i_data(fsm_done), .clk(clk), .ce(1'b1), .o_data(calc_done)
    );        
        
    assign grad_x = {grad_x_full[79], grad_x_full[70:32]};   
    assign grad_y = {grad_y_full[79], grad_y_full[70:32]};  
   
endmodule
