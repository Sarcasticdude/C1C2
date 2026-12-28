// =============================================================================
// tb_spi_vip.sv -- verifies spi_pin_mon and spi_miso_model against the SPEC golden vectors
// (scripts/vip_golden/spi_golden.py) before they are trusted. Nothing here uses simple_spi.
//
//  C1 monitor: golden SCK/MOSI/MISO waveform (each half-period = H clocks, H = 1..3) decodes to
//     the golden MOSI and MISO bytes; measured SCK period = 2H exactly
//  C2 MISO model: golden SCK/MOSI drive it; at every golden latch edge its MISO = golden bit
//  C3 loop mode: MISO follows MOSI
// Prints "SPI_VIP: PASS" or "SPI_VIP: FAIL n".
// =============================================================================
module tb_spi_vip;
    logic clk = 0;
    always #5 clk = ~clk;

    logic sck = 0, mosi = 0, ply_miso = 0, m_en = 0, s_en = 0, s_loop = 0, use_model = 0, ss_n = 0;
    logic [1:0] mode = 0;
    wire  model_miso;
    wire  miso = use_model ? model_miso : ply_miso;
    logic valid; logic [7:0] mo_b, mi_b; int unsigned pmin, pmax;

    spi_pin_mon    mon (.clk, .en(m_en), .mode, .ss_n, .sck, .mosi, .miso, .valid, .mosi_b(mo_b),
                        .miso_b(mi_b), .per_min(pmin), .per_max(pmax));
    spi_miso_model mdl (.en(s_en), .loop(s_loop), .mode, .ss_n, .sck, .mosi, .miso(model_miso));

    int errors = 0, checks = 0;
    task automatic fail(string s);
        errors++;
        if (errors <= 25) $display("SPI_VIP ERROR: %s", s);
    endtask

    logic [7:0] dq_o[$], dq_i[$];
    always @(posedge clk) if (valid) begin dq_o.push_back(mo_b); dq_i.push_back(mi_b); end

    // play 17 half-periods of H clocks each, changing on the falling clock edge
    task automatic play(string halves, int h, int samp[$], logic [7:0] exp_mi, bit chk_model);
        int edge_no = 0;
        @(negedge clk);
        for (int i = 0; i < 17; i++) begin
            automatic string g = halves.substr(4 * i, 4 * i + 2);
            // the value on MISO in the half that ENDS at a latch edge is what is latched
            if (chk_model && i > 0) begin
                foreach (samp[j]) if (samp[j] == i) begin
                    checks++;
                    if (model_miso !== exp_mi[7 - j])
                        fail($sformatf("C2 mode %0d miso %02h latch edge %0d: model %b, golden %b",
                                       mode, exp_mi, i, model_miso, exp_mi[7 - j]));
                end
            end
            sck  = (g[0] == "1");
            mosi = (g[1] == "1");
            ply_miso = (g[2] == "1");
            repeat (h) @(negedge clk);
        end
    endtask

    initial begin
        int fd, n, md, mo, mi, nvec = 0;
        string hv, sv, fname = "spi_golden.txt";
        void'($value$plusargs("golden=%s", fname));
        fd = $fopen(fname, "r");
        if (fd == 0) begin $display("SPI_VIP: cannot open %s", fname); $finish; end
        repeat (3) @(posedge clk);
        while (!$feof(fd)) begin
            int samp[$];
            samp.delete();                   // static local: clear explicitly every vector
            n = $fscanf(fd, "%d %h %h %s %s\n", md, mo, mi, hv, sv);
            if (n != 5) break;
            nvec++;
            begin   // parse the latch-edge list
                int v;
                v = 0;
                for (int c = 0; c < sv.len(); c++)
                    if (sv[c] == ",") begin samp.push_back(v); v = 0; end
                    else v = v * 10 + (sv[c] - "0");
                samp.push_back(v);
            end
            for (int h = 1; h <= 3; h++) begin
                // ---- C1: monitor on the golden waveform ----
                mode = md[1:0]; use_model = 0; s_loop = 0;
                sck = mode[1];                                // idle level before enabling
                @(negedge clk); m_en = 1; @(negedge clk);
                dq_o.delete(); dq_i.delete();
                play(hv, h, samp, mi[7:0], 0);
                repeat (3) @(posedge clk);
                checks++;
                if (dq_o.size() != 1 || dq_o[0] != mo[7:0] || dq_i[0] != mi[7:0])
                    fail($sformatf("C1 mode %0d mo %02h mi %02h H %0d: monitor gave %0d bytes %02h/%02h",
                                   md, mo, mi, h, dq_o.size(), dq_o.size() ? dq_o[0] : 8'hxx,
                                   dq_i.size() ? dq_i[0] : 8'hxx));
                checks++;
                if (pmin != 2 * h || pmax != 2 * h)
                    fail($sformatf("C1 mode %0d H %0d: SCK period min %0d max %0d, expected %0d",
                                   md, h, pmin, pmax, 2 * h));
                m_en = 0; mon.per_min = '1; mon.per_max = 0;
                // ---- C2: MISO model driven by the golden SCK/MOSI ----
                use_model = 1;
                mdl.tx_q.delete(); mdl.tx_q.push_back(mi[7:0]);
                @(negedge clk); s_en = 1; @(negedge clk);
                play(hv, h, samp, mi[7:0], 1);
                s_en = 0;
                @(negedge clk);
            end
        end
        $fclose(fd);
        if (nvec < 400) fail($sformatf("only %0d golden vectors", nvec));
        // ---- C4: deselected (ss_n = 1): a full transfer is ignored by both models ----
        begin
            int samp4[$];
            for (int i = 0; i < 8; i++) samp4.push_back(2 * i + 1);
            mode = 2'b00; use_model = 1; s_loop = 0; sck = 0;
            mdl.tx_q.delete(); mdl.tx_q.push_back(8'h00); mdl.n_bytes = 0;
            ss_n = 1;
            @(negedge clk); m_en = 1; s_en = 1; @(negedge clk);
            dq_o.delete();
            play("010.110.000.100.011.111.001.101.001.101.011.111.000.100.010.110.010", 1, samp4, 8'h00, 0);
            repeat (3) @(posedge clk);
            checks++;
            if (dq_o.size() != 0) fail($sformatf("C4 monitor decoded %0d bytes while deselected", dq_o.size()));
            checks++;
            if (mdl.n_bytes != 0) fail($sformatf("C4 MISO model took %0d bytes while deselected", mdl.n_bytes));
            m_en = 0; s_en = 0; ss_n = 0;
            @(negedge clk);
        end
        // ---- C4b: deselect in the middle of a byte, reselect: the model drops the rest of that
        //      byte and presents bit 7 of the NEXT byte (CPHA=0) -- it must ignore SCK meanwhile ----
        begin
            int samp5[$];
            mode = 2'b00; use_model = 1; s_loop = 0; sck = 0;
            mdl.tx_q.delete(); mdl.tx_q.push_back(8'h0F); mdl.tx_q.push_back(8'hA5);
            ss_n = 0;
            @(negedge clk); s_en = 1; @(negedge clk);
            for (int i = 0; i < 4; i++) begin                // half of byte 0x0F: 4 SCK periods
                sck = 1; @(negedge clk); sck = 0; @(negedge clk);
            end
            ss_n = 1; @(negedge clk);
            for (int i = 0; i < 5; i++) begin                // edges while deselected: ignored
                sck = 1; @(negedge clk); sck = 0; @(negedge clk);
            end
            ss_n = 0; @(negedge clk); #1;
            checks++;
            if (model_miso !== 1'b1)                         // 0xA5 bit 7
                fail($sformatf("C4b after reselect MISO %b, expected bit 7 of the next byte (1)", model_miso));
            for (int i = 0; i < 2; i++) begin                // first latch edges of 0xA5: 1, 0
                sck = 1; @(negedge clk); sck = 0; #1;
                checks++;
                if (model_miso !== ((i == 0) ? 1'b0 : 1'b1))
                    fail($sformatf("C4b bit %0d of 0xA5 after reselect: MISO %b", 6 - i, model_miso));
                @(negedge clk);
            end
            s_en = 0; ss_n = 0;
            @(negedge clk);
        end
        // ---- C3: loop mode ----
        use_model = 1; s_loop = 1; s_en = 1;
        for (int i = 0; i < 64; i++) begin
            mosi = $urandom; #1;
            checks++;
            if (model_miso !== mosi) fail("C3 loop: MISO != MOSI");
            @(negedge clk);
        end
        $display("SPI_VIP: %0d golden vectors x 3 half-period lengths, %0d checks", nvec, checks);
        if (errors == 0) $display("SPI_VIP: PASS");
        else             $display("SPI_VIP: FAIL %0d", errors);
        $finish;
    end
endmodule
