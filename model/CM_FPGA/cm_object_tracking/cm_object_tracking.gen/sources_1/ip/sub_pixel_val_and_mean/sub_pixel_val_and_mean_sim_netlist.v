// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Sun Nov 16 22:48:46 2025
// Host        : LAPTOP-7DQTTDDJ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/hp/Documents/inz/model/CM_FPGA/cm_object_tracking/cm_object_tracking.gen/sources_1/ip/sub_pixel_val_and_mean/sub_pixel_val_and_mean_sim_netlist.v
// Design      : sub_pixel_val_and_mean
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "sub_pixel_val_and_mean,c_addsub_v12_0_14,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_addsub_v12_0_14,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module sub_pixel_val_and_mean
   (A,
    B,
    CLK,
    CE,
    S);
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [39:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [39:0]B;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF s_intf:c_out_intf:sinit_intf:sset_intf:bypass_intf:c_in_intf:add_intf:b_intf:a_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:clockenable:1.0 ce_intf CE" *) (* x_interface_parameter = "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH" *) input CE;
  (* x_interface_info = "xilinx.com:signal:data:1.0 s_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME s_intf, LAYERED_METADATA undef" *) output [39:0]S;

  wire [39:0]A;
  wire [39:0]B;
  wire CE;
  wire CLK;
  wire [39:0]S;
  wire NLW_U0_C_OUT_UNCONNECTED;

  (* C_ADD_MODE = "1" *) 
  (* C_AINIT_VAL = "0" *) 
  (* C_A_TYPE = "0" *) 
  (* C_A_WIDTH = "40" *) 
  (* C_BORROW_LOW = "1" *) 
  (* C_BYPASS_LOW = "0" *) 
  (* C_B_CONSTANT = "0" *) 
  (* C_B_TYPE = "0" *) 
  (* C_B_VALUE = "0000000000000000000000000000000000000000" *) 
  (* C_B_WIDTH = "40" *) 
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
  (* C_OUT_WIDTH = "40" *) 
  (* C_SCLR_OVERRIDES_SSET = "1" *) 
  (* C_SINIT_VAL = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "zynquplus" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  sub_pixel_val_and_mean_c_addsub_v12_0_14 U0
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
R32cH+VqU3xcI+eS03SL3pG7LQ0Ou4jm7hPa7OYetp4YnDl9A3F3T3uw5NmGomQBF6CiTjsAokxq
ilvWzj/YChHJJ4SVdCoBt9c+8q+YPkY7FI3G1FJg/PYvkDyo6+shd2GZPpXjuCWk3tPg1fUJPltH
qAGdIS4WlOY0Q2t27gr3Jwqga9i09cLUj6fmR8rJdwGSwGztaaSMt9QitUbww4qRGB8CHJsXObeQ
wkL4lYRBU5uWhfk2V+67AwDZg3c24BBGCSRkjvd3yKfRZkAjyaGD0qmmtRvdXJh3YTDU7+4DVcx0
rKwxRczoDDTP41dJXDQ2MmB6TZqTLqFQgDTlCw==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
c0LBRTXgIbTHBnNzEhaz5k/LAber8cM0d7ejIHX92meh+y9SZyVneezHkxamwxc0vtp6MbdEQCKW
fOoTqKtqmtMHlHS5w2Ynts4L8XjGAW67RavjzkLElZLLTpNo3h7ZflqXYfNyR549xX5NyF/4XRyo
VyYoTdDw06kdeip892fEIAj7B0pMDN20WO3fbXVeeIwV1RQC6pTXQl9xJLntKmVCzd45gEGy2p8E
qV2MO2Lj1ZFvNgWT+ONMpOZrU9+yvqkR4McEYGCC2bWKS7jUvX7I+sFyBnfOjrjVLLPMSjqYtUuf
C/T67uO4JFl0wxiWXvL5RB5sQagInue5RFwOuQ==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 14912)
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
