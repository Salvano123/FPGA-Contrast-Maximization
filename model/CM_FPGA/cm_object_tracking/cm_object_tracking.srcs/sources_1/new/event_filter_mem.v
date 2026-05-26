`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.11.2025 20:44:31
// Design Name: 
// Module Name: event_filter_mem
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


module event_filter_mem #(
    parameter BATCH_SIZE = 5000
)(
    input  wire        clk,
    input  wire        rst,
    input  wire        valid_in,
    input  wire [31:0] t_in,
    input  wire [10:0] x_in,
    input  wire [9:0]  y_in,
    input  wire        p_in,
    input  wire [10:0] roi_x,
    input  wire [9:0]  roi_y,
    input  wire [10:0] roi_w,
    input  wire [9:0]  roi_h,
    input  wire [12:0] addr_read,  // <<< dodane
    input  wire        read_mode,  // <<< dodane, steruje wyborem adresu
    output reg  [31:0] stored_events,
    output wire [53:0] dout,
    output wire        read_en,
    output reg [31:0] t_first,
    output reg [31:0] t_last,
    output we_debug,
    output inside_roi_debug,
    output [53:0] delayed_event_data_debug
    
);
    
    wire [53:0] event_data = {t_in, x_in, y_in, p_in};
    wire [53:0] delayed_event_data;
    reg  [12:0] addr_write;
    reg  we;
    wire valid_in_d;

    // --- Filtr ROI ---
    wire inside_roi = (x_in >= roi_x) && (x_in < roi_x + roi_w) &&
                      (y_in >= roi_y) && (y_in < roi_y + roi_h);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            addr_write <= 0;
            stored_events <= 0;
            we <= 0;
            t_first <= 0;
            t_last <= 0;
        end else begin
            if (valid_in && inside_roi && (addr_write < BATCH_SIZE)) begin
                if (stored_events == 0) begin
                    t_first <= t_in;
                end
                we <= 1;
                addr_write <= addr_write + 1;
                stored_events <= stored_events + 1;
                t_last <= t_in;
            end else begin
                we <= 0;
            end
        end
    end

    wire r_read_en = !valid_in && valid_in_d;

    delay_line #(.N(54), .DELAY(1)) delay_event_data (
        .i_data(event_data), .clk(clk), .ce(1'b1), .o_data(delayed_event_data)
    );

    delay_line #(.N(1), .DELAY(1)) delay_valid_in (
        .i_data(valid_in), .clk(clk), .ce(1'b1), .o_data(valid_in_d)
    );

    delay_line #(.N(1), .DELAY(2)) delay_read_en (
        .i_data(r_read_en), .clk(clk), .ce(1'b1), .o_data(read_en)
    );

    // --- MULTIPLEX adresu ---
    wire [12:0] addr_bram = read_mode ? addr_read : addr_write;

    // --- BRAM ---
    bram_events bram_inst (
        .clka(clk),
        .wea(read_mode ? 1'b0 : we),
        .addra(addr_bram),
        .dina(delayed_event_data),
        .douta(dout)
    );
    
        assign we_debug = we;
        assign inside_roi_debug = inside_roi;
        assign delayed_event_data_debug = delayed_event_data;
endmodule

