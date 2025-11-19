// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Mon Nov 17 22:17:38 2025
// Host        : LAPTOP-7DQTTDDJ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top grad_sum -prefix
//               grad_sum_ grad_x_sum_sim_netlist.v
// Design      : grad_x_sum
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "grad_x_sum,c_addsub_v12_0_14,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_addsub_v12_0_14,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module grad_sum
   (A,
    B,
    CLK,
    CE,
    S);
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [47:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [47:0]B;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF s_intf:c_out_intf:sinit_intf:sset_intf:bypass_intf:c_in_intf:add_intf:b_intf:a_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:clockenable:1.0 ce_intf CE" *) (* x_interface_parameter = "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH" *) input CE;
  (* x_interface_info = "xilinx.com:signal:data:1.0 s_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME s_intf, LAYERED_METADATA undef" *) output [47:0]S;

  wire [47:0]A;
  wire [47:0]B;
  wire CE;
  wire CLK;
  wire [47:0]S;
  wire NLW_U0_C_OUT_UNCONNECTED;

  (* C_ADD_MODE = "0" *) 
  (* C_AINIT_VAL = "0" *) 
  (* C_A_TYPE = "0" *) 
  (* C_A_WIDTH = "48" *) 
  (* C_BORROW_LOW = "1" *) 
  (* C_BYPASS_LOW = "0" *) 
  (* C_B_CONSTANT = "0" *) 
  (* C_B_TYPE = "0" *) 
  (* C_B_VALUE = "000000000000000000000000000000000000000000000000" *) 
  (* C_B_WIDTH = "48" *) 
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
  (* C_OUT_WIDTH = "48" *) 
  (* C_SCLR_OVERRIDES_SSET = "1" *) 
  (* C_SINIT_VAL = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "zynquplus" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  grad_sum_c_addsub_v12_0_14 U0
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
o4EgEEuXF88L3c8RXbd5Jm8TKBwwWR7xjf10r3dCZqiNcbR6Vau6Cc9ji4m738bxRlZ0wV/Oa3kw
z+RIdUVbduAfFJT1IbAsweHB4RmhUQ3odLCgZiN1Jh+kImSLb0V3Q57Y4sKH6cbbumg8JRT+srNm
Js6xR9g0l82fVIw7YsYxzQsCaG853ZrLuOSjIFUTkwqgU3NK7KbQ/Cd7Uet4EnJrL6uHK3D0l+9V
zxh9vI9wYQRDLHHtjDMwIgX8jxpEZOFGkCYfkYHgJ9y61eaWdNRo3iPvyJHlK7n0XWsP8DNiN9Q6
iBIiWUr3CeBgqiEnaa4nP2m+ewLSOZ1RT37L6g==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
qgwW11dECLGTBY+7RDU8N36phwtc4IWkNM1XbzwITbwdnmboQKEv7xpw7ONZqQQ9tl8q/0x1yrI1
KV26+rTsO+1lB2P0uorqUf8yUzcv+pVCF0YyYm0mrvAZE+XeJDzGDrlRm8kXDR+TqVlBhdglhAj0
kCgeAO24YzTN3KpayGBB248Ic2wNcDhBWv4Y8F3IrQbvP1y21Bt+RQzuMB7BS/vp/50esFGu7RAW
2GAdUUbxRYMPQCEC62S1efp5GTCFrJTjcH+mSAv/RvSLMXeiDUSqwXgWd2KduPTlDoq4WJlBHnhB
WarZXHc1DnljdsSKErtYOPo40Y4haySLCwgBqw==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 13984)
`pragma protect data_block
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
PjCyUCc6ipf2R70r5x1vC1+GTQ==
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
