// =============================================================================
// tb_uart_apb_thr.sv -- directed bench for uart_apb THR writes (verification finding F1,
// APB_UART_THR_Bug_Brief, 2026-12-10).
// uart_regs registers tf_push, so the TX FIFO takes wb_dat_i in the clock AFTER the ACCESS
// cycle. An APB master may change PWDATA/PSTRB in that clock (next SETUP, or idle bus), so
// uart_apb has to hold the byte. This bench drives exactly those cases and decodes STX:
//   1. byte-lane THR writes, bus idle (PSEL=0, PSTRB=0000, PWDATA scrambled) after ACCESS;
//   2. back-to-back THR writes (SETUP of the next write right after ACCESS), 16 per burst;
//   3. THR write followed immediately by a write to another register (SCR) and by a read;
//   4. register writes/readback through sparse lanes still work (SCR, LCR, DLL).
// Also finding F3 (uart_regs): after a THR write into an empty FIFO, LSR.THRE and the THRE
// interrupt return as soon as the FIFO is empty again (step 5).
//   tests/unit/apb/run_ab.sh
// =============================================================================
`timescale 1ns/1ps
module tb_uart_apb_thr;
    logic clk = 0, rst = 1;
    always #5 clk = ~clk;

    logic psel = 0, pen = 0, pwr = 0; logic [4:2] paddr = 0; logic [31:0] pwdata = 0, prdata; logic [3:0] pstrb = 0;
    logic pready, pslverr, irq, tx;
    uart_apb dut (.pclk(clk), .rst(rst), .psel(psel), .penable(pen), .pwrite(pwr), .paddr(paddr),
        .pwdata(pwdata), .pstrb(pstrb), .prdata(prdata), .pready(pready), .pslverr(pslverr),
        .int_o(irq), .stx_pad_o(tx), .srx_pad_i(1'b1), .rts_pad_o(), .cts_pad_i(1'b0),
        .dtr_pad_o(), .dsr_pad_i(1'b0), .ri_pad_i(1'b0), .dcd_pad_i(1'b0));

    int nerr = 0;
    logic [7:0] exp[$], got[$];

    // STX decoder, 8N1, divisor DIV: one bit = 16*DIV clocks
    localparam int DIV = 1;
    initial forever begin
        logic [7:0] b;
        @(negedge tx);
        repeat (8 * DIV) @(posedge clk);                    // middle of the start bit
        for (int i = 0; i < 8; i++) begin repeat (16 * DIV) @(posedge clk); b[i] = tx; end
        repeat (16 * DIV) @(posedge clk);
        if (tx !== 1'b1) begin $display("ERROR: framing (stop bit low)"); nerr++; end
        got.push_back(b);
    end

    // One APB transfer. The bus is left in ACCESS; the caller decides what follows:
    // another setup() straight away (back-to-back) or idle().
    task automatic xfer(bit wr, logic [2:0] a, logic [31:0] d, logic [3:0] s, output logic [31:0] rd);
        #1; psel = 1; pen = 0; pwr = wr; paddr = a; pstrb = wr ? s : 4'h0; if (wr) pwdata = d;
        @(posedge clk); #1; pen = 1;
        @(negedge clk); rd = prdata;
        if (!pready || pslverr) begin $display("ERROR: pready=%b pslverr=%b", pready, pslverr); nerr++; end
        @(posedge clk);
    endtask
    task automatic idle(int n);                              // idle bus: strobes 0, data scrambled
        #1; psel = 0; pen = 0; pstrb = 4'h0; pwdata = ~pwdata;
        repeat (n) @(posedge clk);
    endtask
    task automatic wr(logic [2:0] a, logic [31:0] d, logic [3:0] s = 4'hF);
        logic [31:0] x; xfer(1, a, d, s, x);
    endtask
    task automatic rd_chk(logic [2:0] a, logic [7:0] e, string what);
        logic [31:0] x; xfer(0, a, 0, 0, x);
        if (x !== {24'h0, e}) begin $display("ERROR: %s read %08h, expected %02h", what, x, e); nerr++; end
    endtask
    task automatic drain();
        logic [31:0] x;
        do begin xfer(0, 3'd5, 0, 0, x); idle(8); end while (!x[6]);     // LSR.TEMT
        repeat (40 * DIV) @(posedge clk);
    endtask
    function automatic logic [7:0] low_byte(logic [31:0] d, logic [3:0] s);
        return s[0] ? d[7:0] : s[1] ? d[15:8] : s[2] ? d[23:16] : s[3] ? d[31:24] : d[7:0];
    endfunction

    initial begin
        logic [31:0] d; logic [3:0] s;
        repeat (5) @(posedge clk); rst = 0; repeat (5) @(posedge clk);
        // init: DLAB, divisor through a sparse lane, 8N1, FIFOs on
        wr(3'd3, 32'h0000_0083); idle(2);
        wr(3'd0, {8'hEE, 8'(DIV), 16'hEEEE}, 4'b0100); idle(2);         // DLL in lane 2
        wr(3'd1, 32'h0); idle(2);
        rd_chk(3'd0, 8'(DIV), "DLL"); idle(1);
        wr(3'd3, 32'h5503_5555, 4'b0100); idle(2);                      // LCR in lane 2
        rd_chk(3'd3, 8'h03, "LCR"); idle(1);
        wr(3'd2, 32'h0000_00C7); idle(2);
        wr(3'd1, 32'h0); idle(2);

        // 1. byte lanes, idle bus after every write (brief table 2.2 + all strobe patterns)
        wr(3'd0, 32'hC3C3_C33C, 4'b0001); exp.push_back(8'h3C); idle(2);
        wr(3'd0, 32'h3C3C_C33C, 4'b0010); exp.push_back(8'hC3); idle(2);
        wr(3'd0, 32'hA55A_A5A5, 4'b0100); exp.push_back(8'h5A); idle(2);
        wr(3'd0, 32'hA55A_5A5A, 4'b1000); exp.push_back(8'hA5); idle(2);
        wr(3'd0, 32'h0069_96FF, 4'b0110); exp.push_back(8'h96); idle(2);
        drain();
        for (int i = 1; i < 16; i++) begin
            d = $urandom; s = 4'(i);
            wr(3'd0, d, s); exp.push_back(low_byte(d, s)); idle($urandom_range(1, 3));
        end
        drain();

        // 2. back-to-back THR writes, 16 per burst (brief table 3.2), then straight into a read
        for (int b = 0; b < 4; b++) begin
            for (int i = 0; i < 16; i++) begin
                d = $urandom; s = (b[0]) ? 4'($urandom_range(1, 15)) : 4'hF;
                wr(3'd0, d, s); exp.push_back(low_byte(d, s));
            end
            drain();
        end

        // 3. THR write followed at once by a write to another register, and by a read
        for (int i = 0; i < 8; i++) begin
            d = $urandom;
            wr(3'd0, d); exp.push_back(d[7:0]);
            wr(3'd7, ~d);                                               // SCR <- other data
            rd_chk(3'd7, ~d[7:0], "SCR");
        end
        idle(2);
        drain();

        // 4. SCR through every strobe pattern, written back-to-back with its readback
        for (int i = 1; i < 16; i++) begin
            d = $urandom; s = 4'(i);
            wr(3'd7, d, s); rd_chk(3'd7, low_byte(d, s), "SCR lanes");
        end
        idle(2);

        // 5. finding F3: one THR write into an empty FIFO, transmitter idle. THRE and the THRE
        //    interrupt drop on the write and come back as soon as the byte has moved to the
        //    shift register (FIFO empty again), not one character time later; TEMT stays 0
        //    until the character is out.
        drain();
        wr(3'd1, 32'h0000_0002); idle(4);                               // IER: THRE interrupt
        if (irq !== 1'b1) begin $display("ERROR: F3: no THRE interrupt with the FIFO empty"); nerr++; end
        for (int i = 0; i < 3; i++) begin
            logic [31:0] x;
            d = $urandom;
            wr(3'd0, d); exp.push_back(d[7:0]);
            xfer(0, 3'd5, 0, 0, x);                                     // LSR right after the write
            if (x[6:5] !== 2'b00) begin $display("ERROR: F3: LSR=%02h right after a THR write", x[7:0]); nerr++; end
            idle(1);
            if (irq !== 1'b0) begin $display("ERROR: F3: THRE interrupt not cleared by the THR write"); nerr++; end
            idle(16 * DIV);                                             // one bit time later
            if (irq !== 1'b1) begin $display("ERROR: F3: THRE interrupt still 0 one bit time after the write"); nerr++; end
            xfer(0, 3'd5, 0, 0, x);
            if (x[6:5] !== 2'b01) begin
                $display("ERROR: F3: LSR=%02h one bit time after the write, expected THRE=1 TEMT=0", x[7:0]); nerr++;
            end
            idle(2);
            drain();
        end
        wr(3'd1, 32'h0); idle(2);

        if (got.size() != exp.size()) begin
            $display("ERROR: %0d STX frames, expected %0d", got.size(), exp.size()); nerr++;
        end
        foreach (exp[i]) if (i < got.size() && got[i] !== exp[i]) begin
            if (nerr < 20) $display("ERROR: STX frame %0d = %02h, expected %02h", i, got[i], exp[i]);
            nerr++;
        end
        $display("TB_UART_APB_THR frames=%0d errors=%0d %s", got.size(), nerr, nerr == 0 ? "PASS" : "FAIL");
        $finish;
    end
    initial begin #50ms; $display("TB_UART_APB_THR timeout FAIL"); $finish; end
endmodule
