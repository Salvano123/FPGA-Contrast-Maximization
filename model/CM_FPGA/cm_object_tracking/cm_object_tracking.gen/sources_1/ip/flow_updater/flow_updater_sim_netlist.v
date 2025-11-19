// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Sun Nov 16 22:48:44 2025
// Host        : LAPTOP-7DQTTDDJ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top flow_updater -prefix
//               flow_updater_ sub_pixel_val_and_mean_sim_netlist.v
// Design      : sub_pixel_val_and_mean
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "sub_pixel_val_and_mean,c_addsub_v12_0_14,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_addsub_v12_0_14,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module flow_updater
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
  flow_updater_c_addsub_v12_0_14 U0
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
VC7T7NO+fZ5v+Cmkqv3dSBLzM+CDPoOPULC3aDYR6XrJvWkR5lTC8McII9y9i8eMNlt152OYZdjJ
+jyrDN7pVEGshvmvqD+xKoioIYTUQzSpheVHGjn1ktLGVoqX3CLup3Oko4FlHejnI6JHq+l/EiBF
Qg1hT2uhkb9YHZNppFHNlTo+Ner/8ofQ0PCNpbLX2V7S5OeSuvkyuxZAfaM6fKxsoHQ/KDiBl6OK
UoIfc4y++MN8rR2aN8sIurh77VEI3pFPF9iW8660zSlzaVDBpBJ5twrVewcbTw+F7rpibyLBwDB0
Jkn2jQ18nOBTxTxEbWPeBHA2BFYKc/RbDTkCew==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
OjP8iXksw7HdopDyuN+YbUl9bFiwsAJ/6nvDcRV+HdE9Vxk5Dqr0zghOITNSwPbXvwaFKIrfB3r5
tH31vZ8QwMGKAa+8/Ezxp2orR6w2/E70Ukfqw02V53f4oDnmM3r5nD0nlzq/M/uTYkmmZNMHNhyi
IKP5mqadPZsnufsVRsARI75pzzsJy4XbT9F+FeijakihYuD7pVXmOPpJK+lAvFAAmrMV0LrPiOtK
LYiCM/OYkga3UxvhKoqxRWr6EvEqyFuw4ooPb+Xu0MOsvnVKRTcQVajhmH8+attkQb86w8YuKEI6
16QuCBXiwXZLIuXCfXHSoA4KeMAwFX30yOCbOw==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 14448)
`pragma protect data_block
A0H2ng2l5EZnKbxAFjHlvepeFRUhHgFxJgMrQ8Jd1xuD3pTLJ2hgK4drKOQPCV3FSM7YV+slT6sJ
ceDYoLaXNX+5WK36cH3t2ArLfnbNGXuBEXy7xGMncXurNXBiWfpZFPOKJh1T0DL68kZQqZWTFQRU
mjm4Mtemxt2vkhEy2fGemjwXtgaB/qazdgN2ppdKnFve7fCxxQ7+MhZD5gYxr4e76sdLtKq3LXd4
nXjVwmBdn09lAOEVQT2pEx1cP5yPuB2T2ZBHnXl7vpogVAj77qGotD9ii1z1mUyRkCZrBgiEg1jE
qqcholwMX/Mg0ogDfq2xBnVSzo3rn2CAqhtrFx1DE5ehA25aLfuHNEdL29fkx/SoI5EIF62mtnis
ztdu6kQRLOddLxGRkaWjP3geLR+S145963BWLPJJfmeV8meJYAfOkNl8hLudcShfsY3h+wibS0LN
5oMlo1PEy1DXyppLxjeb9otahavrYgGXCP++isYrhq6W/HStD8MNGFcQDPDa8x6IPQyJ+pal2OjU
rFLiu6ozbzixZ/w3he96OWJsIOHRuvqfS991bMtdVbA1kMetfSLYQfJgt6WbgXbZK2d+pt6i369v
feXsYyC0KGAj04Pj2lWK6TRjoBHhfS+jhwSWCXEQxN6aSDLsfXYlsKyUgIh3bcZsqRDlZmwHy/eh
ilZkNIQVBtrKClrbdwu+viDbKBUdjo3O0YeJOsO2ZKA5Erxw1dVxJB5xYSD8ZOAL/E7iL3rhJTW8
M+56BFUzmN0ZOXbQdsSbTV90R79TAfZMqtMKihNBc7kNXDmatSonpmJfqZ2zLwn+EgiHK92FB6vC
yA9JYCBABUKU/tEHhwOxJ/+erO0mDlD5pVs2VdhaBpIbVytSPN+G3ZsReER17to5Ls//wuPFghRS
9A2KVPJj6Gtol399F+zX2CKhG+/IIO0ToB1HIuyNbCEozCxd5junTJ+tjEiLnNOvyWdBgehUKEby
SF7/MfNyOI8WlTIFRECrBo6/BSlEqbB3F+NDxcquZRoJGF+SuuqWr+1E7H73lodthVYriRf12BlX
+cTemXN/a1WmnZHNznwh80t5pAGb7wHe2jpd5OTRXz1+JJBpuATKm4V+B/2c7DuR/A1u8Im8Umaq
SBSO4zkNqJN5DMh9DaRrtL32jKK0DHgvt8aTyI895WLy2sBSYJwcChTDKhkJUyqYyMLVflfImvdW
mapxX1ExGkwb/Gqw26pIHVnrYefZvvpvkMHxpSqx2Qhhv0uGSNfcua/YQP4YdUjlVHlYz0012Hlq
2ymt/7vaHN60cu906u9hFAGlyJpahsAelSr3K6kBmu7yWnukY3KuuYRnRyJ62ecCwue0NvemIJex
bT9u1ib8qoSIg1X5rfDIcEvRpYIJmQQIV14zAG1Mu7LrqOcqMLHb9pkfr0PWopSt2oT8gqaTC8oF
wVTPacWrg1z0LoxvGPwoDpvSlpvuwpZm2DkMh40ikTTW1RCJBXNpyfv5q5d+Gjp+RPPzA+9oyuCu
kADLqxh8gUH0v3rVtK4O6ntMogTwxgjFBpqq1B58X89JAAsQR1hRi6Bo8tr3tsyjKvYZcGAUfpNr
6+tmwOEJsJ3BO3n/p2GlIpRyleZ2d4mEozlJVYdHsKO1RBLTk10l0zDbvPbJs5qO1apd+0hlHoAD
sK1tECU9k7fgnWFi2B3qyYUdN2H0xjHxebUbCn50GTeLBqKbhAealQsk3pOl4MwKl2y1kSj4ZCza
wSACRYXFdvGI9dfd6OBQBvMnEzAi3RghJLnFN7MxQXdjlcOerfOr/jJvCZZVTBOzZStI+0ZpZBKl
nAOrs07dcZK6D3wUtpR9/LA6Z1DsvHhMGIEHnMAGOQZEsc0DHQFu6NnV1yJXVuLILYo1i0DUHplB
kj+WHfexOjzqTuPseWi6F/yRYvlXaitG4vAmaQAH87nSKG0BLgLRBgyUM7UCtr7mDeXxFYgUO4UM
D6++XB3lIZZ+r2ApY7R1O9TV/3G/NK/y2gxww+o3iWTp+JNLX/o4cF3QyIAzoHkwCnZL/A3/jbuO
a3uTiDcsp4FIZqnu9lDo1H28u/WXioCtdDnJ5VKhrdc/gWT4TzM9lupOQuAcMkKbAXdWbDSsqyzX
6hQ5wSrPwwLphww/LXY9i9xeCDLwHeBBfTjAvcKRJoIp9Yp+5BH6JDBSfMmnjigGgUf0ua7iQOCv
h0WovVZ4Sp0T014293OgSz11K/J4M0gbUZZeM8a0qDwfYoot0iR1vId5kxCm+qdFmbQnDjjKn+7D
RI+MB2f8QbHjL7VVN9Npb1I4cnMHHgHnILmDnsJKki3fyRk9bS9EFAJBbRa//FCxNDQUQl2tBdmZ
2XLP3HRGdNRlglfDWWSHE7tmv/xBy0nlWkbQgoc/dcDvxAslgytMIb0QpGt95E9Hh0hOqeQHmDRI
PjPvlllyQCYmiLW2LMz/ijEsvtWsV0w/wLoTwiUCgFkfwlmtauSw9kaQWE3zRg+6LBlnwGyGRGwQ
gmGyytLX6pyk1r99oFEWo6G9Y24Jh81TvDd36rzricpcxI6vTwIxLV4BUQNEQTLUgm1NLvYWfa3W
2XdLJj+oRUlA9bzI/okjwPyYU4W8NS2lrj2zRKGaijZj0xNSmASSUX/hEtAxW9c4prYeajkrC/Fy
ylm38oxvtAJ4RSesRDmlLV4NnTzRn6v1kMhJBqaeDfS81lwvmKFk16GCQUuImSTWAb5/Ks/+3LqS
cbAU2F9ITADeGG3Z8nlIEt8OPzVOLibZEGt+cMUPav1B+y5odpSnXDW+VfUhc1jzWAgh1ZqWxwf7
Zzah28MsFVE9rpwiwwOX4OhNt9YXOMczPSr4arbdRssNwyO2klwWoviG3V1d5N3Mbvaeouonaovq
B5dWUYg+a0JH/Xzh5hq/eHYCo1TB1QvW18Z1skGqnXEiXdu8+/ffJjOWgMsrYpwkyYzNocOj9Wys
iWh1vqOK/U7hPc0Fa0IARZEVvXMit9TVrcXMywK0/9gBEZDwLr6OVKMypxe+OKzGQC6kRFbVmpiA
+If+M/a5D12touD+7Mzz0plUmQcwj2VSy9BucyebK6x0Yvtwpmf2we+Upg8MP/8DwnodQ1EK2hr8
6ftmDHSyqAnBuey0HP+13/9XPxIJq3k9hZuhn0z6DbRq39ZkzE6YHj171wKf7vlTKIMrczYNmd9V
sDeQhNCmgo+sikso5vtN3uKGoehIUYbaRsKGcX22qYxrstaza/VFZXLp6L+KeSqmGrD6JvT0TbjJ
GXBMNdkPvNAwui18tvx7lD6SBB8c/s60VnO2uQTPI/jFl2Js5y1FpdZ1i3ZclB75FmwuAriBQk5T
CTzlr9jAihpsM5j31JVIpCY0LJ34WwBXsxgYvPSFkqM7tBYAnXBsh5pxhBsAZExIgmaq0Hiy9cpb
JlSQotUhREyjopdBcSkmeB9pivOojKaAb+8dmWP644Jjs5pCrPFeZd8zcSUDwzP8aTsyBpHm4avu
0tluG3EMbnUGL/70aaYg+3xBfqQGYM8wxiBDQ56FdJ755oxE4PRfRG7uqac7GAg5aKcN1sZ6C005
dPKMV+nnIArOVWIhSSuipGcBORXC9/4Er5p83g0iRmxjLV6EUQe8kuDWiVK/PmQ+nk3OTF6wF6FD
WcXKGmy4RzPT36W+6pfahPjynRx5WuYfFXtIT9KNO4zAzUdjCjE8D4dj7/h53nlPivG1OBPTkTYU
TTWzhO1GpqwkNmGLELh7FrXuEh4WysHUjgSCueG8CiJCLZa8MkUUl6tP772S8CkDEVs+CM7RQtGA
ZFAygORjI97HqoXbl4U/UM408yGOi+rUtZNezqt7OGt8j5noiSFGFdMIgSnd30dPNAMMFgjuoH9K
N5CwF6oLgf5fZ1UqUEi2vuZUCO98UqJ9sOsu6i/IPy78u9e4isPHFO3PoWNCqzbSdqL7jTArUWEg
MjcuoTFkLRXhaLPwUjHdisuw2ffAcN/8ONxooPp9ZuAOkua32FlLp906Ep9qNI7ZpOFWKVZxzZy+
OD4WUUPPUV9Hy820v4KVXnyy/BZt0941Fd572JyWyX0vz2iNYfPBec4lNWbGfiXFDdXXL0kRwArR
poewvxw+zi++7vL19zNEV0E1McPAArWwLNOYjH0bLYWYJ+R+vBX7NTPm3rr2Az52qoR5ZtnBk8j8
9YK1h+kD+VbV1Eh4xaQg1KF6Ic1PZdEnZnB5bUK6Z/8B0wrbaOoxmSMGLOisnToG7dZpjrL05GeT
XhUxfx8UOph3RJd5Sv7VXBPTg6uodJWs2ABo9CzNDSNZCA1jVvCvqGJfhwu4qrMtkfrhNZcNa9Eu
wmysWDN4gu7Ft1IbdeGEDn2eYE6xTmZwp5ntxikyR/zRKoe37R2/65M/9XKemzN9vVTsaa6VNFZR
QkGmoKZTCpyyo60mEiXhmlE6nqKRAoiPs0TjhMSBFTKP8DGTWGip79IUkWk/Bj+h2q57fk9yS7v7
R2TiJ7euxozorDPDmkdQuOaj2+nHTMNzctkFq78Gp7bkepnWkEQLDpnVw2w1qbZute+pU8ptL+kF
3xaTIIQZWVYCSfujKdGVYxyCDnr1ZBybl+oX1FK4ODdsx0PDIFwAmP3BHmXSLDeTS46Vc3Y4e2e+
4h3XZjFSUnVmsgUc+Ab3BRu+LVrg2YeG49LdDmfjV8OCdQbTD+9TKweDN/NQ419bkaI6DTDsxy3P
U72AmxZKGJHSM/cbAm2VJ5PuEZ21GTtR+GaclrhB31GmnqA8Kynxd8Qp3kFVW571IUF7YoahLKFZ
C/M84N7K2fdNpfTq1nCH3TSAFlO9n30WJjlal6aBLHMIoeCgReNf6rseESwRHHv84vHZd69REoZi
5wjL13jyiHIAdHWdNoOt6bEWamgZxAA5FdjiACV+rjxh1xiCLqKhSo9L6O6AyR724jpAvkl5uLi1
TKmyOO59haZxOysUA7+Xc/RUTje4AW7KjCNoOccvYnpUpAT5BaQ/z/+QiePgTCMFjgzx1YogDFlj
UcF8ixLUJS4TdSQ9wzXx1TGO/Z0SDWEbf1u3kAAalt43paFnUWpgmtjbX2aTWS1CqAU0nJHvQsoW
qfKnDLBSRHxulkujByDqVQx5CYDhBugFeyMQ/ysoqEbmZ3wBhW+XaJOscSDSGy17sWZzG6PeIm50
fxzI781hMrC3HzCl/PA35rdhcgGy1Te9Puoryru2YhhN45BnA4ku13QkUipJtKlEekJIuyavnV/L
2JXrLiljCvdEPiEuACjBVRv9I5RbMqGUwlUsydMNTGWmxxQcwU4iiCheKQnNhKm/JkfNyJ+fly+r
h0dn/2hPNU3mv06g+JeZcWb4dLyWnn4w4QdYmAEd0+I+b7DRAEZOPE4UQTyIQFyD3TTWmdDk2GNV
cckDLG/LG48AdKPPJW9g7IzLK8k3bio+Ovii/aWf1H3wIEAVuSvd55cVkCCsSFSgPbIldAND2PMf
thd12wyQ5ui3bU/o1tALSUXDpCrrlcw34w6y9/+g2twX5NlycHSVvcA1LGhbLKugPAzVYdS9ElWA
4eF3efooXyFIK08aVed8nl98D4aIbkic0pZTYC1TcIpGX30TCnHBii5kudwcX68Oxmwtgdf7vchs
KI6+M5riZVGjXJ3IvfnNUPtAZLDLe4y0NmrRQkSyMmroNprcIR9ow6WSgSaOQgvacFVAZJIWRND7
PRSoIz/O7sKwGtpaOsiV19Dm0Ruj0FJvRfnWftDMLIJdHOALNnEtWrcPSAfRuT5f696GGqiCPt0e
zh7UNzs+hQ7yx2on6VpjIw1TDpxwxIDbKrMkMDzPqiEi5x9hMx/vBKHeyikr2C2T+q2qfunId3oI
UCvkleMBuiG/XywTSEYYvT33XYagwZcpAVpn2btAWsvO58blmiLh9dAjC2yOoX3gfljcA4vVy8ov
QBQ0GyRVwBLk48Q+6rrahGaJt3NIJrZ3RNMwq/JojdiQNGof+TU8uAfqt+QQiJ4eno+eJ5tc8R2X
dEhH940mo5j8t7EBRcYrvPuNzn+JVQ1l0VHEt0ccZcnjttNotBMUnroh/o0zF5/Xi4E0blmRwVCa
V0nY66HtaP+RoHl91T7NoZ5I0pfM2/JCqjJLBKuBtKEmbZxdBVj5tHxKsQgtfsdv4imxKHNs6A2n
vvdiRtxOdtvSSc+WjuZPQBlgjkimf1yzxtp7fFUl96uNUGowK0Suih3E9614w67yVQ9y1b29I3sP
j5CLbMxEwf4DNcxnIydWh8gvvcsGy7kfx1t9PRjaIA7IXBDpzBlMtn29jytgfhkMzICYwN4M79Pi
5+UK85EBI73AWjKqq7ozhzUbglMUAaMbPaCVwqFvtw1/gu1jGqRzD14noh2X5C0PMSy80jExs7vF
SNBOh2hJSbjOI3y7Uonk9f4ovXrtKMIFnuSRnGcVj7rLbcLL1JFmkBGdJL5/8r5RPVVEhJMKVyzx
teYjip91cYn+Kc6LspWvOKEibTIyRAtLxVeYHl8Q50nEBsEco9oOm9uxWMlP0GFpKIQgdmUMiLxe
LmKF31FcI5i74zOi1GC1VMtommpp2xTTBohrqTG4LYUbBM8zwdaY38TLnt9sKSdPI33B/UIG0S76
NgaAzLGrWmUuIv/RdRos2ZOV3EPkMg22CLJiYOnZU9h0kAmFwIg5CGKE1qU0ph5UM0M+yLDxNBmb
J+C0yRkSBPRtBDK9O++GC2wAj1ubX15Z1e5svq2WTNP8I6dbvKU16+b01kqNqC6HUJIbKDCHmmJR
Xus6X4JGAxcbMXhNofC7hls4G7Qmrxuy4n/h3bGwqTOAfcEzHG32vjVhGv0ZX8mgAlwWE8I5PVYn
NNFihjCkaOlOhkiD2e6to0pZxVWVj4MhzPIFuBDMgmonXtkrAA1WnnK98Os2aEeoMOyUV7KLJ9o8
CLIZZCmm/feq4jjys5CTPwgfq86R4EKDoukxeBnxqK3MFYBpJH0ID2x8tLjao+w7yr8SFQ+iIIR5
ZrT6BTSzor8vqRB+d4PviN6yAjPc+5rZBvwjfJyGm2FjCIyGf3XK7r4xZqhRXx2k93BGr9KwMgCL
lAm9CN231ivsRWwggiQJ7jsBIhupZqdRfuVe3/sS/ZHbCOcM729pMJcPiR9gB0PqyEZT4lxnrsas
QwiYsVysGSI6KxEf8TTXLMK/MVRELqYaE/V1h9KGJIVlfCJqVDZoVdPYX9ymAtutQ4YE+NHwQ/FR
AiWdCTGTJIIgCFNsHYmN2SF1x1P95U6Pyndb+Tlw5o5aLxMPoK1LzLfyjSMYMIHzwMoySbimSc2x
DhbBqzdADFZe/UFDqpcUtg7VZpADyM1LepW5jr7tzD9pMjd89mJPTFo+2CKF/CSGmxCZpv+c/Pw8
+jdQp/0f2wZAuc5VDxKT4HCoc5vKn8EfrYkqXPMoyWtJOHlYbKT1SklUupJBfRyq8kGszC1QuP27
ttcEaeFlcrSco3nGvJnX7Pb4SB1GCEn+ZW0UKq6X8jWtEIrHwiww6Y71SCT+PzN8d8pxbsWGhHI0
ojxRgSGHNSIbQndkN2qHvMI7xzUNTs8xNGdoNUTBrkKBg2SBMbx8+Z04nEu6f99b+cIXtKbzPKLd
HitI3Bj3y/xHj6TY5XmiLlokjvt7kV14RmULPrcy8JpqVUKQn8yYiOIQy4TQtlnwlFz+kdqYwM9+
td/jicTnd/ubL2L8EJkMf2Pt48ISr8SAfgRijypLdzOLZpb3du9nymKWuBBPEqyEqheiqrYwyQLs
qcFFnd1IAfSkXqgdUfSmD4D801s4Voz8QJUYKzMz3ffzr5lKzCDudR1n+GbDHwrEDiueoGn8V84B
/MMSAfjd/nCrwsf2JMZj6Fa0lK6yWLeBTl/GWvXi3thGjCaFgAvWUmInjh6f/D40HptEdCMdTj85
t2uDZAMlCkDZDOSiV/Tp/Qej8VJQy7Rdxt41BJNJFuGX89vB3xhftKZ3uYsyFseHz8nGaLiTao5Q
KnltDR/f5nMDtX4CU16b6BS6tKTHYQOlisrh35601qNzXDGJ3S5adQFq1rYpR05r19/fRJ4IsVRc
NDJhDRLGjrTjW/+yxHBSxEMm2iEU+VByNoM+5ZSNtNTuZfteCSdpFYOcBydlh8RJgSr4/tbmEEiw
WKxCV/T4R91YH+EZx0cOYLRnHrUBWeza4PudcHvDyeJmB2yOK04E6Unce5zYEuQ1i3LAQEhUBdtd
R+WqqjXYCJB+C/6G5kfaUyL6QSawFK9h1TgHxOlz8ueSusxbEDrX6/awXx+CNhwYclZ1JZzkxBMB
zNKaYizf+0OcuWChhDJR6GLNtQtPADJtQ/u4+s2pg6QxCkZNysH2mKtmKvCBeY2EJki6wn1TCTjC
Vsl7k3WTnt7g2X/HIBfoB7/bHl7p9NvCT0joA8mOzMK3OdkY9CbG4DJ1foiBUsyVD6ZgMlltUNNe
IL1vLd/S+028NE1DVNnjzvoOaVJiFeS/2zmFXeLK7b3gqrtFTJBd9UExYCTr32Gdhf2npnNbbcq1
2gIS6Ktxk3I9pUQut8It3SR7hfLdxt9F5keqak7ziQtu0WrximkiybxaP9MY/NDG+gv4J39W8DJ9
LVaNkZ5xfHWaLHUueBOnFY21CwmzJ8pGgim5SUIZ3kTOgamNyMrKcDcKivG4AjtkUrY4wsO+FI67
JScbRxZDcG9Y3+Z3/qK//Vo+cfIaD2/RyLoAQEYn5i0+nE9ALMeaZ09mLH4iTugrwiNZzjqqm87t
LXrhRY79t+HOOIUw6F9oS3HWoBrJ5uySBiphvhi70mg8UzitzoHaODuo7CbsfBj2EWgBEbwB715O
m7HUaQ5u/m5I4x220OpdlQtbrCUHfc2W5TsLZoHnr+ovpOEOwrHkeFiUnTAdgHxmw3Jzz4wFlgAN
CSXRZjb97j2ZyIl8sC1N3HO7ZQtAYlLXlcSfsK//FutyY1V30PdSMDaw56sxK23+8NKR+OyDLv7f
mY8f0NTo5h0qqPv2JkANDZuXB8GToVheuEotsZOIFOlhbCOSrhT0PtjgQ8TIWPMSD8fNJfkFIBy6
mShE3H+eQnUcbBe0eOB/w1SbfjC03PFW0SL59/AZB0AOprfCeNyujAzyXMJrNyLufw7PxUITYDAO
F/594iKFCSyEq0Vt5az2zt+npi3E1UQ7kbfBVyq2S3A+kAzUgOPDYbWKBm9P+9I+CksfTHEwmUkY
euhJSS6qqgUFHy34KF4bqLT8yY2yuE2qFBALECpiYccQaVrA5KTgMa7EDaTO82TxVYONZ6f5Urjl
aqv0Ttd1slV6k4YWlxX7FyenQWK5j6pBRYzNa8pJGXWSe29aUUKRYNOK+4jdWqfU/Sg/00p+zwmi
qp2/O9wtOQQ6LGKRy82Dm/GsncEA2qR72dlmXUrjseNLyvCk5HHUTUOQ+ne03AZwalFXrT+KsWlL
ORcF5kVPBlJKZBuUzw84J5iB0a6rll4eU00M4LKkFkhgHvyMBD0iycoU+hjx2Oa1utvi663NvnWX
YqgVxeVzjmqg84U7qC0Da1SbKNnHODfQJwUO2GBp8jPDdRDTsu0vkXicuhFOJBq4NsfsZ+Z3rKuU
IdqlfRixRELoQMdt2d/JgZMeURRHUpYYbOseYomzojWBo4mU4TQrmeS20siGdg4ICb9+Te0bcUho
pq+LStX9n0IZ2rvMFEIm76dvqO5pCZ4lpklZmQbg65C60ENj4apBJ/HDRePWaWD+sj2ZsViFK4Qw
oyAqBBJRuHJbKC8pA3cO/YqsaD5wrRA12VFgy9oH7joQ1jvQiWU9L3xR5g7SpWB36Vhh60beg/uJ
ZZhyRnrXyRs6GP5dB9rxYxLM3F4c1Y/uAUY1A8GTeoE92ELrEZY2937KX4+pCvdyAeg82D1G0in9
2hl9yOhDMZNAjtnrr02uAovXGyCMSYE74s74H9vq1nPJAlsTrTz0hfs5VfZrmWvFbKZazOzawtHE
rRty2Cn7Oe7eR7FkmhWv6vXlbi6gOrNQAvXWYxUs71wXFJ8b7sdnEKF6V3WQP6v3bBiZSXKLWYuG
pzM3kwtUWafcpDW9ODakxxAm1qcoHdXYyy6c685oN+sIf7Q/Gq9Au1YMFJja722V/RUcuecL47Na
XpJSTr2HtRJXmOZWmsg3JCQXDVknlmnsFN6uY4OQT1L+QzE5A8/fMVMpXhUKfv/8md9NoRnMkPjO
TowdAqqjObLf7oGiAfanl4nWpnHJBw2AfztT7kmPp5DpSRF83uGaTKoyED39AW4diWlMFWskbpHN
7/rbJvisGibjWDk04XsNgnYEEB1RDQ4Pxtc8uK5ut93XgQfsslAqk9s9NfvqpT56hPkUaA4b2dq4
o7kydFVY1etUYHmjgsWGlPfHU3Qyu05qVKc5D5iennkyzhDnxYhNEeI/x3DmOvEXFO6+vBDTlLNP
7C1WTlzgDY0YMQuZRC+tLdp3M4JO9+zgv2KCFSzv5peZOaCz4gMf/crkfULDtopKb6u6LeEbgyUh
grnO0r6JoyOrNrR4rs6oSI4xp2QEjTGbTLR/Jmv8UduBAPDuU2hf4Ap+C8vNqmc1XdtM+sunM/zG
SOWRfVi6v+YO59vIN7sSmib3wzKcDmmx9k+04tc0fLtxDesRNG1nA1bf1fJyGqQUvGN113OPRftR
gAKXl7bgvL5wQo7CFLuheRrPEGWyMcYQBCoi8vjyVAnQ4fWLBi6BRuWRW48jYPSVXPLxiM+TDU+N
vEkqYu8L/7VNGcLT9owgxOXIhcd+T/6W9csf7s2zp4p2p9fxt4LvIPyEnycsuL8UWeup3LDsX2Vj
Dy4oi10gzvthau039IUXupbnXeqIKfFrxiuuGotcE/E1iaAKs0wik1cQGXrI71kpZQsqUPR6CaWh
lQRDeGR8kXVq0K1rRnwzYObOW9rNazmITEpLhKbhD2yCtpp66aAKwf2C3rRBKdEn3+ZWK7rAq+Mc
tJXjX2Vc6tWgrCYcOOFuqgFHITXQnDYMn19D1cNSJvbw+Un26shNpMYAtngCFqkxCgcPgj5biaVJ
Qt9Eq8KfypSVX/9U83YaedD3SbzTgG5Lsyi+QCThv83ISUweLcbMhB7f8jmwP5FwftZ0I5l+YZAe
5N0MwG5Wy5YIAfXEFqsilCzehq1zmeDZhy6SRbu1hXGzK4475iXCEcRmGg+CmUOnOHJ/jTZBx78w
mhOGEF0vPpAsdBVMp8MD4s8zlF4gp4iXLLD4peJ0pQSZq1cpUXzMO3FmsbL5LhzdCSuLjB1ISLZH
leakxpDq9lvPug0trukGhsPazkz2kqFLXO7GpGNtlJxZLVOULtl0fwvv19+V+pYEtnbTPdzX8hO3
E2xC5wygx8KvbbIBy4A3xVBopHqrKTISdSReu+MARGuv8avjqQzyC93nGO3uj+3OdRrEQWk5MDxL
IikNjTMV2ZxYlVox9OYUmGU9G1N2AAeTesUwlwmAenc2Z2zmtKB/pHboN+MPh1QY9Mqw0ZXbgsJl
DcXfQxq6kNGLnm/bOE216bl/ddVuSF1KrRh/GGHH7qYewenWUMqdyiaxmqrKI0aDi9ZGHe43PwJZ
i8as64o3zDx6/mUk0j7CWMoyA55hch0tDWHErD7v3QvtU+aH166h0r8oxwIOl//1cQEIu2Asnkbl
703cJve4le4G5rFW72d9iBJuBhgIEXk1P0Xf3bDNQkBd/pN7g83BFf3F8oMZsqn2fjCrqcrImv4l
09EqMZ+Said18PvqfdnHHYFikbBIBqT/wDLlZ/80QmUxM3jddSDRDuh8wpTKuoR9+zoNk5jttlgI
n+mzypolDyks1gsvvV1I4yTXJLoX676nf9BwvD+yLIsHO9dZoaUyjFs+Xqrp/WaqcSfykh97jBi6
fNFQRuQlv9az1Eo8A3frc1g4VaipKeQ3/trcJsw642WZqAJzQYDRDdPLAAk7k/YgsJSSUeZaY3ie
Qz+hB9WQOncSV2/YVKC5KpOOCK5DLNrSLIsmJ8DPe/WOzkwg4oW1890SKfTPnMFSUnYyeHnnomQ4
/eydLyj0ZHDH1T4ulwmQLItY9EBpk3iEeaNk4dISt7Afj5JaqHSVboeDaVvcC8IzENhjzcQQYx2k
ldaJwqaxLpoKYH5AQP3VMomPZGkqwMt39LU4FdpUzRKK8GYIeVsA/FdHhuW6/taxkh9AazY2jqjV
Rhstqv/71jvAG40B9BXxFS3JoMrZxswarO2eCfcvqmFsQljRZWNKq4a5ynr+0EIveR0PzUqttb3O
HHTxBWap+6Bi/13q8WO2GaKKjZPEwRcj9iGdnyjGI/t7fSvzKzSuAS6mduuJM2GZGBp1BBQ+Cr1e
NZNLuzsBD9xGqyjrEt2rsRtmGQN0G2XT882mJ3XJluxUqVV4QuCjZY2jPMu0Px1PBFSYyqgYWjmB
w2UTLzMTa6neVVzqeoMNurgxDLsK7BRPvMnnOzW2VS1gxnrR80glvYVB3TJX5U96ugJ51ZqBqT08
rG6ewHe4UnJnXmN5DHw3tVx2FG2fLxtvoX34VKE9y4KkKtJL4u1m8ACMDGRxcwlksBUPUVlMWCSz
HCpm3y1/2PjsXgTQbfZRkNIdfxoFkL0aPd5DHvbrWBAC3AS0FMri60ftbvJfjUtst/MAQBgl1NdC
LWwCAYeXd3/4A2GTr4nH0m9VRpfCZdxFOmMouuB9ldgWX9RRM9NDlW6FcSqBcs8gidu7+Ccliq0N
9QwpRhozQlXk10cd9XIUC7mclRVYBqnn4h92Kd/VI57lnkleFu4SUWbd+o3tl9VWCe8/dcmaWp62
SOTRwRSMabCov2sE3zqIeG6ADISvnkB8whrzLPqGenVvoGwoL/G3X0uEIgsc5Yr1nm5uE311UKq/
HRIYXkF7SdCMzZUfGtohdk2y5l9xkFOEmmWfaG1wms6iswgOeE/SkrocFZboklIs3qAwV8QzOCzI
1eY4sMj9564vhi71KK0JicqeOGQK3JeGzjeSRRB/tofa2KkkHEOoI6zR17Vl5Gnifs6KoEH7t1Rx
/iMrGpkY0w9tRgrEibSTNLn+whx2Gdq/qm3bpFOrIwFk4n/mIen93lxhXtARTeczThPafRINCc3t
GPORy4sY58Oo83OZ/pX1esE8eKXw6mjtiKedQ43T+pmRgK705X9BEfE79AI9j2SKl39MQ7/vxEod
DNTnYypuzwAbU6RzzFy4mm8O8Y/7eU1+3lKb3UC1fInHGo77i4u/TQNJnDD24t3KjLg6Uf4EgXxW
VaFudOEWaoGNeuB2Kn77MBTi/MuHjLI99GJWy7e4bjsPzfnFtd8DsSnBb9LEgv1x+NMb8u137B7v
KaJiZkVZRHnNKvrQGSfki6pdEsRc9mPXpxogpi1saRetX45A3K/ND9NshlA5GCOUrmGUgua8Hkn7
/wdPlVwtqvH9/NrzAJ1x0fkr2rKBadnzOTDWueujWWLVPF8iYFLeCP15Sl7PuRfr2wxEYbkZODUu
nLAQsMx33lwra6Vdoi2q2tbGoSc9CUgoj8CxjC4t+SVNYQfylGtfVJwLU6IuRcLfz1XZXsRkS+If
A9ucIwanZ7HJaHeG478Q3OYGzapYcORYvoQtv4SjQeplvg8UmabI6CtqOty5s4YOPDVAEZQUTvKA
KQ/bdVFFm5j4kp18jgqcAvm2OSfueaTMPYT38f/js2q0HCcCebXYnqZH31z7gBhyCPq0XI7DQclI
alvQ0yz6UwWKbxGF7k4Ctka/+xNcx/vIKx7zbcaxGXnCoOaZpn+nVm4hf27OoOr2tY1UH8cscL2v
KW6iOrS/0e7LnuKzZ4NsxqleU5jcEPGJG6MaQKfRxq021GTNzA1HfHctbc7QCFkl8gio5jFbdFUI
BrqpCx9dvbUQ0+IFuMYdMDq3wak2F9zBf1mtjqlWhC6mTa6oWZ53MYliqWcTlodc05/gKGmMZHjq
6A6VOHik/5s1Wj1Fae/mpOIzjT432bwGAByq1kSb/Fc5vGlAZ7DOv639P+EIfty0E0Iv3sK+KbYY
LpJx5SGTXlmMcpoSzIhXv9xZgArX3MbnMtAY+QdWNWaY2EOaKQgachFdZLX4d+IQbGqRErPlWPh8
k7WT5Qee2g24H/PkWe1X+ClsvPWSfctJBShkDXRVk2MH/+RzJ/IekwP0mjVClk/yk9FHGfjirFzq
+uJjcVSWBFh3p3bpBYqMou+EsePYzkC5XXpodLDvqv/OX1e0IMW31M/1d9hgMKkzEVTJUwX5k4AD
1bVOUf7xcCCEEDjIGntTx2+G4N2MhnKT9RMVBqB0anQiJGicvKMlLBmJdfxiSoL4X7XI2cODSpri
EPvt6r0mAv+FN5ILK2OyDNKUNua+gugyt8r2qZ6rh9F86/TrKN4MzMNjbcPeJH/WxWXRsG7zgJar
QPons+C26KKrRAaUUuItADOnKCTboKrNew0BxvmseiJ0OSFtjmfEV8GeguZzVev5dUUmtKdnXBgQ
RZRHjx4H7A3CEUhkYaaieYTA8pa6sR66wS418ztyZ6UEquZCtJPNWAVxakz8Hdnpa3BUhlOG7Pyg
AgapCx6ZZ8WWKdggX+tSnosN0zfZ1kwdtXqqX7JdAzNmOm2xaPcZJ4OEceEEw9Zf9qw7v2MEClBm
TjvP1VWAWeRLXwQ12UuMGpzilrpt8+RRl0yYJ3RzGVfAxdpUHt0t0L3JY/NbH3kLOvbQQX87MSOC
ULRmg7vSCCgFbwdr6sxm8cCpDDW+OHtqVEqBNz0BfgmeC2iWu5pcL40IuVDGTVi/ij8HGWcgUcC8
YzSl+wuBe1bNQNyEfGKhRTSmrxxrE+EQ0KxAKAbiXfVktnm4SzgUaoA+mk8B7XSCpNBwAY0KF3iM
PxYUB44VMvn/soA/qutNGt27nCApgpU8EsTk0fApKO+IXK6Tz3mzeiyfGDnWUmuXG3Z5PVIk3qdB
Z+MQ4qBfjldOlHHbuCEOUE5p6v21LyLXu5TDCUyhi3S/nmDlZDw56eNHUgaTAdSQN1aT6kIyMZTs
2ti3A7csLyM/3P7xtqIcDJNhG3j+RZvRIM6cy50T7wOh1hTzDEttf0AGsSMI3YXpU4Lp87U/crEQ
k3QQCqmGyzkLNg8KrNQ4UJG7E9Vmpc/HSf+qSNTgGKBm4YjEd6r+r6ddfyDrNuP0hRz/gQJ2PBhO
FXEnGkoJl2C7MqmDfhJ5WsQTl3djY4Tq/+Vkjvv8Oyuq5OdcwfiOamGtULwpMayGRYhyEl/yw0bt
IvZd2SbRDfTQ0facObEajjs0otLnuUcqw8v7fekOC7kPpftMoQARiYf6k/9A1/lN/XMftAPOxn7c
6sjfXPzHPLIGuRUDDiyVwqFsOUyszWEU8tFMiEtggxQbTo68uIVhSYNL0kz39vEj07Ilj3Ov//Gp
MG3B9+RysZDx32JC/rGraaXM3ShdCqnZesJetGOIsO0DF+YZWzrYXjPnEnRN6RxirjKu+y6hO9Jp
fhIvKEp3WBgYpCPVmgmEGDER/5rQS0LiRsWy1+wzwz5O4YOb/Zhgo2bD4ysWGCHmz//zF+0m0z3L
dNf/2jHuj8vx5Nq3V9RTRRkznez92mFqyEvwbO3wtWz3OVGYSHsluyXO39f03QVhI5nLWIfQoS8B
MmQQdtCa9kuAeBW8t/Ev0i5HkrQF/u/PGHiRkK5W5Rri9Cu4IoR2eYlEwP3NPx5K466vqwGPZr/I
W1CbS28JfjWZibOnzntjIeierBRm3cPMtG956NuRVy0kjB1vOsRAwAeXg6Au6JLJOS0gEoqZeCEe
djCwcoo1FLbDuYcA482VrxrLiwYMCPJs4oR0IaX3PMaOI4cvT9L2hVaNY95AlLz8aBpIbmzJuqwi
BoKto+lMBANFSKJXM0uNjw+6lbhkGoK80qUjpzA1Okx5R4vaIbxYoFuaFhTwuvvNBvBOZDEwTXbi
OV647ZRvjJX+Den0Tf1xT1exxjJbiuIH/2VXpmundVqghl6ZzTVsUHpe0KgoJ0NnOHVivh7GvtiP
2QfK4GjeM3FkIuN1+hCc4pTjrOFx5/EgecQ/QNUXGk8v7cGPAfXAiUSUovpI+BDs/aHiAQzPeAgX
xsYpcpCuYXptUIwvO+QF3lj/vTTtAS58m0Cz2q7/1NkDSOu74MemMVenGcIdGzbamOtbvzC2f5OD
bider07jIigfTiQqO89iZKuPz6e77o5M5TJhnwdaQ3TScZ4E9HmLrB/mVmlLfCYRHi20M6c4pgeP
ZlnRXawbnTrl0dhYd7fNWC92tBp4w1u7tnF54O9wlo4wqHo5AKvHhvpWRKFQsD/LjrYemAcZrOPv
aly5urYY41CVTK+0uvsC0AwlqGADpOKx66GnjIpK0Dgjus5pxDTuXkCd7c/g2lrxEqRqoDn9Jz44
6v1F8N6JzkznNebfjja20mawGSPhiuCm98K8UdTcLeit66nso+b6Q+21ZIq9JsfIWd2Q6s99uhVH
dgkuN8sJW9btkRBi/vmF7Q+lXwA653czz5r2/X5eu+ZtbsP7A0MbsP0XEWVBgZdS2gybAo0P+bu0
wRheOokM3g4ZLBSCNiehSLqmCTip5g+sbV1nWbaO6CssQQsyLF+oRsGZXvUMGVsA14gliVBVwsaf
4sVIM6Cl9NZFGh0LgZIm87NhrGvAofG5+z3iLRcMFrS+95iPxNbG1HVJS3sqaSYUMdbCy1owAdFb
YOYiaj71A5jj5CM0dt45ioo3Bg8m44TGE9sEC5KMGQ/60mvog6rTCxTn/pbwl0L4irY4bMlckkCL
1Vo7rwGyp2VDmP2M95M6JOeml3YRBFLmmjjxTBuL9ZtbJ2i6tLz6y8Zhx1jztrek8Ug5vCthDUL/
Jp8SaXcm73JrkW4rC73Rpjf40FOVCQWs8oj5jV6H4ajVqaR5fvOZj+mrZ8jGo6ap6snC8i3JgaLL
gr1aTMqFwNo5yX0KpBnGF265bN/ODYjroruudHj/LD64ZjAZW++zAAT5zyWADouyG97W6cda0Usx
fBQQl/uHpCQdtTOsvKUeLNmPfaHFjF9QdQbvlYZkhMCMm2zCiW/SNuYJx8Xi8dDZj2HQIj5XFgkn
23XGeyGHd/O3YfNsUWPZlB3Tjw0NYGclv+tGyfW02RETwt+JT5OWtrEbZNxnHOwsruHU42rZhQOD
EZr3/cIdvCQcBmjjoKikd2GzCgwPfPSza5HFngAWfG7PWKkZ2GVPiseZOUwvXoeLx1hNB+BFG3nY
jQKl/zotR0hgNv/b06VLiyW+kNqXXsYzFYlrlpFBJFZD2bGj/fExv5ig3VgbgnyvC1CdNafRuwWs
JGbStVAJMXBpIqL9Muh+aKM0zp/PQ9vM4lbZ/WBkebm/3XHhv35wgkLY3zExlaA826XO0Xhr1xla
9vLd0pB8qksNS4itcceDo4U7IpguSaYl5Bgc2DBEUGxX5QnAgI2E5nJgCELZmXttTfvYSx7y4E1V
JVpkpjF4QA/rDXuQykWZAsM/g4mjaISu844fU/22tlbZXJyD2k0fqyJ55qPKWG3xdJSNMJw1iAbB
hFTtAXs35iFikQaEgW91FENrCqeM/EsIL2bE0/OpUxIhTFuQp37PlIRFia5MnPYR2hp7ZdOPT8q3
8h3RCcp5oaTeVOl0NxqbaOSS/be55D7ZrfOdUWVPw9Nx47KuS7tqsy1p9xkjIdYxQsI+PSz+8mIz
ySPNWsJCFq+Juh/GYjyTOiZyPulEgIqmJjh9cih0abNOchU6EGegDRq87NeZev6qvD+z1EkKTGLM
EfM8dy01GJt8Fu7PFWLdn78vFkhF8x+zVHxJZAcLUZs43S0tZ7CkU/XE33Zq6/qXIu5yiT5c69t9
tH2PDOaq4ZAMrdjjfGSnM62giByZsDa82FhCqyPg4bs5RFAJ+COr41op1gLlRohLG5Q3AthIp6HE
jc+1zaWdf9XuROBOmuuLxfhlHeAeUAqw1rMqbKH5KFxxunHjc2O2NMhvT9m0AHDemBagSJ70cKKW
CFB9yG5jTVOSOkp740j/jtugZZzANebHOa+uomqH7iR11ImJVpB43IIjXjXXLuw6oOKUxr5gtVbj
48CxVqnvctNpwkvkHK3RdqCzMKEpVRY1GyALs45y99fSEhlG7ShldUbNi9uV2YMhclGmxZMv9Ybv
X2QL+fxWosh+3DzNFCVd90cTIdrQd3Xi8aRvaxOcu560o2qD+dgObEsXmYi/H1+dCN3InbyELaUC
TdFkMERvNrxHJoEcqcFbi1dsrrN9HxVNBLjSxyeP9kMZnDGg+6WXJN3b9v8qP0fzwv4jsMfj1lfC
G/PMclGY6ZqH+hLAGa61sjqnFYsqYNzMTT+qDi9PbzLMuVaEm200c/mlwG2nuSdfJoF+vL8PdRPB
rtZLkaDk+YYeqSBlIzppd9ExjQbPM2Rqps7feuyf/OuBRZPn1vcf13TU44tg5CwLN+ul7mcutM+g
T3/rjITu3NU6bG/JjC8OND8FNfG8E7k5TyQMvg70sjrqayUk6jswXnXJqfl0LIZCQlL0x2GCAdzY
i6ApcDzXwqh88nuf8cyewg02YVpIqHnPnMSMgYWctDhQV0lSsAySXSMTF7wl481ycydgmvP8ND5B
oxSPX/1GhsZbstHdf9ccKgxdPqXrFt7xA6MNhJ4b0NhqytZpp9jwAmD2JcrVSTjTSHgAaBBY4Gl6
njL3MlSysAsNGKsTT3Xak1Kjn6eAar09NLWv6M5dyZwXH0X51FbHcooZ9ZV6Hpfx30pFgRv48tJP
eyZegmZlMd9Ru9rQTXSJTZZhHZSlSQ0sclaqX4AkClHn/zWyjh4+YRaDfEjHixzbMH9O16N9heG2
SBjJnL79VDl73uuy+5H6bYYiHmr8YfVJjlBz3m+WM44lP43zgLyjTcIgiUqfjCT3qnWMeKd5pY9j
FuhPfDZaADqjMi3f6tMV2/bFYD0LjUahuGmxAKQNvH+s0wqoUhT4g9VlgR744cTlTmBNUIVIPv8e
SCisgDCCWTv2hMUZoF+IJapqfdhhMJMij/LU8DXiZz/tuUgmeilvYNT0etjIAZY9Siu91YnW7bA0
uoh5f37udtAyzsUoEobecUC6arApplFy1BbL1AhGrcfRO5fS/rsnCF87ZgtS9m/So0XT/J23mhk1
KPBizoKKDzSUTiqRKNX5NNNicnBuk4G73bjCOcnWGFnfz/+brxn2+KYSzLOX8kZLUF4AyWGI6Rcx
SCN0vM6ilkAkAZakTIEDz7OPTLT98/JfQPs4ADZg0ZJPiIwwqme5sY+8Ww9B75oJLRto4dS0JBau
KUw6Y6P9UoTDrhVkn9XKu5kC+issJshLxi1k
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
