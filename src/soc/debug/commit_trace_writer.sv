// =============================================================================
// commit_trace_writer.sv                                         (DEBUG-ONLY)
// -----------------------------------------------------------------------------
// DRAM-backed "flight recorder" for the Concordia-2 Y2 RV64IMAC core.
//
// PURPOSE
//   Capture EVERY retired instruction's architectural result on silicon and
//   stream it, uncached, into a reserved DRAM circular buffer so the whole
//   window (millions of retires) can be dumped over JTAG and PC-anchored-diffed
//   against a Spike golden trace (scripts_commit/compare_commit.py). This finds
//   the FIRST instruction whose silicon rd write-back diverges from golden —
//   i.e. the exact instruction where the intermittent 64-bit-read tear occurs.
//   It is a 2-million-deep DRAM ILA, replacing the ~1-4 K BRAM ILA window.
//
// SOURCE TAPS (soc_top.sv CT_CLEAN_PROBE block, one core_clk after commit):
//   dbg_ct_valid, dbg_ct_pc[63:0], dbg_ct_data[63:0] (rd wdata),
//   dbg_ct_ldcache[63:0] (raw mem_rdata), dbg_ct_rd[4:0], dbg_ct_fun3[2:0],
//   dbg_ct_lddrop, dbg_ct_wbdrop.  (soc_top.sv:624-646)
//
// RECORD  (32 bytes = 4 x 64-bit AXI beats, power-of-2 for shift addressing):
//   beat0 = pc[63:0]
//   beat1 = wdata[63:0]         (architectural rd write value)
//   beat2 = ldcache[63:0]       (raw load-return beat; the torn value lands here)
//   beat3 = { seq[31:0], meta[31:0] }
//           meta = { 21'b0, is_trig, wbdrop, lddrop, fun3[2:0], rd[4:0] }
//   NOTE: the 32-bit instruction word is NOT in the CT_CLEAN_PROBE tap set; it
//   is reconstructed off-board from the PC via the golden ELF disassembly
//   (PC-anchored compare already needs the ELF). Add a dbg_ct_instr tap if a
//   self-contained instr word is later required.
//
// WRITE PATH (uncached, L2-bypass):
//   A write-only AXI4 master (32-bit addr, 64-bit data) that must be attached
//   to the axi_intercon crossbar as an additional master routed to the RAM
//   slave (idx 1, 0x80000000..0x88000000). It bypasses the L2 cache exactly
//   like the existing uncached "sb" master, so (a) the JTAG dump reads coherent
//   DRAM and (b) the writer never pollutes the L2/dcache read path under hunt.
//   It still crosses the axi_cdc RAM port (all DRAM traffic does; that CDC is
//   timing-met / refuted as the bug per agent memory), which is unavoidable and
//   is the perturbation source analysed in the design doc.
//
// BACKPRESSURE: a small capture FIFO absorbs commit bursts. On FIFO-full a
//   record is DROPPED and drop_count++ (never stall the core — stalling would
//   perturb timing far worse than a counted gap). The dump is thus gap-annotated.
//
// STATUS: the live pointers are mirrored to a 32-byte DRAM header at TRACE_BASE
//   so the off-board coordinator reads progress with a single JTAG DRAM read
//   (no extra debug-CSR read path needed). Header is flushed periodically and
//   on freeze.
//
// TRIGGER / FREEZE (flight-recorder mode): free-run and wrap the ring; when a
//   trigger fires (hi-word drop detector, PC match, or external), keep writing
//   POST_TRIG_RECORDS more, then FREEZE the pointer. This preserves the
//   pre-trigger history AND a post-trigger window, and needs only ONE
//   halt+dump — critical because the FT2232H JTAG link degrades after 1-2
//   active sessions. Set TRIG_EN=0 for pure free-run (dump on periodic halt).
//
// DEBUG-ONLY: instantiated under `ifdef CT_TRACE_WRITER (default OFF; not set by
//   any production tcl). Listed in TEMPORARY_FPGA_CHANGES.md; must be reverted
//   before a production bitstream. Requires CT_CLEAN_PROBE for the taps.
// =============================================================================

