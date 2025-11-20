//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
//Date        : Thu Nov 20 23:06:33 2025
//Host        : LAPTOP-7DQTTDDJ running 64-bit major release  (build 9200)
//Command     : generate_target design_1_wrapper.bd
//Design      : design_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_1_wrapper
   (fan_en,
    led_alive);
  output fan_en;
  output led_alive;

  wire fan_en;
  wire led_alive;

  design_1 design_1_i
       (.fan_en(fan_en),
        .led_alive(led_alive));
endmodule
