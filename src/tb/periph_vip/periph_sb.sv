// =============================================================================
// periph_sb.sv -- three-tap peripheral scoreboard (docs/PERIPHERAL_VERIFICATION.md §2).
//
//   INTENT  the test's declared bytes, loaded from +sb_intent=<test>.sbi (scripts/sb_extract.py)
//   BUS     APB transfers to/from the data register, decoded by BUS semantics here (byte lane
//           0 of a word-aligned register; DLAB tracked from LCR writes seen on the bus) --
//           deliberately NOT by reusing the adapter's logic
//   PIN     uart_pin_mon (TX) / uart_pin_drv (RX), clocked by the UART's clock, configured
//           from the INTENT stream (lcr, dl), not from the DUT registers
//
// Inactive (no output at all) when +sb_intent is absent. RX streams start when the program
// writes 0xA5 to that UART's SCR (the "go" handshake); a byte whose inject code has bit 7 set
// waits for a further go, so a test can feed RX data in chunks. Verdicts are printed from `final`:
//   [SB] <periph> <TX|RX> s<idx> intent=N bus=N pin=N mismatch=M PASS|FAIL
// and every event is written to periph_sb.log.
//
// SPI streams (periph 3 SPI-flash, 4 SPI2): `lcr` = {CPOL, CPHA}; `dl` = expected SCK period in
// clocks (0 = not checked); flags[6] = MISO loopback (SPI-flash). BUS = SPDR (+0x08) writes (TX)
// and reads (RX); PIN = MOSI / MISO bytes from spi_pin_mon; SPI-flash MISO from spi_miso_model.
//
// I2C streams (periph 5): TX = every byte the master sends (address bytes included): BUS = TXR
// (+0x0C) writes, PIN = bus-monitor bytes driven by the master; RX: BUS = RXR (+0x0C) reads, PIN =
// bytes driven by a slave. `dl` = expected minimum SCL period = 5 * (PRER + 1) clocks (I2C-master
// spec §3.2.1), 0 = not checked. Two TB slaves sit on the bus: i2c_slave_vip (24C02-style) at
// 0x50 and the OpenCores model (fixed local copy) at 0x10.
//
// Fault injection, to prove the checks fire (each must turn its test FAIL):
//   +sb_fault=apbw:<k>   flip bit 0 of the k-th data-register WRITE on the APB bus (UART THR,
//                        SPI SPDR, I2C TXR, GPIO OUT) -- the DUT really sees it
//   +sb_fault=apbr:<k>   flip bit 0 of the k-th data-register READ (UART RBR, SPI SPDR, I2C RXR)
//   +sb_fault=pintx:<k>  invert the TX pin during the first data bit of the k-th character
//   +sb_fault=pinrx:<k>  drive the k-th RX character with bit 0 flipped (recorded as intended)
// (apbw/apbr are applied by tb_mig_top with force/release on DUT.apb_pwdata / DUT.apb_prdata.)
// =============================================================================

