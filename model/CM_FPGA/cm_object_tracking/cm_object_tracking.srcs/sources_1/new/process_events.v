`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.11.2025 19:00:26
// Design Name: 
// Module Name: process_events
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


module process_events # (
    parameter BATCH_SIZE = 5000,
    parameter MAX_ITERATIONS = 100
)(
    input wire clk,
    input wire rst,
    input wire valid_in,
    input wire [31:0] t_in,
    input wire [10:0] x_in,
    input wire [9:0]  y_in,
    input wire        p_in,
    input wire [10:0] roi_x_init,
    input wire [9:0]  roi_y_init,
    input wire [10:0] roi_w,
    input wire [9:0]  roi_h,
    output flow_valid_debug
);

(* mark_debug = "true" *) reg signed [10:0] roi_x;
(* mark_debug = "true" *) reg signed [9:0]  roi_y;
wire [31:0] stored_events;
wire        start_read;
wire [53:0] dout;
wire  [12:0] addr_read;   
wire        read_mode;  
wire valid_out;
wire valid_input_warped_events;
wire [31:0] t_out;
wire [10:0] x_out;
wire [9:0] y_out;
wire p_out;
wire done;
wire [31:0] minTs;
wire [31:0] maxTs;
wire [31:0] tSpan_inv;
wire [31:0] tsRef;
wire calc_ended;
(* mark_debug = "true" *) reg signed[39:0] vx = 40'h01_531d_c50d;
(* mark_debug = "true" *) reg signed[39:0] vy = 40'hfd_8c7a_ab98;
wire [32:0] t_warped;
wire [43:0] x_warped;
wire [42:0] y_warped;
wire [32:0] w0;
wire [32:0] w1;
wire [32:0] w2;
wire [32:0] w3;
wire signed [32:0] dx0;
wire signed [32:0] dx1;
wire signed [32:0] dx2;
wire signed [32:0] dx3;
wire signed [32:0] dy0;
wire signed [32:0] dy1;
wire signed [32:0] dy2;
wire signed [32:0] dy3;

wire [10:0] x_warped_int;
wire [9:0] y_warped_int;

wire acc_done;

wire [44:0] global_sum_iwe;
wire signed [44:0] global_sum_iwe_dx;
wire signed [44:0] global_sum_iwe_dy;

wire        acc_enb_bram;   
wire [9:0]  acc_addrb_bram; 

wire [39:0] acc_dout_w0;
wire [39:0] acc_dout_w1;
wire [39:0] acc_dout_w2;
wire [39:0] acc_dout_w3;
wire [39:0] acc_dout_dx0;
wire [39:0] acc_dout_dx1;
wire [39:0] acc_dout_dx2;
wire [39:0] acc_dout_dx3;
wire [39:0] acc_dout_dy0;
wire [39:0] acc_dout_dy1;
wire [39:0] acc_dout_dy2;
wire [39:0] acc_dout_dy3;

wire [39:0] final_grad_x;
wire [39:0] final_grad_y;
wire        gradient_calc_done;
wire signed [39:0] vx_new;
wire signed [39:0] vy_new;
(* mark_debug = "true" *) wire        flow_valid;
(* mark_debug = "true" *) reg         [7:0] iterations_num = 0;

wire continue_loop = (iterations_num < MAX_ITERATIONS - 1);
event_reader_mem read_roi_events (
    .clk(clk),
    .rst(rst),
    .start_read(calc_ended || (flow_valid && continue_loop)),
    .stored_events(stored_events),
    .douta(dout),
    .valid_out(valid_out),
    .t_out(t_out),
    .x_out(x_out),
    .y_out(y_out),
    .p_out(p_out),
    .done(done),
    .addr_read(addr_read),
    .read_mode(read_mode)
);

event_filter_mem #(.BATCH_SIZE(BATCH_SIZE)) event_filter_and_writer (
    .clk(clk),
    .rst(rst),
    .valid_in(valid_in),
    .t_in(t_in),
    .x_in(x_in),
    .y_in(y_in),
    .p_in(p_in),
    .roi_x(roi_x),
    .roi_y(roi_y),
    .roi_w(roi_w),
    .roi_h(roi_h),
    .stored_events(stored_events),
    .dout(dout),
    .read_en(start_read),
    .addr_read(addr_read),
    .read_mode(read_mode),
    .t_first(minTs),
    .t_last(maxTs)
);

calculate_tSpan_inverse tspan_inv_and_tsref(
    .clk(clk),
    .rst(rst),
    .read_en(start_read),
    .minTs(minTs),
    .maxTs(maxTs),
    .tSpan_inv(tSpan_inv),
    .tsRef(tsRef),
    .calc_ended(calc_ended));
    
warp_events warping_events(
    .clk(clk),
    .rst(rst),
    .t(t_out),
    .x(x_out),
    .y(y_out),
    .p(p_out),
    .tsRef(tsRef),
    .tSpan_inv(tSpan_inv),
    .vx(vx),
    .vy(vy),
    .t_warped(t_warped),
    .x_warped(x_warped),
    .y_warped(y_warped));
    
bilinear_voting iwe_and_deriv_coeff(
    .clk(clk),
    .rst(rst),
    .t_warped(t_warped),
    .x_warped(x_warped),
    .y_warped(y_warped),
    .w0(w0),
    .w1(w1),
    .w2(w2),
    .w3(w3),
    .dx0(dx0),
    .dx1(dx1),
    .dx2(dx2),
    .dx3(dx3),
    .dy0(dy0),
    .dy1(dy1),
    .dy2(dy2),
    .dy3(dy3),
    .x_warped_int_sync(x_warped_int),
    .y_warped_int_sync(y_warped_int));
    
delay_line #(.N(1), .DELAY(35)) valid_warped_events (
        .i_data(valid_out), .clk(clk), .ce(1'b1), .o_data(valid_input_warped_events)
    );
          
iwe_accumulator iwe_and_iwe_deriv(
    .clk(clk),
    .rst(rst),
    .valid_in(valid_input_warped_events),
    .w0(w0), .w1(w1), .w2(w2), .w3(w3),
    .dx0(dx0), .dx1(dx1), .dx2(dx2), .dx3(dx3),
    .dy0(dy0), .dy1(dy1), .dy2(dy2), .dy3(dy3),
    .roi_x(roi_x),
    .roi_y(roi_y),
    .roi_w(roi_w),
    .roi_h(roi_h),
    .x_warped_int(x_warped_int),
    .y_warped_int(y_warped_int),  
    .done_accumulation(acc_done),
    .enb_in(acc_enb_bram),
    .addrb_in(acc_addrb_bram),   
    .doutb_w0(acc_dout_w0),
    .doutb_w1(acc_dout_w1),
    .doutb_w2(acc_dout_w2),
    .doutb_w3(acc_dout_w3),
    .doutb_dx0(acc_dout_dx0),
    .doutb_dx1(acc_dout_dx1),
    .doutb_dx2(acc_dout_dx2),
    .doutb_dx3(acc_dout_dx3),
    .doutb_dy0(acc_dout_dy0),
    .doutb_dy1(acc_dout_dy1),
    .doutb_dy2(acc_dout_dy2),
    .doutb_dy3(acc_dout_dy3)
);

grad_calc gradient_calculator (
    .clk(clk),
    .rst(rst),
    .start_read(acc_done), // Start po zakoñczeniu akumulacji
    .stored_events(stored_events),
    .new_flow(flow_valid),
    .din_w0(acc_dout_w0),
    .din_w1(acc_dout_w1),
    .din_w2(acc_dout_w2),
    .din_w3(acc_dout_w3),
    .din_dx0(acc_dout_dx0),
    .din_dx1(acc_dout_dx1),
    .din_dx2(acc_dout_dx2),
    .din_dx3(acc_dout_dx3),
    .din_dy0(acc_dout_dy0),
    .din_dy1(acc_dout_dy1),
    .din_dy2(acc_dout_dy2),
    .din_dy3(acc_dout_dy3),
    .enb_out(acc_enb_bram),
    .addrb_out(acc_addrb_bram),
    .grad_x(final_grad_x),
    .grad_y(final_grad_y),
    .calc_done(gradient_calc_done)
);

flow_calc flow_calculator(
    .clk(clk),
    .rst(rst),
    .grad_valid(gradient_calc_done),
    .grad_x(final_grad_x),
    .grad_y(final_grad_y),
    .vx_old(vx),
    .vy_old(vy),
    .vx_new(vx_new),
    .vy_new(vy_new),
    .flow_valid(flow_valid));
    
    always @(posedge clk) begin
        if (rst) begin
            vx <= 40'h01_531d_c50d;
            vy <= 40'hfd_8c7a_ab98;
            roi_x <= roi_x_init; // Reset do wartoœci wejœciowych
            roi_y <= roi_y_init;
            iterations_num <= 0;
        end 
        else if (calc_ended) begin
            iterations_num <= 0;
        end
        
        else if (flow_valid) begin
            vx <= vx_new;
            vy <= vy_new;
            
            if (continue_loop) begin
                iterations_num <= iterations_num + 1;
            end else begin

                roi_x <= roi_x + (vx_new >>> 32);
                roi_y <= roi_y + (vy_new >>> 32);
                
            end
        end
    end
    assign flow_valid_debug = flow_valid;
endmodule

