# ------------------------------------------------------------------------------
# Kria KV260 Constraints dla projektu Process Events (BRAM Feeder)
# ------------------------------------------------------------------------------

# --- 1. WENTYLATOR (Fan Control) ---
# Pin A12 na Kria KV260 steruje wentylatorem.
# Wymuszamy standard napięciowy 3.3V.
set_property PACKAGE_PIN A12 [get_ports {fan_en}]
set_property IOSTANDARD LVCMOS33 [get_ports {fan_en}]
set_property SLEW SLOW [get_ports {fan_en}]
set_property DRIVE 4 [get_ports {fan_en}]

# --- 2. SYGNAŁ STATUSU (LED Alive) ---
# Wyprowadzamy sygnał na Pin 1 złącza PMOD (H12),
# ponieważ logika PL nie ma dostępu do wbudowanych diod LED na tej płytce.
set_property PACKAGE_PIN H12 [get_ports {led_alive}]
set_property IOSTANDARD LVCMOS33 [get_ports {led_alive}]
set_property SLEW SLOW [get_ports {led_alive}]
set_property DRIVE 4 [get_ports {led_alive}]