`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.11.2025 18:37:03
// Design Name: 
// Module Name: bilinear_voting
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


module bilinear_voting(
    input clk,
    input rst,
    input [32:0] t_warped,
    input [43:0] x_warped,
    input [42:0] y_warped,
    output [32:0] w0,
    output [32:0] w1,
    output [32:0] w2,
    output [32:0] w3,
    output [32:0] dx0,
    output [32:0] dx1,
    output [32:0] dx2,
    output [32:0] dx3,
    output [32:0] dy0,
    output [32:0] dy1,
    output [32:0] dy2,
    output [32:0] dy3,
    output [10:0] x_warped_int_sync,
    output [9:0] y_warped_int_sync
    );
    
    reg [32:0] r_t_warped;
    reg [31:0] r_x_warped_frac;
    reg [31:0] r_y_warped_frac;
    wire [31:0] x_warped_frac_delayed;
    wire [31:0] y_warped_frac_delayed;
    wire [31:0] x_warped_frac_delayed_neg;
    wire [31:0] y_warped_frac_delayed_neg;
    wire signed [32:0] t_warped_delayed;
    
    wire [10:0] x_warped_int;
    wire [9:0] y_warped_int; 
    
    wire [32:0] one_sub_dx;
    wire [32:0] one_sub_dy;
    wire signed [32:0] one_sub_dx_neg;
    wire signed [32:0] one_sub_dy_neg;
    wire [65:0] w0_full;
    wire [65:0] w1_full;
    wire [65:0] w2_full;
    wire [65:0] w3_full;
    wire [33:0] w0_reduced;
    wire [33:0] w1_reduced;
    wire [33:0] w2_reduced;
    wire [33:0] w3_reduced;
    wire signed [66:0] dx0_full;
    wire signed [65:0] dx1_full;
    wire signed [65:0] dx2_full;
    wire signed [64:0] dx3_full;
    
    wire signed [66:0] dy0_full;
    wire signed [65:0] dy1_full;
    wire signed [65:0] dy2_full;
    wire signed [64:0] dy3_full;

    assign one_sub_dx_neg = -one_sub_dx;
    assign one_sub_dy_neg = -one_sub_dy;
    assign x_warped_frac_delayed_neg = - x_warped_frac_delayed;
    assign y_warped_frac_delayed_neg = - y_warped_frac_delayed;
    assign x_warped_int = x_warped[42:32];
    assign y_warped_int = y_warped[41:32];
    
    assign dx0 = {dx0_full[66], dx0_full[63:32]};
    assign dx1 = {dx1_full[65], dx1_full[63:32]};
    assign dx2 = {dx2_full[65], dx2_full[63:32]};
    assign dx3 = {dx3_full[64], dx3_full[63:32]};
    assign dy0 = {dy0_full[66], dy0_full[63:32]};
    assign dy1 = {dy1_full[65], dy1_full[63:32]};
    assign dy2 = {dy2_full[65], dy2_full[63:32]};
    assign dy3 = {dy3_full[64], dy3_full[63:32]};
    assign w0 = w0_reduced[32:0];
    assign w1 = w1_reduced[32:0];
    assign w2 = w2_reduced[32:0];
    assign w3 = w3_reduced[32:0];
    
    c_addsub_5 one_minus_dx(
        .A(33'b100000000000000000000000000000000),
        .B(r_x_warped_frac),
        .CLK(clk),
        .CE(1'b1),
        .S(one_sub_dx));
        
    c_addsub_5 one_minus_dy(
        .A(33'b100000000000000000000000000000000),
        .B(r_y_warped_frac),
        .CLK(clk),
        .CE(1'b1),
        .S(one_sub_dy));
        
        
    delay_line #(.N(32), .DELAY(2)) delay_frac_x (
        .i_data(r_x_warped_frac), .clk(clk), .ce(1'b1), .o_data(x_warped_frac_delayed)
    );
        
    delay_line #(.N(32), .DELAY(2)) delay_frac_y (
        .i_data(r_y_warped_frac), .clk(clk), .ce(1'b1), .o_data(y_warped_frac_delayed)
    );    
    
    delay_line #(.N(33), .DELAY(2)) delay_t_warped (
        .i_data(r_t_warped), .clk(clk), .ce(1'b1), .o_data(t_warped_delayed)
    );  
    
    delay_line #(.N(11), .DELAY(9)) delay_int_x (
        .i_data(x_warped_int), .clk(clk), .ce(1'b1), .o_data(x_warped_int_sync)
    ); 
    
    delay_line #(.N(10), .DELAY(9)) delay_int_y (
        .i_data(y_warped_int), .clk(clk), .ce(1'b1), .o_data(y_warped_int_sync)
    ); 
    
    mult_gen_2 w0_coeff(
        .CLK(clk),
        .A(one_sub_dx),
        .B(one_sub_dy),
        .P(w0_reduced));
        
    mult_gen_2 w1_coeff(
        .CLK(clk),
        .A(one_sub_dx),
        .B({1'b0, y_warped_frac_delayed}),
        .P(w1_reduced));
        
    mult_gen_2 w2_coeff(
        .CLK(clk),
        .A({1'b0, x_warped_frac_delayed}),
        .B(one_sub_dy),
        .P(w2_reduced));
        
    mult_gen_2 w3_coeff(
        .CLK(clk),
        .A({1'b0, x_warped_frac_delayed}),
        .B({1'b0, y_warped_frac_delayed}),
        .P(w3_reduced));
        
    mult_gen_3 dx_pos0(
        .CLK(clk),
        .A({one_sub_dy_neg[32], one_sub_dy_neg}),
        .B(t_warped_delayed),
        .P(dx0_full));
        
    mult_gen_5 dx_pos1(
        .CLK(clk),
        .A({1'b1, y_warped_frac_delayed_neg}),
        .B(t_warped_delayed),
        .P(dx1_full));
        
    mult_gen_6 dx_pos2(
        .CLK(clk),
        .A(one_sub_dy),
        .B(t_warped_delayed),
        .P(dx2_full));
        
    mult_gen_4 dx_pos3(
        .CLK(clk),
        .A(y_warped_frac_delayed),
        .B(t_warped_delayed),
        .P(dx3_full));
        
    mult_gen_3 dy_pos0(
        .CLK(clk),
        .A({one_sub_dx_neg[32], one_sub_dx_neg}),
        .B(t_warped_delayed),
        .P(dy0_full));
        
    mult_gen_5 dy_pos2(
        .CLK(clk),
        .A({1'b1, x_warped_frac_delayed_neg}),
        .B(t_warped_delayed),
        .P(dy2_full));
        
    mult_gen_6 dy_pos1(
        .CLK(clk),
        .A(one_sub_dx),
        .B(t_warped_delayed),
        .P(dy1_full));
        
    mult_gen_4 dy_pos3(
        .CLK(clk),
        .A(x_warped_frac_delayed),
        .B(t_warped_delayed),
        .P(dy3_full));
    
    always @(posedge clk) begin
        r_t_warped <= t_warped;
        r_x_warped_frac <= x_warped[31:0];
        r_y_warped_frac <= y_warped[31:0];  
    end
endmodule
