// Unit testbench for ifu_v2b (docs/FETCH_V2_SPEC.md 4.7): the v2a testbench with the REAL I$ (vendored
// CVW cache + AHB bus interface + AHB->mem_out bridge, as cvw_icache_wrap PIPE=1 wires them) in place of
// the hand-written one-request model. Constrained-random, self-checking.
//
// Environment models
//   memory   : random halfwords; any halfword stream decodes into a valid mix of 16/32-bit instructions
//   I$       : real CVW cache (128 sets x 4 ways x 32 B lines); line refills from a mem_out responder
//              with random 2..24-cycle latency; bus errors per configured LINE (F2: the errored line is
//              invalidated, so every refill of it errors again)
//   I-MMU    : identity translation; page fault / PMA fault from the CURRENT address, PMP fault
//              REGISTERED from the previous cycle's address (the real mmu.sv timing, review blocker B1);
//              I-TLB misses on first touch of a page; garbage fault outputs while a D-side walk runs
//   walker   : I-walk on iwalk_start (sel_hptw for 2..8 cycles, optional page/access fault at the end);
//              random D-side walks (sel_hptw without an I request)
//   back end : random if_id_reg_en; branch redirects to random halfword targets; a trap redirect a
//              few cycles after a fault token is consumed
// Scoreboard: an independent model walks the memory from each redirect target and predicts every
// transferred token {pc, kind, instruction, fault}; any difference, assertion or hang fails the test.
`timescale 1ns/1ps
module tb_ifu_v2b;
    import riscv_types::*;
    localparam int MEMH = 1 << 14;                  // halfwords (32 KiB window at 0x8000_0000)
    localparam logic [63:0] BASE = 64'h8000_0000;

    logic clk = 0, reset_n = 0;
    always #5 clk = ~clk;

    int unsigned seed, ncycles, nxfer, nredir, nfault, nfhi, nstrad, nrvc, nw32, nkill, nwalkf, ndwalk, nerr, nwabort, ntrapwalk;
    initial begin
        if (!$value$plusargs("seed=%d", seed)) seed = 1;
        if (!$value$plusargs("cycles=%d", ncycles)) ncycles = 200000;
        void'($urandom(seed));
    end

    // ---------------- memory and fault maps ----------------
    logic [15:0] mem [MEMH];
    int unsigned busrate;   // bus errors per 1000 words (+busrate=N; default 2; F2-focused runs use more)
    initial if (!$value$plusargs("busrate=%d", busrate)) busrate = 2;
    logic        pg_pf [8], pg_walkf [8];            // per 4 KiB page: page fault at walk end / TLB-hit page fault
    logic        w_pmp [MEMH/2], w_pma [MEMH/2], w_bus [MEMH/2];   // per word
    function automatic int widx(logic [63:0] a); return int'((a - BASE) >> 2) % (MEMH/2); endfunction
    function automatic int hidx(logic [63:0] a); return int'((a - BASE) >> 1) % MEMH; endfunction
    function automatic int pidx(logic [63:0] a); return int'((a - BASE) >> 12) % 8; endfunction
    function automatic logic busl(logic [63:0] a); return w_bus[widx({a[63:5], 5'b0})]; endfunction   // bus error per line
    initial begin
        if (!$value$plusargs("busrate=%d", busrate)) busrate = 2;
        for (int i = 0; i < MEMH; i++) mem[i] = 16'($urandom);
        for (int i = 0; i < MEMH/2; i++) begin
            w_pmp[i] = ($urandom % 1000) < 3;  w_pma[i] = ($urandom % 1000) < 2;  w_bus[i] = ($urandom % 1000) < busrate;
        end
        for (int p = 0; p < 8; p++) begin pg_pf[p] = ($urandom % 8) == 0; pg_walkf[p] = ($urandom % 8) == 0; end
    end

    // ---------------- DUT ----------------
    logic xret_commit = 0; int xret_left = -1; int unsigned nxret, nxwait;
    logic core_halted = 0, fencei_busy = 0;  int fx_kind = 0, fx_left = 0, fx_smc = 0, fx_line = -1;  logic fx_held = 0;
    int unsigned nsfence, nfencei, nsmc, nhalt, nfik;
    logic dbg_ret = 0, trap = 0, trap_ret_mem = 0, sfencevmaM = 0, satp_wr_mem = 0, fenceiM = 0, pc_sel_mem_v = 0;
    logic [63:0] trap_pc = BASE, pc_jump_mem = BASE, dpc = BASE, trap_return_pc = BASE, pc_plus_4_mem = BASE;
    logic if_id_reg_en, if_id_reg_clr;
    logic [63:0] current_pc_if;
    logic ITLBMissF_o, ipf, iaf, hipf, hiaf, sel_hptw, iwalk_start;
    logic [63:0] iptw_vaddr_stable;
    logic icache_req, icache_ack, icache_err, icache_cstall, immu_pma_af, immu_pmp_af;
    logic [11:0] icache_nextset;  logic [31:0] icache_pa;
    logic [31:0] icache_rdata;
    logic ifu_walk_inhibit, ifu_icache_inval, trap_ret_delay;
    logic [63:0] next_pc_if1, current_pc_if1, corrected_pc_if1, current_pc_if2, corrected_pc_if2;
    logic [31:0] inst_if2_uncomp;
    logic is_comp_if2, inst_valid_if2, prv_fetch_busy;
    logic if_fault_pending_q;
    if2_id_reg_t bus;

    ifu_v2b #(.DEPTH(4)) dut (
        .clk, .reset_n, .core_running(1'b1), .core_halted, .dbg_ret, .dpc, .trap, .trap_pc,
        .trap_ret_mem, .trap_return_pc, .xret_commit, .fencei_busy, .sfencevmaM, .satp_wr_mem,
        .fenceiM, .pc_plus_4_mem, .pc_sel_mem_v, .pc_jump_mem, .if_id_reg_en, .if_id_reg_clr,
        .misa_csr_reg(64'h8000_0000_0014_1105), .current_pc_if, .ITLBMissF_o,
        .instr_page_fault_if(ipf), .immu_pma_af, .immu_pmp_af, .hptw_instr_page_fault(hipf),
        .hptw_instr_access_fault(hiaf), .sel_hptw, .iptw_vaddr_stable, .iwalk_start, .ifu_walk_inhibit,
        .icache_req, .icache_nextset, .icache_pa, .icache_cstall, .icache_ack, .icache_rdata, .icache_fetch_err_i(icache_err),
        .ifu_icache_inval,
        .trap_ret_delay, .next_pc_if1, .current_pc_if1, .corrected_pc_if1, .current_pc_if2, .corrected_pc_if2,
        .inst_if2_uncomp, .is_comp_if2, .inst_valid_if2, .if2_id_bus_i(bus),
        .prv_fetch_busy, .if_fault_pending_q);

    // reference decompressor (the unit's job is alignment; expansion is checked by verif/cosim.py)
    logic [15:0] ref_c;  logic [31:0] ref_x;
    logic [63:0] exp_pc;
    assign ref_c = mem[hidx(exp_pc)];              // settles before each check (exp_pc set a cycle earlier)
    decompressor ref_dec (.mxl_misa(1'b0), .ins_16(ref_c), .ins_32(ref_x));

    // ---------------- I-MMU, walker ----------------
    logic tlb_v [8];
    logic d_walk;  int walk_left;  logic walk_is_i, walk_fault_pf, walk_fault_af;
    logic [63:0] va_q;
    wire  [63:0] va = corrected_pc_if1;
    assign current_pc_if = va;
    assign ITLBMissF_o = !tlb_v[pidx(va)];
    // PMP: registered from the previous cycle's address (mmu.sv PmpInputReg); PMA/page fault: current
    logic pmp_q;
    wire  [63:0] immu_va = sel_hptw ? iptw_vaddr_stable : va;   // data_path hptw_pcspill
    always_ff @(posedge clk) begin va_q <= va; pmp_q <= w_pmp[widx(immu_va)]; end
    assign immu_pmp_af = pmp_q;                                      // PMP of the previous cycle's address
    assign immu_pma_af = (sel_hptw && !walk_is_i) ? 1'($urandom % 2) : (!ITLBMissF_o && w_pma[widx(va)]);
    always_comb begin
        if (sel_hptw && !walk_is_i) begin ipf = $urandom % 2; iaf = $urandom % 2; end   // D walk: garbage
        else begin
            ipf = !ITLBMissF_o && pg_pf[pidx(va)];
            iaf = pmp_q | w_pma[widx(va)];
        end
    end
    // walker request as the HPTW sees it; a trap is the walker's FlushW (reset to IDLE), so a request in a
    // trap cycle is not accepted and the IFU must see only accepted starts (data_path: ifu_iwalk_start)
    wire wreq = ITLBMissF_o && !ifu_walk_inhibit && !sel_hptw && !d_walk;
    assign iwalk_start = wreq && !trap;
    assign hipf = sel_hptw && walk_is_i && walk_left == 0 && walk_fault_pf;
    assign hiaf = sel_hptw && walk_is_i && walk_left == 0 && walk_fault_af;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            sel_hptw <= 0; walk_left <= 0; walk_is_i <= 0; d_walk <= 0;
            for (int p = 0; p < 8; p++) tlb_v[p] <= 0;
        end else if (trap) begin
            // FlushW: the walker returns to IDLE; a walk in progress is abandoned (no fault, no TLB fill)
            if (sel_hptw) nwabort++;
            sel_hptw <= 0; walk_left <= 0;
        end else if (sel_hptw) begin
            if (walk_left == 0) begin
                sel_hptw <= 0;
                if (walk_is_i && !walk_fault_pf && !walk_fault_af) tlb_v[pidx(iptw_vaddr_stable)] <= 1;
                if (walk_is_i && (walk_fault_pf | walk_fault_af)) nwalkf++;
            end else walk_left <= walk_left - 1;
        end else if (iwalk_start) begin
            sel_hptw <= 1; walk_is_i <= 1; walk_left <= 2 + $urandom % 7; iptw_vaddr_stable <= va;
            walk_fault_pf <= pg_walkf[pidx(va)] && ($urandom % 2); walk_fault_af <= ($urandom % 20) == 0;
        end else if (($urandom % 400) == 0) begin
            sel_hptw <= 1; walk_is_i <= 0; walk_left <= 2 + $urandom % 6; walk_fault_pf <= 0; walk_fault_af <= 0;
            ndwalk++;
        end
        if (sfencevmaM || ($urandom % 3000) == 0) for (int p = 0; p < 8; p++) tlb_v[p] <= 0;      // TLB flush
    end

    // fence.i invalidates of rv64imac_top/data_path: when fence.i enters MEM (fenceiM_pulse) and on the
    // drain's last cycle (fencei_icache_reinval, DRAM now holds the new code)
    logic fenceiM_q, tb_fencei_inval;
    always_ff @(posedge clk) fenceiM_q <= reset_n & fenceiM;
    assign tb_fencei_inval = (fenceiM & ~fenceiM_q) | (fencei_busy & (fx_left == 1));

    // ---------------- I$: real CVW cache + bus interface + AHB->mem_out bridge ----------------
    localparam int PA_BITS=32, LINELEN=256, NUMSETS=128, NUMWAYS=4, WORDLEN=32, LOGBWPL=2, MUXINTERVAL=32, AHBW=64;
    logic CacheCommitted, CacheStall, CacheMiss, CacheAccess;  logic [31:0] ReadDataWord;
    logic CacheBusAck, SelBusBeat; logic [1:0] BeatCount; logic [LINELEN-1:0] FetchBuffer;
    logic [1:0] CacheBusRW; logic [31:0] CacheBusAdr;
    logic [1:0] HTRANS; logic HWRITE; logic [2:0] HSIZE, HBURST; logic [31:0] HADDR;
    logic [63:0] HWDATA, HRDATA; logic [7:0] HWSTRB; logic HREADY, BusStall, BusCommitted;
    logic mo_wr, mo_rd, mo_accept, mo_ack, mo_error; logic [31:0] mo_addr; logic [255:0] mo_wdata, mo_rdata;
    cache #(.USE_SRAM(0), .CACHE_SRAMLEN(128), .PA_BITS(PA_BITS), .LINELEN(LINELEN), .NUMSETS(NUMSETS),
            .NUMWAYS(NUMWAYS), .LOGBWPL(LOGBWPL), .WORDLEN(WORDLEN), .MUXINTERVAL(MUXINTERVAL), .READ_ONLY_CACHE(1))
    icache (.clk, .reset(~reset_n), .Stall(1'b0), .FlushStage(1'b0), .CacheRW({icache_req, 1'b0}), .FlushCache(1'b0),
            .InvalidateCache(ifu_icache_inval | tb_fencei_inval), .CMOpM(4'b0), .NextSet(icache_nextset), .PAdr(icache_pa),
            .ByteMask(4'hF), .WriteData(32'h0), .CacheCommitted, .CacheStall, .ReadDataWord, .CacheMiss, .CacheAccess,
            .SelHPTW(1'b0), .CacheBusAck, .SelBusBeat, .BeatCount, .FetchBuffer, .CacheBusRW, .CacheBusAdr);
    ahbcacheinterface #(.AHBW(AHBW), .PA_BITS(PA_BITS), .LLEN(64), .BURST_EN(1), .BEATSPERLINE(4), .AHBWLOGBWPL(2),
            .LINELEN(LINELEN), .LLENPOVERAHBW(1), .READ_ONLY_CACHE(1))
    bif (.HCLK(clk), .HRESETn(reset_n), .HREADY, .HTRANS, .HWRITE, .HSIZE, .HBURST, .HRDATA, .HADDR, .HWDATA, .HWSTRB,
         .CacheBusAdr, .CacheReadDataWordM(64'h0), .CacheableOrFlushCacheM(1'b1), .Cacheable(1'b1),
         .CacheBusRW, .CacheBusAck, .FetchBuffer, .BeatCount, .SelBusBeat, .PAdr(32'h0), .WriteDataM(64'h0),
         .BusRW(2'b0), .BusAtomic(1'b0), .Funct3(3'b0), .BusCMOZero(1'b0), .Stall(1'b0), .Flush(1'b0),
         .BusStall, .BusCommitted);
    cvw_ahb_to_memout #(.AHBW(AHBW), .PA_BITS(PA_BITS), .LINELEN(LINELEN), .BEATSPERLINE(4))
    a2m (.HCLK(clk), .HRESETn(reset_n), .HTRANS, .HWRITE, .HSIZE, .HBURST, .HADDR, .HWDATA, .HWSTRB, .HREADY, .HRDATA,
         .mem_out_wr_o(mo_wr), .mem_out_rd_o(mo_rd), .mem_out_addr_o(mo_addr), .mem_out_write_data_o(mo_wdata),
         .mem_out_accept_i(mo_accept), .mem_out_ack_i(mo_ack), .mem_out_error_i(mo_error), .mem_out_read_data_i(mo_rdata));
    // mem_out responder: one line read at a time, random latency, line data from mem[], error per line
    logic mbusy; int mcnt; logic [31:0] maddr; logic [255:0] mline; int unsigned nlines;
    assign mo_accept = ~mbusy;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin mbusy <= 0; mo_ack <= 0; mo_error <= 0; end
        else begin
            mo_ack <= 0; mo_error <= 0;
            // DRAM is read when the request is accepted (the line can then be older than a later fence.i's
            // stores: the adversarial case for a refill in flight across fence.i), returned after the latency
            if (!mbusy && mo_rd) begin
                mbusy <= 1; mcnt <= 2 + $urandom % 23; maddr <= mo_addr; nlines++;
                for (int i = 0; i < 16; i++) mline[16*i +: 16] <= mem[hidx(64'({mo_addr[31:5], 5'b0}) + 64'(2*i))];
            end else if (mbusy) begin
                if (mcnt == 0) begin
                    mbusy <= 0; mo_ack <= 1; mo_error <= busl(64'({maddr[31:5], 5'b0})); mo_rdata <= mline;
                end else mcnt <= mcnt - 1;
            end
        end
    end
    // bus error of a refill, delivered with the response of the access that caused it (cvw_icache_wrap C-2)
    logic err_pend;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n)           err_pend <= 0;
        else if (mo_ack)        err_pend <= mo_error;
        else if (icache_ack)    err_pend <= 0;
    assign icache_cstall = CacheStall;
    assign icache_ack    = icache_req & ~CacheStall;
    assign icache_rdata  = ReadDataWord;
    assign icache_err    = icache_ack & err_pend;
    // F8: a cache access (and hence a refill) only for an executable translation, checked on the bus side
    always_ff @(posedge clk) if (reset_n && icache_req && w_pma[widx(64'(icache_pa))])
        $fatal(1, "seed %0d: I$ access for a PMA-faulting address %h (F8)", seed, icache_pa);

    // F2, end to end: a line whose refill errored must never be hit again (only refetched through a new refill)
    bit errored_line [logic [26:0]];  logic miss_seen;  int unsigned nerr_redir = 0;
    always_ff @(posedge clk) begin
        if (!reset_n) miss_seen <= 0;
        else if (icache_ack) miss_seen <= 0;
        else if (icache_req && CacheStall) miss_seen <= 1;
        if (reset_n && icache_ack) begin
            if (errored_line.exists(icache_pa[31:5]) && !miss_seen && !CacheStall)
                $fatal(1, "seed %0d: I$ hit on line %h whose refill errored (F2)", seed, {icache_pa[31:5], 5'b0});
            if (icache_err) begin errored_line[icache_pa[31:5]] = 1; if (dut.redirect_any) nerr_redir++; end
            else if (miss_seen) errored_line.delete(icache_pa[31:5]);
        end
    end

    // ---------------- back end, redirects, scoreboard ----------------
    logic exp_stopped;  int trap_in;  logic stall_hold;
    always_comb begin
        if_id_reg_en = !stall_hold;
        if_id_reg_clr = pc_sel_mem_v | trap | trap_ret_mem | dbg_ret | sfencevmaM | satp_wr_mem | fenceiM;   // controller: every redirect kind clears IF/ID
    end
    task automatic predict(input logic [63:0] pc, output logic [31:0] inst, output logic comp,
                           output logic f, output logic fpf, output logic faf, output logic fhi);
        logic [15:0] h;  int wi;
        wi = widx(pc); h = mem[hidx(pc)];
        f = 0; fpf = 0; faf = 0; fhi = 0; comp = 0; inst = 0;
        // a word is faulty if its fetch would fault: page fault on the page, PMP/PMA, bus error (per line), walk fault
        fpf = pg_pf[pidx(pc)] || pg_walkf_hit(pc); faf = w_pmp[wi] | w_pma[wi] | busl(pc);
        if (fpf | faf) begin f = 1; return; end
        if (h[1:0] != 2'b11) begin comp = 1; inst = ref_x; return; end
        wi = widx(pc + 2);
        if (pc[1] && (pg_pf[pidx(pc + 2)] || pg_walkf_hit(pc + 2) || w_pmp[wi] || w_pma[wi] || busl(pc + 2))) begin
            f = 1; fhi = 1; fpf = pg_pf[pidx(pc + 2)] || pg_walkf_hit(pc + 2); faf = w_pmp[wi] | w_pma[wi] | busl(pc + 2); return;
        end
        inst = {mem[hidx(pc + 2)], h};
    endtask
    // walk faults are random per walk, so a predicted "clean" word may still fault through the walker:
    // the scoreboard accepts a walker fault token wherever the DUT reports one (checked against the
    // walker's record below); everything else must match exactly.
    function automatic logic pg_walkf_hit(logic [63:0] a); return 1'b0; endfunction

    // walker faults: written only here; the checker compares a count with what it has consumed
    logic [63:0] last_walk_fault_va;  int unsigned walk_fault_cnt = 0;
    always_ff @(posedge clk) if (hipf | hiaf) begin walk_fault_cnt <= walk_fault_cnt + 1; last_walk_fault_va <= iptw_vaddr_stable; end

    initial begin
        logic [31:0] e_inst; logic e_comp, e_f, e_pf, e_af, e_fhi;
        int unsigned wf_used = 0;  logic last_walk_fault;
        stall_hold = 0; exp_pc = BASE; exp_stopped = 0; trap_in = -1;
        repeat (5) @(posedge clk);
        reset_n = 1;
        // the first stream starts at the reset vector: drive a trap redirect to BASE to begin
        @(negedge clk); trap = 1; trap_pc = BASE; @(negedge clk); trap = 0; exp_pc = BASE;
        for (int c = 0; c < ncycles; c++) begin
            @(negedge clk);
            // drop last cycle's redirect pulses
            pc_sel_mem_v = 0; trap = 0; trap_ret_mem = 0; xret_commit = 0;
            sfencevmaM = 0; satp_wr_mem = 0; dbg_ret = 0;
            // episodes during which the back end is frozen (no other redirects in the real core):
            // 1 sfence.vma / satp write in MEM, 2 fence.i (in MEM, then the D$ drain = fencei_busy; the new
            // code reaches DRAM at a random drain cycle), 3 debug halt (ends with a debug resume, dbg_ret)
            if (fx_left > 0) begin
                stall_hold = 1; fx_left--;
                case (fx_kind)
                    1: if (fx_held) begin sfencevmaM = (pc_plus_4_mem[3]); satp_wr_mem = ~pc_plus_4_mem[3]; end
                    2: begin
                        fenceiM = fx_held; fencei_busy = 1;
                        if (fx_left == fx_smc) begin   // self-modifying code: the stores' data reaches DRAM now
                            for (int k = 0; k < 64; k++) mem[$urandom % MEMH] = 16'($urandom);
                            if (fx_line >= 0) for (int k = 0; k < 16; k++) mem[fx_line + k] = 16'($urandom);
                            nsmc++;
                        end
                        if (fx_left == 0) begin fenceiM = 0; fencei_busy = 0; end
                    end
                    3: if (fx_left == 0) begin
                        core_halted = 0; dbg_ret = 1; dpc = BASE + 64'(($urandom % (MEMH - 64)) & ~32'h1);
                        exp_pc = dpc; exp_stopped = 0; nredir++;
                    end
                    default: ;
                endcase
                #1;
                if (dut.commit && (fenceiM | fencei_busy | sfencevmaM | satp_wr_mem | core_halted)) $fatal(1, "seed %0d: I$ access during a barrier/halt episode (kind %0d)", seed, fx_kind);
                continue;
            end
            fenceiM = 0; fencei_busy = 0;
            if (trap_in < 0 && xret_left < 0 && ($urandom % 250) == 0) begin
                fx_kind = 1 + $urandom % 3; fx_held = $urandom % 2; pc_plus_4_mem = BASE + 64'(($urandom % (MEMH - 64)) & ~32'h1);
                if (fx_kind == 3) begin core_halted = 1; fx_left = 1 + $urandom % 30; nhalt++; end
                else begin
                    exp_pc = pc_plus_4_mem; exp_stopped = 0; nredir++;
                    if (fx_kind == 1) begin
                        if (pc_plus_4_mem[3]) sfencevmaM = 1; else satp_wr_mem = 1;
                        fx_left = $urandom % 3; nsfence++;
                    end else begin
                        fenceiM = 1; fx_left = 2 + $urandom % 25; fx_smc = 1 + $urandom % (fx_left - 1); nfencei++;   // DRAM updated in a busy cycle
                        fx_line = -1;
                        if (dut.c_v && CacheStall && ($urandom % 2) == 0) begin
                            // a refill in flight across the fence (it may have read DRAM before the stores),
                            // a short drain, new code in exactly that line, and the fence returns to it
                            fx_left = 2; fx_smc = 1; fx_line = int'(hidx({dut.c_va[63:5], 5'b0}));
                            pc_plus_4_mem = dut.c_va + (dut.c_half ? 64'd2 : 64'd0); exp_pc = pc_plus_4_mem; nfik++;
                        end
                    end
                end
                stall_hold = 1;
                #1;
                continue;
            end
            // an outstanding xRET retires after its random delay (older divide / miss in the model)
            if (xret_left == 0) begin xret_commit = 1; xret_left = -1; end
            else if (xret_left > 0) begin xret_left--; nxwait++; end
            stall_hold = ($urandom % 4) == 0;
            // random branch redirect, or the trap following a delivered fault
            if (trap_in == 0) begin
                trap = 1; trap_pc = BASE + 64'(($urandom % (MEMH - 64)) & ~32'h1); trap_in = -1;
                xret_left = -1;
                exp_pc = trap_pc; exp_stopped = 0; nredir++;
            end else if (trap_in > 0) trap_in--;
            else if (xret_left < 0 && icache_err && ($urandom % 2) == 0) begin
                // F2 corner (final review, Codex B1): a redirect exactly when an errored refill completes,
                // back to the errored word itself, so a surviving line would be hit at once
                pc_sel_mem_v = 1; pc_jump_mem = dut.c_va + (dut.c_half ? 64'd2 : 64'd0);
                exp_pc = pc_jump_mem; exp_stopped = 0; nredir++; nkill++;
            end
            else if (xret_left < 0 && ($urandom % 200) == 0) begin
                // mret/sret: redirect from MEM now, retirement (privilege change) 0..40 cycles later
                trap_ret_mem = 1; trap_return_pc = BASE + 64'(($urandom % (MEMH - 64)) & ~32'h1);
                exp_pc = trap_return_pc; exp_stopped = 0; nredir++; nxret++; xret_left = $urandom % 41;
            end
            else if (($urandom % 150) == 0) begin
                // asynchronous trap (interrupt-like) at any time, including during walks and I-TLB misses
                trap = 1; trap_pc = BASE + 64'(($urandom % (MEMH - 64)) & ~32'h1);
                exp_pc = trap_pc; exp_stopped = 0; nredir++; if (sel_hptw | wreq) ntrapwalk++;
                xret_left = -1;
            end
            else if (xret_left < 0 && ($urandom % 60) == 0) begin
                pc_sel_mem_v = 1; pc_jump_mem = BASE + 64'(($urandom % (MEMH - 64)) * 2 % (MEMH * 2 - 128));
                exp_pc = pc_jump_mem; exp_stopped = 0; nredir++;
                if (dut.c_v) nkill++;
            end
            #1;
            // an xRET waiting to retire: no fetch request and no walk (privilege not yet changed)
            // v2b: a C access committed before the xRET may finish (killed); no NEW access or walk may start
            if (xret_left >= 0 && !trap_ret_mem && (dut.commit || iwalk_start))
                $fatal(1, "seed %0d: fetch activity before the xRET retired (commit=%b walk=%b)", seed, dut.commit, iwalk_start);
            // check this cycle's transfer
            if (inst_valid_if2 && if_id_reg_en && !if_id_reg_clr) begin
                nxfer++;
                if (exp_stopped) $fatal(1, "seed %0d: transfer after a fault token, pc %h", seed, bus.current_pc);
                if (bus.current_pc !== exp_pc) $fatal(1, "seed %0d: pc %h expected %h", seed, bus.current_pc, exp_pc);
                predict(exp_pc, e_inst, e_comp, e_f, e_pf, e_af, e_fhi);
                last_walk_fault = (walk_fault_cnt != wf_used);
                if (bus.final_instr_pf | bus.final_instr_af) begin
                    // a fault token: predicted, or a walker fault for this or the next word
                    if (!e_f && !(last_walk_fault && (last_walk_fault_va[63:12] == exp_pc[63:12] ||
                                                      last_walk_fault_va[63:12] == (exp_pc + 2) >> 12)))
                        $fatal(1, "seed %0d: unexpected fault token at %h (pf %b af %b)", seed, exp_pc,
                               bus.final_instr_pf, bus.final_instr_af);
                    if (e_f && !last_walk_fault && ({bus.final_instr_pf, bus.final_instr_af} !== {e_pf, e_af}) &&
                        !(e_pf && bus.final_instr_pf))
                        $fatal(1, "seed %0d: fault kind at %h: got pf %b af %b expected pf %b af %b", seed,
                               exp_pc, bus.final_instr_pf, bus.final_instr_af, e_pf, e_af);
                    // F7: second-half flag (tval = pc+2) exactly when the first parcel was fetched cleanly
                    if (e_f && !last_walk_fault && bus.final_instr_fhi !== e_fhi)
                        $fatal(1, "seed %0d: fault half at %h: got fhi %b expected %b", seed, exp_pc, bus.final_instr_fhi, e_fhi);
                    if (bus.final_instr_fhi && !exp_pc[1])
                        $fatal(1, "seed %0d: fhi on a word-aligned instruction at %h", seed, exp_pc);
                    nfhi += bus.final_instr_fhi;
                    nfault++; exp_stopped = 1; trap_in = 2 + $urandom % 6; wf_used = walk_fault_cnt;
                end else begin
                    if (e_f) $fatal(1, "seed %0d: missing fault at %h (pg_pf %b pmp %b pma %b bus %b; +2: pg_pf %b pmp %b pma %b bus %b; h=%h)",
                                    seed, exp_pc, pg_pf[pidx(exp_pc)], w_pmp[widx(exp_pc)], w_pma[widx(exp_pc)], w_bus[widx(exp_pc)],
                                    pg_pf[pidx(exp_pc+2)], w_pmp[widx(exp_pc+2)], w_pma[widx(exp_pc+2)], w_bus[widx(exp_pc+2)], mem[hidx(exp_pc)]);
                    if (bus.inst !== e_inst || is_comp_if2 !== e_comp)
                        $fatal(1, "seed %0d: inst at %h: got %h/%b expected %h/%b", seed, exp_pc, bus.inst,
                               is_comp_if2, e_inst, e_comp);
                    if (bus.pc_plus_4 !== exp_pc + (e_comp ? 2 : 4)) $fatal(1, "seed %0d: pc_next at %h", seed, exp_pc);
                    if (e_comp) nrvc++; else begin nw32++; if (exp_pc[1]) nstrad++; end
                    exp_pc = exp_pc + (e_comp ? 2 : 4);
                end
            end
            if (icache_ack && icache_err) nerr++;
        end
        $display("PASS seed %0d: %0d cycles, %0d transfers (%0d RVC, %0d 32-bit, %0d straddling), %0d redirects (%0d with a request in flight), %0d fault tokens (%0d second-half), %0d walker faults, %0d D-walks, %0d bus errors (%0d with a redirect, %0d line refills), %0d traps during walk/miss (%0d walks aborted), %0d xRETs (%0d wait cycles), %0d sfence/satp, %0d fence.i (%0d with new code, %0d across a refill), %0d debug halts",
                 seed, ncycles, nxfer, nrvc, nw32, nstrad, nredir, nkill, nfault, nfhi, nwalkf, ndwalk, nerr, nerr_redir, nlines, ntrapwalk, nwabort, nxret, nxwait, nsfence, nfencei, nsmc, nfik, nhalt);
        $finish;
    end
    // optional event trace (+trace): request/check/data/push of the unit
    bit trc; initial trc = $test$plusargs("trace");
    always_ff @(posedge clk) if (trc && reset_n) begin
        if (dut.commit)   $display("%0t COMMIT fva=%h pa=%h pf=%b pma=%b", $time, dut.fva, current_pc_if, ipf, immu_pma_af);
        if (dut.c_done)   $display("%0t CDONE  c_va=%h killed=%b rw=%b pmp=%b err=%b", $time, dut.c_va, dut.c_killed, dut.c_rw, dut.c_pmp_e, icache_err);
        if (dut.push)     $display("%0t PUSH   va=%h pf=%b af=%b c=%b wk=%b", $time, dut.push_va, dut.push_pf, dut.push_af, dut.c_push, dut.wk_fault);
        if (pc_sel_mem_v | trap) $display("%0t REDIR  %h", $time, pc_sel_mem_v ? pc_jump_mem : trap_pc);
    end
    // liveness: something must transfer within a bounded time unless stopped by a fault
    int idle;
    always_ff @(posedge clk) begin
        if (!reset_n || (inst_valid_if2 && if_id_reg_en) || exp_stopped) idle <= 0;
        else idle <= idle + 1;
        if (idle > 2000) $fatal(1, "seed %0d: no progress for 2000 cycles at expected pc %h", seed, exp_pc);
    end
endmodule
