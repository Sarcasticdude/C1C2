// =============================================================================
// pwm_mon.sv -- measures a PWM pin (docs/PERIPHERAL_VERIFICATION.md §7, P1).
// Counts, on `clk`, the length of every complete high phase and every complete period
// (rising edge to rising edge); reports the first/last values and min/max of each. The
// expected values come from the test (PTC spec rev 0.2 "PWM Mode": the output goes high HRC
// clocks after the counter reset and low LRC clocks after it, i.e. high for LRC - HRC; the
// counter resets on reaching LRC -- the spec does not say whether that reset cycle counts, so
// the period is LRC or LRC + 1, see the test).
// =============================================================================
module pwm_mon (
    input  logic        clk,
    input  logic        en,
    input  logic        pin,
    output int unsigned n_per,
    output int unsigned hi_min, hi_max, per_min, per_max
);
    logic p_q = 1'b0;
    int unsigned cyc = 0, t_rise = 0, t_rise_prev = 0;
    bit seen_rise = 0, seen_two = 0;
    initial begin n_per = 0; hi_min = '1; hi_max = 0; per_min = '1; per_max = 0; end
    always @(posedge clk) begin
        cyc <= cyc + 1;
        p_q <= pin;
        if (en) begin
            if (pin && !p_q) begin                              // rising
                if (seen_rise) begin
                    automatic int unsigned per = cyc - t_rise;
                    if (per < per_min) per_min <= per;
                    if (per > per_max) per_max <= per;
                    n_per <= n_per + 1;
                end
                seen_rise <= 1; t_rise <= cyc;
            end
            if (!pin && p_q && seen_rise) begin                 // falling after a rising
                automatic int unsigned hi = cyc - t_rise;
                if (hi < hi_min) hi_min <= hi;
                if (hi > hi_max) hi_max <= hi;
            end
        end else begin
            seen_rise <= 0;
        end
    end
endmodule
