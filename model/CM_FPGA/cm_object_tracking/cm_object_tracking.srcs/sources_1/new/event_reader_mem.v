`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.11.2025 20:12:24
// Design Name: 
// Module Name: event_reader_mem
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


module event_reader_mem(
    input  wire        clk,
    input  wire        rst,
    input  wire        start_read,
    input  wire [31:0] stored_events,
    input  wire [53:0] douta,
    output reg         valid_out,
    output reg [31:0]  t_out,
    output reg [10:0]  x_out,
    output reg [9:0]   y_out,
    output reg         p_out,
    output reg         done,
    output reg  [12:0] addr_read,   // <<< dodane
    output wire        read_mode    // <<< dodane
);
    wire valid_out_d;
    reg reading;
    assign read_mode = reading;  // aktywuj tryb odczytu tylko w trakcie czytania

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            addr_read <= 0;
            reading   <= 0;
            valid_out <= 0;
            done      <= 0;
        end else begin
            if (start_read && !reading) begin
                addr_read <= 0;
                reading   <= 1;
                valid_out <= 0;
                done      <= 0;
            end else if (reading) begin
                if (addr_read < stored_events) begin
                    addr_read <= addr_read + 1;
                    valid_out <= 1;
                end else begin
                    reading   <= 0;
                    valid_out <= 0;
                    done      <= 1;
                end
            end else begin
                valid_out <= 0;
                done      <= 0;
            end
        end
    end
    
    delay_line #(
    .N(1),
    .DELAY(2)
 )valid_out_delay(
    .i_data(valid_out),
    .clk(clk),
    .ce(1'b1),
    .o_data(valid_out_d)
    );
    
    always @(posedge clk) begin
        if (valid_out_d)
            {t_out, x_out, y_out, p_out} <= douta;
    end
endmodule

