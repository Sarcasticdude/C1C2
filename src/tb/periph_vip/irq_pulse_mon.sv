// =============================================================================
// irq_pulse_mon.sv -- flags interrupt inputs that are high for fewer than MIN_CLK clocks
// (docs/apb4_native/BUG_FIX_PLAN.md §4, decision D6.1). ChipXPRT in-house, TB only.
//
// The PLIC gateway synchronises each source and latches any pulse as a request, so a source
// that glitches high for one clock leaves an interrupt pending with no cause in the device
// (BL-06 was such a glitch on the SPI). Peripheral interrupt outputs are level signals that
// stay high until software clears the cause, which takes at least one bus access (2 PCLK).
// A shorter high run is therefore a glitch, not an interrupt.
//
//  * one report line per short pulse: "IRQMON: source <k> high for <n> clock(s) at <t>";
//  * final line: "[IRQMON] short pulses=<n> (sources mask 0x..) rises=<r>", n = 0 is clean;
//    r counts all rising edges, so r > 0 proves the probe sees real interrupts;
//  * +irq_pulse_fatal turns each report into $error (non-zero exit under --assert);
//  * nothing is counted while rst is high.
// =============================================================================
module irq_pulse_mon #(
    parameter int N       = 7,
    parameter int MIN_CLK = 2
)(
    input logic         clk,
    input logic         rst,
    input logic [N-1:0] src            // bit k = PLIC source k+1
);
    int unsigned run [N];
    int unsigned n_short = 0, n_rise = 0;
    logic [N-1:0] mask = '0;
    bit fatal;
    initial fatal = $test$plusargs("irq_pulse_fatal");

    always @(posedge clk) begin
        for (int k = 0; k < N; k++) begin
            if (rst) begin
                run[k] <= 0;
            end else if (src[k]) begin
                if (run[k] == 0) n_rise++;
                run[k] <= run[k] + 1;
            end else begin
                if (run[k] != 0 && run[k] < MIN_CLK) begin
                    n_short++;
                    mask[k] = 1'b1;
                    if (fatal) $error("IRQMON: source %0d high for %0d clock(s) at %0t", k + 1, run[k], $time);
                    else       $display("IRQMON: source %0d high for %0d clock(s) at %0t", k + 1, run[k], $time);
                end
                run[k] <= 0;
            end
        end
    end

    final $display("[IRQMON] short pulses=%0d (sources mask 0x%0h) rises=%0d", n_short, {mask, 1'b0}, n_rise);
endmodule
