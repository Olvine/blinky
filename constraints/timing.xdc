## 125 MHz board oscillator.
create_clock -name clk_125mhz -period 8.000 [get_ports clk_125mhz_p]
## The button is asynchronous; the top level synchronizes it.
set_false_path -from [get_ports cpu_reset]
