-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Sun Nov 16 22:48:46 2025
-- Host        : LAPTOP-7DQTTDDJ running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/hp/Documents/inz/model/CM_FPGA/cm_object_tracking/cm_object_tracking.gen/sources_1/ip/sub_pixel_val_and_mean/sub_pixel_val_and_mean_stub.vhdl
-- Design      : sub_pixel_val_and_mean
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xck26-sfvc784-2LV-c
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sub_pixel_val_and_mean is
  Port ( 
    A : in STD_LOGIC_VECTOR ( 39 downto 0 );
    B : in STD_LOGIC_VECTOR ( 39 downto 0 );
    CLK : in STD_LOGIC;
    CE : in STD_LOGIC;
    S : out STD_LOGIC_VECTOR ( 39 downto 0 )
  );

end sub_pixel_val_and_mean;

architecture stub of sub_pixel_val_and_mean is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "A[39:0],B[39:0],CLK,CE,S[39:0]";
attribute x_core_info : string;
attribute x_core_info of stub : architecture is "c_addsub_v12_0_14,Vivado 2022.2";
begin
end;
