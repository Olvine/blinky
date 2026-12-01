// DEP: KCU105 board wrapper for Vivado. IBUFDS is an AMD UltraScale primitive and the
// register initial values rely on FPGA configuration; neither is portable SYN code.
`default_nettype none
module blink_kcu105 (
    input  wire clk_125mhz_p, clk_125mhz_n,
    input  wire cpu_reset,  // Button: active high, asynchronous.
    output wire led0
);
    wire clk;
    IBUFDS clk_ibuf (
        .I(clk_125mhz_p), .IB(clk_125mhz_n), .O(clk));
    // Two-flop synchronizer: the core sees a clk-synchronous reset.
    (* ASYNC_REG = "TRUE" *)
    logic [1:0] rst_sync = 2'b11;
    always_ff @(posedge clk) rst_sync <= {rst_sync[0], cpu_reset};
    // 62,500,000 cycles at 125 MHz is 0.5 s: one blink per second.
    blink #(.HALF_PERIOD(62_500_000)) core (
        .clk(clk), .rst(rst_sync[1]), .led(led0));
endmodule
`default_nettype wire
