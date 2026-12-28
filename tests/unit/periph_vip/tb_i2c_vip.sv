// =============================================================================
// tb_i2c_vip.sv -- verifies i2c_bus_mon and i2c_slave_vip before they are trusted
// (docs/PERIPHERAL_VERIFICATION.md §8a). Nothing here uses the i2c_master RTL.
//
//  C1 monitor decodes every golden waveform (scripts/vip_golden/i2c_golden.py) into exactly the
//     golden token list (START/Sr/STOP/byte+ack), at 3 speeds
//  C2 a bit-banged master written from UM10204 runs transactions against the in-house EEPROM
//     model (0x50): ACKs, memory contents, random / sequential / current-address reads, wrap
//  C3 the same transactions against the OpenCores slave model (local fixed copy, 0x10): both
//     models must give the same bytes and ACKs (within the OC model's 16-byte range)
//  C4 during C2/C3 the monitor's event log must equal the master's own record
// Prints "I2C_VIP: PASS" or "I2C_VIP: FAIL n".
// =============================================================================
module tb_i2c_vip;
    logic clk = 0;
    always #5 clk = ~clk;

    // open-drain bus: master SCL/SDA, two slaves pulling SDA
    logic m_scl = 1, m_sda = 1, use_golden = 0, g_scl = 1, g_sda = 1;
    wire  vip_pull, oc_pull;
    wire  bus_scl = m_scl;
    wire  bus_sda = m_sda & ~vip_pull & ~oc_pull;
    wire  mscl = use_golden ? g_scl : bus_scl;
    wire  msda = use_golden ? g_sda : bus_sda;

    i2c_slave_vip #(.ADDR(7'h50)) vip (.clk, .scl(bus_scl), .sda(bus_sda), .pull(vip_pull));
    oc_i2c_slave_model oc (.scl(bus_scl), .sda(bus_sda), .sda_pull(oc_pull));

    logic ev_v, ev_ack, ev_rd; logic [1:0] ev_k; logic [7:0] ev_b; int unsigned pmin, pmax;
    i2c_bus_mon mon (.clk, .en(1'b1), .scl(mscl), .sda(msda), .ev_valid(ev_v), .ev_kind(ev_k),
                     .ev_byte(ev_b), .ev_ack(ev_ack), .ev_rd(ev_rd), .scl_per_min(pmin), .scl_per_max(pmax));
    string mon_log[$], mon_dir[$];
    always @(posedge clk) if (ev_v) begin
        mon_log.push_back(ev_k == 0 ? "S" : ev_k == 1 ? "Sr" : ev_k == 2 ? "P" :
                          $sformatf("B%02X/%s", ev_b, ev_ack ? "N" : "A"));
        if (ev_k == 3) mon_dir.push_back(ev_rd ? "R" : "W");
    end

    int errors = 0, checks = 0;
    task automatic fail(string s); errors++; if (errors <= 25) $display("I2C_VIP ERROR: %s", s); endtask

    // ---------------- bit-banged master (UM10204), quarter period Q clocks ----------------
    int Q = 4;
    string m_log[$], m_dir[$];
    task automatic q(); repeat (Q) @(negedge clk); endtask
    task automatic m_start();
        if (!m_scl) begin m_sda = 1; q(); m_scl = 1; q(); m_log.push_back("Sr"); end
        else m_log.push_back("S");
        m_sda = 0; q(); m_scl = 0; q();
    endtask
    task automatic m_stop();
        m_sda = 0; q(); m_scl = 1; q(); m_sda = 1; q(); q();
        m_log.push_back("P");
    endtask
    task automatic m_bit_w(input logic b);
        m_sda = b; q(); m_scl = 1; q(); q(); m_scl = 0; q();
    endtask
    task automatic m_bit_r(output logic b);
        m_sda = 1; q(); m_scl = 1; q(); b = bus_sda; q(); m_scl = 0; q();
    endtask
    task automatic m_write(input logic [7:0] b, output logic nack);
        for (int i = 7; i >= 0; i--) m_bit_w(b[i]);
        m_bit_r(nack);
        m_log.push_back($sformatf("B%02X/%s", b, nack ? "N" : "A"));
        m_dir.push_back("W");
    endtask
    task automatic m_read(input logic send_nack, output logic [7:0] b);
        logic x;
        for (int i = 7; i >= 0; i--) begin m_bit_r(x); b[i] = x; end
        m_bit_w(send_nack);
        m_log.push_back($sformatf("B%02X/%s", b, send_nack ? "N" : "A"));
        m_dir.push_back("R");
    endtask

    // write ptr + bytes to device `a`; returns 1 if every byte was ACKed
    task automatic xfer_write(input logic [6:0] a, input logic [7:0] ptr, input logic [7:0] d[$],
                              output bit all_ack);
        logic n;
        all_ack = 1;
        m_start();
        m_write({a, 1'b0}, n); if (n) all_ack = 0;
        m_write(ptr, n);       if (n) all_ack = 0;
        foreach (d[i]) begin m_write(d[i], n); if (n) all_ack = 0; end
        m_stop();
    endtask
    // random read of `cnt` bytes from `ptr` (Sr between pointer and data); NACK the last byte
    task automatic xfer_rread(input logic [6:0] a, input logic [7:0] ptr, input int cnt,
                              output logic [7:0] r[$]);
        logic n; logic [7:0] b;
        r.delete();
        m_start(); m_write({a, 1'b0}, n); m_write(ptr, n);
        m_start(); m_write({a, 1'b1}, n);
        for (int i = 0; i < cnt; i++) begin m_read(i == cnt - 1, b); r.push_back(b); end
        m_stop();
    endtask

    function automatic void cmp_logs(string what);
        checks++;
        if (mon_log.size() != m_log.size()) begin
            fail($sformatf("C4 %s: monitor %0d events, master %0d", what, mon_log.size(), m_log.size()));
            return;
        end
        foreach (m_log[i]) if (mon_log[i].toupper() != m_log[i].toupper()) begin
            fail($sformatf("C4 %s event %0d: monitor %s, master %s", what, i, mon_log[i], m_log[i]));
            return;
        end
        checks++;
        if (mon_dir != m_dir) fail($sformatf("C4 %s: byte directions monitor %p, master %p", what, mon_dir, m_dir));
    endfunction

    initial begin
        int fd, n, nvec = 0;
        string tv, pv, fname = "i2c_golden.txt";
        logic [7:0] r[$], d[$];
        bit ok;
        void'($value$plusargs("golden=%s", fname));
        repeat (4) @(posedge clk);

        // ---------------- C1 ----------------
        fd = $fopen(fname, "r");
        if (fd == 0) begin $display("I2C_VIP: cannot open %s", fname); $finish; end
        use_golden = 1;
        while (!$feof(fd)) begin
            string want[$];
            want.delete();
            n = $fscanf(fd, "%s %s\n", tv, pv);
            if (n != 2) break;
            nvec++;
            begin
                string cur; cur = "";
                for (int c = 0; c < tv.len(); c++)
                    if (tv[c] == ",") begin want.push_back(cur); cur = ""; end
                    else cur = {cur, tv.substr(c, c)};
                want.push_back(cur);
            end
            for (int h = 1; h <= 3; h++) begin
                mon_log.delete();
                for (int k = 0; k < pv.len(); k += 3) begin
                    @(negedge clk); g_scl = (pv[k] == "1"); g_sda = (pv[k + 1] == "1");
                    repeat (h - 1) @(negedge clk);
                end
                repeat (4) @(negedge clk);
                checks++;
                if (mon_log.size() != want.size()) fail($sformatf("C1 %s H%0d: %0d events, golden %0d",
                                                                  tv, h, mon_log.size(), want.size()));
                else foreach (want[i]) if (mon_log[i].toupper() != want[i].toupper()) begin
                    fail($sformatf("C1 %s H%0d event %0d: monitor %s golden %s", tv, h, i, mon_log[i], want[i]));
                    break;
                end
            end
        end
        $fclose(fd);
        use_golden = 0;
        if (nvec < 200) fail($sformatf("only %0d golden vectors", nvec));

        // ---------------- C2: EEPROM model at 0x50 ----------------
        mon_log.delete(); m_log.delete(); mon_dir.delete(); m_dir.delete();
        repeat (20) @(negedge clk);
        d = '{8'hA5, 8'h3C, 8'h81};
        xfer_write(7'h50, 8'h05, d, ok);
        checks++; if (!ok) fail("C2 write to 0x50 not fully ACKed");
        checks++; if (vip.mem[5] != 8'hA5 || vip.mem[6] != 8'h3C || vip.mem[7] != 8'h81)
            fail($sformatf("C2 mem[5..7] = %02h %02h %02h", vip.mem[5], vip.mem[6], vip.mem[7]));
        xfer_rread(7'h50, 8'h05, 3, r);
        checks++; if (r.size() != 3 || r[0] != 8'hA5 || r[1] != 8'h3C || r[2] != 8'h81)
            fail($sformatf("C2 random read: %p", r));
        // wrong address: NACK, memory untouched
        d = '{8'h00};
        xfer_write(7'h40, 8'h05, d, ok);
        checks++; if (ok) fail("C2 address 0x40 was ACKed");
        checks++; if (vip.mem[5] != 8'hA5) fail("C2 memory changed by a NACKed transfer");
        // sequential read wraps 0xFF -> 0x00
        d = '{8'h77, 8'h88};
        xfer_write(7'h50, 8'hFF, d, ok);
        xfer_rread(7'h50, 8'hFF, 2, r);
        checks++; if (r.size() != 2 || r[0] != 8'h77 || r[1] != 8'h88) fail($sformatf("C2 wrap read: %p", r));
        // current-address read: pointer is now 0x01 (after reading 0xFF, 0x00)
        begin
            logic nn; logic [7:0] b;
            m_start(); m_write({7'h50, 1'b1}, nn); m_read(1, b); m_stop();
            checks++; if (b != vip.mem[1]) fail($sformatf("C2 current-address read %02h, mem[1] %02h", b, vip.mem[1]));
        end
        cmp_logs("C2");

        // ---------------- C3: same transactions, OpenCores model at 0x10 ----------------
        mon_log.delete(); m_log.delete(); mon_dir.delete(); m_dir.delete();
        begin
            logic [7:0] r_oc[$], r_vip[$];
            d = '{8'h11, 8'h22, 8'h33};
            xfer_write(7'h10, 8'h02, d, ok);
            checks++; if (!ok) fail("C3 write to the OC model not fully ACKed");
            xfer_write(7'h50, 8'h02, d, ok);
            xfer_rread(7'h10, 8'h02, 3, r_oc);
            xfer_rread(7'h50, 8'h02, 3, r_vip);
            checks++;
            if (r_oc != r_vip || r_oc.size() != 3 || r_oc[0] != 8'h11 || r_oc[2] != 8'h33)
                fail($sformatf("C3 OC model %p, in-house model %p", r_oc, r_vip));
        end
        cmp_logs("C3");

        $display("I2C_VIP: %0d golden vectors x 3 speeds, %0d checks", nvec, checks);
        if (errors == 0) $display("I2C_VIP: PASS");
        else             $display("I2C_VIP: FAIL %0d", errors);
        $finish;
    end
endmodule
