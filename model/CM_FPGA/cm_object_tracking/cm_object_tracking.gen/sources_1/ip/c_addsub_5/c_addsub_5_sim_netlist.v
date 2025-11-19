// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Tue Nov 11 21:21:56 2025
// Host        : LAPTOP-7DQTTDDJ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top c_addsub_5 -prefix
//               c_addsub_5_ c_addsub_5_sim_netlist.v
// Design      : c_addsub_5
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "c_addsub_5,c_addsub_v12_0_14,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_addsub_v12_0_14,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module c_addsub_5
   (A,
    B,
    CLK,
    CE,
    S);
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [32:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [31:0]B;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF s_intf:c_out_intf:sinit_intf:sset_intf:bypass_intf:c_in_intf:add_intf:b_intf:a_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:clockenable:1.0 ce_intf CE" *) (* x_interface_parameter = "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH" *) input CE;
  (* x_interface_info = "xilinx.com:signal:data:1.0 s_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME s_intf, LAYERED_METADATA undef" *) output [32:0]S;

  wire [32:0]A;
  wire [31:0]B;
  wire CE;
  wire CLK;
  wire [32:0]S;
  wire NLW_U0_C_OUT_UNCONNECTED;

  (* C_ADD_MODE = "1" *) 
  (* C_AINIT_VAL = "0" *) 
  (* C_A_TYPE = "1" *) 
  (* C_A_WIDTH = "33" *) 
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
  (* C_OUT_WIDTH = "33" *) 
  (* C_SCLR_OVERRIDES_SSET = "1" *) 
  (* C_SINIT_VAL = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "zynquplus" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  c_addsub_5_c_addsub_v12_0_14 U0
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
d56b0vfOjJcI4Z1lYxn985PmgWZD2I5YEJjUAOIIW4LU0/z3ly/XHD+YCUoA+9ahkn8JTuQ2/wQ+
vge0pYN5FGHArPmSX3r1eQ3aAhhZ/xGZjgBed/Q66JVzfTdgw2H6hvsBpXXLDVXG+Bvih9TXC40G
Qb2tpJlXpmt6a/hglCUNUoik6/z1QX8B+aAH3VfM7rmVyFZut1aTEL1xF5Tzixj4SDAg94enoYdl
u3jPSZus+kCVaLmo3GAhZP5xPhRmIs3UFrUtpcWFBQ8nGsz5Esg2Sc6yLc2djcQZwDoHk0xg00jC
zq62Iq1HzTIiuuAwlBbVy5TZX7yEG16rQxO2zA==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
6t3NMG1zT0JZJ+zLS5Y8j+LgPG8JJuLyrxF37MkYtB/rLVANwmqX4jn/bEF9wyop0wQhpv2WloZx
2R1T7Fc2puJvyICArbKipe4ahoLYVFL08q+B08yof/VPahoXB2RFk/7tI9GICBkPPR5Ol9ObiLwY
vSplM4Jn22KMBHg9dCYkdUmKJPG3MQe4lWC8kziiIBEhP8jqlYRZRKajY64AgBpgQZjX77aRUQP1
naEiWyCWwjkl8NrhVo+QdGipmjX/tY8vRgduDbjxoQicZUnqqsPrvYvLHuIvAd/6Zm/QERkjcc4n
NexWghNfdT2csrrBC6qfOlObN2+xE9CAO7+Pog==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 14752)
`pragma protect data_block
wmnuSjueRacTgyesdLnvc5Li8d/9amUiNEh/RtKgowOQeuToQqNc938vo6TwL+YEuLN4/fKBww07
66c5U7Kx9QvYchRbj494MH3jNMnPTGg/fSFtRE9A4anTCKArfm/4FpyS1GYn+IG0lhS4VY39LseE
H+r/YAWLtFm1uQipQEDeCBWRIhUg9OuGrZgpHCUltkvZoaFi7mqPUTl5kyATvwNa3detX47X+THr
V2QmqT1KO5zTQ7yi0DT3PBpgHeJMcz5aXMhHntX781Is8TodxB7zA4DNOpejaOOYTx8UfMyWlPS8
jKkmFf0SeWMhwcw8UtWFb25UBGF0mZEBIponoWU/V2eZnm/MpLliO+D09vD048KldZUwa0QLKhgY
mmK0mrusOkkQHSCnLvWFioLRZk7Ds90zN08RUsg08OnwVgeg/7CFCWMF8oA131WBFAyUbvB0GXup
HHfoitdz/flLE3R0l6Mbn/HejwNZVEDNPQU/MP8H0LBvHPA/r/QrUXoapO6jCLrTYn7qNFyRzjQg
qVhfkkFzF9zRtsUZ0KW/peHeDp9DjDG2Ok5CX6/QMOH5+fBTa5EohcXMzH/Csa1hBnDFe62qTSBa
0OJeRaEl2UVQGhUiLUQOZSnPLx9MU/rsrgI0iwYwewovDDRFGAuLgJoUBbMGFJGbvxAucpsIHjFe
hQ/TLXXrZd6+rJu8yQTJ8uXCwQJ/E8aPDsq7W3NV9gXHPUMuOby8r0al5P0vIib6VouiyTzKHd2V
bVSMtIFWjh4kfCQ9SacHl4kRhFpXMCouryHKAau1TS6TOz/QO3KNr1AOoER+TqpHzm6OW9SbkP/9
RdUz1vD6/4Vh8QiH7iC2bkGGUu8JnLEqEM9g0bH8bdix1e5pdW6B23f1W0N+scnpJFgsRe/9lQ0m
y4JJ8srwcRDTraB7pooRuHRjXex7/UUhCECsbh8jOPyA6pvqL5plR1FPnViKhQDLwGlyByf2oXdd
PSsK2fr2NrsjD9/c7CMjNQxMZcAHo5zVw4IH4jT6JrGWsWl5hJSWIWWy4U8hXGqmLxj/Ki98i6no
9tvXzmNk2ZnqfnFSJEURYZ/iv51KfcHOBC63EY664RW1MmD2qGLDrDyBMCNncOBjgWDcaphOW8fz
quB/XpB3pVHVlPhq5dJ8OHb4y+7Fcc07CG+8Ur4nqP2WptSFcP19FJZqUwsM8h0Z4+ITAQnOoE+p
EvAMb7pOShejr3pZrp1VJMq3mGcC5upgiZ4KRlm3YNzDLs5cG1EERDMsF0+b5nFALDiWS0jIkPQL
F3vVAdpKKLP0m7E9ebxgPB7a2c/Dz8qIyKQRiMjhxsMQITjtqnzkuS0tWcDhh0I+8BRV67NrbfY3
pii5v345OGt7jkxsKCaNH7OyhWjE1JY94pYb4O5bX4ar6qkpGUBrB40sTW3sHsiOkTralOBlPwQm
d6S4JiWHf7UF926tBGnCc5hZ5b1l1byb9y/yxt6jhkM+JsOn/J5+BWLxPXD1By98RKPDwO6oMeR1
9gwRs6iBrSk33728TdSmQejnxwfr2AKIbeTEieyhTYfok5KjvvygdD4y7yoU6//9dAB4ejRmR7iJ
NIkVp10Kvs1NfsR2pHZxWlX9eolZ0JyErZnFk/Hh+4JM2YYk9Fdtf5f19Sq68DS1LbuXC2l5s1QK
NfNXmqYEz3ZUSAPJ9bztQ8jzD6ALWJRQe79i7AqsHnUG2ct0Vy+rO2OPT1cReGw5LrUbPR3x9YHP
GWczc6MtK5J1qZyFHBzNbKaJoWCMAe9bjbF81sE6JrWraO9QGUE9LeTRZv/iT6tKKYOULWMz9fC9
txjPJpk7yyZDUiLupOJ0454CNErhKJ4t1CVQ8YFqje33JKo0J88/szkzSXa8Z2UzXc1qLdbZadcp
VAUVLVe2A0WBeZVvZ8ORgT9eOYEiTywjcUv2HXsFz/+r+MF20+nh6QHpgdMvxhGEEz6Cw/2VskEK
UNnoz3aOpiM5Fq8p5iF27G300mqNE2/d4B0XGtmG4Qc5RtPuyIdxHbPmPoVPJutlcmat5mF29taB
LHRgqzb6Sjfj/Olb5OfndwjF6ilBOqRmEMGRVOaynUySr9/+QqgtrSsdrxiS2XMKM9Doj9gkaKnk
4Fv0q8TQzitgWUKMbgho7JSha4Z76bpc61AhoEwpEPMjKEoMb2dbHOGrZqZgYbtNIYfx3Prc9/2z
EgMzHZcuKXm7oxJ2NZ1o0wUXx0o35QQlybMLVbkHAH8dTpBD1p5LLhrT/ISjVAdX5wmTeg3+5y7O
VmyDDz8Rbv6R/esP2YvcsRYwM/xx4k0j4BESZNF1oo20ojZ3l65grgNk8CUVh1ppb6tj9BdP3KUn
Buf/YVuqOlDDPp3aYW+C5jXZ1QMrwyRE+KAJiITTB54KmNOoLwkTRXNbYcaC1gef4f99p3GUqSbQ
QsiWn+DwgTsbUCu0+cBfJbxuQoF7U6g6TjOtrH7bJe1+HwWqaEHZdGYNYtAJW5YhMjX8MBypWNQl
usWwmmrX5fUna3c6N6fyDVCR7yjqOdPyBnkLWfnFnV+0u3FECbC4N97Q/Ny18HX02R1biFDiF3aZ
C9wE2c3eNyJr9WOvql4b9i01l2s0AAgoXDHa2839GuZQnEILovMgmLvzQq92za/L/bPYPZst0xTF
wxbmOjZYwDSqkNhaZCCPw4KKsnAlWd4HTXDFpz3RQu4Ld+5VEg88ry86Y3Dmk5kBkD80jqOEndmZ
OLQJFk3LjRwaZ9Zhf8BVWxynIKHHbHTEZNvQF2U4wpEVX44SDBL3vWszHByBR4lgKPWr2d8gey52
Ey9PWnHDREW8D24TudpZBvQFHmtKMV5H4JCsUV6qdZ8zaoge3CLLLCDAAOQtru8ovSqo7ld934Ye
8HGXXSBBvbd+7c9NWgNH9Ya321r9eGdWsGcM2EXOjbqPpPv4wfix8EgeXR/U3XskHTeO1qcxJLAw
4h5HdDkTSuJ/pGS9jUyoEj5XBfbU06uDaXh00k/0agYM5Z7WspEUPVGK+Db9o/i2moPX+TnDZZTT
+GFpMq7EkUd4Cgt6ooKQzs9njytQtdxTg8uNL7mpNfYikCNpE2vKBoUWVk1q8XEIRfxsiHVH7soC
XCaSao/mw9a1uzXgSG0oLUyUiZEuyMLbg4fqA44BA3nW3IzhzsM65pHAdtpqsXiLg15JNLQUUpaC
Pd16Bh77VBhkf55YkNf0bw4glOPoRW46FPQnkgnD4BsF4dQisimRaJPc7HEZr1fbUH4JENuxQdR0
sPK9avgRNzYqtiTegZHY+s4AVD/M3x2gULArUznWkFmb05mfOEkt1ODusCxcgttStxhxpc+ZC0g1
t62WqXaP+bkAQpiu0CiudHNlGblaPlbeyq6tKRdsjCymcXEOPMtth1a/pppqMbsfCH5IHKegiGA7
xMt5WifdzKF+1Zv89YaRMTETCSMcX0HDJArkjmPxBUu1fR7hysJk7JbK4K6qoS0SthWmdc6r1z1e
7n+aH/XKhpHCbeaYldPjRnJd1VmLkc9SKACsSDAP1nor4If72SJWOxJDk1DdTh8u5z/wpHZBcYkv
hV4qjjgClYdvul0f6TBXrSl0CJW18d+CYpUTmD74GvJ4PJsxqU6mTv1xswCBjAIE1WPPZf+ZbKSd
Pi8DIv3+YLKixzbzHVHJ+N8NYOH7QE/mEC391UNGJDHDNeg/OMLYAXaMh4UuYCHodsfAmCutphkZ
RngTiiyHY6+vXntqQO+RRlEzl/wodmqG1Zj/Izqf8myBwuV1/XRagKFpgDWaV1g09X2ufFl3Mja0
ITmv+/ya+5Zo8ygqgaKr7VAP29QH2KksulqcJe+tZwYWArF8xZWkkecDW4DElSfPXt9b3r8sR77f
sDMp4H5G21DQBlSGPWbFKKeezpKoY/7/JoQQVN4uy5fnrwEMbuy44LyFOqukeYg+K7nv6cCQ3/JI
I8RcvMmw0WOgcZKlawNPiNtKGoOaxRsvnlX79dMii72fsvupNjCEHD0PSHrCpMP6F7WmSI1mGcF6
ImlfRhIiEbaEceMud1I/oMOq+i8c+vwDIZEJPEVGllG7Q3r/pTscpggbehB4RaI7Y29zWELMKpys
mDCQ8MVM2MiHcWvDLAXUncaBfOLrBcYX19st6Ts921sUHcgbw9TBHWLAYtwQYB+3GwOkfuryyoxf
30lXe2zbyPWSEhW5dJAotZNOwEuTAfec7PzUdOo0IpWsPYG8zXycwyN2ziaOaY/ClEBKkT/RaXdj
xG/47+5NNATo+I6uvIkCn1AM4Hys+KXqGZi15kzhWMjXTRDi/6Th1ldJYCjY+7wqUtbPtgYCE83T
6e1o/yJEC2+wZgEzrgNyIfm1F0/c5YIK3OTPTQvMByCf6ZcGBGuR4B9XnpM0BJnz9Ps6RAlTOlZ/
g5ZFLXbxkkNYVNZbVwgyPGfhkYnrZnUdIoDaUbwpBA8AbQ/grWVMiUt3f3bq/YmKQQZwVWBoqfDF
tnOVojWgPe0O1N8iKrw+Bh0teODko6cBKA4AokAj67E8Zb6lgSkklK6WualCaTThjB0JZA/v0odA
9IewIvAfIlbcI+Pn02S8xQT65iO+cM3NhAlDPip9msi1bhEp6Z8qee4Ge1GXJVWOsjbWXZgPwHYj
f7dd6brY7N0sL6KUlQgtM9Us9XDI/7yU9U5ele+1kuCX+WOyieLQUFja1Pf6WDAH2QmIe6E+jdd4
sEUvGf2JegloDHQ5ennlOq0Iv6xPJOFU+X1h6FRe4JCRNpD0ru/e7CipRw8wKOQ8YCiB5sheUJMG
HC1PF03JtZ1MZG0vPbv+n4UX4f99bePW23p0r0va/RNMXgFFQ1HFaHT6mfoY8MN39z5GGG8CXugI
ftQ7HbJ2/Qs70lQHnObKMtob+LqjoI9c6RSzU07HZRhwnNd1XRnf3HFUJxxkVDfJ+virvvbcfG2Q
39EPvOvY0fejTPoJ5BNnBHTIRrKiVnvjg8D7k00Mssr+UM6iZcckfZ1Swmtiic/NCYABFcVnzhpC
FWL3t3MnOicBzEnL4abXmBqUcJUTARHmAhKvhuKSbqyhJ8GQqpLp01FLyELiREBYixpAeDSlW8Ux
MKTQ9K8GqB2WzgB1SHj9Ewfw6z3yxpDqaQxSTCK0X+dVyGUinn42vQ2/qpaTNfuRtsO1jT+V5YTH
Epsnx8RWd5ud1ewKJ7B5mxrq2Did0/SB3JjIusZLXBlLx98idIMw1m4YyNHkPdmnGGyXuQn4zBuB
WIq65KIvn1Q+lylHh6ALMmxz50C4+ZkTWIeq0yvP/SvfwObWqha2cyvRxPFIeOfhDhqSP2psZbaE
Ozan9t7yw/YDeK1qH/329Y0cJ+hXaA0cT8MudJG0haA11blm4EoG3oll+MqPZmM7vXa9elwsNLnu
yvJKWWncgWd1mPbQoE4R5kq6wIrNXjrpF9xvflfrwLYR1TPX4ePQh7CJFR07VReADDVMbyRgU2gP
M9iCtiBphdIusto57LdheffXZTWG++Ij0cU4ZX3llRjLuQLOSMuij6S7AnXblso3GlYSWsMAwSUq
I5KOW2gGQWdt4luWq9gNIST0qax22TcGBntvdngwcsoMqVEOhZ0lG7TD/qVkaZ8tPnjKBZygccxW
WMsTyqmvAHu0RXl8yw6Nv33gdu4AUBNrbOn53m6uv2Jnu4QtFjpVLIoKBpAOXKKGXGl0JkZkrPKc
xPOh7STKYY0JN6hcxPzVB3nOChb+uIo8PtsnTItUL8x9n5ozgJwFXSW+jq686tgJuruz5zhBMsTd
eUJDgkFCZXugqGsBCDKqcwJ4aUW+updfO8g+V51hqAmI3jNFUbbMJABnTwjtA3CvtAY6V2E5OsTt
WCCENkNaz9Zw60K3EY18188qCv8IjLhgzIXuHHKRybO0uYiQJdXfeRJmFVP7wrk4pni9Og4aYhJ4
N6d6Ph6u8rJ4A/ldxYpmvPsdqPFKS7WLTNGd+al+47etM1JJMu7PJl3hXjMicO7NuCITtXiHL2cT
3SKKR/HTgtbZ8AYYclRNqpUnw9ehWv1bh/w+aFjHbxAQn7LNBWqVoCsJwQ71Dow3d1jIK0rJ8NpF
ZDlzYsGmqVD5WBnw07zMMbrpgXTmLd5zYD/f1f21ZWpNy6YM2DNfU9ml9ibP23LTvzqh3490GN0O
d2FoNjB6B0607nhl0bVbcTBefNj4/WVvp8irtAxcmr6OagUb1uhCRM2fKZTMJ4VPTAxAivKc+qgJ
L2yxC1v+rP6N0plivvFowmDMcBLaSPZVpaILU/jqI2+E9gBJ08GNp/l149vTIrZLrcQ/LTfDRF0E
4u48ebxnzXFVqX9GpXXWeZcY9uLA4z9riwaltb5yyOAms70m+GpMvqSqZG9KzSoljATfcztTPZ2g
Oj/Hh3h83cTJrMoENB19Hw8+mymcli6oebqVeVGyWbt8k01URBrhTmKR5UJYkyQLJAN4lwaIRqFb
VXYqHkccsyHZjVi8x4UUgONTe0eR3fH2zhq09bfMQ4vWY2PjVvp7IEMFBOBn8VxKmawJT3cgyaTP
ZI7yv/F+SbhPO0OaEYk31aTWwepSs58wOLzD5eSxr3/fJeN0bx4Zy0mYNjTJ32Q8DZBCVHwnGLcR
DtXLUw0x2MqZSQwavG/mpcj2TCU/CUYVVnQGjlAAxHQLgZeeGY5k+Cho6aqxJfygGcfnBvRbkXUE
EkwdaxUaEnxBm9Ce3dbPU+UzRhBIJK6S+cL0nGDGJiyQ65cpDEsNGlJS6I7BHeGWcMAesnhBKgyl
Q8oxMzlPXvs6HMTlCToYzSVWwwcY0J3wDik3aUdXzRqr5zhpotTQmQ/MdCfEP4Qpcr1gsPlNRkOc
YDmTVx3x8lUSm+VswTILsGE2Wxy+0QtRTquLnzBvQtqba68Gvjm0WupNPAAOnKT1EyPOfwYGU0hg
TnfHjtZPLh/I/XjeLbjeq5lD2xrosw/mFkF6dtXVp83Gw7k4Q8ZNUXCFaVNywi6CEeyN8MrpAXyd
pUGkIwy/QxN8T390+iL1Co4BzsjBGVnc14dbtXGjVo0+D0WZw1xuRnjcwgPcyddnm8RI3emp1pP2
JXUjb41itPh0blk488FLD1vUxjrx20BQt/0GizBYs3GcgJXjWQErHRbj/N+U5hZiiQphWAK4fUIq
UiR5AVXmEeJeL4JliAOVk3uy+iMLCyow+1huX/bTqnOZ/F/n7e2DwRXxWR46gZIz9MzHXVbvHXug
Ht3oXDzcDq2XbrhTeBHil4EgkR8RnMonxhYOEd8V7rWdEml+ub95/Dv22jJUaRFTCGb+6xeDK9oD
q4K4eGvuVCedQTbOsVPLdSGu4yCrrrnI7w/D71We4I+cn4ENkrOIOK/31cZoAGMVmtqjHqSKc8lE
XQHIcQk3rCWf8UOz3EhNcSOQU+6+7bo/8rZMl8/TnX+PPztFecf/eRj2EDDGTP2FAhjJGtXp2EmK
LuFG+xqZWydVC8zja7kNVyiQLmrlIHa9CakKsa4oVksrcDVpofUAdnsPCpij0dTyKFy+KvES+7Pz
oGwERnjgdhPlDaVmdQjWCpaGwWIXmnMX7Jj8CrOhmVJOSGeoEFhMqLUJRTN3kvaG2SiTqvNYHhl6
j2ax5apB2r6FWWqvad0h8PZacaSbCTjQZphY/0i0LqpAwjwhjxOtT+mSa1bSHa616OiN3bstJbfc
+4olR1+XHIImiwqjxMFE1KfL3yWGFK/qKe1wt+gWihKGDLHG7q5ko3L+K6jvyKTlKiG2pQhPysxD
UxXs5y8sAepizJeXDSugPXAL/Q34FKnC2cB6c4w97U/8CKI2It92oFuE/TCXSn+hjWK0HA1RHoPZ
w/uua3T2lbaComsWkkDATxCgLBv4mKcsRWNT6kd+HFi5vh1zbf6ff3x0RVK+y1lxAIY41tY2HkNs
QnWPkJCEpvVnO9WCWzBc7XguneqFIQbY+WgDwaZLt2INuBUf+Ce5Y2aaDSaan3k/hBTY8mHtB8LR
h4lm2a8nvkJpVyi2LKvY2j6rHmXzPnk7zc1T+gUyPcScLROhiHtV88er6DOoC2Ppf5WWFWUWve+o
TbxXqp8hTMbiZT/OmSiMniPXJ+ZYvubGQkGc80590KhMczkRCrN6rORa36DO0/weOciCjdLClssB
rsgpMMjMXKUWOsSLDeB5q6nnBfuvfb6fwF2loeUapLsmKogaU+spLGR5r4p4uRVJ8KzGH1ZhBfzk
78uFgua4X5a9oIjZ7CtEHdlmv4iHBxR/lEmTtLwt+nZwrb0gVmCS0d/71C3yB96s6BrnFmVlPzDj
VjG53jeqtcsTEDOVFIBQKaUQ2TjmEJpd6rTgC0s3Zb8QBnephs+4ugK86XnKB8tI6IxavT3/ylKZ
DkMplF/v7yRh5EoaT2pfYgcUs/zR7Iqaq8IE9OAXF/bZzMjj/16RSPyeJVzbDAgRKhDgoJ5i0hNC
J2XjW/XdeZRhcU1G0iucuKgDF6RVin2bMxCNSRIug95f1h8iX8Fop2dIemnE6b9Pf5GwidRaO4PJ
7wkkB3rbmgjmALSLc2Tn7KzMCV3PE6zUUVgTlZEtq6+U5cJlcC7ccXnQTTxFkMxuZGsxhhTw01Bw
8anv96hJ+wEr8uway8vWTnbRimHhAfqEPC5edep+PpuvwwUC/B7QE1FjN86VSQKges56cmbKfGa6
Leqb5zNPOw4VksLFMre9Yqv604yEEqLHYhR8wjJ6eGJBQBdWCxKHFECRuWIrNrcKA4Y345r9O7S1
uYK84d3+2JP83slvZKsO3FRbZrQFeLxDHIa3Ymt8b2Ux0ONOJwVXVJnNiKazyindnIYikiU3/f3l
hBTMZBFtgdtWdLs3znlf14OkqLrfB8fCYgJrEuZbbfdGoAe/0/cB11u45cNxlOUCCQbTtURGW056
y+Wg39uJJ5j29m2kL/MWqUJLDKGYlDZC1K5GI6S3nJOK6pLPLSVpZKNXBkXwefqhn00vtRMSJVAv
Jl0aoi0N9ZtQ4C//Y9HSfn9w1ORwtYb/TkgTNgiZxyzHp44mdQ6VojD3BW9lXSPsomg7nTM+eZaH
Oy47CABUnaPIdGWmHU2XqrDYLiUxZKk2UvQdv3mV+HA8mT6rBCOIdftgyvoqS5oQgsM99UYy1nHp
BJwaUSyhjV3oeAfTe6e6YP60KPNCZm+GL79PQ0G/WzgILPC9AG00mWx4tf9RiO7LBiGFkW2WlCtU
83Pe9ksax7GI4s1rYm9EENn7ukab/asD7Cwc268gmyDhN3M3yrdp1jlgjCMHo5NRGvffx0VC5Cdl
2mCfn62oFbef0e/I7K6Go0G5kDnXxZrTWgfVv7W7p5lgUWsAyznfGfWwQ6jhxdixRPoe4VijN2jQ
81nVNi6CxHW/C6C0ee0Qik91nGHV9k+58f77OJiQFYphkDnMXZPFiG3T/8YtsFlGWdTgKPrnbD/e
sgxZ38Ay5BwPBEMqEV903GyXhOMW+NQsGyBfQpyW+mBPpBtWhvqCE10ewQmDm7NdaXqKmORgiK0+
KQWsCWqbMooeIMrcKjbpRidW8AgQg0Q/nnns/T+ZGm4/nGPtkbJoXQoNbDi9QP/8sUG370iQOCQX
Gfg60Si4EPdF1YsC5vcsPMmn9/RQTFdHN3iX3VeMfhOBMGSwWv5BjfqvyBZUCD0nahKJBb4CNaak
D/mFfyYzdiyWJethp2nAIxl2t9M9dG3GqwRH2GR6MlJ/DuVxDpf3UCsn+/XyTEEZ80+MEz2bncgA
AArGZVetwQdN6uFz9sMo/6NV7N7dI2sT9H8idoBIWXjQ9sLUfbepOw5lF/EryQPVEpBXLss3QOyB
ERp8xxgyOF952iDRKKm6ixWWM+LPj1DNwC/IJ6NDbgrvoH57p+JZVIHQjjF1tCdb68wNMxzTevMb
qwhAbbSFSyvxuh+sizk26R3H+WGnc3NvNT+XQlyig3RRttkEfAH4F+QwPbI5TA4Eo1qG/NypQgHJ
BjEvHjeOUH49xDj0e3yi4zgj07TnqFX4hDCpdq4UyE5v62M8d1bwVgrGcVINdWDglspNH8raqE2g
OKrc8hcMAm2cnRg7/9LCmcAuM5TOOriZfUVLi4v8pfDJeMgOoNbqjt20Ucla6tVg+xvmkOCAZXHm
ALrQm9O16ygrm0sUTDJV1F75WAEoRn7jFzAbdAYGdsTGFlfI8bM2BI7Hyi+YFyfjlktXTMdmyJmV
sQwdZBJMcoEYVwsTJv0VXgOGROaUj22CPSmP311rJJowMdLbs/zm00uY3shHRBak2U63B6KTsqS8
eN+T+7KQtQAFMhdltEz+75aL9Bn7BQiWnEpMa7Ra/msuWJvF663VipeYAlkd9brkaxKu3ZytOZxc
Df5iBzD4ZOlkW3Eyo+Z53ssMtdG1uKRu3g0iZU4LemdL4xpJi5unE4MPyA5TnsMe5kKIV1TgBw+q
z1LW6D0OaA3lru191L92sVmKo4y2rD5rwh54+vj0zu36utPi9nRaV3XsaMJcBXqolOUO1QJt2xX9
YDF9eskPzTm6bfjQq5aLk3Wbei9di1n0Xm1WlfyvMTihL4jxcL0dIWLqLQhdL8JGe8MDyfDh8lqj
ilwvSb0/8co5l4NYgv1QTVFCONcFRK2w26AUcEGKOSm7plXvaDyOlLGQjbJ4Rfo1Bk7KYNp/nJRm
ZVFSlfDx2WO3m+m59NwmDzhSEY4aw27vPcj7I+1YJWNz46f6HsBov+wnK/h/dSuSp/A8i/eLdqhG
+vkCbz8fWkiaD/wrdwxzIUB+EBw+Z2ygXHYy7FZ9VY7vYyUTfSpLWPdRjHRbstHwFAJcWmCvX2Oy
v1/wLmalqxnVo5IwoJ03iC7xAu0NKp84XcKHCB8km3HINWRe8GpzECed8/s8w7j7OrCcmP1NRzU1
tWRTNPyxRyIoh/j10JUiR5ddZqRN+AllW1Rm3RO2AyrV4dbklUGpFY0bIY0nl2Llvl7ZyFd66JNl
nDUUDTZI72dpOJKPVHMz58dug1FDPfrpVFPLsvyImts6mAFNACAQ+/zuEtTufFJIWlRVt33i4mS+
PVV/2f8aDEioP04xMRMgekuHkG/H2sieDvctdoeNqbd3zIUQbzbTXj8Xopxf2UVTkTt0jVn6GD08
AppEz20bVPAMvkW151iMWXUlM4gSvtBrMxacSiSALy93uxKMFC/wIgHI66IZNDCUtM38Fqa1ZfOB
UyfYab6ktgQu+xPBBpP7O7SN3HhG8c3X52n2Nh+Rwao6L+7AOxUbwb2zR4orNnOQr3FEFF36tgpG
x+372yi/M8gPGWAHWdwcSihaj5BcS1UzVZUyBoCIrh48ff7RoPGITeWkWKsc/6vfYsshy2CPSYgV
Z3AxKzzUdpWmCLeYKCjfyJ8Hsi56k+ze/FPiHsYGxPTOYXYfmvtfggeXaXoldet3Ppk4gExCZvii
qrxGGq9jgtOMGK5azSd92wS0V1gBxL53k3oAmVelOT1/DjFYVniHWDw87z3CeH4i0sPQ4EQIMeDY
ZlSUzdzLD/HH2155D5hL6932lqFhagKegnNAeMuehQKHcL40r9+0lRfGk1l2h12hdvbkjo9Mygcp
9hg8utUd2ASWrC6lNPK5Iipbz7QiQPF909+Cwkd/1jEni4z2eSTNhVKeLcWczQsDtcwyj9aH35Pc
ERyiy2tmXd/tpaejr50DQ0rbYXa00pg81D/u3QJfDwaK+fHtTODlmnD3PHiyZenc2pNszXyLWO4g
HIfVt84gonOCSjVPiS5NhXSckez8zSei9IJN7PZNCUXapOsmwynJTXbqXFfJiiI4MRC7bC7vSzaV
Jk6aRIzDY+PfF4XqAclZ8sPxKtg40ia+xC89SzwHUCs/L/9dvcAPJy61llA3PAwyFqicJBdk1dRg
Ey5AhWMoTOzkA3mqyATMtIxSEqF1Zrljfmf3leq4PHmfjM30huGKfAq7xI15/9yGY4ZsypPxZDuH
40aEueKR6JWz2op8iyOU956xoSVghlVQOqS1bLWLyQ1g7Vr0lFgn/4DTZcumKmJj6X/8LCLmZmyQ
RNdwuerCMd6uCYt8sb4GIecGcL/+l62dWALx2myPg/kln0/8OfyIPMUElZCLrQWuHcbwH721uCmm
3ecVSXaFAJ8wfT12cktCkUrPF/LcdEECuWZHs+GqFZSq1wK0kpM92sErE6+CYQVKIPTKOdiy17Q5
qmINLiMGHUdcYQVql/kG7n/u3sGwx4kljROxMKyt+peX/3XnKteZQWIUZ0FqNpE47iKxH60tRKUS
Og9PMWz3nL9nm4wYkPujAa9j5ZXX8d9oa+RFCNR6b18UEo1NS13MxgnMm2XsU6FfnIHggzeBciU2
xth0YGpPW2Mp/wNOlWoPaZcNz6f4MMobCXuhxftO+otpZpOSXTFUMUE1QsS2QDkoNbCUevirYm4I
sljOic+2BboGo1xxu4HEUXIiGM6Ef1j4JuepcuzcVwr3H1jN2LUvzb2mDyvwgX4khBAx2iA0b/Jy
Wm6O5wofu7z/Gz3h44pEl5wgKs7OLEucpiIizP9USRy1XqyPO9GUdQASrCaNBmeap+qAPHhynukg
dRFqmTSxip6NB5bIYVtF1eknhV+bQJ4AdPtf75P8YSrFaBEATGCxAjfFLl1/aGu+u3gzb+xzALLk
5tti3wdQJPi+BQD2dnvBedkEIy2TU38KolpqxcAuktd2B5OQe/awNfx7z2MNV0m0PKv4jBJZE3tj
h46cDlmkHocBn3RL3aixSsL34s81lfuHb8Adt+uIVzG/zkMQZ/ffnWbiIQY195QBTm4GAKx40M46
sFlTI6vNRLni+GcR5SUAsVTvWsIAE+lg23/k4lrHDJZWAiqsVjwiSsjytEq1z/CpxTS3NZJyQCN6
ytIz0veod5VH77n4jLFuajlr+odlCHlwIw0EovUAnh3RcgDY0CQAAY0qEU9/tb4nryTLOIdNMbXg
4PNxjDVxnpW1NwS5OxaogRpA5MMGt608oRApZMuPRxVXkaxTdNXQ0DYXSoGKKlvAY0GABwZXP8kG
I0SmBUTB2jP6aN/wl9tdlO3Rc2bSbH6Qa9H06BpK8piMPXQxhb9692Ve9DnbQgxrh9+n8VCKXbDv
UuU2AaWqLo3gPYeR8kQ/nKKx6v49L6PMxW/PETn0tGsKvrnVUjIjOOmqBWVhgs/9Fr2oUz164l6s
jMQ4kZc95yt1sA1oLtU1sCW131Y7f+vdYvjEEy96pdlvhnPjQNOrsJ72hoiIskgutjg0m+A8Oz3z
gt8FkVs4gRhhQ5XtgT3Of0E7kMmbgTr1L1s7KuNbJE1UObuYaydYkPUIsdgx9q3DbzG86m7/+5Bq
GLW3GaHIZ+OOTZhzzSIITalwcr8QCFek3ayZF78Ogpf9CVlvgspDRMBuQbBvrJ1/MrL9a2oHbkGQ
YULHaV2kGUue1/4ErgPCDFTo/sMQCXzY+mjy4j7zpV0t5sp6vP/YCovKwgkjgl9ViR703l32hPE5
ZcpMC3omEAsCmJj41HnxH2hNZRdkAymvTxPLOWBDeIhjjrBxGkHpP3frTRmdH390XMSzTV4Dbjvi
y+Wr7rVOTL6+ezbrLqUcTgLAlx+szwkHbJo775DA44Ye+EIBGaU7uSepTBHt6TLbye7LBVqeT/Bf
IaFgUKNp/Mz3FC1qw8Zb8SoPPp0K/oPsNRSje92NNwam0yxGE70iWhyQDxl5xag+DrSFh0aaBKsZ
FhbCCu3KbZwiRr+Vup67UwkO6CfpsXhD7nUofsJXOK94dm3L25TLBjzTQT3+ir3Wrt9twKuBjQUE
PoIyUuTBNPnYKVjkVqgfgW3mS1hYO+bWUv/7UlGousZRcQU2+ej+CQnIPc9BTbIsi/lPs9Lo3jAL
nfxSlHN9+aHpl4PQYdqESYd2mqr+dgfBp8WQuSH5OQbqmVnnwT0x+zDWYNrFCTaQ3WtdRnS/i7DI
+A2grArMOexSrFuH6BU2iN4uSo56D7Ahu1kvsJlE3qp+69dDXSg1v0LY/JgG3t6Bv/PbmhAMaqbz
AowfZSaCb8xF2V02XH3Ho37WhIF6kBlDO/3OGv6rvy9uzDMz2j0pdiFpdi1tSBqqF1iBHHpQBfAy
AGqd3AK9DVG7XV8lJYmvwEXxMhRSjxoEJBW97wo4l6XfvYyLESCdOw/Vw9YQSYLfv1JaWeHl93ha
76OCuK+OHEYlRde2wKB/diRuK6ninEgs7Zr6gK5JlD3vVMTP1CW8CQZKzj343P+Z3H4xB+c61pyo
TW2QMkWC5Aq/0i58fCu+AGuSGaZGnql1yzOh5fjNLbbtKlb+q48KiPdRknf6Z6lEC4BlwzjnjNGp
e7NdoIXiT2oUobXF/AdO3oy2Jh+2pn6f2vD/okroOXqVDFcicB6tC5c6nK0eFru455oeUMH0dhG5
1HZMwVL7OL+WPgwpyn4btEc21xsCZETrXlC+rPl65HnC1NwuP73T/CCoSozE/pJclQkM3fjehpv2
sc7cWJNbMA5d206uWrFJLcD8/1H9d9dgUUBMf6ZPGTaqmSUc+1ZSPHSKwONF+TUE1YdbETOZ2MQj
lvm71B/+0SPUvarSoQ7DZI/+DWfpgNP595xbB25/qnki42gsnqJtdzslcIdIfIgh0LQJWoXSAPBN
SHOQy9UfzcynIUmG0wBk2wqhWge3bWkhP/I+k84AI6/34lby0PyiqUVXx5dunqj8i0GwGhkP8S3w
Bff/t+YBZv3iSegMzROwBai9PoES8YoAitzBMaaAfuL33EQIysvLV6UevuxbSmB/DGOpxSjOLoKn
kqbGzb9wzX/iQ3qTxqPyCZ99Hhlmt3VWjAaAGOqMOM3v+pP/X73V76HCVmVJ2h5FoV9vGCSZCbod
2aMNJXg4nrxZSm25Dj8/O7t03w7UILPfBMI83fniNvc+SrChAD5WRlAop5SvKXiJ9XcCtdHs2mcm
S4mVYJ+v154rdyofo+J2qkamimicDmswCeGP3WSucX0kwk3o/ozDwarvvisOHVHhiJF86vbkbUDC
Uz8sO+x2/mNRL8vWNxn8ryRUN29EPwEbscTf5m479JqgU36u3Z2wNFBu0/4aaifGi5dhQwrhFCTm
Q6fBAaODWYlgr4hzCt1swgmtZCioc1hgziq0azbrj5lR9B1MFoT4IoHkQoGZYr5xHGxQlSWBmV6G
gS8j/j4oTEpqppVL3hRZ4oI4LYuo9kZNeQW/SbPxohZI12UdQ/pHXMkXoAUUB07ViKMBousS0v06
WUp65pg7RWAaGkLE5bBg93IX0O3rFkuw6LtzFj/JL9Y6fdpSC25WNuc5BFaXL5FYqB5X4KD1+zsR
FT92EZQe0bpHLdy2rIEFXjFPkzQLAbzDcp5K3NWDJggjQgnja2wXzk+TeaJ76Or9LDBAeBgWBtCv
cmdDeFTIIO5IxnRuV5zE4baLovHOpO96KHrkk1tk7pxNEZBZ/fAqksrsMNdh2JH7jwdvI4yZUOBX
EwS5ovDyFhmlAOobj0/gA6pdVKY/yNefAvppSJWydcdlU4gC848gVF1o76moYDcHBsVXGHw7TLZA
+tmp4rHRowHiCuzNj4ef1R504afH3ZtwUcYwPTH5n8b+BA0E1fxhe7kD9jsjjfYBkRTuNd2BDI5j
hZXaAyuCmTLqnWwq3588QFRxBOVv7VGux0dryVtUmCpUwAVhrI4HiWlzZMCZL69miR6N54mCZQZZ
s8MFfsD2IPh7iLq4No77MypwwiHfJ0oI51a1pufap5OI9FxUG0Kpy6eH96+KXko0iPX4WheA1LUt
7zEaAGHBhm4CMnkXRgfCaN9roTKJD56ArztGmW1YIanYXJOwL5ZIHhGxq3zn+C4j782s9Tk2Ftqh
PS4xyvtLwmF5pxUR6VXi55A1MEYgJ1UyFiuiNFmoUP+f1q4oZylEOHv+XJnBvd/SpwaGslLpMJod
pl+MR9GDpMNFr8koX552wnqUNYjqq1Nd1hglg93koI0X4CSaY0QNaq8PzYtADPpUU5qqZOiX1qFY
OcaZ1hG14bC3XwjqYYCtqucjcvv5HNGY6DWcdgolRrw8gxlOz8Bcli4fRwGx6K97DM5R5AxZIuQT
vHoEAJw3WNTXKzRY63Qwl1JNiVtoo85/08OuCdoufOFFnCapHzNdJ08bl6xekfHHgs8vLRI5pRNl
eNhoTtDYABKSaoh8C2lDwqVHuU1TyqLO1NcnLLmDFN5D7bx6p7A0n4chng5xN9OV+nw84QWrYuY8
EgMoJsr5p5yejT3v+t5l2+py6vlm/yJWPrHwpFGUiC46DHIiFq1K5bvWWwk6mHWcxzvIvKePXmhz
XlfRGQ+4UwmV/OOF0nvUJkvkYD/rdT7qcq+tHeKeme3Qm41zQMlMmeA33k6HvGh9gFHjX/titPLj
W5dYsaxWbWAgvhKhHxvEMlhBWMKURiNrQgV64uOu+mogDX9bFCz98mEPwC8cErjR8U/8Wm5zmJPu
Ci3sV5VDPabOStytG+0FKyBaSzzaTwLkH5nfEDh1hFO2bRA01yxtvjjkET53hOHeKzaUdB76vwTl
ogEa9C1zxxL2MyF/SAol2sfSpi4rao7dVijxC8spoGuZbz+xK5N5A7JzSsO6y62zqYnVFD7jF9tZ
Z3zFTcpBOXg8riYUYGz4iBab6dkssOfuungz5WAAbP9ohaCClJrPGCTsJHor8tnJK1MRBr08dQu0
w8HPJbAmLb41XNp4fE5kJbUKy994ac3HBDobpmXO38QalVQyZer3Mb0hInSQrEB288h+NdTqMknZ
m16wDlu2p99zGmJ51z6jMERQkkZxy0OkaSiUM07MVZpq7Y+fAhtfbaonTBTj7vu34DTc1XpbVb4p
Gz+6i+S/ZoGGUxqt/n7pBf5TPQ6KI8mN3HxVRrbCMDtMgs6FPWuGpD2wnkS8bCDGpDb2AYZe9eQ/
0urFpC82TVZt4N/QwoEha1qpPFPPwnaBW4isuziomhz749lNZU7B0GcduzkgVYVx+pO7i1car5ZN
46rtrVobdmo3ivodf9lQTadoRHTK1YuU2TEYylKiH5dv+XwNjkB3lPwt1YbHAFGTSVDObcnOLuf2
XG7lY35ei3sccoloa836/3XgzQZIK37/Wm1a7PLtsrmzVUFSA6AHoBOLNE5pruUDSgZlEJxN3HIu
FqzCH+18/qYFWXY0T7lkvPtq8vhGmYg7Q6YyePOZq/hcK83C3UW0l2xM2OF36iPplOKvA8JVpvh8
XToZtBro25/gmZZ5z6Wp+r4bbXdM7a+eiJAQo0zrnoN07NOGFG0ZrCEj+0rHaME7pz3YBDJ17eyr
Fn6FuJK//F5sIqEajOq0UjKgYajzRS2vrjTYGemYg2TjGRheGZdH/eX8cfKakHAk8DIuOA5RvLs/
buZiiFYL+0B0Qe4AYXILXyUlMldET3lLb9YQh5Gw0v26ZmgC6ytsb11Mooogm7gdUijNgMi0CzX9
g4EhOBZIonUSrKz9hsmJppbdH5dNaybJMU++89NHbgw2Cgi+8vz2fWj3eZbgYmJiUPjPEajvhW/S
dPIXso/it4Qu8m31yy8/GvnROlh2wVnVBHMVqL6d8qvQ3rExoQ4aqItTX8go5m4lZRM4KUOpsG+T
xGC//8Op3zkPtMu2Y+kx21HUZ6nPSoRspoOwl/7OYsIeSBaU3vEwUVYINBjP9OA76Zq9r4ThvZJz
clRxCiUJVg7dFlfjlX2dsiJg+XVMZbB8U0kz4w9Hf3i65ygHDVXAHlmvpRHOJV1CwDyj2uUo/Yfe
VOxAs2lKjiNr/+H/YLa8UIbvw9Abt90fpyTCPAV9h5443PLMUSgjCpO2VA5p+mtkAQh1v3GThGPX
899u6+S+XcNh71skNLZEiknYR7UaDbfSsTQ4F8PbS+rBZId/hnhcFihEd+EK16Ld3Blw9AlhkZjQ
jlJX1sDb5YBnb3KRHXhY0LUjPs6cJjKCXRQ4u8Zveu9VM7dw9TlhhRphRmhtMvEJ4JXRCFp6fmzA
7SiUiL2hLwDKJ2ugLJIKfeLuhtpgx27u3IL/qXfufRCdTgMx0xG3cwEqu20UjZwxBsPaC8ms/tPB
i2GBMs/JF13Rv2NAMrajJhO/vYBdBqo9U6z/SXJqyBmz2fc89Q+ilo8UuQw8FPLOIFajD/0nJ94L
D+5ujWgF9eduxO0Y/4nkBH7+J+59yntOSAyia0HXqooo5BM+FG+SkMcJF0a9prSAlKoqNxHQ/fWy
x1X3EhXoxmuRd8CQlp4hEPVJ9BPph3RwkD2JgQVFzan+W7ADJUny95AH6PkVfbfJzhMXY94USONK
neaDHkTJmXBKKESv1CVk2iKMeZZi3cJZqKLl9AkoVLh5iJ/aiRAV3lF4ADruX5jpE71G8c0m/C/l
PI66yWfuI6HlyFevxFQtNIn5b98FChlBvGOzq+vdTPNvnUfFCSzfZ+CVdY//KLuFbbN9r8Qvy6s8
HKMQhhZM3ezQg0ZXCp6X/5tgwmXTJmKNxezlk93PF3UZ07Uss3EFVrWKuL7Ba1eamr7hZQbaatLQ
iBgIWHlkQYOpQ4ipLTHi8NWiRogQY9afqnz6ya4ezt950ujoM0jPAWKA4p1LblQ42+r/mtfoUuyE
u3DQUbAnVM94ExNErG/MZUiPlwXidvaPpT57AR2xIvbmnyog4owQkogUu7WlrUPdKwJjiqEKvV1c
V57x+B79POa+EAqtpvp+PpknoY9F7vHSAJhDjRVVNFRjgtW/oZGTSlQMHeADyhDMcTG553Li1iyg
UcnjSoi7UsHm/hhpvGaYIdbXBFWcdWrJcS2ueVYyjHgOcVA9wZYEvBIqLsKUUY0sMfIEdufWnLd0
M5LziFef73kytv6c48AF1jcCiiTHavseqG9WDTSQ7z63oMUVFU4HDhAjkQDWB/CIMFE7hDM1PCX0
Oym07KHsPdw4+A5QUD/tY4axt43LOrV9NEXcQnwz1ZLG4TlEYr4j0S4Kmhu0zAcmsY4ofS+u/FJC
b4/p8AeEnvRHDIJc81u5YH+tZTsby+in2I0irFvu588pRodlswwOxRcXZbq/PfFLhlkVWiSsD278
Zg61sWzQv4CJqrRkT5+HZITPwUfWPZp3bfv9jZMc+XoU55GqYacDlZobmY5R9qwK5D4RUbjOHRDi
dWaN5FjNHUYazjBW8eYyRnJCHHY3/awTLUO0ckaz79GXSxnK1dH6UgX9RAPsydD/Zr1Nhrc3l4ON
FOeLMZ8M4/L4qZe/MAqjwLFRDZRVXtQDvvga8ildv1Zb0Z8agFz8fLqLWocRWjqvQrygRsQ5aJAD
oEEM1fiGvPB3gZKQocytLubA8N+6hvQiZeiVm5EdDfZhKjXjozML441Txqyp0D4amgvGRXjgcFlF
B0iQhFf2Coke2VW/GnDIM25R+36VZHt01dma5h9DA8idc+mcFqscaM0g6ONKap2GImP2WBzosy2V
L6CG/QvnkAQPg0Ehe7MtI8hd+fmdJzjoaQFQpOG2McLcRAMRah3ouLqd8fxieuFdru7kLbJDVCNO
DcsSKS227bIhNdsGtY63iuiplkNGOh4S4uOStgLj3t3ZLPtmNgcHbwq1wM5IhnfFxHCNoVwKvnjH
PfFthCikbX9qgtmnHSbpmecdFlUxLP4WuctpV3BGty7DcGGaT9ZimofKdok/LNuudpiqvveEaWxI
gSWYzpgkGxxrYnQYl3tILYQgu3MHj3Rc525FOVpS12XVdRR4ONfcYFBEfvr6Fg==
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
