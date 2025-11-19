// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Sun Nov 16 19:15:17 2025
// Host        : LAPTOP-7DQTTDDJ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/hp/Documents/inz/model/CM_FPGA/cm_object_tracking/cm_object_tracking.gen/sources_1/ip/c_accum_unsigned_45/c_accum_unsigned_45_sim_netlist.v
// Design      : c_accum_unsigned_45
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "c_accum_unsigned_45,c_accum_v12_0_14,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_accum_v12_0_14,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module c_accum_unsigned_45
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
  (* C_B_TYPE = "1" *) 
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
  c_accum_unsigned_45_c_accum_v12_0_14 U0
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
IRVYe94nCp173cfmK2zY6yiMDTcOooLi7ifBMeeqXZnbNp1Wwj01MXekS+4M7DcNvCcxIhGHw7QF
8SueP5gOPtdXe+B97TBRSlYVKHOOKlvOZQ1w4dBA/NSFNBcmBA4lz/PwJqrpqfTgcjVTqHc6j8L4
cH11o7cGp2DKHrq0OJskE9VCZJcf19aAK6ltSJyERjdfvM2j826SNeq2UfT71MSJ5fQ29+XR4zZK
IHkYAY0uo6l1eVj2W6gDC8tfyf0zHz9i8n1jn2CGNx1SBChJGf/etVNIx44H7epsMmwc/lidcXsq
i3JbZik8PprOnMzeDkrP0KxOCO0tnE1omUyWAw==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
iha2EJcwb1iCy598y7wFltHZsEQ1dQ2MxiJ4wL/Q9j4iPnDqscakwz25DCOWYMOQGMhtt01km0nE
HCki6kiJVF4EWqK5BbW4YwDGzNt3AkF1rprAGyzLWvc6c9wV5TKYY3G3Xa5w7N1iwTVYFeRaDnGU
PjymspdrngUWL9WPdsoxS57/A887PSaFsajbTbkY1fSnSyjlPUF/ZpDPuP1ZV3TabUvs3nSXn6yl
pfquEk8zMNwLmB4pq2KzSr+OVpdtEL0Qj9e6UkG4VmKztB8BjhWjfQYc+3jPhQbds91gJ3RKV3YI
wK4SfGyUO3C+uGd/aoBlBzfSiQDJNVwSyUtkgg==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 13024)
`pragma protect data_block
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
bmunlXS2GpX8Q2gu5Oh/Fu9AwpRV7aMywLHtuw==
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
