// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Tue Nov 11 17:20:15 2025
// Host        : LAPTOP-7DQTTDDJ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/hp/Documents/inz/model/CM_FPGA/cm_object_tracking/cm_object_tracking.gen/sources_1/ip/c_addsub_3/c_addsub_3_sim_netlist.v
// Design      : c_addsub_3
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "c_addsub_3,c_addsub_v12_0_14,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_addsub_v12_0_14,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module c_addsub_3
   (A,
    B,
    CLK,
    CE,
    S);
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [42:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [43:0]B;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF s_intf:c_out_intf:sinit_intf:sset_intf:bypass_intf:c_in_intf:add_intf:b_intf:a_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:clockenable:1.0 ce_intf CE" *) (* x_interface_parameter = "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH" *) input CE;
  (* x_interface_info = "xilinx.com:signal:data:1.0 s_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME s_intf, LAYERED_METADATA undef" *) output [43:0]S;

  wire [42:0]A;
  wire [43:0]B;
  wire CE;
  wire CLK;
  wire [43:0]S;
  wire NLW_U0_C_OUT_UNCONNECTED;

  (* C_ADD_MODE = "1" *) 
  (* C_AINIT_VAL = "0" *) 
  (* C_A_TYPE = "1" *) 
  (* C_A_WIDTH = "43" *) 
  (* C_BORROW_LOW = "1" *) 
  (* C_BYPASS_LOW = "0" *) 
  (* C_B_CONSTANT = "0" *) 
  (* C_B_TYPE = "0" *) 
  (* C_B_VALUE = "00000000000000000000000000000000000000000000" *) 
  (* C_B_WIDTH = "44" *) 
  (* C_CE_OVERRIDES_BYPASS = "1" *) 
  (* C_CE_OVERRIDES_SCLR = "0" *) 
  (* C_HAS_BYPASS = "0" *) 
  (* C_HAS_CE = "1" *) 
  (* C_HAS_C_IN = "0" *) 
  (* C_HAS_C_OUT = "0" *) 
  (* C_HAS_SCLR = "0" *) 
  (* C_HAS_SINIT = "0" *) 
  (* C_HAS_SSET = "0" *) 
  (* C_IMPLEMENTATION = "1" *) 
  (* C_LATENCY = "2" *) 
  (* C_OUT_WIDTH = "44" *) 
  (* C_SCLR_OVERRIDES_SSET = "1" *) 
  (* C_SINIT_VAL = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "zynquplus" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  c_addsub_3_c_addsub_v12_0_14 U0
       (.A(A),
        .ADD(1'b1),
        .B(B),
        .BYPASS(1'b0),
        .CE(CE),
        .CLK(CLK),
        .C_IN(1'b0),
        .C_OUT(NLW_U0_C_OUT_UNCONNECTED),
        .S(S),
        .SCLR(1'b0),
        .SINIT(1'b0),
        .SSET(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
KdkdvVsuosc8qR9X5PxQ/ghTeTrEz4qKVuenhDR9wRSL/BO/mhSwQtiFj74UO0sGv0zvjAntaq/3
l2/v8gOiVKmM666gbk/2UCISA4OFA3FDR9jYmiXdNXb2qHeS1ywQz5n/sTR5iu4KFEfwrl3IXtQw
aEiGegL+CQMaovJsto4=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
pZCj3qT3VD1SCS5RiZExsqqu16KpMtHXilQL9p5/eBl7qrfQjT1VhFtVbYUusepbChjsCCmCn7hr
72SuHmOmDWG78UARN7MLdO/+sePuyS06ak4nAw5xwjT0g+9970uMWYKvTeeYqoz2i+k+zX60Cuvu
iwBfxWM22DqukHlYzbEFWhNyXIkgJe71p67vGdXBmqu4/2wmlwGApqBxlwR+alwZ9UGHlxNQS4N5
z1wHu3Cp8LwGRjlaXjElcY8RDpvyz5l59ey8ar5HXR9Zqf6e1unE2NdhzHhEGRerRFXoKZppk1HB
6kIEY4EHAWz+HvPcqoP9eoYKDazoAGkJRVP6YA==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
gLgm7VvY3cNcNvdXvikCQd2nRniE4ae4hePOcAUlPDMoHDzQAD7Ngo12MGFns9JNPcCaUXfAmxL2
JNGojjrDRUWrv8FPV6FOEbDHs96fef8+gqLF4OqLck4kWpKhnJwaJjjzQirvXEzZxP+GsBKnkSp8
ceVlZJwP0F6XRv+RpQA=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
GeZP242oKQSNuofqDs4oIIXZEufPhRVrlFFeRSLY4VCxhMEMwfPrNXe33xO0zIEBoPW2X9mvUoTY
izdWQEtWImFzjzPCjkSLhEdIMmUBH02Y+Tw3eW5x23T0cK96pmoV2MH8kl99I27MN6stVd977fuB
Mjao5MnSXIGZ/uXGtgfUO9Zjs4/2wGmsI2/lANN2WOL9Sz4xeA8k40c2dNYgxgHoCwx8Ya/RYIZS
Cpuvzq4ZyFSNT/kMXnUmqj75/flpXT3mmyW+frexux3j9PxpKHmxAE9crvDx85rMamGiA4ftl+ac
H0FtL2cBqdlP60x+FjqleWCJoN6AYdxA0YZaeg==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
URmEGftuxvv0+tViRUdsFNnPXucZlVDfUQpjjXkpOA38QUzsIL9j1pGGp9doC4jcg/9MD149BTSw
vAG8684a3k+Tx/8sFGl/viK1q8ty9nktEABSahv8Etm5ZJVAzQJT7EaOzrYqyywSwabogvGUmN/7
DE3eOn6+sMCiMl6BLUhYyK39ntTWNFYVPiheclbBb36V1vzMOQl0mvPuS4hDXqba/+qBZXhqeYWK
ceNfwci6SsRRef6hLF/1S+20r2uBxJeYJjyfWGGFEGfxlAOz1MiYUUR/bEHWnbjwIcJTBHQNRdq4
4Ryb+iPuKcsXU/8ApD14i6ScW+VBPWSqnH9w+A==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
NtQgA3rUKfJt+21sTot44yr4gmte57FoFl8Q/327tsRJeEyNAiwWZaZN2mbo2NFcvyN2GhDw6avJ
NsF1Oxs36P8shoqOOiloWWrdTcyAdMhdk+UjeZgKcNSqd4Js87w/5LVQTwjB2mcBDfe1jrivv+IW
ZRBC8NvlW5z/1wF7+vzXRMziLQYeOkLB0OkpIY+eT5cZXDKuZ+4l0FMPjd+El96JGAEHG7Q0qS3F
OEApYEp8+nSZnragoytq4pkhVJEC22ye0hBhoBClJpszCcg0u+Ugf+mYZsj8BC2uqSY6Hh/gpjjw
enQ7aEYBaUR7GCwQN7fZmNhZYtBkyvNqydRQcA==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
CpIFM8Y8dBmpjtOVnOKcfppEFV+c1cRgsQtewNUe+5apiLDoRCdMyTqoCay7nz+Xagc0OvfZDg/Y
jSTsDjKVcEIyxOfix7iwjKW8Rz+a5wBIatI8wfCo7uLtuucz9otOWWI7BFQ2gn4VdQ73HJJlZMMY
OyEOd33tGjNSjxz3W07knDr1FwTE3BOfhq+Qj2ErnuV1dQbrTb3MiQMTnHaTCwtz6ip0pD6b5G4K
kBRUYe+UNXCMvSfNIN9MPSmolO4MjNwM5gnZZqLcR1hGuzH/Yeb/jPnhsZ7jFvlTT3nsM9JzMRAE
QwlzVuulHKQDS2I96arFosYPYMsalmn6CQW0gg==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
qinIxHFISC9r9LS7OKOuYVGM5EBkuuQNV1nDRui+QVNLn2QFCrWPeEClQIlNViKOt8MX9urHvu4e
l2L+eZKw6+St9cW9yUsYu36yoB4LqwG+vKvfR9CW82LGPyMAxdgk/p3n+F0Xp9Y2HaERwWDL99tW
V7cDvLLhyIwz7w4rI0BWWV+KMjXP2F5MNgykzZn7tzV8oY6MxOykFqRdI8DLAdlYGAs90wjJ3x84
S3fHciSox97FYpDi64v31Vb4RmRrwueXcvCc3w8gzjuwg7qraWLMYyPB+mERB2v1htX80PsWWVHE
QXkWiHWYvvrXEykUS04MmLNHpV8ZgBXO/NBEGn7mrITDEswk3u1Yviqy7CW2wLPQBoo5xW+uiu2e
8YZV/E+bAt+P/EH5RsC9alBgtuVKU1s9DaiEH8eUPEgJQ/TXwQW01pg8ECTYgiBS+IQSbld23aq3
goVo0ZMzRu/SA00Jmwt7upvsMkh9Q+2732ahu1FmlSNmyNGB1+bYf782

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
T1jqx5hmzZZMhPApzUC1oZLMAkHma8Ki4b2CvLNqxSn+MNWoTPomvQ775DMBEDai/gahYALsohdX
0f/e6LuPqt4zYtyAzmH+nRgOG/tilS1J674KsaHxudAfo4sM3awB/C4Q3VdYsO9FgvPQylnYKSGE
gJ46W+1Y789VQqPbt4dpnprhix6sLlwfww7We6cq2wu4PilFzovejouUBZqNMZHYi4suKcMcenp3
C7QRKloo8IF9yKrhGPcRJLQt2nus3bI0Q3ICxRk13Nrfhh/z4cdm0OGXz42q44snFEVy1lLxPOs7
W9tSe5ag3923oCT4NGGgK/gMTx5qXxFhV2MJUw==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
AnJZkrUFPBU3b5K2okNWNYTnlcoh/7BXCy0Dv+V8Ba3tsrE6muFXHoURpW/0ANk4fFAop1fGPO9e
RznbPKhsXIf5ky0PGMgLGndz+fas9oiDQswRzo7JCqXqrB65pX3QPyMvgr680sfu3l/tY3gykFkN
bp7tcl/02Sv9GjwjpUwbn/N6M3EwcHT4TJ9Ed8nXNnanwm1/pxxTTHvFfub12vGArIZdroyUNiuq
SPNX664gqlzmApU0dtLFTL5k7tiy+9HY3lcS1AQXiGEYVljLwgV6WqfV47kxrSoYkLlsJf9jvTF5
JzWiPNCNc5Gl8eCGGCePedW8dPebNO1VR6VkKA==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Oz9w6x0OHsCcE8gv0fKkDin0S45TS71qK4Gatj+9fRfTbPph4YwRqzx4Jh9rxMbXLLh0+bu5UX3Y
FZTsonpEymsPZ1SxB1DDuxsxg4AlBSGAskxnS2sQdl7wpS0hcl23HJu+RQV86jFjrNiX4zCTekzQ
xe5GLglgzUWL2audaySIGgke2isDfbNV2bkr6TMaINeiMxIwRN/VCLYE1+Fr+ERAdtzteD2qXnTn
/cbFq/GJB8PVGnD8Efc3ET8r5EZnTWKO/X4pA3494xiRik3mrjCpksGkkFh1i7s2fg35SV4vKvbK
28EJvv/QpT8NK/MduqRVWRaZgJB7M9e9yIKODw==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 13680)
`pragma protect data_block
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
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
