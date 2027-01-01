# ------------------------------------------------------------------------------
# Kria KV260 Constraints dla projektu Process Events (BRAM Feeder)
# ------------------------------------------------------------------------------

# --- 1. WENTYLATOR (Fan Control) ---
# Pin A12 na Kria KV260 steruje wentylatorem.
# Wymuszamy standard napięciowy 3.3V.
#set_property PACKAGE_PIN A12 [get_ports fan_en]
#set_property IOSTANDARD LVCMOS33 [get_ports fan_en]
#set_property SLEW SLOW [get_ports fan_en]
#set_property DRIVE 4 [get_ports fan_en]

# --- 2. SYGNA�? STATUSU (LED Alive) ---
# Wyprowadzamy sygnał na Pin 1 złącza PMOD (H12),
# ponieważ logika PL nie ma dostępu do wbudowanych diod LED na tej płytce.
#set_property PACKAGE_PIN H12 [get_ports led_alive]
#set_property IOSTANDARD LVCMOS33 [get_ports led_alive]
#set_property SLEW SLOW [get_ports led_alive]
#set_property DRIVE 4 [get_ports led_alive]


#create_debug_core u_ila_0 ila
#set_property ALL_PROBE_SAME_MU true [get_debug_cores u_ila_0]
#set_property ALL_PROBE_SAME_MU_CNT 1 [get_debug_cores u_ila_0]
#set_property C_ADV_TRIGGER false [get_debug_cores u_ila_0]
#set_property C_DATA_DEPTH 4096 [get_debug_cores u_ila_0]
#set_property C_EN_STRG_QUAL false [get_debug_cores u_ila_0]
#set_property C_INPUT_PIPE_STAGES 5 [get_debug_cores u_ila_0]
#set_property C_TRIGIN_EN false [get_debug_cores u_ila_0]
#set_property C_TRIGOUT_EN false [get_debug_cores u_ila_0]
#set_property port_width 1 [get_debug_ports u_ila_0/clk]
#connect_debug_port u_ila_0/clk [get_nets [list design_1_i/zynq_ultra_ps_e_0/inst/pl_clk0]]
#set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe0]
#set_property port_width 40 [get_debug_ports u_ila_0/probe0]
#connect_debug_port u_ila_0/probe0 [get_nets [list {design_1_i/main_module_0/inst/core/vy[0]} {design_1_i/main_module_0/inst/core/vy[1]} {design_1_i/main_module_0/inst/core/vy[2]} {design_1_i/main_module_0/inst/core/vy[3]} {design_1_i/main_module_0/inst/core/vy[4]} {design_1_i/main_module_0/inst/core/vy[5]} {design_1_i/main_module_0/inst/core/vy[6]} {design_1_i/main_module_0/inst/core/vy[7]} {design_1_i/main_module_0/inst/core/vy[8]} {design_1_i/main_module_0/inst/core/vy[9]} {design_1_i/main_module_0/inst/core/vy[10]} {design_1_i/main_module_0/inst/core/vy[11]} {design_1_i/main_module_0/inst/core/vy[12]} {design_1_i/main_module_0/inst/core/vy[13]} {design_1_i/main_module_0/inst/core/vy[14]} {design_1_i/main_module_0/inst/core/vy[15]} {design_1_i/main_module_0/inst/core/vy[16]} {design_1_i/main_module_0/inst/core/vy[17]} {design_1_i/main_module_0/inst/core/vy[18]} {design_1_i/main_module_0/inst/core/vy[19]} {design_1_i/main_module_0/inst/core/vy[20]} {design_1_i/main_module_0/inst/core/vy[21]} {design_1_i/main_module_0/inst/core/vy[22]} {design_1_i/main_module_0/inst/core/vy[23]} {design_1_i/main_module_0/inst/core/vy[24]} {design_1_i/main_module_0/inst/core/vy[25]} {design_1_i/main_module_0/inst/core/vy[26]} {design_1_i/main_module_0/inst/core/vy[27]} {design_1_i/main_module_0/inst/core/vy[28]} {design_1_i/main_module_0/inst/core/vy[29]} {design_1_i/main_module_0/inst/core/vy[30]} {design_1_i/main_module_0/inst/core/vy[31]} {design_1_i/main_module_0/inst/core/vy[32]} {design_1_i/main_module_0/inst/core/vy[33]} {design_1_i/main_module_0/inst/core/vy[34]} {design_1_i/main_module_0/inst/core/vy[35]} {design_1_i/main_module_0/inst/core/vy[36]} {design_1_i/main_module_0/inst/core/vy[37]} {design_1_i/main_module_0/inst/core/vy[38]} {design_1_i/main_module_0/inst/core/vy[39]}]]
#create_debug_port u_ila_0 probe
#set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe1]
#set_property port_width 11 [get_debug_ports u_ila_0/probe1]
#connect_debug_port u_ila_0/probe1 [get_nets [list {design_1_i/main_module_0/inst/core/roi_x[0]} {design_1_i/main_module_0/inst/core/roi_x[1]} {design_1_i/main_module_0/inst/core/roi_x[2]} {design_1_i/main_module_0/inst/core/roi_x[3]} {design_1_i/main_module_0/inst/core/roi_x[4]} {design_1_i/main_module_0/inst/core/roi_x[5]} {design_1_i/main_module_0/inst/core/roi_x[6]} {design_1_i/main_module_0/inst/core/roi_x[7]} {design_1_i/main_module_0/inst/core/roi_x[8]} {design_1_i/main_module_0/inst/core/roi_x[9]} {design_1_i/main_module_0/inst/core/roi_x[10]}]]
#create_debug_port u_ila_0 probe
#set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe2]
#set_property port_width 40 [get_debug_ports u_ila_0/probe2]
#connect_debug_port u_ila_0/probe2 [get_nets [list {design_1_i/main_module_0/inst/core/vx[0]} {design_1_i/main_module_0/inst/core/vx[1]} {design_1_i/main_module_0/inst/core/vx[2]} {design_1_i/main_module_0/inst/core/vx[3]} {design_1_i/main_module_0/inst/core/vx[4]} {design_1_i/main_module_0/inst/core/vx[5]} {design_1_i/main_module_0/inst/core/vx[6]} {design_1_i/main_module_0/inst/core/vx[7]} {design_1_i/main_module_0/inst/core/vx[8]} {design_1_i/main_module_0/inst/core/vx[9]} {design_1_i/main_module_0/inst/core/vx[10]} {design_1_i/main_module_0/inst/core/vx[11]} {design_1_i/main_module_0/inst/core/vx[12]} {design_1_i/main_module_0/inst/core/vx[13]} {design_1_i/main_module_0/inst/core/vx[14]} {design_1_i/main_module_0/inst/core/vx[15]} {design_1_i/main_module_0/inst/core/vx[16]} {design_1_i/main_module_0/inst/core/vx[17]} {design_1_i/main_module_0/inst/core/vx[18]} {design_1_i/main_module_0/inst/core/vx[19]} {design_1_i/main_module_0/inst/core/vx[20]} {design_1_i/main_module_0/inst/core/vx[21]} {design_1_i/main_module_0/inst/core/vx[22]} {design_1_i/main_module_0/inst/core/vx[23]} {design_1_i/main_module_0/inst/core/vx[24]} {design_1_i/main_module_0/inst/core/vx[25]} {design_1_i/main_module_0/inst/core/vx[26]} {design_1_i/main_module_0/inst/core/vx[27]} {design_1_i/main_module_0/inst/core/vx[28]} {design_1_i/main_module_0/inst/core/vx[29]} {design_1_i/main_module_0/inst/core/vx[30]} {design_1_i/main_module_0/inst/core/vx[31]} {design_1_i/main_module_0/inst/core/vx[32]} {design_1_i/main_module_0/inst/core/vx[33]} {design_1_i/main_module_0/inst/core/vx[34]} {design_1_i/main_module_0/inst/core/vx[35]} {design_1_i/main_module_0/inst/core/vx[36]} {design_1_i/main_module_0/inst/core/vx[37]} {design_1_i/main_module_0/inst/core/vx[38]} {design_1_i/main_module_0/inst/core/vx[39]}]]
#create_debug_port u_ila_0 probe
#set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe3]
#set_property port_width 8 [get_debug_ports u_ila_0/probe3]
#connect_debug_port u_ila_0/probe3 [get_nets [list {design_1_i/main_module_0/inst/core/iterations_num[0]} {design_1_i/main_module_0/inst/core/iterations_num[1]} {design_1_i/main_module_0/inst/core/iterations_num[2]} {design_1_i/main_module_0/inst/core/iterations_num[3]} {design_1_i/main_module_0/inst/core/iterations_num[4]} {design_1_i/main_module_0/inst/core/iterations_num[5]} {design_1_i/main_module_0/inst/core/iterations_num[6]} {design_1_i/main_module_0/inst/core/iterations_num[7]}]]
#create_debug_port u_ila_0 probe
#set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe4]
#set_property port_width 10 [get_debug_ports u_ila_0/probe4]
#connect_debug_port u_ila_0/probe4 [get_nets [list {design_1_i/main_module_0/inst/core/roi_y[0]} {design_1_i/main_module_0/inst/core/roi_y[1]} {design_1_i/main_module_0/inst/core/roi_y[2]} {design_1_i/main_module_0/inst/core/roi_y[3]} {design_1_i/main_module_0/inst/core/roi_y[4]} {design_1_i/main_module_0/inst/core/roi_y[5]} {design_1_i/main_module_0/inst/core/roi_y[6]} {design_1_i/main_module_0/inst/core/roi_y[7]} {design_1_i/main_module_0/inst/core/roi_y[8]} {design_1_i/main_module_0/inst/core/roi_y[9]}]]
#create_debug_port u_ila_0 probe
#set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe5]
#set_property port_width 1 [get_debug_ports u_ila_0/probe5]
#connect_debug_port u_ila_0/probe5 [get_nets [list design_1_i/main_module_0/inst/core/flow_valid]]
#set_property C_CLK_INPUT_FREQ_HZ 300000000 [get_debug_cores dbg_hub]
#set_property C_ENABLE_CLK_DIVIDER false [get_debug_cores dbg_hub]
#set_property C_USER_SCAN_CHAIN 1 [get_debug_cores dbg_hub]
#connect_debug_port dbg_hub/clk [get_nets u_ila_0_pl_clk0]

