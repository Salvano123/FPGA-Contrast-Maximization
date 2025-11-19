`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.11.2025 19:10:30
// Design Name: 
// Module Name: calculate_tSpan_inverse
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

module calculate_tSpan_inverse (
    input  wire        clk,
    input  wire        rst,
    input  wire        read_en, // Sygna³ startu obliczeñ
    input  wire [31:0] minTs,
    input  wire [31:0] maxTs,
    output wire [31:0] tSpan_inv,
    output wire  [31:0] tsRef,
    output wire calc_ended     
);
wire [31:0] tSpan_half;
wire [31:0] tSpan;
wire [39:0] dividing_result;
    c_addsub_0 tSpan_sub(
    .A(maxTs),
    .B(minTs),
    .CLK(clk),
    .CE(1'b1),
    .S(tSpan));
    
wire [32:0] tSpan_q1_ext = {tSpan, 1'b0};  

wire [32:0] tSpan_half_ext = tSpan_q1_ext >> 1;

assign tSpan_half = tSpan_half_ext[31:0];

wire [31:0] minTs_q1 = {minTs[30:0], 1'b0};
    
    c_addsub_1 tsRef_add(
    .A(tSpan_half),
    .B(minTs_q1),
    .CLK(clk),
    .CE(1'b1),
    .S(tsRef)
    );
    
    div_gen_0 tSpan_divider(
    .aclk(clk),
    .s_axis_divisor_tvalid(read_en),
    .s_axis_divisor_tdata(tSpan),
    .s_axis_dividend_tvalid(read_en),
    .s_axis_dividend_tdata(8'b00000001),
    .m_axis_dout_tvalid(calc_ended),
    .m_axis_dout_tuser(),
    .m_axis_dout_tdata(dividing_result)
    );
    
    assign tSpan_inv = dividing_result[31:0];
endmodule
