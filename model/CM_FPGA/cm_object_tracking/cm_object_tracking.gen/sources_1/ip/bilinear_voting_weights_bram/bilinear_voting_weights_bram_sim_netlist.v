// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Sat Nov 15 19:01:33 2025
// Host        : LAPTOP-7DQTTDDJ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top bilinear_voting_weights_bram -prefix
//               bilinear_voting_weights_bram_ bilinear_voting_weights_bram_sim_netlist.v
// Design      : bilinear_voting_weights_bram
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "bilinear_voting_weights_bram,blk_mem_gen_v8_4_5,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_5,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module bilinear_voting_weights_bram
   (clka,
    ena,
    wea,
    addra,
    dina,
    douta,
    clkb,
    enb,
    web,
    addrb,
    dinb,
    doutb);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [0:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [9:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [39:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [39:0]douta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTB, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clkb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB EN" *) input enb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB WE" *) input [0:0]web;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB ADDR" *) input [9:0]addrb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DIN" *) input [39:0]dinb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DOUT" *) output [39:0]doutb;

  wire [9:0]addra;
  wire [9:0]addrb;
  wire clka;
  wire [39:0]dina;
  wire [39:0]dinb;
  wire [39:0]douta;
  wire [39:0]doutb;
  wire ena;
  wire enb;
  wire [0:0]wea;
  wire [0:0]web;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_rsta_busy_UNCONNECTED;
  wire NLW_U0_rstb_busy_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [9:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [9:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [39:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "10" *) 
  (* C_ADDRB_WIDTH = "10" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "9" *) 
  (* C_COMMON_CLK = "1" *) 
  (* C_COUNT_18K_BRAM = "1" *) 
  (* C_COUNT_36K_BRAM = "1" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "0" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "0" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     4.753508 mW" *) 
  (* C_FAMILY = "zynquplus" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "1" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "0" *) 
  (* C_HAS_RSTB = "0" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "bilinear_voting_weights_bram.mem" *) 
  (* C_INIT_FILE_NAME = "no_coe_file_loaded" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "0" *) 
  (* C_MEM_TYPE = "2" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "1024" *) 
  (* C_READ_DEPTH_B = "1024" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "40" *) 
  (* C_READ_WIDTH_B = "40" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "0" *) 
  (* C_USE_BYTE_WEA = "0" *) 
  (* C_USE_BYTE_WEB = "0" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "1" *) 
  (* C_WEB_WIDTH = "1" *) 
  (* C_WRITE_DEPTH_A = "1024" *) 
  (* C_WRITE_DEPTH_B = "1024" *) 
  (* C_WRITE_MODE_A = "READ_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "40" *) 
  (* C_WRITE_WIDTH_B = "40" *) 
  (* C_XDEVICEFAMILY = "zynquplus" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  bilinear_voting_weights_bram_blk_mem_gen_v8_4_5 U0
       (.addra(addra),
        .addrb(addrb),
        .clka(clka),
        .clkb(1'b0),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb(dinb),
        .douta(douta),
        .doutb(doutb),
        .eccpipece(1'b0),
        .ena(ena),
        .enb(enb),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[9:0]),
        .regcea(1'b0),
        .regceb(1'b0),
        .rsta(1'b0),
        .rsta_busy(NLW_U0_rsta_busy_UNCONNECTED),
        .rstb(1'b0),
        .rstb_busy(NLW_U0_rstb_busy_UNCONNECTED),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[9:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[39:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb(1'b0),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(wea),
        .web(web));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
VHPlDkoDlWlBfBMvPBmGYmaek3s9hXXhjF28kllYPnaNm3TSnzzpXHWHc8Ye9/2L2yiQfJ1hTWou
Ia/zeQ8h9/dtr6QB5YkyW4wlb/LbMgXb+DGIXPSllNl0IMsRQIcQDbcQm1bO/nlhb+2pjxiuaQrl
DbvxoDwPs7z3LunRxsg=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
lmIhoX8hXuc7tNV1sXY1K2/gXL7Y7Hq73qQF7+x03UWWTRd3uhGmVQtOMVbhIW+66UkWUHiD26zL
fzqGor8bgSNGpSFyS11k4TwLQT4OfAMGO8C9Qmmh4+VENBnpS9TW+wHzCv8oUwht7xYtYRZvOvYK
F3fMppz2sBkUd1lciw98ZE/UmNkhqBuMfIYF43j45DEJ55PBhOZNg91Ls4v3qBHyBAaYPFFoMry3
d5Fw1PZyFQSEOSSpwgyds2aN0g6oIwl7zm0LJrM9VDAOxBUE50hk+oHr4jj8J8UhHQJnlEHm1Idm
rvxKygNKRvfSpa90NYxZJFYgqnrMYg+19+9aZA==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
VkyCjO2onoeZWEoYQ/4ue7X5mkHyTYVW9xjdoTsGS4GdP/Q64VaCZL/jr6R8DVDXPMnH7tRMrDpo
jpYBnyzSgOkfgqM+96ioC2fDyAaG4gYgGLmrBR6qK3/mxXwAZZX+GJ9R/eWXkc9h8xN+gsSSX6/M
jIQCgeT6q7PB4dWT6KY=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Iub91V+TnhVlZCSLu6iKmFjix71y6/l83OPTs8uewWvkE7WcqYxEKi9fonXEkzAtWzuKwEUqnOlN
VBsNJqPUdKcd22q523mrdt89mpdosWD+hvZdO7ELhJniY5u9h49FFkubpN2JiUTcIcKEYxVNlds4
wyvaYUqbPVH5v2ooJwDdimS4GVn9HerCOgPwfshvQDNlMTxLcYju4v8BHMc5Rub9Q/ihvpQU74v2
ouZ9XIwA+C6pBLwvaqS8jE7HXOokgqJilaX/W/t+KEgiFry/txRTMU9WMD7tCN7lcfjCydmS3Lq+
3u6Hsr0S8BwNjcaDpZDnBTygUJd4JSqREnk33w==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
U46EWFmKmpZGaWfyL+dokyQtJtaOYsa7HCW/+fdtw9/yHKTWFpmqKBZngBj5rPkNhtTDDCJkqsYj
tUXg1j4tgIBaCQn9B0q/aG+B3gPLrudp9hLL25mVbsfiTzdekiV2hJMmhuMoavKKPJHC6zyW7kZi
80er82OQy8h+Df/fe6TRjH9xEt3/b80tRKUMbxkLfnnkAyyf1KfOhB6/uyI4mwXuQR+DsAbzybKR
YtXpOiW72tGrXTFlzcwbHamWZefqsilVpBw6V5dh33vYKGx50xwWpj76maAkpQrOpB7zufeldJe4
W1UOEN84AZdRTLkVSxamWo/wp8nP9fiGS/ItRw==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
qczgIJYpE/SzErzK7eWJBGcDFEzDLm8cKbwJbPXuM6YnJxx44W+E60R3war7K2QGFAkOoCDUtDC7
SghJGF32btaDLzeKm0tQ669sBtQmMIaBrlt7I9QBkNM8zN9GL92qxNC9o3UVWMOYy5BmH8nUPgcE
O6lRubeltlrTuDe7UJQ2nEPHcXjpUJJ8dxktyW+LovBy1OxW8g4GRAsmEJsoOEg0HuDdWcc4IshJ
PvwPJ7LblELAKsdkSt65y9VaklaEm7MlH4ImlgIa74TgRmutLUbWxM1QYhGE5rAzFhGU5i3RJOdx
L3N7GGGvLMW2z9NSHbIFX+/eNII9fNJ9nZbgLA==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Ti1NUgDv8YPk90APMwfu/mRr38QYwAxZfv0T6zQ89YS55t2EquEGVqrEafYX6rTydLOw8le1Oucv
f2oERpSSSTih/ScZneSZmuPE/Zh2BU1Ajv0j+/+0uEWXU+5lLPbDJjnapTmJXih1MYPf0SHpZZmE
BKj2IEBI9MPZlh6bxpa5BWJnyPdAvHf+UNaMXU9+pmbtrzUVebql4mFJu45Z3+ehmFY4FBW3zXMF
44C4TlHACLwL3vHVMCVfeKhgdVDbpE+/IFhTStz7mZ9h9RKGanQcs6YDVM1R+2RKA1QT1fX4FiQc
1V+FGmrm1ujxmFGXwpfNKByVlfCY0oWhRJCYYQ==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
HuEXFK0NXt09xU2yxxjng1OLsT+ZEM4EhqBgpr9D2ljw2vDaMBrqEsRQTc2B9soDq3ewDduHJXBd
OGYxkPnoN6LhjULtB2nTgjcH6NxA4puZ1ZNcndDndVBo8rTW5W1OqHq6InAG0CqPpTIkuqz3ECPl
EysI++MCDfH6tIzlekxJFIJ1McJsTq5rFuLzMMcrmkBxgcayDpOcCFuzZzCczxmt/cCCIKmDybwT
OQXmOcLJoYLP4sFu6R9c6xO8i6p++crv2N3eIxZHKbek9xBBZqQM9EYuEtsbkqAs9XZpa16i5njR
BDFxTKcP6r7JgFALJE89AZhBbate5JXWp0v4ECZD18aEL17CipwcWPutNMdG1apzSPP5y59n7rMG
yxBPz1gKHc3Emkl4WcO0hjICxqmO6dMXoY8JvBSf6ry2l0sH9Ihr3Bq5WWmlhPHnoaNr5jl//vNe
KfToWtn97eoVSt1LnmXXnSpdigbHr0UIg8AdkpdkuNRaWdVicDdgSo49

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
mokwst2bn6UxD6V9UdIgCIG1QQ/d0FiJqYGOTI2eHPV6YElaLjnJ8DnQmZnGS95o3x93FDOoa58C
RwYsX1fVoVtXkj1LuZq0k7q9vEe4T8xMjpkeYtIHY9k0Xhy1Lq/xRlfzGAf9fvf9e+f4r7aR/Sb/
uCZxxugG5niTwLENY1n3NthYL0jvo8Fmdw4Qg0nTCGWlVCws+09K0g9/lx6I9EcuHHemcHO3fOZG
lMc4NaPNozKwnyDMoWUkwiVxyFEPFaQLNYqzjvR+CqrWfhFLo96JWhL+eaDoNuZoBVYQtNH5ZwBL
BoO27Pw10lgcReGlZBz3BLO7T4ddynCx0+eSnw==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
PiP7AjOQqqouyQMoBQqgWIDhUSViq94rIvGiIJ/UKMDspM/yXw1caE8AhWHTjYckC4yLpPAz5P6s
1Z6flzDPrzVwg4e59X2cc4IMCHhedna0rDO804njcc6amRDTeLsMLTkWfvomB4xwszm2AgT+PRnB
WHd09ZUDVFjiBXT+Oa9AicgGJHrX3w823yBPuAa704kje/SzgtiDpcTU1eLmLhLW7LpEd9KIHd9s
ER7Uk9Orws0Kq9PMTqMX4hMn5K5mFakOeOURiEbUjdv5RiIJ2g/PlQXSItM8fHsBTQa6fOaJwQTI
vHwK3a8ZBHpfT1YH+n7wNiNUZwD4SFXm1QVx4g==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Ul5ZfTHJwMctaNhYRortUZizYMPYRef7uYqPSuMkxsArnxI/cjGh+KRMwzV86hyp/6TXSJIjm5ec
2wX2UONdPN+DOJ84jYC4JbgJQrPnTj7ioD8uLX/WlyPcQzyF5keqFgj5eR5s13FskVWCuAWf5m9w
mhFEKFjVXDAr7gVgAJh/hL8P6Psrnf+LGfiM8JhnDepsHEYykGlpD3fzru2BGgqHWqPqFMcnyVGl
vysaIXiJz/eYKvO8RGcgd3DJAM/wPm9A0m/DWcmSnczOgTjoqkHcBg2H5uJMLvufzmjImi6LYEqq
v04ESDEN31cSUzqUYcayvMFOnI/WNsWbFIa5+Q==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 44928)
`pragma protect data_block
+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
yNZSNhC9Jf6wlo2m
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
