// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Sun Nov  9 19:19:58 2025
// Host        : LAPTOP-7DQTTDDJ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top c_addsub_2 -prefix
//               c_addsub_2_ c_addsub_2_sim_netlist.v
// Design      : c_addsub_2
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "c_addsub_2,c_addsub_v12_0_14,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_addsub_v12_0_14,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module c_addsub_2
   (A,
    B,
    CLK,
    CE,
    S);
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [31:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [31:0]B;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF s_intf:c_out_intf:sinit_intf:sset_intf:bypass_intf:c_in_intf:add_intf:b_intf:a_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:clockenable:1.0 ce_intf CE" *) (* x_interface_parameter = "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH" *) input CE;
  (* x_interface_info = "xilinx.com:signal:data:1.0 s_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME s_intf, LAYERED_METADATA undef" *) output [32:0]S;

  wire [31:0]A;
  wire [31:0]B;
  wire CE;
  wire CLK;
  wire [32:0]S;
  wire NLW_U0_C_OUT_UNCONNECTED;

  (* C_ADD_MODE = "1" *) 
  (* C_AINIT_VAL = "0" *) 
  (* C_A_TYPE = "1" *) 
  (* C_A_WIDTH = "32" *) 
  (* C_BORROW_LOW = "1" *) 
  (* C_BYPASS_LOW = "0" *) 
  (* C_B_CONSTANT = "0" *) 
  (* C_B_TYPE = "1" *) 
  (* C_B_VALUE = "00000000000000000000000000000000" *) 
  (* C_B_WIDTH = "32" *) 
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
  (* C_OUT_WIDTH = "33" *) 
  (* C_SCLR_OVERRIDES_SSET = "1" *) 
  (* C_SINIT_VAL = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "zynquplus" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  c_addsub_2_c_addsub_v12_0_14 U0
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
lB79qAUm06977KZ8OL0/msTWkifpJSU3RgUFVZVSz8SbcWBnQiRZi9hs8m3ztSSAyiSpb75owFEr
XvR4YKyflnZIGrvF5h0qdpWOL06pMd6FYRiZ0KDVs/T8MqUXvbw5Kr3gQ5e2PELQPnwRedo6L6MG
C9+dcUa0nRGwLm86nbFn1iGmrDN2QyWNrnezy7CX2fBjFwrud5VHfim5sGWd4puoMdY7YNZ5IdEi
rZTnO6DekkoPc04J4mJcV0cGbGOM7UvPp+78JIiBjFElM12XOy2B9wKbSUaONWZoi9Lh3K2QWwkb
wDIugUlJSb2TrOgRgB2pMKqdpNI0SiuRtXL65A==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
5r8HtIxmPkR0R0toCAj7mhOUSPn0sh3MNGhFOKx+u2+/CpyvPZCBgt5SE3kJX1VYTlrtJDtlBzE5
Qkjw8PIm+BTq/PzVYznoEa0fd4uXMwusqXgZoPqJ6Q7XGk4KUrrDmgQgE0xi/R+0980Bi0aVe5j5
HrcLhX7L0FhtHy5rtjz3wS3qGC3coW5CCVgXCyDsAp9Io1t8358ahIVW7XB7gWhLpxDdDM1ohs0m
2eSWRVwO2SFV6yZHP9AkHnOQe7BoKa9gxHr/gx1cYQ2d4D5Q4lAfhmy2aJdg4NR3FyGxBmi+jwvs
pk6rDMEPM5GdVZzG8nh3WxLNl0YyMWY1fRAC9w==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 14752)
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
