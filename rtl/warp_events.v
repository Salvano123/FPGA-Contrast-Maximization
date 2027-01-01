`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.11.2025 19:03:54
// Design Name: 
// Module Name: warp_events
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


module warp_events(
    input clk,
    input rst,
    input [31:0] t,
    input [10:0] x,
    input [9:0] y,
    input p,
    input [31:0] tsRef,
    input [31:0] tSpan_inv,
    input signed [39:0] vx, //z7c32u
    input signed [39:0] vy, //z7c32u
    output [32:0] t_warped,
    output [43:0] x_warped,
    output [42:0] y_warped
    );
    wire [31:0] t_q1_promoted = {t[30:0], 1'b0};
    wire signed [32:0] t_tsref_diff;
    reg [32:0] r_t_tsref_diff;
    wire signed [64:0] dt_full;
    wire signed [32:0] dt_reduced;
    reg [32:0] r_dt_reduced;
    assign dt_reduced = {dt_full[64], dt_full[32:1]};
    wire signed [72:0] x_shift_full;
    wire signed [72:0] y_shift_full;
    wire signed [39:0] x_shift;
    wire signed [39:0] y_shift;
    reg [43:0] r_x_shift;
    reg [42:0] r_y_shift;
    assign x_shift = {x_shift_full[72], x_shift_full[70:32]};
    assign y_shift = {y_shift_full[72], y_shift_full[70:32]};
    wire [43:0] x_warped_full;
    wire [42:0] y_warped_full;
    reg [43:0] r_x_warped_full;
    reg [42:0] r_y_warped_full;
    wire [10:0] x_delayed;
    wire [9:0] y_delayed;
    wire [31:0] t_delayed;
    c_addsub_2 t_and_tref_diff(
    .A(t_q1_promoted),
    .B(tsRef),
    .CLK(clk),
    .CE(1'b1),
    .S(t_tsref_diff));
    
    mult_gen_0 dt_warped(
    .CLK(clk),
    .A(r_t_tsref_diff),
    .B(tSpan_inv),
    .CE(1'b1),
    .P(dt_full));
    
    mult_gen_1 warping_x(
    .CLK(clk),
    .A(r_dt_reduced),
    .B(vx),
    .P(x_shift_full));
    
    mult_gen_1 warping_y(
    .CLK(clk),
    .A(r_dt_reduced),
    .B(vy),
    .P(y_shift_full));
    
    c_addsub_3 new_x_coord(
    .A({x_delayed, 32'b00000000000000000000000000000000}),
    .B(r_x_shift),
    .CLK(clk),
    .CE(1'b1),
    .S(x_warped_full));
    
    c_addsub_4 new_y_coord(
    .A({y_delayed, 32'b00000000000000000000000000000000}),
    .B(r_y_shift),
    .CLK(clk),
    .CE(1'b1),
    .S(y_warped_full));
    
     delay_line #(.N(11), .DELAY(20)) delay_x_coord (
        .i_data(x), .clk(clk), .ce(1'b1), .o_data(x_delayed)
    );
    
     delay_line #(.N(10), .DELAY(20)) delay_y_coord (
        .i_data(y), .clk(clk), .ce(1'b1), .o_data(y_delayed)
    );
    
     delay_line #(.N(33), .DELAY(13)) delay_time_warped (
        .i_data(dt_reduced), .clk(clk), .ce(1'b1), .o_data(t_warped)
    );
 
    
    always @(posedge clk) begin
        r_t_tsref_diff <= t_tsref_diff;
        r_dt_reduced <= dt_reduced;
        r_x_warped_full <= x_warped_full;
        r_y_warped_full <= y_warped_full;
        if (x_shift[39] == 0) begin 
        r_x_shift <= {x_shift[39], 4'b0000, x_shift[38:0]};
        end
        else
        r_x_shift <= {x_shift[39], 4'b1111, x_shift[38:0]};
        if (y_shift[39] == 0) begin 
        r_y_shift <= {y_shift[39], 3'b000, y_shift[38:0]};
        end
        else
        r_y_shift <= {y_shift[39], 3'b111, y_shift[38:0]};
    end
    
    assign x_warped = r_x_warped_full;
    assign y_warped = r_y_warped_full;
endmodule
