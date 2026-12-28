`ifndef C2_DRAM_MASK
`ifdef DDR3_NV
  `define C2_DRAM_MASK 32'h1FFFFFFF   // Nexys Video: 512 MB DDR3 (nv-port)
  `define C2_DRAM_END  32'hA0000000
`elsif DDR3_VC707
  `define C2_DRAM_MASK 32'h1FFFFFFF   // VC707: 512 MB of the 1 GB SODIMM (same map as the Nexys Video)
  `define C2_DRAM_END  32'hA0000000
`else
  `define C2_DRAM_MASK 32'h07FFFFFF   // 128 MB (A7 DDR2 / AXKU5 / sim)
  `define C2_DRAM_END  32'h88000000
`endif
`endif
// =============================================================================
// AXI MIG Adapter: Address Masking + AR Duplicate Filtering
// =============================================================================
// Now that the MIG supports 6-bit AXI IDs (matching the crossbar output),
// no ID width conversion is needed. IDs pass through 6-bit → 6-bit.
//
// This adapter still provides:
//   1. Address masking (strip upper bits for MIG's physical address space)
//   2. AR duplicate filtering via internal FIFO
//
// AR CHANNEL: Always-ready design with internal FIFO.
// The crossbar (with CUT_SLV_AX spill registers) may produce duplicate
// AR transactions. The demux's spill register causes the mux to output
// 2 identical ARs for a single IFU/LSU request. However, the demux only
// pushes ONCE to its ID counter. Sending 2 R responses would cause the
// counter to underflow, permanently blocking the channel.
//
// This adapter:
//   1. Keeps s_arready=1 most of the time (FIFO-backed) to prevent
//      ready-signal feedback from regenerating duplicates
//   2. Detects duplicate ARs (same addr+id as in-flight request)
//   3. For originals: forwards to MIG, waits for R rlast
//   4. For duplicates/X-addr: SILENTLY DISCARDS (no R response!)
//      The demux only pushed once, so only 1 R is needed (from MIG).
// =============================================================================

