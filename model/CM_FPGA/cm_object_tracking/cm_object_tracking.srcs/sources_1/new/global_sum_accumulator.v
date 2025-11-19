`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.11.2025 18:21:29
// Design Name: 
// Module Name: global_sum_accumulator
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

module global_sum_accumulator(
    input wire clk,
    input wire rst,
    input wire valid_in, // G³ówny sygna³ 'enable'

    // Wejœcia wag
    input wire [32:0] w0, w1, w2, w3,
    input wire signed [32:0] dx0, dx1, dx2, dx3,
    input wire signed [32:0] dy0, dy1, dy2, dy3,

    // Wyjœcia (prosto z IP)
    output wire [44:0] sum_iwe,
    output wire signed [44:0] sum_iwe_dx,
    output wire signed [44:0] sum_iwe_dy
);
    
    wire [32:0] iwe_cycle_sum1;
    wire [32:0] iwe_cycle_sum2;
    wire [32:0] iwe_cycle_sum;
    
    wire signed [32:0] dx_cycle_sum1;
    wire signed [32:0] dx_cycle_sum2;
    wire signed [32:0] dx_cycle_sum;
    
    wire signed [32:0] dy_cycle_sum1;
    wire signed [32:0] dy_cycle_sum2;
    wire signed [32:0] dy_cycle_sum;
    
    wire valid_in_delayed_2;
    wire valid_in_delayed_4;
    
    delay_line #(.N(1), .DELAY(2)) valid_in_del2 (
        .i_data(valid_in), .clk(clk), .ce(1'b1), .o_data(valid_in_delayed_2)
    );
    
    delay_line #(.N(1), .DELAY(2)) valid_in_del4 (
        .i_data(valid_in_delayed_2), .clk(clk), .ce(1'b1), .o_data(valid_in_delayed_4)
    );
          
    
    c_add_unsigned_33 add_1_iwe(
        .A(w0),
        .B(w1),
        .CLK(clk),
        .CE(valid_in),
        .S(iwe_cycle_sum1));

    c_add_unsigned_33 add_2_iwe(
        .A(w2),
        .B(w3),
        .CLK(clk),
        .CE(valid_in),
        .S(iwe_cycle_sum2));
        
    c_add_unsigned_33 add_iwe(
        .A(iwe_cycle_sum1),
        .B(iwe_cycle_sum2),
        .CLK(clk),
        .CE(valid_in_delayed_2),
        .S(iwe_cycle_sum));    

    c_add_signed_33 add_1_dx(
        .A(dx0),
        .B(dx1),
        .CLK(clk),
        .CE(valid_in),
        .S(dx_cycle_sum1)); 
        
    c_add_signed_33 add_2_dx(
        .A(dx2),
        .B(dx3),
        .CLK(clk),
        .CE(valid_in),
        .S(dx_cycle_sum2)); 
        
    c_add_signed_33 add_dx(
        .A(dx_cycle_sum1),
        .B(dx_cycle_sum2),
        .CLK(clk),
        .CE(valid_in_delayed_2),
        .S(dx_cycle_sum)); 
        
        
    c_add_signed_33 add_1_dy(
        .A(dy0),
        .B(dy1),
        .CLK(clk),
        .CE(valid_in),
        .S(dy_cycle_sum1)); 
        
    c_add_signed_33 add_2_dy(
        .A(dy2),
        .B(dy3),
        .CLK(clk),
        .CE(valid_in),
        .S(dy_cycle_sum2)); 
        
    c_add_signed_33 add_dy(
        .A(dy_cycle_sum1),
        .B(dy_cycle_sum2),
        .CLK(clk),
        .CE(valid_in_delayed_2),
        .S(dy_cycle_sum)); 
        
    c_accum_unsigned_45 acc_iwe (
        .B(iwe_cycle_sum),
        .CLK(clk),        
        .CE(valid_in_delayed_4),        
        .SCLR(rst),  
        .Q(sum_iwe)             
    );

    c_accum_signed_45 acc_dx (
        .B(dx_cycle_sum),
        .CLK(clk),
        .CE(valid_in_delayed_4),
        .SCLR(rst),
        .Q(sum_iwe_dx)
    );

    c_accum_signed_45 acc_dy (
        .B(dy_cycle_sum),
        .CLK(clk),
        .CE(valid_in_delayed_4),
        .SCLR(rst),
        .Q(sum_iwe_dy)
    );

endmodule
