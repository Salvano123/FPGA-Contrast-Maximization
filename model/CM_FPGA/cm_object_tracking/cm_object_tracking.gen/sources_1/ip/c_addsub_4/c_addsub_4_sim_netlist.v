// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Tue Nov 11 17:21:03 2025
// Host        : LAPTOP-7DQTTDDJ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/hp/Documents/inz/model/CM_FPGA/cm_object_tracking/cm_object_tracking.gen/sources_1/ip/c_addsub_4/c_addsub_4_sim_netlist.v
// Design      : c_addsub_4
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "c_addsub_4,c_addsub_v12_0_14,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_addsub_v12_0_14,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module c_addsub_4
   (A,
    B,
    CLK,
    CE,
    S);
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [41:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [42:0]B;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF s_intf:c_out_intf:sinit_intf:sset_intf:bypass_intf:c_in_intf:add_intf:b_intf:a_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:clockenable:1.0 ce_intf CE" *) (* x_interface_parameter = "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH" *) input CE;
  (* x_interface_info = "xilinx.com:signal:data:1.0 s_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME s_intf, LAYERED_METADATA undef" *) output [42:0]S;

  wire [41:0]A;
  wire [42:0]B;
  wire CE;
  wire CLK;
  wire [42:0]S;
  wire NLW_U0_C_OUT_UNCONNECTED;

  (* C_ADD_MODE = "1" *) 
  (* C_AINIT_VAL = "0" *) 
  (* C_A_TYPE = "1" *) 
  (* C_A_WIDTH = "42" *) 
  (* C_BORROW_LOW = "1" *) 
  (* C_BYPASS_LOW = "0" *) 
  (* C_B_CONSTANT = "0" *) 
  (* C_B_TYPE = "0" *) 
  (* C_B_VALUE = "0000000000000000000000000000000000000000000" *) 
  (* C_B_WIDTH = "43" *) 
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
  (* C_OUT_WIDTH = "43" *) 
  (* C_SCLR_OVERRIDES_SSET = "1" *) 
  (* C_SINIT_VAL = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "zynquplus" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  c_addsub_4_c_addsub_v12_0_14 U0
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
hwreImcoU/Slcp1xO/pwBNs7LweYsif/wrziVcs+kkBJi+bzLEr1ef2e47K8fLgNFXM2Vej0arh7
i4q5K4P4Q7ZgizDFJfMXlLtJAf8cnt4ZNhCJqEViSm/fPj+WcvRBVnt/Tt7iOr5AoNFtYJbkl63N
Ut5EaQ4XvYJnedqnQLkCXAOzFG5SlOlJiTBAQ7EsQuIcUP2oxQXtmu9BWipH5GfJPIqZV8A3sA7P
dvYu4hq2UtzGSUi/vArfFJSSOW80sLYf1L6DY/aKYQ/UpGPlA0GLsp+4dC71torsjURqeUl7Nzru
3NXpesA0g6uXkP/84/N8SgETeFRim992upnn9Q==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
jerFim9zlEcrvI3jfufSxOtRoCVfA6MOD2Sh8MQDUkliN9uga1XPjPwi7clPIJEq9HfwcP3W43Fi
+DY0W9AsdxzaTo2IUKYqVfO45fa4IAXf8UmUnpOUv+pVsL5dMm75I8Iv3ozHyN4QmvsicY21vm4z
jHHnj0tWs29LIjn3FilQgwiDwthwwAc3ZTO1MJp+ixEL3Gz+9VuQjctpmeuQ2D0gY7mSO+qvj+nF
KMKgu+duwXK0UrrbE6bpBj6y/Jyh9IKZ+KNpDJZVeEz808ySKi1mTcbDyT9ICR0dAxkJxOlj9E6d
mOzIJRbKScHZC6AGLM8g3F+fmVPNGTcEtfKyqQ==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 13728)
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
