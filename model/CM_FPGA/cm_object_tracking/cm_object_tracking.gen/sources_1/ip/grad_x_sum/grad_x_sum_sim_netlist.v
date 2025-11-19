// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Mon Nov 17 22:17:40 2025
// Host        : LAPTOP-7DQTTDDJ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/hp/Documents/inz/model/CM_FPGA/cm_object_tracking/cm_object_tracking.gen/sources_1/ip/grad_x_sum/grad_x_sum_sim_netlist.v
// Design      : grad_x_sum
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "grad_x_sum,c_addsub_v12_0_14,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_addsub_v12_0_14,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module grad_x_sum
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
  grad_x_sum_c_addsub_v12_0_14 U0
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
Hxr3jSRF0xrKRvAH90ClkrBjncyCJ277PUOV+dARt301NCCqdxPwOxMybdcoOFzTy01ARjXJ7LRW
52cF0j/c/to8mbWhxvfKVjp9RqmPVoOjyfsuDoE53rWs4DqMoIY5O1rOJeQ/j1/P/XboFlmVorQd
6HpOTCMaj9SDSKmb+7uTv52C+2BfuqKnrEYt6O3j5ar39/Uml52dw0VHHzNsSs1Guc4LQ+iHeI00
C/swMhpYGhXbqK8THkwn10Ea2g19sRYOtqDBftt/zUrxNOgfW/uuIIqhLVjjQp4ya2dqxhWwl0mA
VRYM+pYFkKNeunmqHc+lc1HevYIgkSJJCxdSuQ==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
HerjrSuktf6WObLYTmQRMAwurfzzwtrNUTHWkEQ8fOTKpfQC+iSkkssxwIfYTJA+r8SBs0ooEYiW
oXJ4tvLW7BVRq1enl0jaYIpUhmLfrdPD+E6joxt0imIe32lnMiyWqIpAk+hHGh2Y8/PBuO0AlE9E
kC8SqoOPwcw11d9l7behIZPXhY0Pd3iSdtbONouMwF/3JwaKces3ERmgipvlcriCalPE65S7DEMf
BE3UC1r5De67CRqcY7fLkUUMpEyfHQ9mnF2WNom+OMIAiRPFLR3kvs9BvRRfiwaBBCM2FOEK2Vko
pI6UdbWcxBnXVnEI56l8RPOLHxcyCfogz/B5Lw==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 14336)
`pragma protect data_block
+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
asiX4gmo9dsSQT5FxySep0gqqvCiVsHuUExPLdk=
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