module periph_sb #(
    parameter logic [31:0] UART1_BASE = 32'h2000_0000,
    parameter logic [31:0] UART2_BASE = 32'h2000_0080,
    parameter logic [31:0] SPIF_BASE  = 32'h2000_0200,
    parameter logic [31:0] SPI2_BASE  = 32'h2000_0280,
    parameter logic [31:0] I2C_BASE   = 32'h2000_0300
)(
    input  logic        clk,
    // APB tap
    input  logic        psel, penable, pready, pslverr, pwrite,
    input  logic [31:0] paddr, pwdata, prdata,
    input  logic [3:0]  pstrb,
    // UART pins
    input  logic        uart1_tx, uart2_tx,
    output logic        uart1_rx, uart2_rx,
    // SPI pins (SPI-flash MISO is driven by the model; SPI2 MISO is only observed)
    input  logic        spif_sck, spif_mosi, spif_ss_n, spi2_sck, spi2_mosi, spi2_miso, spi2_ss_n,
    output logic        spif_miso,
    // I2C: the resolved open-drain bus, and the TB slaves' pull-downs
    input  logic        i2c_scl, i2c_sda,
    output logic        i2c_sda_pull,
    // fault-injection requests to tb_mig_top (one-clock pulses at the SETUP of the target)
    output logic        fault_apbw_now, fault_apbr_now,
    output logic [31:0] fault_bit                         // which APB data bit to flip
);
    localparam int NU = 3;                       // index 1 = UART1, 2 = UART2

    // ---------------- INTENT ----------------
    typedef struct {
        int          periph, dir, lcr, flags, dl;
        logic [7:0]  data[$];
        logic [7:0]  inj[$];
        logic [7:0]  bus[$];
        logic [7:0]  pin[$];
        int          pin_flag_err;              // TX: characters decoded with PE/FE/BI
        bit          started;
        int          declared;                  // count from the S record
    } stream_t;
    stream_t st[$];
    bit      active = 0;
    int      fd_log = 0;
    string   sbi;

    int tx_of[NU], rx_of[NU];                   // stream index per UART, -1 = none
    int stx_of[6], srx_of[6];                   // per SPI (3 SPI-flash, 4 SPI2) and I2C (5)
    int per_bad[$];                             // streams whose SCK period was wrong
    initial begin
        int fd, n, idx, a, b, c, d, e, f, g, cnt;
        string tag;
        foreach (tx_of[i]) begin tx_of[i] = -1; rx_of[i] = -1; end
        foreach (stx_of[i]) begin stx_of[i] = -1; srx_of[i] = -1; end
        if ($value$plusargs("sb_intent=%s", sbi)) begin
            fd = $fopen(sbi, "r");
            if (fd == 0) $fatal(1, "[SB] cannot open %s", sbi);
            n = $fscanf(fd, "STREAMS %h\n", cnt);
            for (int i = 0; i < cnt; i++) begin stream_t s; st.push_back(s); end
            while (!$feof(fd)) begin
                n = $fscanf(fd, "%s", tag);
                if (n != 1) break;
                if (tag == "S") begin
                    n = $fscanf(fd, "%h %h %h %h %h %h %h\n", idx, a, b, c, d, e, f);
                    st[idx].periph = a; st[idx].dir = b; st[idx].lcr = c; st[idx].flags = d;
                    st[idx].dl = e; st[idx].declared = f;
                end else if (tag == "B") begin
                    n = $fscanf(fd, "%h %h %h %h\n", idx, a, b, c);
                    st[idx].data.push_back(8'(b)); st[idx].inj.push_back(8'(c));
                end
            end
            $fclose(fd);
            foreach (st[i])
                if (st[i].data.size() != st[i].declared)
                    $fatal(1, "[SB] %s: stream %0d declares %0d bytes, file has %0d", sbi, i,
                           st[i].declared, st[i].data.size());
            foreach (st[i]) begin
                if (st[i].periph == 1 || st[i].periph == 2) begin
                    if (st[i].dir == 0) tx_of[st[i].periph] = i;
                    else                rx_of[st[i].periph] = i;
                end
                if (st[i].periph >= 3 && st[i].periph <= 5) begin
                    if (st[i].dir == 0) stx_of[st[i].periph] = i;
                    else                srx_of[st[i].periph] = i;
                end
            end
            active = 1;
            fd_log = $fopen("periph_sb.log", "w");
            $display("[SB] loaded %0d stream(s) from %s", st.size(), sbi);
        end
    end

    function automatic string pname(int p);
        case (p) 1: return "UART1"; 2: return "UART2"; 3: return "SPIF"; 4: return "SPI2";
                 5: return "I2C";   6: return "GPIO";  7: return "PTC";   default: return "?";
        endcase
    endfunction
    function automatic void log_ev(int i, string tap, int k, logic [7:0] v, string fl = "");
        if (fd_log) $fdisplay(fd_log, "t=%0t %s %s %s idx=%0d 0x%02h %s", $time, pname(st[i].periph),
                              st[i].dir ? "RX" : "TX", tap, k, v, fl);
    endfunction

    // ---------------- fault-injection plusargs ----------------
    // +sb_fault=<tap>:<k>[:<bit>]  (bit = the APB data bit to flip for apbw/apbr, default 0)
    string flt; int flt_k = -1, flt_bit = 0; string flt_tap = "";
    initial if ($value$plusargs("sb_fault=%s", flt)) begin
        int c1 = -1, c2 = -1;
        for (int i = 0; i < flt.len(); i++) if (flt[i] == ":") begin if (c1 < 0) c1 = i; else c2 = i; end
        flt_tap = flt.substr(0, c1 - 1);
        if (c2 < 0) flt_k = flt.substr(c1 + 1, flt.len() - 1).atoi();
        else begin
            flt_k   = flt.substr(c1 + 1, c2 - 1).atoi();
            flt_bit = flt.substr(c2 + 1, flt.len() - 1).atoi();
        end
        $display("[SB] FAULT INJECTION armed: %s at event %0d, bit %0d", flt_tap, flt_k, flt_bit);
    end
    assign fault_bit = 32'h1 << flt_bit;

    // ---------------- BUS tap ----------------
    bit dlab[NU];
    int go[NU];                                 // number of go handshakes seen per UART
    initial foreach (go[i]) go[i] = 0;
    int n_thr_wr = 0, n_rbr_rd = 0;
    initial foreach (dlab[i]) dlab[i] = 0;

    function automatic int which_uart(logic [31:0] a);
        if ((a & 32'hFFFF_FF80) == UART1_BASE) return 1;
        if ((a & 32'hFFFF_FF80) == UART2_BASE) return 2;
        return 0;
    endfunction

    // fault requests are raised in the SETUP phase of the targeted transfer
    // data registers the fault injector can target, by bus address
    function automatic bit is_data(logic [31:0] a);
        automatic int u = which_uart(a);
        if (u != 0) return a[6:0] == 7'h00 && !dlab[u];
        if ((a & 32'hFFFF_FF80) == SPIF_BASE || (a & 32'hFFFF_FF80) == SPI2_BASE) return a[6:0] == 7'h08;
        if ((a & 32'hFFFF_FF00) == I2C_BASE) return a[7:0] == 8'h0C;
        if ((a & 32'hFFFF_FF00) == 32'h2000_0100) return a[7:0] == 8'h04;      // GPIO OUT
        return 0;
    endfunction
    int n_data_wr = 0, n_data_rd = 0;
    always @(posedge clk) begin
        fault_apbw_now <= 1'b0; fault_apbr_now <= 1'b0;
        if (psel && !penable && is_data(paddr) && flt_tap != "") begin
            if (pwrite  && flt_tap == "apbw" && n_data_wr == flt_k) fault_apbw_now <= 1'b1;
            if (!pwrite && flt_tap == "apbr" && n_data_rd == flt_k) fault_apbr_now <= 1'b1;
        end
        if (psel && penable && pready && is_data(paddr)) begin
            if (pwrite) n_data_wr <= n_data_wr + 1; else n_data_rd <= n_data_rd + 1;
        end
    end

    function automatic int which_spi(logic [31:0] a);
        if ((a & 32'hFFFF_FF80) == SPIF_BASE) return 3;
        if ((a & 32'hFFFF_FF80) == SPI2_BASE) return 4;
        return 0;
    endfunction
    always @(posedge clk) if (active && psel && penable && pready && !pslverr &&
                              (paddr & 32'hFFFF_FF00) == I2C_BASE && paddr[7:0] == 8'h0C) begin
        if (pwrite && stx_of[5] >= 0) begin
            st[stx_of[5]].bus.push_back(pwdata[7:0]);
            log_ev(stx_of[5], "BUS", st[stx_of[5]].bus.size() - 1, pwdata[7:0]);
        end
        if (!pwrite && srx_of[5] >= 0) begin
            st[srx_of[5]].bus.push_back(prdata[7:0]);
            log_ev(srx_of[5], "BUS", st[srx_of[5]].bus.size() - 1, prdata[7:0]);
        end
    end
    always @(posedge clk) if (active && psel && penable && pready && !pslverr) begin
        automatic int sp = which_spi(paddr);
        if (sp != 0 && paddr[6:0] == 7'h08) begin
            if (pwrite && stx_of[sp] >= 0) begin
                st[stx_of[sp]].bus.push_back(pwdata[7:0]);
                log_ev(stx_of[sp], "BUS", st[stx_of[sp]].bus.size() - 1, pwdata[7:0],
                       pstrb[0] ? "" : "LANE0-NOT-STROBED");
            end
            if (!pwrite && srx_of[sp] >= 0) begin
                st[srx_of[sp]].bus.push_back(prdata[7:0]);
                log_ev(srx_of[sp], "BUS", st[srx_of[sp]].bus.size() - 1, prdata[7:0]);
            end
        end
    end
    always @(posedge clk) if (active && psel && penable && pready && !pslverr) begin
        automatic int u = which_uart(paddr);
        if (u != 0) begin
            case (paddr[6:0])
                7'h0C: if (pwrite && pstrb[0]) dlab[u] <= pwdata[7];
                7'h00: if (!dlab[u]) begin
                    if (pwrite) begin
                        if (tx_of[u] >= 0) begin
                            st[tx_of[u]].bus.push_back(pwdata[7:0]);
                            log_ev(tx_of[u], "BUS", st[tx_of[u]].bus.size() - 1, pwdata[7:0],
                                   pstrb[0] ? "" : "LANE0-NOT-STROBED");
                        end
                        n_thr_wr++;
                    end else begin
                        if (rx_of[u] >= 0) begin
                            st[rx_of[u]].bus.push_back(prdata[7:0]);
                            log_ev(rx_of[u], "BUS", st[rx_of[u]].bus.size() - 1, prdata[7:0]);
                        end
                        n_rbr_rd++;
                    end
                end
                7'h1C: if (pwrite && pwdata[7:0] == 8'hA5 && rx_of[u] >= 0) begin
                    st[rx_of[u]].started = 1;
                    go[u] = go[u] + 1;
                end
                default: ;
            endcase
        end
    end

    // ---------------- PIN tap: TX monitors ----------------
    logic [7:0]  m_lcr [NU];
    logic [15:0] m_dl  [NU];
    logic        m_en  [NU];
    logic        mv1, mv2, mpe1, mpe2, mfe1, mfe2, mbi1, mbi2;
    logic [7:0]  md1, md2;
    logic        tx1_line, tx2_line, tx_flip1 = 0, tx_flip2 = 0;
    assign tx1_line = uart1_tx ^ tx_flip1;
    assign tx2_line = uart2_tx ^ tx_flip2;
    initial foreach (m_en[i]) begin m_en[i] = 0; m_lcr[i] = 8'h03; m_dl[i] = 16'd1; end
    initial begin
        #1;
        for (int u = 1; u <= 2; u++) if (tx_of[u] >= 0) begin
            m_lcr[u] = 8'(st[tx_of[u]].lcr); m_dl[u] = 16'(st[tx_of[u]].dl); m_en[u] = 1;
        end
    end
    uart_pin_mon mon1 (.clk(clk), .en(m_en[1]), .line(tx1_line), .lcr(m_lcr[1]), .dl(m_dl[1]),
                       .valid(mv1), .data(md1), .pe(mpe1), .fe(mfe1), .bi(mbi1));
    uart_pin_mon mon2 (.clk(clk), .en(m_en[2]), .line(tx2_line), .lcr(m_lcr[2]), .dl(m_dl[2]),
                       .valid(mv2), .data(md2), .pe(mpe2), .fe(mfe2), .bi(mbi2));

    task automatic pin_tx(int u, logic [7:0] d, logic pe, logic fe, logic bi);
        int i = tx_of[u];
        if (i < 0) return;
        st[i].pin.push_back(d);
        if (pe || fe || bi) st[i].pin_flag_err++;
        log_ev(i, "PIN", st[i].pin.size() - 1, d, $sformatf("%s%s%s", pe ? "PE " : "", fe ? "FE " : "", bi ? "BI" : ""));
    endtask
    always @(posedge clk) begin
        if (mv1) pin_tx(1, md1, mpe1, mfe1, mbi1);
        if (mv2) pin_tx(2, md2, mpe2, mfe2, mbi2);
    end

    // pintx fault: invert the line during the first data bit of the k-th TX character
    initial begin : pintx_fault
        int u;
        #3;                                                     // after the plusarg parser
        if (flt_tap != "pintx" || !active) disable pintx_fault;
        u = (tx_of[2] >= 0) ? 2 : 1;
        forever begin
            @(posedge clk);
            if (((u == 2) ? uart2_tx : uart1_tx) == 1'b0 &&
                st[tx_of[u]].pin.size() == flt_k) begin
                int bitc = 16 * st[tx_of[u]].dl;
                repeat (bitc + bitc / 4) @(posedge clk);          // into data bit 0
                if (u == 2) tx_flip2 = 1; else tx_flip1 = 1;
                repeat (bitc / 2) @(posedge clk);
                tx_flip1 = 0; tx_flip2 = 0;
                break;
            end
        end
    end

    // ---------------- PIN taps: SPI ----------------
    logic [1:0]  s_mode [5];
    logic        s_en [5], s_loop = 1'b0, smv3, smv4;
    logic [7:0]  smo3, smi3, smo4, smi4;
    int unsigned spmin3, spmax3, spmin4, spmax4;
    initial begin
        foreach (s_en[i]) begin s_en[i] = 1'b0; s_mode[i] = 2'b00; end
        #1;
        for (int p = 3; p <= 4; p++) begin
            int i;
            i = (stx_of[p] >= 0) ? stx_of[p] : srx_of[p];
            if (i >= 0) begin s_mode[p] = st[i].lcr[1:0]; s_en[p] = 1'b1; end
        end
        if (srx_of[3] >= 0) begin
            s_loop = st[srx_of[3]].flags[6];
            if (!s_loop) foreach (st[srx_of[3]].data[k]) spif_mdl.tx_q.push_back(st[srx_of[3]].data[k]);
        end
    end
    spi_pin_mon    spif_mon (.clk(clk), .en(s_en[3]), .mode(s_mode[3]), .ss_n(spif_ss_n), .sck(spif_sck), .mosi(spif_mosi),
                             .miso(spif_miso), .valid(smv3), .mosi_b(smo3), .miso_b(smi3),
                             .per_min(spmin3), .per_max(spmax3));
    spi_pin_mon    spi2_mon (.clk(clk), .en(s_en[4]), .mode(s_mode[4]), .ss_n(spi2_ss_n), .sck(spi2_sck), .mosi(spi2_mosi),
                             .miso(spi2_miso), .valid(smv4), .mosi_b(smo4), .miso_b(smi4),
                             .per_min(spmin4), .per_max(spmax4));
    spi_miso_model spif_mdl (.en(s_en[3] && srx_of[3] >= 0), .loop(s_loop), .mode(s_mode[3]), .ss_n(spif_ss_n),
                             .sck(spif_sck), .mosi(spif_mosi), .miso(spif_miso));
    task automatic pin_spi(int p, logic [7:0] mo, logic [7:0] mi);
        if (stx_of[p] >= 0) begin
            st[stx_of[p]].pin.push_back(mo); log_ev(stx_of[p], "PIN", st[stx_of[p]].pin.size() - 1, mo);
        end
        if (srx_of[p] >= 0) begin
            st[srx_of[p]].pin.push_back(mi); log_ev(srx_of[p], "PIN", st[srx_of[p]].pin.size() - 1, mi);
        end
    endtask
    always @(posedge clk) begin
        if (smv3) pin_spi(3, smo3, smi3);
        if (smv4) pin_spi(4, smo4, smi4);
    end

    // ---------------- PIN tap: I2C ----------------
    logic iev, iack, ird; logic [1:0] ikind; logic [7:0] ibyte; int unsigned ipmin, ipmax;
    wire  vip_pull, oc_pull;
    // The OpenCores model is attached only with +i2c_ocref: as an UNADDRESSED bystander it
    // drifts out of byte alignment and drives SDA during other devices' transfers (its own
    // "FIXME ... qualified on address transfer phase"; finding F6), so it is used only in tests
    // where it is the one device on the bus.
    bit   ocref;
    initial ocref = $test$plusargs("i2c_ocref");
    assign i2c_sda_pull = vip_pull | (oc_pull & ocref);
    i2c_bus_mon        i2c_mon (.clk(clk), .en(active && (stx_of[5] >= 0 || srx_of[5] >= 0)),
                                .scl(i2c_scl), .sda(i2c_sda), .ev_valid(iev), .ev_kind(ikind),
                                .ev_byte(ibyte), .ev_ack(iack), .ev_rd(ird),
                                .scl_per_min(ipmin), .scl_per_max(ipmax));
    i2c_slave_vip #(.ADDR(7'h50)) i2c_eeprom (.clk(clk), .scl(i2c_scl), .sda(i2c_sda), .pull(vip_pull));
    oc_i2c_slave_model             i2c_ocref  (.scl(i2c_scl), .sda(i2c_sda), .sda_pull(oc_pull));
    always @(posedge clk) if (iev && ikind == 2'd3) begin
        automatic int i = ird ? srx_of[5] : stx_of[5];
        if (i >= 0) begin
            st[i].pin.push_back(ibyte);
            log_ev(i, "PIN", st[i].pin.size() - 1, ibyte, iack ? "NACK" : "ACK");
        end
    end else if (iev && fd_log && (stx_of[5] >= 0 || srx_of[5] >= 0))
        $fdisplay(fd_log, "t=%0t I2C %s", $time, ikind == 0 ? "START" : ikind == 1 ? "Sr" : "STOP");

    // ---------------- PIN tap: RX drivers ----------------
    uart_pin_drv drv1 (.clk(clk), .line(uart1_rx));
    uart_pin_drv drv2 (.clk(clk), .line(uart2_rx));

    task automatic run_rx(int u);
        int i = rx_of[u];
        int idle = st[i].flags & 4'hF;
        int need = 1;
        for (int k = 0; k < st[i].data.size(); k++) begin
            logic [7:0] b = st[i].data[k], sent;
            int inj = st[i].inj[k] & 8'h7F, code = 0, skew = 0;
            if (k == 0 || st[i].inj[k][7]) begin            // chunk boundary: wait for a go
                wait (go[u] >= need);
                need++;
            end
            case (inj) 1: code = 1; 2: code = 2; 3: code = 3;
                       4: skew = 20000; 5: skew = -20000; 6: skew = 60000; 7: skew = -60000;
                       default: ;
            endcase
            sent = (code == 3) ? 8'h00 : b;
            st[i].pin.push_back(sent);                 // what the TB intends to put on the wire
            log_ev(i, "PIN", k, sent, $sformatf("inject=%0d", inj));
            if (flt_tap == "pinrx" && k == flt_k) b = b ^ 8'h01;   // line noise: wire != record
            if (u == 1) drv1.send(b, 8'(st[i].lcr), 16'(st[i].dl), code, skew, idle == 0 ? 1 : idle);
            else        drv2.send(b, 8'(st[i].lcr), 16'(st[i].dl), code, skew, idle == 0 ? 1 : idle);
        end
    endtask
    initial begin
        #2;
        if (active) fork
            if (rx_of[1] >= 0) run_rx(1);
            if (rx_of[2] >= 0) run_rx(2);
        join_none
    end

    // ---------------- verdict ----------------
    final if (active) begin
        int total_bad = 0;
        foreach (st[i]) begin
            automatic int mis = 0;
            automatic int nb = st[i].bus.size(), np = st[i].pin.size(), ni = st[i].data.size();
            automatic logic [7:0] mask = 8'((9'h1 << (5 + (st[i].lcr & 3))) - 1);
            automatic bit nobus = st[i].flags[7];
            if (st[i].periph < 1 || st[i].periph > 5) continue;
            if (st[i].periph >= 3) mask = 8'hFF;
            // SCL period: never FASTER than programmed (5 * (PRER+1), I2C-master spec §3.2.1; the
            // I2C bus spec bounds frequency from above). The core's clock synchronisation adds
            // the input filter/synchroniser latency to every high phase (slave_wait), so the
            // period is longer than nominal; more than 2x would mean a wrong prescaler.
            if (st[i].periph == 5 && st[i].dl != 0) begin
                $display("[SB] I2C s%0d SCL period min %0d clocks (nominal %0d, +%0d clock synchronisation)",
                         i, ipmin, st[i].dl, int'(ipmin) - int'(st[i].dl));
                if (ipmin < st[i].dl || ipmin > 2 * st[i].dl) mis++;
            end
            if (st[i].periph >= 3 && st[i].periph <= 4 && st[i].dl != 0) begin   // SCK period vs the test's expected divider
                automatic int unsigned pmin = (st[i].periph == 3) ? spmin3 : spmin4;
                automatic int unsigned pmax = (st[i].periph == 3) ? spmax3 : spmax4;
                if (pmin != st[i].dl || pmax != st[i].dl) begin
                    mis++;
                    $display("[SB] %s s%0d SCK period measured min %0d max %0d clocks, expected %0d",
                             pname(st[i].periph), i, pmin, pmax, st[i].dl);
                end
            end
            if (st[i].dir == 0) begin                           // TX: INTENT = BUS ; INTENT&mask = PIN
                if (nb != ni || np != ni) mis++;
                for (int k = 0; k < ni; k++) begin
                    if (k < nb && st[i].bus[k] != st[i].data[k]) mis++;
                    if (k < np && st[i].pin[k] != (st[i].data[k] & mask)) mis++;
                end
                mis += st[i].pin_flag_err;
            end else begin                                      // RX: PIN = INTENT (or 0 on break); BUS = PIN&mask
                // 2026-12-15 (UART finding F7): after a character with an injected framing error
                // the receiver re-synchronises like a 16550, i.e. it takes the bad stop bit as the
                // start bit of one more character. The driver leaves the line idle after it, so
                // that character is all ones. Not for an all-zero character (data and parity 0):
                // that one can still become a break and the receiver waits instead. Needs at
                // least one character time of idle line after the injected character.
                automatic logic [7:0] expb[$];
                for (int k = 0; k < ni; k++) begin
                    automatic logic [7:0] exp_pin = ((st[i].inj[k] & 8'h7F) == 3) ? 8'h00 : st[i].data[k];
                    automatic logic [7:0] lc = 8'(st[i].lcr);
                    automatic logic [7:0] dm = exp_pin & mask;
                    automatic logic par = !lc[3] ? 1'b0 : lc[5] ? ~lc[4] : lc[4] ? (^dm) : ~(^dm);
                    if (k < np && st[i].pin[k] != exp_pin) mis++;
                    expb.push_back(dm);
                    if ((st[i].inj[k] & 8'h7F) == 2 && (dm != 0 || par)) expb.push_back(mask);
                end
                if (np != ni || (!nobus && nb != expb.size())) mis++;
                // masked: for words < 8 bits the spec does not define RBR's upper bits
                if (!nobus) foreach (expb[k])
                    if (k < nb && (st[i].bus[k] & mask) != expb[k]) mis++;
            end
            total_bad += mis;
            $display("[SB] %s %s s%0d intent=%0d bus=%0d%s pin=%0d mismatch=%0d %s", pname(st[i].periph),
                     st[i].dir ? "RX" : "TX", i, ni, nb, nobus ? "(not compared)" : "", np, mis,
                     mis == 0 ? "PASS" : "FAIL");
            if (fd_log) $fdisplay(fd_log, "VERDICT s%0d mismatch=%0d", i, mis);
        end
        if (fd_log) $fclose(fd_log);
    end
endmodule
