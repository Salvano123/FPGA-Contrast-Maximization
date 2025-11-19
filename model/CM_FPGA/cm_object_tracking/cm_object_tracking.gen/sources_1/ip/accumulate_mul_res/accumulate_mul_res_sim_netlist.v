// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Mon Nov 17 13:30:55 2025
// Host        : LAPTOP-7DQTTDDJ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/hp/Documents/inz/model/CM_FPGA/cm_object_tracking/cm_object_tracking.gen/sources_1/ip/accumulate_mul_res/accumulate_mul_res_sim_netlist.v
// Design      : accumulate_mul_res
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "accumulate_mul_res,c_accum_v12_0_14,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_accum_v12_0_14,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module accumulate_mul_res
   (B,
    CLK,
    CE,
    SCLR,
    Q);
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [39:0]B;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF q_intf:sinit_intf:sset_intf:bypass_intf:c_in_intf:add_intf:b_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:clockenable:1.0 ce_intf CE" *) (* x_interface_parameter = "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH" *) input CE;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 sclr_intf RST" *) (* x_interface_parameter = "XIL_INTERFACENAME sclr_intf, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input SCLR;
  (* x_interface_info = "xilinx.com:signal:data:1.0 q_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME q_intf, LAYERED_METADATA undef" *) output [47:0]Q;

  wire [39:0]B;
  wire CE;
  wire CLK;
  wire [47:0]Q;
  wire SCLR;

  (* C_ADD_MODE = "0" *) 
  (* C_AINIT_VAL = "0" *) 
  (* C_BYPASS_LOW = "0" *) 
  (* C_B_TYPE = "0" *) 
  (* C_B_WIDTH = "40" *) 
  (* C_CE_OVERRIDES_SCLR = "0" *) 
  (* C_HAS_BYPASS = "0" *) 
  (* C_HAS_CE = "1" *) 
  (* C_HAS_C_IN = "0" *) 
  (* C_HAS_SCLR = "1" *) 
  (* C_HAS_SINIT = "0" *) 
  (* C_HAS_SSET = "0" *) 
  (* C_IMPLEMENTATION = "1" *) 
  (* C_LATENCY = "2" *) 
  (* C_OUT_WIDTH = "48" *) 
  (* C_SCALE = "0" *) 
  (* C_SCLR_OVERRIDES_SSET = "1" *) 
  (* C_SINIT_VAL = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "zynquplus" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  accumulate_mul_res_c_accum_v12_0_14 U0
       (.ADD(1'b1),
        .B(B),
        .BYPASS(1'b0),
        .CE(CE),
        .CLK(CLK),
        .C_IN(1'b0),
        .Q(Q),
        .SCLR(SCLR),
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
Hmjb8m69Ax8Qs6OUAY4PpxopwYbfwZ0yd1x92r3aYqt7Gy7mTTT7t3ovjcNCQXT3lHLP70OtcvOq
MnfiXcZdbkenteZUm1nvTJSbEO4IGYr4rgZ36Sc5ByQwkRbmPQHLIHNgDh4B3+/wwfQ/SQh/SIXO
6b+KkDi+ulxf+IZFrgY=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
O5aax3XMXMiopJNkPbqoPoieOC/Uslho3SEHxSllkRE4qQFtwws/VoDebH5tOVMM43Yf6nKFiHgu
mx9dtvi79wvJr7peifnz412GhwbUfveru60BZPpWQs43eQZVFreUzxABSUubzcIumcIg8Mx2G2DE
Wyr80roV1Gs0VMQOt563+9XhXiUkaX5KcD2eWRV0/t5Uh7hA1lTapnhMUT7smMyckuwtl0m/t3+r
QeqrVzB+9m9mEhpaT77K6RPTfok2ylTTKC+HgY01x+csbOus2oBkBe9jw/QaZrdZPSJRtQ1GcLAZ
AkJXO/Vxdx1xtpjqBsHapEDQ3dtjq7ELbEATJQ==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
mw5hg+VafDug/V5L3aRX2Xmc+T3czGRvp4zT6Fzs6xuBS7oTnpkNVSNF+DF6XmqV3VXKmHWCyqKr
CGH87/J0/WRAjPrMDaeJV+b23RFX34rPxNMSzQaVwLH2u5QgLQB/be2zAimh5A04sjGnuz7Qc0Cr
zvkt1kkQgZ8SIQ3jFQ4=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
qecUN5avLWwLtKT67tyZ94hrXP9+drbWM7XsmsPBpVJFzUPuOIiEUimjbWRbdt1unoRocLoPm2Er
y3msalvVAx/s9F+/1aMa2WzMPS1Gnxvq0ZIzEvHf/T3cwus7E5mSuwJVd9QaLK5olSggi6KU9mKx
40+RgfoQfsvbvet1kQjCziUdXrkNujwNYF9VhHAqjTVDn6kL6RCO9c8nW2bvf06XoEAP56SP4fTq
Vvw2Vnyk+E5xQKCZ/FZCKQUtcn8GZNejtILI+xi64bjGuLL31AgTQ0dW2HtWORSNvtKkQhL/RDXR
/kzqRO8dmUmJ2K5CI3ZOzHIXnsoYG4Kvd9Aphg==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
x3JgLmvOLKw0NKO6lyIkA0DH/bFzSmi4pTt4JHh2M5lp49QsySelNHlOk01hRqQwgDpPLslYLTlW
vWgz7VSOZcabqvB5zWwgL+qntrwqUfIIIXO7FIPwMX5pIujBa0V5RCP/DF+l0bA24ck1UdPsAN2V
af0C37Az8IWWLc9zGzZz7lZb1rHRcRrzPl9sYa94pzF68FLEVue7ILLBw4jjcWcu6hJAjfO6oCMf
OHOUeiyXKiZ/LQDAlCDyG67r48w8U5VTlxJpask2jYNraeVpn08cVj+J1GeNx6pA2oYTYpKMbff5
mznfzhiGX0F0rqI49nk2AbEzewJGqw6eANjnrg==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
OIssHFepIE7+Wt8YpRUb6lbDDMa/7uzhjzZvONaUB+nNjTTXkHyEebdBXEsqG/0aHNPE3QlWQzqc
w1ivbYFpjtGgUXihMeMkCFZXwEFha3EELWkxR9zY1MQ4Xashbz8+dn/zK4GCpZzA6xvttunR2qqL
gPluZuWh4jX/7uUnm8+o+rNpfjro8t6uJs9EvxwaWG4cvXEuxfCi6+lNkX03CYpGIhUL3WvVS6ic
y9MsQBT6BcVnT75mXYYCf3XrwCFidlKS8oUJa9uhmSnyQAkGfHamxsnAZz0xb1zBvs0TS7jE62o/
dgM9mempnnnGe1FUnaJu47aKAa72rz2NDopqhQ==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Sj9VfX7IAWcOGfP9wNK4CR9MNUz++EyB+ESovz2tVzKULqf/in3bzhUGqLpR88GAjxKUvp6IShy9
nwmM+Zfs+2PrHZOgk26Yx3rwgp56iQFj+xqqzwu2yS3uDGgBJVKqnASdvn77ZupVgdM7cH8EMdkH
xUe+eu2DmkLR89GmBNYL/MMnQZgV4GToD7+ylk7efnmO7oCIquD7tyqEjxaUNe2khHEgxjUWSf0C
DK0y19RQLPM92vg5olz4Am2VNTwE9OOvB0edRbDCj0lpfZbmqowiEjVPI/TbXrMIfaTMgngBmXTP
nH5sIZGrHIwXP0WvCfF5e/imb8KuElaruZZt6w==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
QBcNZzJeeRFI+7ZLaCUcheecOD2TAIOCqCMTwCeXJiXBBZGAyD8je8CTC7YZMVJTw8AglbtPlCqw
MIp0MwhdySlWoVio6g79ZyCYTRsWKxNms6i8cqEkQSfVwZBZMYErCTqNhYecCLWaNnCOD8COJgU7
OLXW0G5t6KowjreVTc4TTII3+p22z6Mq27Cfzqirbym7wHLq/4IduVCXBnIR5yrv5DjIuTL/+Pu2
hWwSCI4Cbudg3k3H05MIkNiKntkKmS5rt6RbsUFJ0JCKHkQEp1KHIpYIod8YlcxLdk3Z3MQQy9TU
a6JooKF+Ph5TEqeiAFAnYqUsBso+zIguX02yqQxqj0ux76SJm+SrjG3iayC3ErrZB5Fi+tudi5jr
l4P/VV5i9WwxaAJCDTCnFYv6FjyHqzQfDWdzNnDoqeYopp+EOR0E2azp48QWYFZxJ+IIDBdv5StD
NySQU1cFRfAOOHqW800PYdZhgmyetY4NedrZ54VDC1Uzlh8YZcym9qbY

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
FeodHoED2QtRqgU94gf5+FxKagLGJC0xpa3onHrGuJuYOB77blIsJKh6peDQ0CSrfgUnkDZOIOjC
ixqTzxrvZ+SwDJ7KkBtcqW0MX3su9MklnLILaGhYAX423e2uMOXcsxAIbmSrEoTUCFQx394tEaYv
1CE8v0HL1iI+mY9HnOGCyH/Q4mu/vKmW/7i3ups9j4wiz3HxXUEY9RDkFqyVK0BDDMIMwhJqs9zD
oQ0XfizvhHADp3LCbpsxkUPPPqaBNJ2VkOlhS/+7kY3mymqYukUOvQPjzZNMZBWjTBp079z6eZvG
Jfc5UiyoSMNdbFxiec2xoU4LORodHc3rcq7wZg==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
I18U51Kbl4YkgeEmaSoQdB0GheLNEUxtKM9OqRh32SxVlenNrDO0pD/Ci2vX4F/V9Hvje7dZn6LQ
hzxFEQQPPMzMkdJtm6wp4mtNjCsleh7ZWS2pOrmHAPBUolbjtU80awlTyaWAZZTT8gv3T3PvCoCb
iX494KSXnnMi1yfBb3YT1veC3sRQRuAGi42NS9HGwLumNp+DRGsi5+tbh3Af5Mz3Fp9y53dSvVdO
M5mFkE+ek1xhMGQ7tCfrcvDY0Hm1HlvYZxEj68ykElF8BKIW98oFTSwgmZKEDjUZWhb90mXxkkpB
hmCaSQFN4vO54Fgd8SSiAtIFQw+HFZiHuwZJqg==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
PSKZgy9bC5dMr1dBM3cUMK4g+VWvoKyIJDOJO0UxzZ5+DystEck1KR7StZKgKwbchjd/TgnrmZAn
XFgGMy8cZkdjTQqG0ORNetgP2zMBPDma5jYMQjhvLTVZMcq0iEcoIleKBDB3AkjKgY8CxyMKx7ws
1wjb5OmZCc+qETlHawIw5W9/XYcdqC8r63h8p+gslyKSIYbyAg8PY1Ag3pZBfb1oQq+3lJo3lJr7
u2Jmd9K26FmSvYhpd+JUP12alZYvJ5/BqPbuoXwyD8DluiyvWmxCIZvfZMXfIEZ9OZgK1+sCN8yM
BJC/ymTOipzE3Yqnl4AoARwV+2shtFlLC4ePDg==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 12864)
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
