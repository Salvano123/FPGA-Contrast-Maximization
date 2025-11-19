// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Sun Nov 16 18:38:45 2025
// Host        : LAPTOP-7DQTTDDJ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/hp/Documents/inz/model/CM_FPGA/cm_object_tracking/cm_object_tracking.gen/sources_1/ip/c_add_signed_33/c_add_signed_33_sim_netlist.v
// Design      : c_add_signed_33
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "c_add_signed_33,c_addsub_v12_0_14,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_addsub_v12_0_14,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module c_add_signed_33
   (A,
    B,
    CLK,
    CE,
    S);
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [32:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [32:0]B;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF s_intf:c_out_intf:sinit_intf:sset_intf:bypass_intf:c_in_intf:add_intf:b_intf:a_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:clockenable:1.0 ce_intf CE" *) (* x_interface_parameter = "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH" *) input CE;
  (* x_interface_info = "xilinx.com:signal:data:1.0 s_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME s_intf, LAYERED_METADATA undef" *) output [32:0]S;

  wire [32:0]A;
  wire [32:0]B;
  wire CE;
  wire CLK;
  wire [32:0]S;
  wire NLW_U0_C_OUT_UNCONNECTED;

  (* C_ADD_MODE = "0" *) 
  (* C_AINIT_VAL = "0" *) 
  (* C_A_TYPE = "0" *) 
  (* C_A_WIDTH = "33" *) 
  (* C_BORROW_LOW = "1" *) 
  (* C_BYPASS_LOW = "0" *) 
  (* C_B_CONSTANT = "0" *) 
  (* C_B_TYPE = "0" *) 
  (* C_B_VALUE = "000000000000000000000000000000000" *) 
  (* C_B_WIDTH = "33" *) 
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
  c_add_signed_33_c_addsub_v12_0_14 U0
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
KDl3GsHKUmvO+DHXjM4TkTbzTeQ9cA3xpO+wjG9idSgxN9Rjm+EwD+gVtYo+PRwLlJnnrs6NX5Qp
8hCF869APAg/jcwdHCgjYWTCrlzhBJwvuaZOjZH4pLA9CoVApkTx6cViUUkSUZFQIYiVaL5RJJ8X
kCFvGWA5o76D02AKUZG9Y5iwjK8/8RDDSiYdem7yAlHCp7LoEDV4NQKT9tMrFl2iD0jtUpbDob8n
JMjfoHreyN3qo9gxdzP2vqXSSdhssybm+CTGeWRoZY7eyXb69oh7ThjIeePRGjBDi5egeldm3MkE
ul5N42LI+0O4qq1wSdDBlFaidqfO8IhSl7Z+Bw==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
tc8L+bie1NtZlbAN9BprEJsroCjncpk57bDGyMPdpnItmi60EQNqzBBvYri5JUF1RVvDMU8HuxJO
NxH1X+Y3DzkEpCir8vZKaT30A8ELqFWpqiXXWgp7ttjP/GixAN20S9aAjucJl1+gH+Y4Ik5M3q9n
Dcqr3Pl6g3vIR2IHawPpcily/8CQAWDjs2AaAXIn+vyvldgznaCxevceFfw856SRN41JsIq7Rn9D
OY7v2rWedZtctHulhHxilcTWajjuNQkCvVGL+Kw6PkoVh1By5zRKX3AjxfAoXk1HkFpVwTzxGF8P
HZONyTdkhwjDsyiXS6hGbeN3s1FLReMUAm9Q5w==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 15184)
`pragma protect data_block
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
DCKRLZHDaL2gUHs0eItrzaQNqIkxTg==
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
