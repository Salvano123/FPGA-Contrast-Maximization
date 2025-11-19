// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Sun Nov 16 19:15:17 2025
// Host        : LAPTOP-7DQTTDDJ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/hp/Documents/inz/model/CM_FPGA/cm_object_tracking/cm_object_tracking.gen/sources_1/ip/c_accum_unsigned_45/c_accum_unsigned_45_stub.v
// Design      : c_accum_unsigned_45
// Purpose     : Stub declaration of top-level module interface
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "c_accum_v12_0_14,Vivado 2022.2" *)
module c_accum_unsigned_45(B, CLK, CE, SCLR, Q)
/* synthesis syn_black_box black_box_pad_pin="B[32:0],CLK,CE,SCLR,Q[44:0]" */;
  input [32:0]B;
  input CLK;
  input CE;
  input SCLR;
  output [44:0]Q;
endmodule
