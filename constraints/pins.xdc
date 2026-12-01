## KCU105 pins from the Vivado 2025.2 board file kcu105/1.7.
## Clock: 125 MHz differential system clock (SYSCLK_125).
set_property PACKAGE_PIN G10 [get_ports clk_125mhz_p]
set_property PACKAGE_PIN F10 [get_ports clk_125mhz_n]
set_property IOSTANDARD LVDS [get_ports {clk_125mhz_p clk_125mhz_n}]
set_property DIFF_TERM TRUE [get_ports {clk_125mhz_p clk_125mhz_n}]
## CPU_RESET push button (active high) and user LED 0 (GPIO_LED_0).
set_property PACKAGE_PIN AN8 [get_ports cpu_reset]
set_property IOSTANDARD LVCMOS18 [get_ports cpu_reset]
set_property PACKAGE_PIN AP8 [get_ports led0]
set_property IOSTANDARD LVCMOS18 [get_ports led0]