connect_debug_port u_ila_0/probe0 [get_nets [list {design_1_i/main_module_0/inst/core/roi_y[0]} {design_1_i/main_module_0/inst/core/roi_y[1]} {design_1_i/main_module_0/inst/core/roi_y[2]} {design_1_i/main_module_0/inst/core/roi_y[3]} {design_1_i/main_module_0/inst/core/roi_y[4]} {design_1_i/main_module_0/inst/core/roi_y[5]} {design_1_i/main_module_0/inst/core/roi_y[6]} {design_1_i/main_module_0/inst/core/roi_y[7]} {design_1_i/main_module_0/inst/core/roi_y[8]} {design_1_i/main_module_0/inst/core/roi_y[9]}]]
connect_debug_port u_ila_0/probe1 [get_nets [list {design_1_i/main_module_0/inst/core/roi_x[0]} {design_1_i/main_module_0/inst/core/roi_x[1]} {design_1_i/main_module_0/inst/core/roi_x[2]} {design_1_i/main_module_0/inst/core/roi_x[3]} {design_1_i/main_module_0/inst/core/roi_x[4]} {design_1_i/main_module_0/inst/core/roi_x[5]} {design_1_i/main_module_0/inst/core/roi_x[6]} {design_1_i/main_module_0/inst/core/roi_x[7]} {design_1_i/main_module_0/inst/core/roi_x[8]} {design_1_i/main_module_0/inst/core/roi_x[9]} {design_1_i/main_module_0/inst/core/roi_x[10]}]]
connect_debug_port u_ila_0/probe2 [get_nets [list {design_1_i/main_module_0/inst/core/vx[0]} {design_1_i/main_module_0/inst/core/vx[1]} {design_1_i/main_module_0/inst/core/vx[2]} {design_1_i/main_module_0/inst/core/vx[3]} {design_1_i/main_module_0/inst/core/vx[4]} {design_1_i/main_module_0/inst/core/vx[5]} {design_1_i/main_module_0/inst/core/vx[6]} {design_1_i/main_module_0/inst/core/vx[7]} {design_1_i/main_module_0/inst/core/vx[8]} {design_1_i/main_module_0/inst/core/vx[9]} {design_1_i/main_module_0/inst/core/vx[10]} {design_1_i/main_module_0/inst/core/vx[11]} {design_1_i/main_module_0/inst/core/vx[12]} {design_1_i/main_module_0/inst/core/vx[13]} {design_1_i/main_module_0/inst/core/vx[14]} {design_1_i/main_module_0/inst/core/vx[15]} {design_1_i/main_module_0/inst/core/vx[16]} {design_1_i/main_module_0/inst/core/vx[17]} {design_1_i/main_module_0/inst/core/vx[18]} {design_1_i/main_module_0/inst/core/vx[19]} {design_1_i/main_module_0/inst/core/vx[20]} {design_1_i/main_module_0/inst/core/vx[21]} {design_1_i/main_module_0/inst/core/vx[22]} {design_1_i/main_module_0/inst/core/vx[23]} {design_1_i/main_module_0/inst/core/vx[24]} {design_1_i/main_module_0/inst/core/vx[25]} {design_1_i/main_module_0/inst/core/vx[26]} {design_1_i/main_module_0/inst/core/vx[27]} {design_1_i/main_module_0/inst/core/vx[28]} {design_1_i/main_module_0/inst/core/vx[29]} {design_1_i/main_module_0/inst/core/vx[30]} {design_1_i/main_module_0/inst/core/vx[31]} {design_1_i/main_module_0/inst/core/vx[32]} {design_1_i/main_module_0/inst/core/vx[33]} {design_1_i/main_module_0/inst/core/vx[34]} {design_1_i/main_module_0/inst/core/vx[35]} {design_1_i/main_module_0/inst/core/vx[36]} {design_1_i/main_module_0/inst/core/vx[37]} {design_1_i/main_module_0/inst/core/vx[38]} {design_1_i/main_module_0/inst/core/vx[39]}]]
connect_debug_port u_ila_0/probe3 [get_nets [list {design_1_i/main_module_0/inst/core/vy[0]} {design_1_i/main_module_0/inst/core/vy[1]} {design_1_i/main_module_0/inst/core/vy[2]} {design_1_i/main_module_0/inst/core/vy[3]} {design_1_i/main_module_0/inst/core/vy[4]} {design_1_i/main_module_0/inst/core/vy[5]} {design_1_i/main_module_0/inst/core/vy[6]} {design_1_i/main_module_0/inst/core/vy[7]} {design_1_i/main_module_0/inst/core/vy[8]} {design_1_i/main_module_0/inst/core/vy[9]} {design_1_i/main_module_0/inst/core/vy[10]} {design_1_i/main_module_0/inst/core/vy[11]} {design_1_i/main_module_0/inst/core/vy[12]} {design_1_i/main_module_0/inst/core/vy[13]} {design_1_i/main_module_0/inst/core/vy[14]} {design_1_i/main_module_0/inst/core/vy[15]} {design_1_i/main_module_0/inst/core/vy[16]} {design_1_i/main_module_0/inst/core/vy[17]} {design_1_i/main_module_0/inst/core/vy[18]} {design_1_i/main_module_0/inst/core/vy[19]} {design_1_i/main_module_0/inst/core/vy[20]} {design_1_i/main_module_0/inst/core/vy[21]} {design_1_i/main_module_0/inst/core/vy[22]} {design_1_i/main_module_0/inst/core/vy[23]} {design_1_i/main_module_0/inst/core/vy[24]} {design_1_i/main_module_0/inst/core/vy[25]} {design_1_i/main_module_0/inst/core/vy[26]} {design_1_i/main_module_0/inst/core/vy[27]} {design_1_i/main_module_0/inst/core/vy[28]} {design_1_i/main_module_0/inst/core/vy[29]} {design_1_i/main_module_0/inst/core/vy[30]} {design_1_i/main_module_0/inst/core/vy[31]} {design_1_i/main_module_0/inst/core/vy[32]} {design_1_i/main_module_0/inst/core/vy[33]} {design_1_i/main_module_0/inst/core/vy[34]} {design_1_i/main_module_0/inst/core/vy[35]} {design_1_i/main_module_0/inst/core/vy[36]} {design_1_i/main_module_0/inst/core/vy[37]} {design_1_i/main_module_0/inst/core/vy[38]} {design_1_i/main_module_0/inst/core/vy[39]}]]
connect_debug_port u_ila_0/probe4 [get_nets [list {design_1_i/main_module_0/inst/core/iterations_num[0]} {design_1_i/main_module_0/inst/core/iterations_num[1]} {design_1_i/main_module_0/inst/core/iterations_num[2]} {design_1_i/main_module_0/inst/core/iterations_num[3]} {design_1_i/main_module_0/inst/core/iterations_num[4]} {design_1_i/main_module_0/inst/core/iterations_num[5]} {design_1_i/main_module_0/inst/core/iterations_num[6]} {design_1_i/main_module_0/inst/core/iterations_num[7]}]]
connect_debug_port u_ila_0/probe5 [get_nets [list design_1_i/main_module_0/inst/core/flow_valid]]
connect_debug_port dbg_hub/clk [get_nets u_ila_0_pl_clk0]

set_property C_CLK_INPUT_FREQ_HZ 300000000 [get_debug_cores dbg_hub]
set_property C_ENABLE_CLK_DIVIDER false [get_debug_cores dbg_hub]
set_property C_USER_SCAN_CHAIN 1 [get_debug_cores dbg_hub]
connect_debug_port dbg_hub/clk [get_nets clk]
