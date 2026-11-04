// nv_smoke_top.v — Nexys Video board smoke test (Step 1 of the C2 port).
// No CPU, no DDR. Proves: R4 clock, LED/SW IO standards, reset button, UART pins.
//
//   LED[0]   blinks ~1.5 Hz        -> 100 MHz clock on R4 is alive
//   LED[6:1] = SW[6:1]             -> switches (LVCMOS12) and LEDs (LVCMOS25)
//   LED[7]   = SW[7], OFF while CPU_RESET is pressed -> reset pin G4 (LVCMOS15)
//   UART     loopback (RX wired to TX) -> typed characters echo back; any baud
`timescale 1ns/1ps
module nv_smoke_top (
    input  wire       sys_clk_i,
    input  wire       CPU_RESETN,
    input  wire [7:0] SW,
    output wire [7:0] LED,
    input  wire       i_uart_rx,
    output wire       o_uart_tx
);
    reg [25:0] cnt = 26'd0;
    always @(posedge sys_clk_i) cnt <= cnt + 26'd1;

    assign LED[0]   = cnt[25];
    assign LED[6:1] = SW[6:1];
    assign LED[7]   = SW[7] & CPU_RESETN;
    assign o_uart_tx = i_uart_rx;
endmodule
