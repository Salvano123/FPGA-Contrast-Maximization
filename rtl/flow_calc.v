`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.11.2025 23:11:06
// Design Name: 
// Module Name: flow_calc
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


module flow_calc( //latencja tego modu³u wynosi 6 - do dorobienia sygna³ flow_valid 
// to bêdzie grad_valid opóŸniony o 6 cykli 
    input clk,
    input rst,
    input grad_valid,
    input [39:0] grad_x,
    input [39:0] grad_y,
    input signed [39:0] vx_old,
    input signed [39:0] vy_old,
    
    output signed [39:0] vx_new,
    output signed [39:0] vy_new,
    output flow_valid
    );
    
    localparam [3:0] LR = 4'b0101;
    wire signed [43:0] vx_substract_full;
    wire signed [43:0] vy_substract_full;
    wire signed [39:0] vx_substract_reduced;
    wire signed [39:0] vy_substract_reduced;
    
    grad_mul_lr vx_change(
        .CLK(clk),
        .A(LR),
        .B(grad_x),
        .P(vx_substract_full));
        
    grad_mul_lr vy_change(
        .CLK(clk),
        .A(LR),
        .B(grad_y),
        .P(vy_substract_full));  
        
    assign vx_substract_reduced = {vx_substract_full[43], vx_substract_full[38:0]}; 
    assign vy_substract_reduced = {vy_substract_full[43], vy_substract_full[38:0]};
    
    flow_updater vx_final(
        .A(vx_old),
        .B(vx_substract_reduced),
        .CLK(clk),
        .CE(1'b1),
        .S(vx_new));
        
    flow_updater vy_final(
        .A(vy_old),
        .B(vy_substract_reduced),
        .CLK(clk),
        .CE(1'b1),
        .S(vy_new)); 
          
    delay_line #(.N(1), .DELAY(6)) valid_flow_cycle (
        .i_data(grad_valid), .clk(clk), .ce(1'b1), .o_data(flow_valid)
    );             
endmodule
