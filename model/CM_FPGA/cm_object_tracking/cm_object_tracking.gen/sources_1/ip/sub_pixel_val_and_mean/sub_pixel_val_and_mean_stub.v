// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Sun Nov 16 22:48:46 2025
// Host        : LAPTOP-7DQTTDDJ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/hp/Documents/inz/model/CM_FPGA/cm_object_tracking/cm_object_tracking.gen/sources_1/ip/sub_pixel_val_and_mean/sub_pixel_val_and_mean_stub.v
// Design      : sub_pixel_val_and_mean
// Purpose     : Stub declaration of top-level module interface
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "c_addsub_v12_0_14,Vivado 2022.2" *)
module sub_pixel_val_and_mean(A, B, CLK, CE, S)
/* synthesis syn_black_box black_box_pad_pin="A[39:0],B[39:0],CLK,CE,S[39:0]" */;
  input [39:0]A;
  input [39:0]B;
  input CLK;
  input CE;
  output [39:0]S;
endmodule
