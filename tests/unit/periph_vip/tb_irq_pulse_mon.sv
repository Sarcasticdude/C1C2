// tb_irq_pulse_mon.sv -- checks irq_pulse_mon before it is trusted (BUG_FIX_PLAN.md D6.1).
// Source 1: 1-clock pulse (flag). Source 2: 2-clock pulse (clean). Source 3: 1-clock pulse during
// reset (ignored). Source 4: long level (clean). Expect short pulses=1, mask 0x2.
module tb_irq_pulse_mon;
    logic clk = 0, rst = 1;
    logic [3:0] src = '0;
    always #5 clk = ~clk;
    irq_pulse_mon #(.N(4)) dut (.clk, .rst, .src);
    task automatic pulse(int k, int n);
        @(negedge clk) src[k] = 1'b1;
        repeat (n) @(negedge clk);
        src[k] = 1'b0;
    endtask
    initial begin
        pulse(2, 1);                 // during reset
        @(negedge clk) rst = 0;
        repeat (3) @(negedge clk);
        pulse(0, 1);
        repeat (3) @(negedge clk);
        pulse(1, 2);
        repeat (3) @(negedge clk);
        pulse(3, 50);
        repeat (5) @(negedge clk);
        $display("IRQMON_UNIT: %s", (dut.n_short == 1 && dut.mask == 4'b0001) ? "PASS" : "FAIL");
        $finish;
    end
endmodule