`ifndef COMMIT_TRACE_WRITER_SV
`define COMMIT_TRACE_WRITER_SV

module commit_trace_writer #(
    // ---- Reserved DRAM region — MUST match the DTS reserved-memory node
    //      (0x84000000..0x86000000, 32 MB, no-map) in my-soc.dts. Header at
    //      TRACE_BASE (4 KB), ring data from DATA_BASE to the 0x86000000 end.
    parameter logic [31:0] TRACE_BASE  = 32'h8400_0000, // 32B status header
    parameter logic [31:0] DATA_BASE   = 32'h8400_1000, // ring data start (4K after header)
    parameter logic [31:0] RING_BYTES  = 32'h01FF_F000, // 0x84001000..0x86000000 (32 MB - 4 KB)
                                                        // = 1,048,448 x 32B records
    // ---- Record / FIFO geometry
    parameter int unsigned REC_BYTES   = 32,
    parameter int unsigned FIFO_DEPTH  = 256,           // ~1 BRAM36 (256 x 256b)
    // ---- AXI write engine: max in-flight single-beat writes (xbar MaxMstTrans=10)
    parameter int unsigned OUTSTANDING_MAX = 8,
    // ---- Trigger / freeze
    parameter bit          TRIG_EN         = 1'b1,      // 0 = pure free-run flight recorder
    parameter bit          TRIG_ON_LDDROP  = 1'b1,      // freeze-arm on load hi-word drop
    parameter bit          TRIG_ON_WBDROP  = 1'b1,      // freeze-arm on writeback hi-word drop
    parameter bit          TRIG_PC_EN      = 1'b0,
    parameter logic [63:0] TRIG_PC         = 64'h0,
    parameter int unsigned POST_TRIG_RECORDS = 1_000_000, // keep this many after trigger
    parameter int unsigned HDR_FLUSH_EVERY   = 65536,     // header mirror cadence (records)
    // ---- Low-footprint capture (2026-07-20): the every-commit recorder's DRAM
    // traffic PERTURBS the timing-sensitive bug (Heisenbug, control boots confirmed).
    // RECORD_DROPS_ONLY=1 pushes a record ONLY on a hiword-drop (ct_lddrop|ct_wbdrop),
    // cutting ~91% of DRAM writes. CAVEAT: hiword_drop only fires on 0x00000000_8xxxxxxx
    // (bit31 set) so it catches upper-word-zeroed kernel-VA tears but MISSES adjacent-byte
    // tears with bit31 clear (e.g. the 0x200000e8-class). Use for the hiword-tear class.
    parameter bit          RECORD_DROPS_ONLY = 1'b0,
    // 2026-07-20 non-canonical value detector: legit RV64 values are always
    // sign-extended (upper32 == 0x00000000 or 0xffffffff). A torn value with a
    // GARBAGE upper word (e.g. the 0xdd74d184a00000e8 console-flush fn-ptr crash)
    // is NON-canonical -> caught here, unlike hiword_drop which only sees upper==0.
    // Near-zero traffic (only true garbage tears + rare legit 64b data) -> reaches
    // the crash without perturbing. Combined with RECORD_DROPS_ONLY via OR.
    parameter bit          RECORD_NONCANON   = 1'b0,
    // 2026-07-20 PC-range gate: the corruption returns ADJACENT VALID (canonical)
    // data -> no value detector catches it. Capture EVERY commit whose PC is in a
    // target region (value-independent). Near-zero overall traffic (a small function
    // run once) -> does not perturb -> reaches the crash + captures the failing load.
    parameter bit          RECORD_PC_RANGE   = 1'b0,
    parameter logic [63:0] PC_LO1 = 64'h0, parameter logic [63:0] PC_HI1 = 64'h0,
    parameter logic [63:0] PC_LO2 = 64'h0, parameter logic [63:0] PC_HI2 = 64'h0,
    // ---- Multi-stage capture: number of extra boundary sources (CT_MULTISRC)
    parameter int unsigned NSRC = 5
)(
    input  logic        clk,        // core_clk
    input  logic        reset_n,

    // ---- Commit taps (dbg_ct_* from soc_top CT_CLEAN_PROBE) --------------
    input  logic        ct_valid,
    input  logic [63:0] ct_pc,
    input  logic [63:0] ct_data,
    input  logic [63:0] ct_ldcache,
    input  logic [4:0]  ct_rd,
    input  logic [2:0]  ct_fun3,
    input  logic        ct_lddrop,
    input  logic        ct_wbdrop,

    // ---- Runtime control (tie to constants or a debug-CSR/shadow) --------
    input  logic        arm,        // 1 = capture enabled (default high)
    input  logic        trig_ext,   // external freeze-arm pulse (e.g. fatal-trap net)
    input  logic        halted_i,   // 2026-09-07 fix12b: core halted by the DM (JTAG load) -> hold the wedge counter

`ifdef CT_MULTISRC
    // ================================================================
    // MULTI-STAGE CAPTURE SOURCES (2026-08-01, user directive: capture the
    // COMPLETE bridge->cache->core path, find the stage where output != input).
    // Each boundary presents a 1-cycle {en,pc/addr,value,aux} tuple; a per-source
    // skid holds a pulse until the round-robin arbiter services it (so a collision
    // with the commit stream drops nothing silently -- it waits one cycle).
    // src_id (below) is embedded in the record meta so the host demuxes by stage.
    //   NSRC sources beyond the base commit stream (which is src_id 0 = stage G).
    //   Convention (soc_top wiring): 1=C(cache-out) 2=E(ROB-in) 3=B(bridge-out)
    //                                4=D(I-fetch)   5=F(forwarding)
    // ================================================================
    input  logic [NSRC-1:0]        s_en,     // per-source valid pulse
    input  logic [NSRC-1:0][63:0]  s_pc,     // per-source PC or (for B) line/effective address
    input  logic [NSRC-1:0][63:0]  s_val,    // per-source captured VALUE (the datum to compare)
    input  logic [NSRC-1:0][31:0]  s_aux,    // per-source aux {rd/fun3/beat_idx/rob_id ...}
`endif

    // ---- Write-only AXI4 master -> axi_intercon (routes to RAM slave) ----
    output logic [3:0]  m_awid,
    output logic [31:0] m_awaddr,
    output logic [7:0]  m_awlen,
    output logic [2:0]  m_awsize,
    output logic [1:0]  m_awburst,
    output logic        m_awvalid,
    input  logic        m_awready,
    output logic [63:0] m_wdata,
    output logic [7:0]  m_wstrb,
    output logic        m_wlast,
    output logic        m_wvalid,
    input  logic        m_wready,
    input  logic [1:0]  m_bresp,
    input  logic        m_bvalid,
    output logic        m_bready,

    // ---- Status (also mirrored to DRAM header) --------------------------
    output logic [31:0] o_write_ptr,       // byte offset within ring
    output logic [63:0] o_records_written,
    output logic [31:0] o_drop_count,
    output logic        o_frozen
);

    localparam int unsigned REC_BEATS = REC_BYTES/8; // 4

    // =====================================================================
    // 1. Trigger / freeze control
    // =====================================================================
    logic        frozen_q;
    logic        trig_seen_q;
    logic [31:0] post_cnt_q;
