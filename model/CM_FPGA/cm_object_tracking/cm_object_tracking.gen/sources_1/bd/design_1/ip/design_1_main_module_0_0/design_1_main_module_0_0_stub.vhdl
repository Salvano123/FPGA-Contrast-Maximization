-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Sat Nov 22 10:34:24 2025
-- Host        : LAPTOP-7DQTTDDJ running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/hp/Documents/inz/model/CM_FPGA/cm_object_tracking/cm_object_tracking.gen/sources_1/bd/design_1/ip/design_1_main_module_0_0/design_1_main_module_0_0_stub.vhdl
-- Design      : design_1_main_module_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xck26-sfvc784-2LV-c
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity design_1_main_module_0_0 is
  Port ( 
    pl_clk : in STD_LOGIC;
    pl_resetn : in STD_LOGIC;
    led_alive : out STD_LOGIC;
    fan_en : out STD_LOGIC
  );

end design_1_main_module_0_0;

architecture stub of design_1_main_module_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "pl_clk,pl_resetn,led_alive,fan_en";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "main_module,Vivado 2022.2";
begin
end;
