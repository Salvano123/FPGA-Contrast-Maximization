// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Sun Nov 16 18:37:44 2025
// Host        : LAPTOP-7DQTTDDJ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/hp/Documents/inz/model/CM_FPGA/cm_object_tracking/cm_object_tracking.gen/sources_1/ip/c_add_unsigned_33/c_add_unsigned_33_sim_netlist.v
// Design      : c_add_unsigned_33
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "c_add_unsigned_33,c_addsub_v12_0_14,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_addsub_v12_0_14,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module c_add_unsigned_33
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
  (* C_A_TYPE = "1" *) 
  (* C_A_WIDTH = "33" *) 
  (* C_BORROW_LOW = "1" *) 
  (* C_BYPASS_LOW = "0" *) 
  (* C_B_CONSTANT = "0" *) 
  (* C_B_TYPE = "1" *) 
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
  c_add_unsigned_33_c_addsub_v12_0_14 U0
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
UrCI9JjWmg1pQXIp9t3atLkz6YeIbfT3285ek85Ok2FO73JQOD3tiImFhni9bEMM4Gtr1eHz4jVF
sWrHToKQRBFC0i+FpGraoCx3/p65/hItQjpGu3YnQ1sXX4Op6ExZAIbEXUYVG/P9nWajOvRlwrbt
xNE9ZSDpx1Da4Gi/Zqk/nz+Iei4UTQGyc4q2AKkNdIjrhUJ64zrEaXkcK7oq2s9ktemSfMvVKGat
VZL2Dm5gX6dEjbZN8+ffiMpHOPc+g6XyEnipKpj9+ABzCpVVD/9m5GL7DrAIzCiSd9WzpUdCR9/h
u4fMHGhttIWwd0wSeBmbD5+zGTtb0NT3n0n9TQ==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
MrZz2PGJ2i1aItpFoJWy7M4whzzV4FEEugXgC4RhsdfN+aPeEIWbBVDr3SMSzfGuxYulLxf971CO
vwSGX+rbOLjgwDTo5rUE8iJiuLXwKbz3RuLK8lSVrdB1ln0iBS26DZwZOsd8yw/8yxzCkAbel/hQ
KeihR6mYoyhvjXiX7otU0fel/G4E0jNBxXfF/KBSji210/VH/vnVO/ZjSX6pKuZVFBsEnwfrVhY+
mZMQY4yBE7z4KeFyfPHCmLczYr51ZzyH3YUGJpkxsfLW0d+8wYL80KhyjwX5J+Zlc/cc6nNkUVEV
n9HlAYfM9QxNsxeItYrnszaRRHk7Rlf5Q+XYbg==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 15168)
`pragma protect data_block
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
x00NGrqw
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
