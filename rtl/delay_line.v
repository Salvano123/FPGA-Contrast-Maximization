`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.11.2025 19:36:34
// Design Name: 
// Module Name: delay_line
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


module delay_line #(
    parameter N = 54,
    parameter DELAY = 1
)
(
    input [N-1:0] i_data,
    input clk,
    input ce, 
    output [N-1:0] o_data
);
    wire [N-1:0] tdata [0:DELAY];

    assign tdata[0] = i_data;

    genvar i;
    generate
        if (DELAY == 0) begin
            assign o_data = i_data;
        end else begin
            for (i = 0; i < DELAY; i = i + 1) begin : delay_loop
                register #(
                    .N(N)
                ) single_register (
                    .clk(clk),
                    .ce(ce),
                    .d(tdata[i]),
                    .q(tdata[i+1])
                );
            end
        end
    endgenerate

    assign o_data = tdata[DELAY];

endmodule
