
# ==================================================
# TEAM A3 - TINY TRANSFORMER
# Nexys A7-100T
# Maximum calculation: 127 + 127 = 254
# ==================================================

# 100 MHz System Clock

set_property -dict {PACKAGE_PIN E3 IOSTANDARD LVCMOS33} [get_ports {clk_100MHz}]

# Enable only if the clock is not already defined
# by another active XDC constraint.
# create_clock -name sys_clk_pin -period 10.000 -waveform {0 5} [get_ports {clk_100MHz}]


# ==================================================
# CPU Reset - Active Low
# ==================================================

set_property -dict {PACKAGE_PIN C12 IOSTANDARD LVCMOS33} [get_ports {CPU_RESETN[0]}]


# ==================================================
# Debug LEDs
# ==================================================

# LD0 - Clock Wizard Locked
set_property -dict {PACKAGE_PIN H17 IOSTANDARD LVCMOS33} [get_ports {clk_locked_led}]

# LD1 - MicroBlaze Reset
set_property -dict {PACKAGE_PIN K15 IOSTANDARD LVCMOS33} [get_ports {mb_reset_led}]


# ==================================================
# USB UART - 115200 baud
# ==================================================

set_property -dict {PACKAGE_PIN C4 IOSTANDARD LVCMOS33} [get_ports {uart_rx}]
set_property -dict {PACKAGE_PIN D4 IOSTANDARD LVCMOS33} [get_ports {uart_tx}]


# ==================================================
# Input B - SW0 to SW6
# Unsigned 7-bit: 0 to 127
# ==================================================

set_property -dict {PACKAGE_PIN J15 IOSTANDARD LVCMOS33} [get_ports {sw[0]}]
set_property -dict {PACKAGE_PIN L16 IOSTANDARD LVCMOS33} [get_ports {sw[1]}]
set_property -dict {PACKAGE_PIN M13 IOSTANDARD LVCMOS33} [get_ports {sw[2]}]
set_property -dict {PACKAGE_PIN R15 IOSTANDARD LVCMOS33} [get_ports {sw[3]}]
set_property -dict {PACKAGE_PIN R17 IOSTANDARD LVCMOS33} [get_ports {sw[4]}]
set_property -dict {PACKAGE_PIN T18 IOSTANDARD LVCMOS33} [get_ports {sw[5]}]
set_property -dict {PACKAGE_PIN U18 IOSTANDARD LVCMOS33} [get_ports {sw[6]}]


# ==================================================
# Input A - SW7 to SW13
# Unsigned 7-bit: 0 to 127
# ==================================================

set_property -dict {PACKAGE_PIN R13 IOSTANDARD LVCMOS33} [get_ports {sw[7]}]
set_property -dict {PACKAGE_PIN T8 IOSTANDARD LVCMOS18} [get_ports {sw[8]}]
set_property -dict {PACKAGE_PIN U8 IOSTANDARD LVCMOS18} [get_ports {sw[9]}]
set_property -dict {PACKAGE_PIN R16 IOSTANDARD LVCMOS33} [get_ports {sw[10]}]
set_property -dict {PACKAGE_PIN T13 IOSTANDARD LVCMOS33} [get_ports {sw[11]}]
set_property -dict {PACKAGE_PIN H6 IOSTANDARD LVCMOS33} [get_ports {sw[12]}]
set_property -dict {PACKAGE_PIN U12 IOSTANDARD LVCMOS33} [get_ports {sw[13]}]


# ==================================================
# Mode Selection and Reserved Switch
# ==================================================

# SW14: 0 = CPU, 1 = FPGA
set_property -dict {PACKAGE_PIN U11 IOSTANDARD LVCMOS33} [get_ports {sw[14]}]

# SW15: Reserved
set_property -dict {PACKAGE_PIN V10 IOSTANDARD LVCMOS33} [get_ports {sw[15]}]


# ==================================================
# Center Push Button - Start Calculation
# ==================================================

set_property -dict {PACKAGE_PIN N17 IOSTANDARD LVCMOS33} [get_ports {btnc[0]}]


# ==================================================
# Seven-Segment Display - Active Low
# seg[0] = a, seg[6] = g
# ==================================================

set_property -dict {PACKAGE_PIN T10 IOSTANDARD LVCMOS33} [get_ports {seg[0]}]
set_property -dict {PACKAGE_PIN R10 IOSTANDARD LVCMOS33} [get_ports {seg[1]}]
set_property -dict {PACKAGE_PIN K16 IOSTANDARD LVCMOS33} [get_ports {seg[2]}]
set_property -dict {PACKAGE_PIN K13 IOSTANDARD LVCMOS33} [get_ports {seg[3]}]
set_property -dict {PACKAGE_PIN P15 IOSTANDARD LVCMOS33} [get_ports {seg[4]}]
set_property -dict {PACKAGE_PIN T11 IOSTANDARD LVCMOS33} [get_ports {seg[5]}]
set_property -dict {PACKAGE_PIN L18 IOSTANDARD LVCMOS33} [get_ports {seg[6]}]

# Decimal Point
set_property -dict {PACKAGE_PIN H15 IOSTANDARD LVCMOS33} [get_ports {dp}]


# ==================================================
# Seven-Segment Anodes - Active Low
# AN0 = Ones
# AN1 = Tens
# AN2 = Hundreds
# AN3 to AN7 = Disabled by VHDL
# ==================================================

set_property -dict {PACKAGE_PIN J17 IOSTANDARD LVCMOS33} [get_ports {an[0]}]
set_property -dict {PACKAGE_PIN J18 IOSTANDARD LVCMOS33} [get_ports {an[1]}]
set_property -dict {PACKAGE_PIN T9 IOSTANDARD LVCMOS33} [get_ports {an[2]}]
set_property -dict {PACKAGE_PIN J14 IOSTANDARD LVCMOS33} [get_ports {an[3]}]
set_property -dict {PACKAGE_PIN P14 IOSTANDARD LVCMOS33} [get_ports {an[4]}]
set_property -dict {PACKAGE_PIN T14 IOSTANDARD LVCMOS33} [get_ports {an[5]}]
set_property -dict {PACKAGE_PIN K2 IOSTANDARD LVCMOS33} [get_ports {an[6]}]
set_property -dict {PACKAGE_PIN U13 IOSTANDARD LVCMOS33} [get_ports {an[7]}]

# ================= END OF XDC =====================