`ifdef CT_FREEZE_ON_WEDGE
    // ~1.7s of no accepted records at ~10 MHz core_clk before the wedge-freeze fires.
    logic [23:0] wedge_cnt_q;
    // 2026-08-10: "the recorder has been live at least once", so a quiet period during
    // early boot (before the first record) can never be mistaken for a wedge.
    logic        seen_any_q;
`endif

    wire trig_now = TRIG_EN & (
                      (TRIG_ON_LDDROP & ct_valid & ct_lddrop) |
                      (TRIG_ON_WBDROP & ct_valid & ct_wbdrop) |
                      (TRIG_PC_EN     & ct_valid & (ct_pc == TRIG_PC)) |
                       trig_ext );

    wire capturing = arm & ~frozen_q;

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            frozen_q    <= 1'b0;
            trig_seen_q <= 1'b0;
            post_cnt_q  <= '0;
`ifdef CT_FREEZE_ON_WEDGE
            wedge_cnt_q <= '0;
            seen_any_q  <= 1'b0;
`endif
        end else begin
            if (trig_now && !trig_seen_q) begin
                trig_seen_q <= 1'b1;
                post_cnt_q  <= POST_TRIG_RECORDS[31:0];
            end
            // count down on each ACCEPTED record after the trigger
            if (trig_seen_q && !frozen_q && fifo_push) begin
                if (post_cnt_q == 32'd0) frozen_q <= 1'b1;
                else                     post_cnt_q <= post_cnt_q - 32'd1;
            end
`ifdef CT_FREEZE_ON_WEDGE
            // ⭐ 2026-08-08 (cycle 48). The countdown above is in ACCEPTED RECORDS, but the
            // failure under investigation WEDGES THE CORE: once the trigger fires, commits stop,
            // fifo_push stops, post_cnt_q never reaches 0, and frozen_q NEVER SETS even though
            // trig_seen_q did. That is why FR5 and cycle 47 both returned a full ring with
            // CTW_FROZEN=0 -- the recorder can only freeze on a fault the core SURVIVES (it
            // worked for the interrupt-EPC bug because the core kept running).
            // FIX: a cycle-based fallback. If the trigger has fired and NO record has been
            // accepted for CT_WEDGE_CYCLES, freeze anyway. Any progress rearms the watchdog, so
            // a healthy post-trigger run still takes the record-count path above.
            // ⭐⭐ 2026-08-10 (cycle 48b) — THE INVERSION FIX. The version above gated the
            // wedge-freeze on `trig_seen_q`, i.e. on CT_TRIG_NONCANON having fired. But the
            // failure this instrument exists to catch WEDGES THE CORE WITHOUT FAULTING:
            // cycle 47's ring was decoded on 2026-08-10 and contains 520,058 commits with
            // ZERO non-canonical PCs and is_trig=0 on every record -- the trigger never fired,
            // and with POST_TRIG_RECORDS=256 it would have frozen instantly had it. So the
            // freeze was gated on a precondition that never occurs, and c48-as-built would
            // have reproduced c47 exactly. The wedge IS the event; it needs no fault.
            if (fifo_push)          seen_any_q <= 1'b1;
            if (frozen_q || fifo_push) wedge_cnt_q <= '0;
            else if (~&wedge_cnt_q && !halted_i) wedge_cnt_q <= wedge_cnt_q + 1'b1;   // fix12b: a DM halt is not a wedge
            // freeze when a LIVE record stream goes dead -- trigger or no trigger
            if (seen_any_q && !frozen_q && (&wedge_cnt_q)) frozen_q <= 1'b1;
`endif
        end
    end

    // =====================================================================
    // 2. Record assembly + capture FIFO (drop-on-full)
    // =====================================================================
    localparam int unsigned RW = REC_BYTES*8; // 256
    logic [RW-1:0] rec_w;
    logic [31:0]   seq_q;

    // meta = { src_id[3:0], is_trig, wbdrop, lddrop, fun3[2:0], rd[4:0] } (top nibble
    // = source id; 0 = commit stream = stage G, backward-compatible with the old
    // {21'b0,is_trig,...} layout since src_id 0 zeroes the top nibble). rec_w is
    // assigned BELOW, after the source arbiter, so the commit stream and the
    // multi-stage boundary sources share one 32B record format.
    wire [31:0] meta_w = { 21'b0, (trig_now & ~trig_seen_q),
                           ct_wbdrop, ct_lddrop, ct_fun3, ct_rd };

    // ---- simple sync FIFO (BRAM-inferred) --------------------------------
    localparam int unsigned AW_FIFO = $clog2(FIFO_DEPTH);
    (* ram_style = "block" *) logic [RW-1:0] fifo_mem [0:FIFO_DEPTH-1];
    logic [AW_FIFO:0] wr_ptr_q, rd_ptr_q; // extra MSB for full/empty
    wire fifo_empty = (wr_ptr_q == rd_ptr_q);
    wire fifo_full  = (wr_ptr_q[AW_FIFO] != rd_ptr_q[AW_FIFO]) &&
                      (wr_ptr_q[AW_FIFO-1:0] == rd_ptr_q[AW_FIFO-1:0]);

    // non-canonical (sv39): a valid RV64 sv39 address/value is sign-extended from
    // bit 38 -> bits[63:38] are ALL-0 (phys / low VA) or ALL-1 (high kernel VA/linear
    // map like 0xffffffd8...). A torn pointer with a GARBAGE upper word (e.g.
    // 0xdd74d184a00000e8) has bits[63:38] mixed -> flagged. (The earlier bit-31 check
    // was WRONG: it flagged valid 0xffffffd8... linear-map addrs, firing 2.1M times.)
    wire ct_noncanon = ~( (&ct_data[63:38]) | (~(|ct_data[63:38])) );
    wire ct_in_pc_range = ((ct_pc >= PC_LO1) & (ct_pc <= PC_HI1)) |
                          ((ct_pc >= PC_LO2) & (ct_pc <= PC_HI2));
    // Independent selectors: if NONE enabled -> capture everything; else OR of the
    // enabled ones. Lets PC-range be captured alone (no hiword-drop M-mode noise).
    wire no_selector = ~(RECORD_DROPS_ONLY | RECORD_NONCANON | RECORD_PC_RANGE);
    // commit stream (stage G) wants to push this cycle
    wire g_want = ct_valid & capturing &
                  ( no_selector
                  | (RECORD_DROPS_ONLY & (ct_lddrop | ct_wbdrop))
                  | (RECORD_NONCANON   & ct_noncanon)
                  | (RECORD_PC_RANGE   & ct_in_pc_range) );
    wire fifo_pop;                             // driven by write engine

`ifdef CT_MULTISRC
    // ================================================================
    // Multi-stage source arbiter (fixed priority: commit G, then extras 0..NSRC-1).
    // Each extra source pulses s_en[k]; a 1-deep skid holds it until served so a
    // collision with the commit stream is DEFERRED, not lost. One record/cycle.
    // Record format is shared: {pc/addr, value, value2, {seq, meta}} with
    // meta[31:28]=src_id (0=G commit; 1..NSRC=extra boundary source).
    // ================================================================
    logic [NSRC-1:0] skid_occ;
    logic [63:0]     skid_pc  [NSRC];
    logic [63:0]     skid_val [NSRC];
    logic [31:0]     skid_aux [NSRC];
    logic [NSRC-1:0] serve_ex;
    logic            serve_g;
    logic [31:0]     src_drop_q;

    always_comb begin
        logic found;
        serve_g = 1'b0; serve_ex = '0; found = 1'b0;
        if (~fifo_full) begin
            if (g_want) serve_g = 1'b1;                 // commit highest priority
            else for (int k = 0; k < NSRC; k++)
                if (skid_occ[k] && !found) begin serve_ex[k] = 1'b1; found = 1'b1; end
        end
    end
    wire want_push = g_want | (|skid_occ);
    wire fifo_push = serve_g | (|serve_ex);             // exactly one served (implies ~fifo_full)

    genvar gk;
    generate for (gk = 0; gk < NSRC; gk++) begin : g_skid
        always_ff @(posedge clk or negedge reset_n) begin
            if (!reset_n) begin
                skid_occ[gk] <= 1'b0; skid_pc[gk] <= '0; skid_val[gk] <= '0; skid_aux[gk] <= '0;
            end else if (s_en[gk] & capturing & (~skid_occ[gk] | serve_ex[gk])) begin
                skid_occ[gk] <= 1'b1;                    // latch new pulse (skid free or freed this cycle)
                skid_pc[gk]  <= s_pc[gk];
                skid_val[gk] <= s_val[gk];
                skid_aux[gk] <= s_aux[gk];
            end else if (serve_ex[gk]) begin
                skid_occ[gk] <= 1'b0;                    // served, no new pulse -> free
            end
        end
    end endgenerate

    always_ff @(posedge clk or negedge reset_n) begin
        logic [31:0] ndrop;
        if (!reset_n) src_drop_q <= '0;
        else begin
            ndrop = '0;
            for (int di = 0; di < NSRC; di++)
                if (s_en[di] & capturing & skid_occ[di] & ~serve_ex[di]) ndrop = ndrop + 32'd1;
            src_drop_q <= src_drop_q + ndrop;
        end
    end

    // winner -> record fields (default = commit stream G)
    logic [63:0] win_pc, win_val, win_val2;
    logic [10:0] win_metalow;   // {is_trig, wbdrop, lddrop, fun3[2:0], rd[4:0]} for G; {is_trig, aux[9:0]} for extras
    logic [3:0]  win_id;
    always_comb begin
        win_pc = ct_pc; win_val = ct_data; win_val2 = ct_ldcache;
        win_metalow = { ct_wbdrop, ct_lddrop, ct_fun3, ct_rd };   // 10 bits; is_trig prepended below
        win_id  = 4'd0;
        for (int k = 0; k < NSRC; k++)
            if (serve_ex[k]) begin
                win_pc      = skid_pc [k];
                win_val     = skid_val[k];
                win_val2    = 64'd0;
                win_metalow = skid_aux[k][9:0];                  // 10 bits of extra aux
                win_id      = 4'(k + 1);
            end
    end
    wire [31:0] mmeta = { win_id, 17'b0, (trig_now & ~trig_seen_q), win_metalow[9:0] };
    always_comb begin
        rec_w[63:0]    = win_pc;
        rec_w[127:64]  = win_val;
        rec_w[191:128] = win_val2;
        rec_w[255:192] = { seq_q, mmeta };
    end
`else
    // single-source (commit stream) — original behavior, exact old record format
    wire want_push = g_want;
    wire fifo_push = want_push & ~fifo_full;   // accepted this cycle
    always_comb begin
        rec_w[63:0]    = ct_pc;
        rec_w[127:64]  = ct_data;
        rec_w[191:128] = ct_ldcache;
        rec_w[255:192] = { seq_q, meta_w };
    end
`endif

    // Pointers/seq carry the async reset. The FIFO MEMORY must NOT be in an
    // async-reset process or Vivado cannot map it to Block RAM and instead
    // builds it from ~65 k FFs + a 256:1 read mux (~16 k LUTs) — the LUT
    // overflow. Keeping the memory write in a reset-FREE clocked process is the
    // canonical simple-dual-port BRAM template. Functionally identical (the
    // memory contents are don't-care until first written; pointers gate reads).
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            wr_ptr_q <= '0; seq_q <= '0;
        end else if (fifo_push) begin
            wr_ptr_q <= wr_ptr_q + 1'b1;
            seq_q    <= seq_q + 1'b1;      // monotonic id even across drops? see note
        end
    end
    // NOTE: seq_q counts ACCEPTED records. Combined with drop_count the host can
    // detect gaps; if a strictly-monotonic committed-index is needed regardless
    // of drops, increment on want_push instead (and store dropped-flag).

    // Memory write: NO reset -> BRAM-inferrable.
    always_ff @(posedge clk) begin
        if (fifo_push) fifo_mem[wr_ptr_q[AW_FIFO-1:0]] <= rec_w;
    end

    // Registered synchronous read (BRAM read port).
    logic [RW-1:0] fifo_rd_data;
    always_ff @(posedge clk) fifo_rd_data <= fifo_mem[rd_ptr_q[AW_FIFO-1:0]];
    // 1-cycle read latency handled by the write-engine FSM (loads beats after pop).

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) rd_ptr_q <= '0;
        else if (fifo_pop) rd_ptr_q <= rd_ptr_q + 1'b1;
    end

    // drop counter
    logic [31:0] drop_q;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) drop_q <= '0;
        else if (want_push & fifo_full) drop_q <= drop_q + 32'd1;
    end

    // =====================================================================
    // 3. Ring pointer + records-written + header bookkeeping
    // =====================================================================
    logic [31:0] ring_off_q;       // byte offset within ring [0, RING_BYTES)
    logic [63:0] recs_q;
    logic        hdr_pending_q;
    logic [31:0] since_hdr_q;

    // header content (32B): {magic, records_written, ring_off, drops, frozen}
    localparam logic [63:0] HDR_MAGIC = 64'h5452_4143_4557_0001; // "TRACEW" v1
    logic [RW-1:0] hdr_w;
    always_comb begin
        hdr_w[63:0]    = HDR_MAGIC;
        hdr_w[127:64]  = recs_q;
        hdr_w[159:128] = ring_off_q;
        hdr_w[191:160] = drop_q;
        hdr_w[255:192] = { 63'b0, frozen_q };
    end

    // =====================================================================
    // 4. Multi-outstanding SINGLE-BEAT AXI write engine  (P1 upgrade)
    // ---------------------------------------------------------------------
    //   Each 32B record (or the header) is written as REC_BEATS=4 independent
    //   single-beat (awlen=0, awsize=8B) AXI writes at base + beat*8. SINGLE-
    //   BEAT ONLY — 4-beat MIG bursts are the known-corrupt path (bug#4), so we
    //   never burst the payload.
    //
    //   THROUGHPUT: unlike the single-outstanding skeleton (W_AW->W_W->W_B, one
    //   transaction in flight, LATENCY-bound at ~1 record per 4x MIG round-trip
    //   ~= 60-120 K rec/s), this engine issues AW+W back-to-back and retires B
    //   responses asynchronously with a non-blocking `outstanding_q` counter
    //   capped at OUTSTANDING_MAX (< xbar MaxMstTrans=10). The B-response
    //   latency is therefore fully HIDDEN behind subsequent AW/W issue: steady-
    //   state cost is the ISSUE cadence (L_IDLE + L_POP + 4 emit beats = ~6
    //   core_clk/record => ~1.7 M rec/s = ~54 MB/s at core_clk 10.16 MHz),
    //   independent of DRAM round-trip. That is BANDWIDTH-bound and covers the
    //   commit stream up to boot IPC ~0.4; above that, drop-on-full below counts
    //   the gap so the trace is never wrong, only annotated-sparse.
    //
    //   AXI ordering: single fixed ID, and beat N+1's AW is never presented
    //   until beat N is fully accepted (both AW and W), so W order == AW order
    //   trivially. W is gated to never run ahead of AW.
    // =====================================================================
    typedef enum logic [1:0] {L_IDLE, L_POP, L_EMIT} lstate_e;
    lstate_e       lst_q;
    logic [RW-1:0] emit_rec_q;     // record/header currently being emitted
    logic [31:0]   emit_base_q;    // byte base address for this record
    logic          emit_is_hdr_q;  // this emission is the status header
    logic [1:0]    emit_beat_q;    // next beat to issue (0..REC_BEATS-1)

    // per-beat channel-accept latches + outstanding-transaction counter
    logic          frz_hdr_done_q;  // fix12b: freeze header flushed once
    logic          aw_sent_q;      // AW for current beat already accepted
    logic          w_sent_q;       // W  for current beat already accepted
    logic [4:0]    outstanding_q;  // AW-accepted minus B-returned

    wire aw_hs = m_awvalid & m_awready;
    wire w_hs  = m_wvalid  & m_wready;
    wire b_hs  = m_bvalid  & m_bready;

    wire aw_ok       = aw_sent_q | aw_hs;   // AW done for current beat
    wire w_ok        = w_sent_q  | w_hs;    // W  done for current beat
    wire beat_issued = (lst_q == L_EMIT) & aw_ok & w_ok;
    wire last_beat   = (emit_beat_q == 2'(REC_BEATS-1));

    // FIFO pop when we commit to loading a data record (not a header cycle)
    assign fifo_pop = (lst_q == L_IDLE) & ~hdr_pending_q & ~fifo_empty;

    wire [63:0] beat_data = emit_rec_q[64*emit_beat_q +: 64];

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            lst_q <= L_IDLE; emit_rec_q <= '0; emit_base_q <= '0;
            emit_is_hdr_q <= 1'b0; emit_beat_q <= '0;
            aw_sent_q <= 1'b0; w_sent_q <= 1'b0; outstanding_q <= '0;
            ring_off_q <= '0; recs_q <= '0;
            hdr_pending_q <= 1'b1; since_hdr_q <= '0; // write header once at start
            frz_hdr_done_q <= 1'b0;
        end else begin
            // ---- outstanding-transaction counter (independent of FSM) ----
            case ({aw_hs, b_hs})
                2'b10:   outstanding_q <= outstanding_q + 5'd1;
                2'b01:   outstanding_q <= outstanding_q - 5'd1;
                default: /* 2'b00 or 2'b11: net zero */ ;
            endcase

            // ---- record/header load + beat-emit FSM ----------------------
            // fix12b: the freeze header flush used to be scheduled only at a record completion,
            // so a freeze with an empty FIFO (e.g. wedge-freeze while the core was halted) never
            // reached DRAM (fix12 silicon: RECORDS=0/FROZEN=0 header over 8 written records).
            if (frozen_q && !frz_hdr_done_q) begin hdr_pending_q <= 1'b1; frz_hdr_done_q <= 1'b1; end
            case (lst_q)
            L_IDLE: begin
                aw_sent_q <= 1'b0; w_sent_q <= 1'b0; emit_beat_q <= 2'd0;
                if (hdr_pending_q) begin
                    emit_rec_q    <= hdr_w;
                    emit_base_q   <= TRACE_BASE;
                    emit_is_hdr_q <= 1'b1;
                    hdr_pending_q <= 1'b0;
                    lst_q         <= L_EMIT;      // header is combinational, no pop
                end else if (!fifo_empty) begin
                    // fifo_pop asserted this cycle; rd data valid next cycle
                    emit_base_q   <= DATA_BASE + ring_off_q;
                    emit_is_hdr_q <= 1'b0;
                    lst_q         <= L_POP;
                end
            end
            L_POP: begin
                emit_rec_q <= fifo_rd_data;       // 1-cycle FIFO read latency
                lst_q      <= L_EMIT;
            end
            L_EMIT: begin
                if (aw_hs) aw_sent_q <= 1'b1;
                if (w_hs)  w_sent_q  <= 1'b1;
                if (beat_issued) begin
                    aw_sent_q <= 1'b0;
                    w_sent_q  <= 1'b0;
                    if (last_beat) begin
                        // full record/header written
                        if (!emit_is_hdr_q) begin
                            recs_q <= recs_q + 64'd1;
                            if (ring_off_q + REC_BYTES[31:0] >= RING_BYTES)
                                ring_off_q <= '0;                // wrap
                            else
                                ring_off_q <= ring_off_q + REC_BYTES[31:0];
                            // schedule a header flush every HDR_FLUSH_EVERY recs
                            if (since_hdr_q + 32'd1 >= HDR_FLUSH_EVERY[31:0]) begin
                                since_hdr_q   <= '0;
                                hdr_pending_q <= 1'b1;
                            end else since_hdr_q <= since_hdr_q + 32'd1;
                        end
                        if (frozen_q) hdr_pending_q <= 1'b1; // flush on freeze
                        lst_q <= L_IDLE;
                    end else begin
                        emit_beat_q <= emit_beat_q + 2'd1;
                    end
                end
            end
            default: lst_q <= L_IDLE;
            endcase
        end
    end

    // ---- AXI master drive (single-beat INCR-of-1, multi-outstanding) ------
    wire can_aw = (outstanding_q < OUTSTANDING_MAX[4:0]);
    assign m_awid    = 4'd0;
    assign m_awaddr  = emit_base_q + {27'b0, emit_beat_q, 3'b000}; // base + beat*8
    assign m_awlen   = 8'd0;        // single beat
    assign m_awsize  = 3'b011;      // 8 bytes
    assign m_awburst = 2'b01;       // INCR
    assign m_awvalid = (lst_q == L_EMIT) & ~aw_sent_q & can_aw;
    assign m_wdata   = beat_data;
    assign m_wstrb   = 8'hFF;
    assign m_wlast   = 1'b1;        // single beat => always last
    // W never runs ahead of AW: only offered once AW is offered or already sent.
    assign m_wvalid  = (lst_q == L_EMIT) & ~w_sent_q & (aw_sent_q | m_awvalid);
    assign m_bready  = 1'b1;        // always accept B (non-blocking retire)

    // ---- Status out ------------------------------------------------------
    assign o_write_ptr       = ring_off_q;
    assign o_records_written = recs_q;
    assign o_drop_count      = drop_q;
    assign o_frozen          = frozen_q;

endmodule
`endif
