// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Sat Nov  8 20:54:03 2025
// Host        : LAPTOP-7DQTTDDJ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/hp/Documents/inz/model/CM_FPGA/cm_object_tracking/cm_object_tracking.gen/sources_1/ip/c_addsub_1/c_addsub_1_sim_netlist.v
// Design      : c_addsub_1
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "c_addsub_1,c_addsub_v12_0_14,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_addsub_v12_0_14,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module c_addsub_1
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

  (* C_ADD_MODE = "0" *) 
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
  c_addsub_1_c_addsub_v12_0_14 U0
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
n3rtqUG4W9169ePuMWvrSerUflK5fgPNcgUwmMsisjXyHzTxMD1YpCm01uWrvaokur3Vs89Z3Ys4
UtZXSliPpDrcsJOAVM5hd+BnuVRO9WUGaE7a5eyXCv6sfYNl+0ZMxzPBbe5Ph430AdhNVE0hlula
Z189S3Ej/IXQ0I/MXqGU5T9mk1/eQc306CLfr6e/02/P2gtP8pCdDIfY/V1mfcOkIzniLMo3RvV8
U41+WfdKj8vRFLOR8FvhjCYn8wKoZvKaW6UZsIDKQcKN9Bm6rBdSbXX6vLpLauiv1mP9GMPgU71t
fwlPNy7EkAK68T2aEn360PNpdyIKwJGLa8Cusw==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
xGZOQMDJYU7bBqmqz7o/LoLq22V8anUjk3Kr6GPr7wgpi/D7uEDRx0nBsGSOn09ETOhpZ/rYz/ah
maPKV9PQOKBQfF+NglqyrqU09tmbOwi8bnzeuRcxWzvRDv6+2kFvh3lP/OiXI79dUd2XgFX+WMrV
kSHBxN3LTAJq+h6TNwxOjiEHCm2t8E1OKy4LFTQhPxCgP2Z6Lus4Hs2N3qOXdnrWX00sAd4cbGl7
I2AZg1wye8E9m8hqVpQvczBhyBbSo+Wwe3BEEiEraGCa7D+JdtEIeHOpYZuH4ucniA3NTJiozwj2
B+tBv/ayGFVPJjHjymCELWUgCbHMjTyn5Gx61w==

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
