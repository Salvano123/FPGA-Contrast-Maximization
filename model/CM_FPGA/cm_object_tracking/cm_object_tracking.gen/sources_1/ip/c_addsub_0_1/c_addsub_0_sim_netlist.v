// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Sat Nov  8 20:17:42 2025
// Host        : LAPTOP-7DQTTDDJ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/hp/Documents/inz/model/CM_FPGA/cm_object_tracking/cm_object_tracking.gen/sources_1/ip/c_addsub_0_1/c_addsub_0_sim_netlist.v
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
    CLK,
    CE,
    S);
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [31:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [31:0]B;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF s_intf:c_out_intf:sinit_intf:sset_intf:bypass_intf:c_in_intf:add_intf:b_intf:a_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:clockenable:1.0 ce_intf CE" *) (* x_interface_parameter = "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH" *) input CE;
  (* x_interface_info = "xilinx.com:signal:data:1.0 s_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME s_intf, LAYERED_METADATA undef" *) output [31:0]S;

  wire [31:0]A;
  wire [31:0]B;
  wire CE;
  wire CLK;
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
  (* C_HAS_CE = "1" *) 
  (* C_HAS_C_IN = "0" *) 
  (* C_HAS_C_OUT = "0" *) 
  (* C_HAS_SCLR = "0" *) 
  (* C_HAS_SINIT = "0" *) 
  (* C_HAS_SSET = "0" *) 
  (* C_IMPLEMENTATION = "1" *) 
  (* C_LATENCY = "2" *) 
  (* C_OUT_WIDTH = "32" *) 
  (* C_SCLR_OVERRIDES_SSET = "1" *) 
  (* C_SINIT_VAL = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "zynquplus" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  c_addsub_0_c_addsub_v12_0_14 U0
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
N+5sXSWCjrwvYQZQp8eiHoYsu4jNfvp1ymvxIp1kEnsWYx+idZHHVxMx4eaFA/iiMewTjg8r25Ny
157bRHjtS8UmLbe1erUhiYWjwV3ttdxkwbR/J/Qw9oTVHb28MTXciX8mHOWFsvV7EPQLvhkUhWBF
Od8fYDV/AQ1Xi2S2m7wwo7SKwwd6Uk/1MCfBjUqMtRls5CElfFs9JC7FIJIDDAgVSBqq7Fcr2qVI
jZ+ylZ5FYa9R5ydRe55A7gQDi9UlVjiNrufPSGJer6DrdC2bJEV/zhE5eeA0+EXANoLvnXYTxolM
OhCD+IZ9Dlf9MC200TUZGcBgn37yJVSyfwaVoQ==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
DVYYlKYOarSKYlznHGMNyzKWH4cKKN5G5mbN9O0MVcYkB2YHUbZAcmaIBPaoyZNrPGc+6U746som
ScQug4fWlAg2rZfwz5xCyPAFbky6CMTdCVI98AnxsIhhUN3+0IF6P0z9ov4Mv7z4DJySXeeeqbcF
+eI5RMAUb1gHuJPbo81yTxoJ4pUFKvhZw5f6eOJnC7gCKopKJ/7Egg+zR4dG9uAxGV//C6j63vXW
gAcmVcZHLD0wb3viX0L5ZgvtCoClt9L8YWz/iy6Yq4ezT/lDJH1hQ5wD3k8QRBawd+w0OuOOPDSY
2bJ+I29wVBPYLGLPSyfaCDiYv1K9mDA3YbWrmg==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 15136)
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
