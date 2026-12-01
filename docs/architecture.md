# Architecture: Blink on the KCU105

## Ports and clocking

- `clk_125mhz_p/n`: 125 MHz differential system clock, buffered by an IBUFDS.
- `cpu_reset`: CPU_RESET button, active high and asynchronous; synchronized by two `ASYNC_REG` flops.
- `led0`: GPIO_LED_0, toggles every 0.5 s.

One clock domain (125 MHz). The reset button input is a false path.
