// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Sat Nov  8 20:05:09 2025
// Host        : LAPTOP-7DQTTDDJ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/hp/Documents/inz/model/CM_FPGA/cm_object_tracking/cm_object_tracking.gen/sources_1/ip/c_addsub_0/c_addsub_0_sim_netlist.v
// Design      : c_addsub_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "c_addsub_0,c_addsub_v12_0_14,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_addsub_v12_0_14,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module c_addsub_0
   (A,
    B,
    S);
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [31:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [31:0]B;
  (* x_interface_info = "xilinx.com:signal:data:1.0 s_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME s_intf, LAYERED_METADATA undef" *) output [31:0]S;

  wire [31:0]A;
  wire [31:0]B;
  wire [31:0]S;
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
  (* C_HAS_CE = "0" *) 
  (* C_HAS_C_IN = "0" *) 
  (* C_HAS_C_OUT = "0" *) 
  (* C_HAS_SCLR = "0" *) 
  (* C_HAS_SINIT = "0" *) 
  (* C_HAS_SSET = "0" *) 
  (* C_IMPLEMENTATION = "1" *) 
  (* C_LATENCY = "0" *) 
  (* C_OUT_WIDTH = "32" *) 
  (* C_SCLR_OVERRIDES_SSET = "1" *) 
  (* C_SINIT_VAL = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "zynquplus" *) 
  (* KEEP_HIERARCHY = "soft" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  c_addsub_0_c_addsub_v12_0_14 U0
       (.A(A),
        .ADD(1'b1),
        .B(B),
        .BYPASS(1'b0),
        .CE(1'b1),
        .CLK(1'b0),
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
LUtvAgJQcVkQNt7bOilc14R1duNM0G6AFBkkTN4KrmtT1vKic3cwS44LbEQBLj7AvZcQTQpnV2VT
QqJdL/oPNXznZCJJqHxjihjUAJZlVpziYu910kxwghu9mVmH2LzpFpbtPQM7KvRGlOG1//yCOHSf
uCOEmCws+4Lbi5/6Oz6xaw19g0HwSKdFYGan4PnKzliv+sb456fXNm8r6rWUZNRER0Ybfvq4G2uw
7fJcR9sq1miWc5Lz8wTk1CllPM9HhC/J+zdWyw3CoE469qmoxyFRv881dfZVr6F48k0YqEUTMObC
4OYXPii6lGm+W06VqqSuL8x8KUraU+HK411RDg==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
3xrqAh3Fn0nZSXIaBw74PuC/umdEqRvY0l5yt1FDZ1/hgzKpfMLhPneLHtWA8IYjy8VQaYIQRilF
fK1x1G2bM/lRDBYyhK7EoL2uHxx5VTYCkzTzz/f4pAiEepJ1TsQXs6nlCB2Be3Sxxq0LjAD4Byu7
fExspX/K3DXlaIz/LFvso7wjgvrJAbDZ0ybVZ79+R9ZTARhkiiw+HsvOOyPMREK75YL3G531uKNc
qLR7cJG6YaemjvGr9Ean6Yvf3nmJpx27vsvRrqFBhvVWSArSRKWngvZsZW1tRJe3jTPqdGI4fVuF
W07yWKBQ2u2pP+nKGzb1gntqyC1CsU76bc1LwA==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 13904)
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