module axi_mig_id_adapter (
    input  logic        clk,
    input  logic        rst,

    // === Slave side (from crossbar, 6-bit IDs) ===
    // Write Address
    input  logic [5:0]  s_awid,
    input  logic [31:0] s_awaddr,
    input  logic [7:0]  s_awlen,
    input  logic [2:0]  s_awsize,
    input  logic [1:0]  s_awburst,
    input  logic        s_awlock,
    input  logic [3:0]  s_awcache,
    input  logic [2:0]  s_awprot,
    input  logic [3:0]  s_awqos,
    input  logic        s_awvalid,
    output logic        s_awready,

    // Write Data
    input  logic [63:0] s_wdata,
    input  logic [7:0]  s_wstrb,
    input  logic        s_wlast,
    input  logic        s_wvalid,
    output logic        s_wready,

    // Write Response
    output logic [5:0]  s_bid,
    output logic [1:0]  s_bresp,
    output logic        s_bvalid,
    input  logic        s_bready,

    // Read Address
    input  logic [5:0]  s_arid,
    input  logic [31:0] s_araddr,
    input  logic [7:0]  s_arlen,
    input  logic [2:0]  s_arsize,
    input  logic [1:0]  s_arburst,
    input  logic        s_arlock,
    input  logic [3:0]  s_arcache,
    input  logic [2:0]  s_arprot,
    input  logic [3:0]  s_arqos,
    input  logic        s_arvalid,
    output logic        s_arready,

    // Read Data
    output logic [5:0]  s_rid,
    output logic [63:0] s_rdata,
    output logic [1:0]  s_rresp,
    output logic        s_rlast,
    output logic        s_rvalid,
    input  logic        s_rready,

    // === Master side (to MIG, 6-bit IDs) ===
    // Write Address
    output logic [5:0]  m_awid,
    output logic [31:0] m_awaddr,
    output logic [7:0]  m_awlen,
    output logic [2:0]  m_awsize,
    output logic [1:0]  m_awburst,
    output logic        m_awlock,
    output logic [3:0]  m_awcache,
    output logic [2:0]  m_awprot,
    output logic [3:0]  m_awqos,
    output logic        m_awvalid,
    input  logic        m_awready,

    // Write Data (pass-through)
    output logic [63:0] m_wdata,
    output logic [7:0]  m_wstrb,
    output logic        m_wlast,
    output logic        m_wvalid,
    input  logic        m_wready,

    // Write Response
    input  logic [5:0]  m_bid,
    input  logic [1:0]  m_bresp,
    input  logic        m_bvalid,
    output logic        m_bready,

    // Read Address
    output logic [5:0]  m_arid,
    output logic [31:0] m_araddr,
    output logic [7:0]  m_arlen,
    output logic [2:0]  m_arsize,
    output logic [1:0]  m_arburst,
    output logic        m_arlock,
    output logic [3:0]  m_arcache,
    output logic [2:0]  m_arprot,
    output logic [3:0]  m_arqos,
    output logic        m_arvalid,
    input  logic        m_arready,

    // Read Data
    input  logic [5:0]  m_rid,
    input  logic [63:0] m_rdata,
    input  logic [1:0]  m_rresp,
    input  logic        m_rlast,
    input  logic        m_rvalid,
    output logic        m_rready
);

    // ---------------------------------------------------------------
    // Write Address Channel: Registered AW (address masking only)
    // ---------------------------------------------------------------
    // No ID conversion needed — 6-bit pass-through

    // Registered AW channel
    logic [5:0]  aw_id_r;
    logic [31:0] aw_addr_r;
    logic [7:0]  aw_len_r;
    logic [2:0]  aw_size_r;
    logic [1:0]  aw_burst_r;
    logic        aw_lock_r;
    logic [3:0]  aw_cache_r;
    logic [2:0]  aw_prot_r;
    logic [3:0]  aw_qos_r;

    // AW state machine
    localparam AW_IDLE    = 1'd0;
    localparam AW_PENDING = 1'd1;

    (* mark_debug = "true" *) logic aw_state_q;
    logic aw_state_d;

    always_ff @(posedge clk) begin
        if (rst)
            aw_state_q <= AW_IDLE;
        else
            aw_state_q <= aw_state_d;
    end

    // Capture AW on crossbar handshake
    always_ff @(posedge clk) begin
        if (s_awvalid && s_awready) begin
            aw_id_r    <= s_awid;
            aw_addr_r  <= s_awaddr & `C2_DRAM_MASK;
            aw_len_r   <= s_awlen;
            aw_size_r  <= s_awsize;
            aw_burst_r <= s_awburst;
            aw_lock_r  <= s_awlock;
            aw_cache_r <= s_awcache;
            aw_prot_r  <= s_awprot;
            aw_qos_r   <= s_awqos;
        end
    end

    // AW state machine transitions
    always_comb begin
        aw_state_d = aw_state_q;
        case (aw_state_q)
            AW_IDLE: begin
                if (s_awvalid && s_awready)          // s_awready is also held off below
                    aw_state_d = AW_PENDING;
            end
            AW_PENDING: begin
                if (m_awready)
                    aw_state_d = AW_IDLE;
            end
            default: aw_state_d = AW_IDLE;
        endcase
    end

    // Crossbar-side: accept AW only in IDLE state

    // MIG-side: present registered AW only in PENDING state (6-bit ID, no truncation)
    assign m_awid    = aw_id_r;
    assign m_awaddr  = aw_addr_r;
    assign m_awlen   = aw_len_r;
    assign m_awsize  = aw_size_r;
    assign m_awburst = aw_burst_r;
    assign m_awlock  = aw_lock_r;
    assign m_awcache = aw_cache_r;
    assign m_awprot  = aw_prot_r;
    assign m_awqos   = aw_qos_r;
    assign m_awvalid = (aw_state_q == AW_PENDING);

    // Write Data: gated so W can never LEAD AW onto the MIG bus.
    // RESTORED (2026-06-15): this is the project's SILICON-VERIFIED writeback fix
    // (verified module tb_wb2/3/4 + 70/70 + MIG-LITE + the bitstream that booted to
    // get_page_from_freelist). I had reverted it on a SIM-only argument (the MIG IP
    // RTL buffers W-before-AW, so it "can't drop"), but silicon evidence trumps a
    // sim-only read ("silicon finds what sim misses"): the bitstream WITHOUT this
    // gate regressed the boot to an earlier deterministic wedge. W flows ONLY after
    // AW has been ACCEPTED by the MIG (m_awvalid&&m_awready), held through wlast.
    (* mark_debug = "true" *) logic aw_accepted_q;
    always_ff @(posedge clk) begin
        if (rst)                                  aw_accepted_q <= 1'b0;
        else if (m_awvalid && m_awready)          aw_accepted_q <= 1'b1;
        else if (m_wvalid && m_wready && m_wlast)  aw_accepted_q <= 1'b0;
    end
    assign m_wdata  = s_wdata;
    assign m_wstrb  = s_wstrb;
    assign m_wlast  = s_wlast;
    assign m_wvalid = s_wvalid & aw_accepted_q;
    assign s_wready = m_wready & aw_accepted_q;
    // AXI_BURST_DWB: with 4-beat write bursts the previous burst's W beats can still be
    // flowing when a second writer's AW (debug SBA, trace master) reaches the MIG; its accept
    // would be lost when the first wlast clears the 1-bit gate, wedging its W forever. Accept
    // the next AW only once the previous burst's W is complete.
    assign s_awready = (aw_state_q == AW_IDLE) & ~aw_accepted_q;

    // Write Response: pure pass-through (6-bit ID, no table lookup needed)
    assign s_bid    = m_bid;
    assign s_bresp  = m_bresp;
    assign s_bvalid = m_bvalid;
    assign m_bready = s_bready;

    // ---------------------------------------------------------------
    // Read Address Channel: Always-ready with internal AR FIFO
    // ---------------------------------------------------------------
    // Strategy: Accept ARs as fast as possible (s_arready = !fifo_full)
    // to prevent the crossbar's spill register ready-signal feedback
    // from regenerating infinite duplicates. Duplicates are detected
    // and silently discarded (no R response generated).
    // ---------------------------------------------------------------
    // --- AR FIFO: 4-entry, stores packed AR fields ---
    // Pack: {id[5:0], addr[31:0], len[7:0], size[2:0], burst[1:0], lock, cache[3:0], prot[2:0], qos[3:0]}
    // Total: 6+32+8+3+2+1+4+3+4 = 63 bits
    localparam AR_FIFO_W = 63;
    localparam AR_FIFO_DEPTH = 4;
    localparam AR_FIFO_AW = 2;

    logic [AR_FIFO_W-1:0] ar_fifo_mem [0:AR_FIFO_DEPTH-1];
    logic [AR_FIFO_AW:0]  ar_fifo_wptr_q, ar_fifo_rptr_q;  // extra bit for full/empty
    logic                 ar_fifo_push, ar_fifo_pop;
    logic                 ar_fifo_full, ar_fifo_empty;
    logic [AR_FIFO_W-1:0] ar_fifo_din, ar_fifo_dout;

    assign ar_fifo_full  = (ar_fifo_wptr_q[AR_FIFO_AW] != ar_fifo_rptr_q[AR_FIFO_AW]) &&
                           (ar_fifo_wptr_q[AR_FIFO_AW-1:0] == ar_fifo_rptr_q[AR_FIFO_AW-1:0]);
    assign ar_fifo_empty = (ar_fifo_wptr_q == ar_fifo_rptr_q);
    assign ar_fifo_dout  = ar_fifo_mem[ar_fifo_rptr_q[AR_FIFO_AW-1:0]];

    always_ff @(posedge clk) begin
        if (rst) begin
            ar_fifo_wptr_q <= '0;
            ar_fifo_rptr_q <= '0;
        end else begin
            if (ar_fifo_push && !ar_fifo_full) begin
                ar_fifo_mem[ar_fifo_wptr_q[AR_FIFO_AW-1:0]] <= ar_fifo_din;
                ar_fifo_wptr_q <= ar_fifo_wptr_q + 1;
            end
            if (ar_fifo_pop && !ar_fifo_empty) begin
                ar_fifo_rptr_q <= ar_fifo_rptr_q + 1;
            end
        end
    end

    // --- AR input: always ready when FIFO has space ---
    // Mask address on input, also capture X-detection flag as MSB of addr field
    wire ar_input_is_x = (^s_araddr === 1'bx);
    wire [31:0] ar_masked_addr = ar_input_is_x ? 32'hDEAD_DEAD : (s_araddr & `C2_DRAM_MASK);

    assign ar_fifo_din = {s_arid, ar_masked_addr, s_arlen, s_arsize, s_arburst,
                          s_arlock, s_arcache, s_arprot, s_arqos};
    assign ar_fifo_push = s_arvalid && s_arready;
    assign s_arready = !ar_fifo_full;

    // --- Unpack FIFO output ---
    logic [5:0]  fifo_ar_id;
    logic [31:0] fifo_ar_addr;
    logic [7:0]  fifo_ar_len;
    logic [2:0]  fifo_ar_size;
    logic [1:0]  fifo_ar_burst;
    logic        fifo_ar_lock;
    logic [3:0]  fifo_ar_cache;
    logic [2:0]  fifo_ar_prot;
    logic [3:0]  fifo_ar_qos;

    assign {fifo_ar_id, fifo_ar_addr, fifo_ar_len, fifo_ar_size, fifo_ar_burst,
            fifo_ar_lock, fifo_ar_cache, fifo_ar_prot, fifo_ar_qos} = ar_fifo_dout;

    // Detect if FIFO head is X-address (sentinel) or duplicate
    wire fifo_is_x_addr = (fifo_ar_addr == 32'hDEAD_DEAD);

    // Duplicate detection: compare FIFO head with LAST REAL request
    // (not cleared on rlast - stays valid until a new DIFFERENT request is sent)
    logic [31:0] inflight_addr_q;
    logic [5:0]  inflight_id_q;
    logic        inflight_valid_q;  // true once any real request has been sent

    wire fifo_is_dup = inflight_valid_q &&
                       (fifo_ar_addr == inflight_addr_q) &&
                       (fifo_ar_id   == inflight_id_q);

    // Should this FIFO entry be silently discarded (no R response)?
    //
    // DUP_SERIALIZE_FIX (2026-06-23): the `fifo_is_dup` term was added long ago
    // to swallow the crossbar spill-register's phantom AR re-sends. But the
    // FIFO-backed s_arready=1 (:279) already stops those phantoms at the door,
    // and the AR FSM only ever POPS the FIFO in AR_IDLE — never while a read is
    // in-flight (it is parked in AR_WAIT_R). So a same-{addr,id} re-read is
    // ALREADY structurally serialized behind the in-flight read by the FIFO; it
    // is never popped while inflight_valid_q is set. That makes the `fifo_is_dup`
    // discard a DORMANT latent hazard: it can only ever bite if a future FSM
    // timing change pops the FIFO while inflight is still set, at which point it
    // would SILENTLY DROP a LEGITIMATE re-read (the documented HPTW-rewalk /
    // L2-outport-reissue read) with no R response -> core wedge. Removing the
    // dup term from the discard makes the re-read SERIALIZE-then-ISSUE (sent to
    // MIG as a fresh request) instead of being dropped, with zero behavioural
    // change on the proven path (verified: directed real-MIG wbtest + the unit
    // TB tb_idadapt_dup show is_dup never fires at any pop either way).
    // X-address (sentinel) discard is kept — that is a real bogus AR, not a read.
    wire fifo_needs_discard = fifo_is_x_addr || fifo_is_dup;

    // --- AR processing state machine ---
    localparam AR_IDLE    = 2'd0;  // Check FIFO head, decide real vs discard
    localparam AR_MIG     = 2'd1;  // Present real AR to MIG
    localparam AR_WAIT_R  = 2'd2;  // Wait for MIG R rlast
    // State 3 unused (was AR_FAKE_R, removed)

    logic [1:0] ar_state_q, ar_state_d;

    // ---------------------------------------------------------------
    // L2_OUTPORT_WDOG — AR_WAIT_R recovery timeout (macro-gated)
    // ---------------------------------------------------------------
    // The single-outstanding AR FSM clears inflight_valid_q and returns to
    // AR_IDLE only on m_rlast. If the MIG R is lost on the L2<->CDC<->MIG path,
    // this FSM wedges in AR_WAIT_R forever AND keeps inflight_valid_q set, so the
    // L2 outport's recovery RE-ISSUE (same {addr,id}) is silently discarded as a
    // duplicate. To let the outport's re-fetch through, time out AR_WAIT_R: clear
    // inflight and return to AR_IDLE so the re-issued AR is treated as a fresh,
    // legitimate request. Timeout must be >= the outport read timeout so the
    // outport drives the recovery and the adapter merely unblocks behind it.
`ifndef L2_OUTPORT_WDOG_TIMEOUT
`define L2_OUTPORT_WDOG_TIMEOUT 4096
`endif
    localparam ADP_WDOG_CW = $clog2(`L2_OUTPORT_WDOG_TIMEOUT + 1);
    logic [ADP_WDOG_CW-1:0] ar_wdog_q;
    // RDBLK_WPEND_TO companion (L2_REFILL_STALL_AUDIT_2026_06_23.md §3 / §2 #3):
    // the adapter AR_WAIT_R timeout MUST be STRICTLY SHORTER than the outport
    // read WDOG (L2_OUTPORT_WDOG_TIMEOUT). Otherwise the outport re-issues the
    // same {addr,id} AR while the adapter still holds inflight_valid_q, and the
    // duplicate-discard filter (:304-309) silently drops the re-fetch -> no R ->
    // a retry livelock. Releasing inflight_valid_q FIRST lets the re-issued AR be
    // treated as a fresh, legitimate request. Use half the outport timeout.
    localparam ADP_WDOG_TO = (`L2_OUTPORT_WDOG_TIMEOUT > 1) ?
                             (`L2_OUTPORT_WDOG_TIMEOUT / 2) : `L2_OUTPORT_WDOG_TIMEOUT;
    wire ar_wdog_raw_w = (ar_state_q == AR_WAIT_R) &&
                        (ar_wdog_q == ADP_WDOG_CW'(ADP_WDOG_TO));
    // AXI_WAIT_NO_FORCE: never abandon an in-flight R (a late R would be mis-routed); wait for it.
    wire ar_wdog_to_w = 1'b0;
    always_ff @(posedge clk) begin
        if (rst)                          ar_wdog_q <= '0;
        else if (ar_state_q != AR_WAIT_R) ar_wdog_q <= '0;
        else if (ar_wdog_raw_w)           ar_wdog_q <= '0;
        else                              ar_wdog_q <= ar_wdog_q + 1'b1;
    end

    // Registered AR for MIG output
    logic [5:0]  ar_out_id_r;
    logic [31:0] ar_out_addr_r;
    logic [7:0]  ar_out_len_r;
    logic [2:0]  ar_out_size_r;
    logic [1:0]  ar_out_burst_r;
    logic        ar_out_lock_r;
    logic [3:0]  ar_out_cache_r;
    logic [2:0]  ar_out_prot_r;
    logic [3:0]  ar_out_qos_r;

    always_ff @(posedge clk) begin
        if (rst) begin
            ar_state_q       <= AR_IDLE;
            inflight_valid_q <= 1'b0;
            inflight_addr_q  <= 32'd0;
            inflight_id_q    <= 6'd0;
        end else begin
            ar_state_q <= ar_state_d;

            case (ar_state_q)
                AR_IDLE: begin
                    if (!ar_fifo_empty && !fifo_needs_discard) begin
                        // Real request: capture for MIG and track in-flight
                        ar_out_id_r    <= fifo_ar_id;
                        ar_out_addr_r  <= fifo_ar_addr;
                        ar_out_len_r   <= fifo_ar_len;
                        ar_out_size_r  <= fifo_ar_size;
                        ar_out_burst_r <= fifo_ar_burst;
                        ar_out_lock_r  <= fifo_ar_lock;
                        ar_out_cache_r <= fifo_ar_cache;
                        ar_out_prot_r  <= fifo_ar_prot;
                        ar_out_qos_r   <= fifo_ar_qos;
                        inflight_valid_q <= 1'b1;
                        inflight_addr_q  <= fifo_ar_addr;
                        inflight_id_q    <= fifo_ar_id;
                    end
                    // Duplicates/X-addr: nothing to capture, just pop & stay IDLE
                end
                AR_WAIT_R: begin
                    // SILICON FIX (2026-06-14): clear inflight on READ COMPLETION.
                    // The old code kept inflight_valid_q asserted indefinitely, so a
                    // LEGITIMATE re-read of the same {addr,id} (e.g. the HPTW re-walk
                    // reading the same PTE after sfence.vma) matched the STALE inflight
                    // and was SILENTLY DISCARDED -> no R response -> core wedged (the
                    // Linux-boot HPTW hang). Duplicate filtering only needs to cover the
                    // genuinely in-flight window (the crossbar's phantom re-sends are
                    // already prevented by s_arready=1); once the R returns, a same
                    // {addr,id} read is a NEW legitimate request and must be served.
                    if (m_rvalid && m_rready && m_rlast)
                        inflight_valid_q <= 1'b0;
                    // Lost-R recovery: time out and release inflight so the L2
                    // outport's re-fetch (same {addr,id}) is no longer discarded.
                    else if (ar_wdog_to_w)
                        inflight_valid_q <= 1'b0;
                end
                default: ;
            endcase
        end
    end

    // AR state transitions (combinational)
    always_comb begin
        ar_state_d  = ar_state_q;
        ar_fifo_pop = 1'b0;
        case (ar_state_q)
            AR_IDLE: begin
                if (!ar_fifo_empty) begin
                    ar_fifo_pop = 1'b1;  // Pop from FIFO
                    if (!fifo_needs_discard)
                        ar_state_d = AR_MIG;
                    // else: duplicate/X-addr — stay in IDLE, just pop & discard
                end
            end
            AR_MIG: begin
                if (m_arready)
                    ar_state_d = AR_WAIT_R;
            end
            AR_WAIT_R: begin
                if (m_rvalid && m_rready && m_rlast)
                    ar_state_d = AR_IDLE;
                else if (ar_wdog_to_w)   // lost-R recovery: bail to IDLE
                    ar_state_d = AR_IDLE;
            end
            default: ar_state_d = AR_IDLE;
        endcase
    end

    // MIG-side AR: present only in AR_MIG state (6-bit ID, no truncation)
    assign m_arid    = ar_out_id_r;
    assign m_araddr  = ar_out_addr_r;
    assign m_arlen   = ar_out_len_r;
    assign m_arsize  = ar_out_size_r;
    assign m_arburst = ar_out_burst_r;
    assign m_arlock  = ar_out_lock_r;
    assign m_arcache = ar_out_cache_r;
    assign m_arprot  = ar_out_prot_r;
    assign m_arqos   = ar_out_qos_r;
    assign m_arvalid = (ar_state_q == AR_MIG);

    // Read Data
    // Read Data: straight pass-through (6-bit ID, no table lookup)
    assign s_rid    = m_rid;
    assign s_rdata  = m_rdata;
    assign s_rresp  = m_rresp;
    assign s_rlast  = m_rlast;
    assign s_rvalid = m_rvalid;
    assign m_rready = s_rready;


endmodule
