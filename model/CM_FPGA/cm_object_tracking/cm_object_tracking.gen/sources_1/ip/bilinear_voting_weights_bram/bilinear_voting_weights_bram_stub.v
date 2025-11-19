// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Sat Nov 15 19:01:33 2025
// Host        : LAPTOP-7DQTTDDJ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub -rename_top bilinear_voting_weights_bram -prefix
//               bilinear_voting_weights_bram_ bilinear_voting_weights_bram_stub.v
// Design      : bilinear_voting_weights_bram
// Purpose     : Stub declaration of top-level module interface
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "blk_mem_gen_v8_4_5,Vivado 2022.2" *)
module bilinear_voting_weights_bram(clka, ena, wea, addra, dina, douta, clkb, enb, web, addrb, 
  dinb, doutb)
/* synthesis syn_black_box black_box_pad_pin="clka,ena,wea[0:0],addra[9:0],dina[39:0],douta[39:0],clkb,enb,web[0:0],addrb[9:0],dinb[39:0],doutb[39:0]" */;
  input clka;
  input ena;
  input [0:0]wea;
  input [9:0]addra;
  input [39:0]dina;
  output [39:0]douta;
  input clkb;
  input enb;
  input [0:0]web;
  input [9:0]addrb;
  input [39:0]dinb;
  output [39:0]doutb;
endmodule
