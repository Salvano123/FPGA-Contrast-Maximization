// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Sun Nov 16 19:15:03 2025
// Host        : LAPTOP-7DQTTDDJ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/hp/Documents/inz/model/CM_FPGA/cm_object_tracking/cm_object_tracking.gen/sources_1/ip/c_accum_signed_45/c_accum_signed_45_sim_netlist.v
// Design      : c_accum_signed_45
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "c_accum_signed_45,c_accum_v12_0_14,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_accum_v12_0_14,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module c_accum_signed_45
   (B,
    CLK,
    CE,
    SCLR,
    Q);
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [32:0]B;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF q_intf:sinit_intf:sset_intf:bypass_intf:c_in_intf:add_intf:b_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:clockenable:1.0 ce_intf CE" *) (* x_interface_parameter = "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH" *) input CE;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 sclr_intf RST" *) (* x_interface_parameter = "XIL_INTERFACENAME sclr_intf, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input SCLR;
  (* x_interface_info = "xilinx.com:signal:data:1.0 q_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME q_intf, LAYERED_METADATA undef" *) output [44:0]Q;

  wire [32:0]B;
  wire CE;
  wire CLK;
  wire [44:0]Q;
  wire SCLR;

  (* C_ADD_MODE = "0" *) 
  (* C_AINIT_VAL = "0" *) 
  (* C_BYPASS_LOW = "0" *) 
  (* C_B_TYPE = "0" *) 
  (* C_B_WIDTH = "33" *) 
  (* C_CE_OVERRIDES_SCLR = "0" *) 
  (* C_HAS_BYPASS = "0" *) 
  (* C_HAS_CE = "1" *) 
  (* C_HAS_C_IN = "0" *) 
  (* C_HAS_SCLR = "1" *) 
  (* C_HAS_SINIT = "0" *) 
  (* C_HAS_SSET = "0" *) 
  (* C_IMPLEMENTATION = "1" *) 
  (* C_LATENCY = "2" *) 
  (* C_OUT_WIDTH = "45" *) 
  (* C_SCALE = "0" *) 
  (* C_SCLR_OVERRIDES_SSET = "1" *) 
  (* C_SINIT_VAL = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "zynquplus" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  c_accum_signed_45_c_accum_v12_0_14 U0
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
dH7mT9GYXosxDHcbb0lAFxHJRQyVAu/P82/3yCaIV55HlM3DuvHiDIt4CBDWE9WbG1LMmGzg0oYV
NX1qvNGooboLMiR0HWxiJCTzCpoC74uVP0TCPjY28namabb3Tijmdabxfyr/W7B95FMQJ8Xm4uLb
R+DWMJxa5nVt13cW7DW0PWPIhYCvCZSlKxs5Y0qyJaBKHGS1ZF3hl7liXocTw+VwqkEfVsaUZnqm
oif7DzXS1SIj8hkhCH49kwrG7vSFndC9FhC4t+vRvPC9agPsq2AXDwdR5PQaeAxkVheOpQzAuQja
FjQC1UenD0gM9s4HJgNXoqEUilXig7q8eBHDHA==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
i2Klo8BBVPOJ/UHkuuoePl61zh2FjMUGpCyJf9GY9vRxwPI9aTOvt2wbLW8HjZ38L4G6n0LxMwOR
cHdxVr0vbODX/YCozZ75CbWpswLVjMCdceOclTirDidAWzema+JoVCywSTLZOzd6BUD3MM6Ylcsd
HVQbQrKd9cGpxQsWuKyDB7f+ypTXR/+etUwWQmKsJLWmVXhyYR/uXDrhGXeIHy5/tlKsUfEBkOx+
/nxUxvzTXRX9TBs1DSl9f+M1/vFr9gat2yxtt6nrVKCuAn22klCZ5igwV1nfpmOTQ/AjThUPo5AX
rn9PxYnpsIiZ2a2eBDed+TZkk5ozkroTyKt6lQ==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 13024)
`pragma protect data_block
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
3WVz33+645UWcl3CQwB5A08k2efxjHRrvnCT9Q==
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
