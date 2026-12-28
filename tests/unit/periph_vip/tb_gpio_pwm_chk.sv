// =============================================================================
// tb_gpio_pwm_chk.sv -- verifies gpio_pin_chk and pwm_mon before they are trusted.
//  +scenario=1 clean GPIO writes + pins follow + IN reads current        -> GPIO PASS
//  +scenario=2 one output pin does not follow RGPIO_OUT                  -> GPIO FAIL
//  +scenario=3 IN read returns a stale value (pins changed 20 clocks ago) -> GPIO FAIL
//  +scenario=4 io_sel gives pin 6 to a peripheral: it may differ          -> GPIO PASS
//  +scenario=5 like 4 but io_sel NOT written: pin 6 must follow OUT       -> GPIO FAIL
//  +scenario=6 pins change DURING the access phase (slave commits early)  -> GPIO PASS
//  PWM: a 7-high / 20-period waveform must measure exactly (always checked)
// =============================================================================
module tb_gpio_pwm_chk;
    logic clk = 0;
    always #5 clk = ~clk;
    logic psel = 0, penable = 0, pready = 1, pslverr = 0, pwrite = 0;
    logic [31:0] paddr = 0, pwdata = 0, prdata = 0, o_gpio = 0, en_gpio = '1, i_gpio = 0;
    logic [3:0]  pstrb = 4'hF;
    gpio_pin_chk chk (.clk, .psel, .penable, .pready, .pslverr, .pwrite, .paddr, .pwdata, .prdata,
                      .pstrb, .o_gpio, .en_gpio, .i_gpio);
    logic pwm = 0; int unsigned np, hmin, hmax, pmin, pmax;
    pwm_mon pm (.clk, .en(1'b1), .pin(pwm), .n_per(np), .hi_min(hmin), .hi_max(hmax),
                .per_min(pmin), .per_max(pmax));
    initial forever begin                                     // 7 high, 13 low
        repeat (7) @(negedge clk) pwm = 1;
        repeat (13) @(negedge clk) pwm = 0;
    end

    logic [31:0] early_pins = 'x; bit early = 0;
    task automatic apb(input logic wr, input logic [31:0] a, input logic [31:0] d);
        @(negedge clk); psel = 1; penable = 0; pwrite = wr; paddr = a; pwdata = d; prdata = d;
        @(negedge clk); penable = 1;
        if (early) o_gpio = early_pins;                 // the slave commits at the access start
        @(negedge clk); pready = 0;                     // one wait state
        @(negedge clk); pready = 1;
        @(negedge clk); psel = 0; penable = 0;
    endtask

    int scen = 1;
    localparam logic [31:0] G = 32'h2000_0100;
    initial begin
        void'($value$plusargs("scenario=%d", scen));
        repeat (3) @(posedge clk);
        if (scen == 4 || scen == 5) begin
            if (scen == 4) apb(1, G + 32'h0C, 32'h0000_7FFF);     // io_sel: pins 0..14 to peripherals
            else           apb(1, G + 32'h0C, 32'h0000_0000);     // all GPIO
            o_gpio = 32'h0000_0000;
        end
        // OUT = A5A5_C3C3; pins follow after 2 clocks (scenario 2: bit 20 stuck;
        // scenario 6: the pins change already during the access phase)
        if (scen == 6) begin early = 1; early_pins = 32'hA5A5_C3C3; end
        apb(1, G + 32'h04, 32'hA5A5_C3C3);
        early = 0;
        repeat (2) @(negedge clk);
        o_gpio = 32'hA5A5_C3C3 ^ ((scen == 2) ? 32'h0010_0000 : 32'h0);
        if (scen == 4 || scen == 5) o_gpio[6] = ~o_gpio[6];                   // a peripheral drives pin 6
        apb(1, G + 32'h08, 32'hFFFF_0000);
        repeat (2) @(negedge clk);
        en_gpio = 32'hFFFF_0000;
        if (scen == 4 || scen == 5) en_gpio[6] = ~en_gpio[6];
        // IN: pins change, then read
        i_gpio = 32'h1234_5678;
        repeat ((scen == 3) ? 20 : 3) @(negedge clk);
        if (scen == 3) begin i_gpio = 32'h0BAD_0BAD; repeat (10) @(negedge clk); end  // well past the sync window
        @(negedge clk);
        apb(0, G + 32'h00, (scen == 3) ? 32'h1234_5678 : i_gpio);
        repeat (300) @(negedge clk);
        $display("PWM_MON: periods=%0d hi %0d..%0d per %0d..%0d", np, hmin, hmax, pmin, pmax);
        if (np > 5 && hmin == 7 && hmax == 7 && pmin == 20 && pmax == 20) $display("PWM_MON: PASS");
        else $display("PWM_MON: FAIL");
        $finish;
    end
endmodule
