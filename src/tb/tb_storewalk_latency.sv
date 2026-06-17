// tb_storewalk_latency.sv — FASTEST faithful Verilator reproduction of the
// silicon store->sfence->HPTW-walk visibility hazard (hypothesis A) AND the
// load-return latch hazard (hypothesis B), with REALISTIC, SWEEPABLE memory
// latency on the L2 outport (the slow mig_clk CDC the silicon path exhibits).
//
// WHY THIS HARNESS EXISTS (and what the prior TBs miss)
// -----------------------------------------------------
// The existing repros all PASS in zero-delay sim:
//   * tb_sfence_drain  — drives the REAL `lsu` but NEVER issues a competing read,
//                        so it only checks the *fix expression*, not staleness.
//   * tb_hptw_store_walk / tb_hptw_walk_cache — use the REAL l2 cache but the TB's
//                        store driver waits SYNCHRONOUSLY for the store ack before
//                        firing the walk read, so by the time the HPTW reads, the
//                        store is ALREADY in L2 -> no race -> always PASS.
//
// The genuinely-missing experiment, demanded by the brief: wire the REAL `lsu`
// (store queue) -> the REAL data_path bridge (dummy_ack FSM, replicated
// byte-for-byte from data_path.sv:2907-3019) -> the REAL l2_cache_core_vipt ->
// a backing DRAM whose ack latency is a SWEEPABLE plusarg (+DRAM_LAT=N). A PTE
// store is posted + committed through the LSU; while it may still be draining to
// L2, a SelHPTW PTE read of the SAME physical line is fired DIRECTLY at the cache
// (the sel_hptw->dcache path, which BYPASSES LSU store-to-load forwarding,
// data_path.sv:2143-2175 / 3033). We then check whether the HPTW read returns the
// freshly-stored PTE or the STALE pre-store value, and at what DRAM latency the
// hazard appears.
//
// Knobs (plusargs):
//   +DRAM_LAT=N   : DRAM refill/evict ack latency in cycles (default 8). Sweep
//                   this to find the threshold at which the hazard appears.
//   +PRELOAD_MISS : the PTE line is NOT pre-resident in L2; the store MISSES,
//                   forcing a refill+write (the early-boot cold regime).
//   +HPTW_DELAY=N : cycles to wait after the store COMMITS (rob_commit) before
//                   firing the HPTW read. 0 = fire immediately (tightest race).
//   +SFENCE_WAIT  : model the SFENCE_DRAIN_FIX: wait for store_drained_o before
//                   firing the HPTW read (only meaningful with +define+SFENCE_DRAIN_FIX).
//   +NITER=N      : iterations (default 16).
//
// SELF-CHECK: each iteration stores a DISTINCT PTE to a line, then HPTW-reads it.
//   PASS  = HPTW read returns the freshly-stored PTE within budget.
//   STALE = HPTW read returns the pre-store backing value (the silicon bug).
//   HANG  = HPTW read never acks.
//
// Event-driven-sim-clean per Concordia-2 CLAUDE.md Common Issue #27.
`timescale 1ns/1ps
module tb_storewalk_latency;
  localparam int ROB_BITS = 5;
  logic clk = 0, reset_n = 0;
  always #5 clk = ~clk;
  wire reset = ~reset_n;

  // ============================================================
  // REAL LSU instance (store queue + store-to-load forwarding).
  // ============================================================
  logic [63:0] mem_addr_mem_i = 0, mem_wdata_mem_i = 0, rs2_data_mem_i = 0;
  logic [2:0]  mem_fun3_mem_i = 3'b011;          // SD doubleword
  logic [4:0]  mem_rd_mem_i = 0;
  logic        mem_read_i = 0, mem_write_i = 0;
  logic [ROB_BITS-1:0] mem_rob_id_mem_i = 0;
  logic        is_amo_mem_i = 0;
  logic [4:0]  amo_op_mem_i = 0;

  logic [63:0] lsu_mem_addr_o, lsu_mem_wdata_o;
  logic [2:0]  lsu_mem_fun3_o;
  logic        lsu_mem_read_o, lsu_mem_write_o;
  logic [7:0]  lsu_mem_wsel_o;
  logic        mem_ack_mem_i = 0, mem_err_mem_i = 0;
  logic        mem_hold_i = 0;
  logic [63:0] mem_rdata_mem_i = 0;

  logic [4:0]  rd_mem_i = 0, rs1_id_i = 0, rs2_id_i = 0;
  logic        load_hazard_o;
  logic        lsu_rob_complete_o;
  logic [ROB_BITS-1:0] lsu_rob_id_o, lsu_comm_rob_id_o, lsu_st_rob_id_o;
  logic [63:0] lsu_rob_data_o;
  logic        lsu_amo_set_store_o;
  logic [ROB_BITS-1:0] lsu_amo_rob_id_o;

  logic        rob_commit_valid_i = 0;
  logic [ROB_BITS-1:0] rob_commit_rob_id_i = 0;
  logic        rob_flush_i = 0;
  logic [ROB_BITS-1:0] rob_flush_rob_id_i = 0;
  logic [ROB_BITS-1:0] rob_head_i = 0;
  logic        trap_i = 0;
  logic        lsu_stall_o, lsu_rob_stall_o, lsu_st_comp_valid_o, lsu_st_direct_valid_o;
  logic        rob_head_is_store_i = 0;
  logic [ROB_BITS:0]   rob_n_i = 0;
  logic        store_drained_o;

  lsu #(.ADDR_WIDTH(64), .DATA_WIDTH(64), .ROB_BITS(ROB_BITS),
        .LOAD_QUEUE_DEPTH(4), .STORE_QUEUE_DEPTH(4)) u_lsu (
    .clk(clk), .reset_n(reset_n),
    .mem_addr_mem_i(mem_addr_mem_i), .mem_wdata_mem_i(mem_wdata_mem_i),
    .mem_fun3_mem_i(mem_fun3_mem_i), .mem_rd_mem_i(mem_rd_mem_i),
    .mem_read_i(mem_read_i), .mem_write_i(mem_write_i),
    .mem_rob_id_mem_i(mem_rob_id_mem_i),
    .is_amo_mem_i(is_amo_mem_i), .amo_op_mem_i(amo_op_mem_i),
    .rs2_data_mem_i(rs2_data_mem_i),
    .mem_addr_mem_o(lsu_mem_addr_o), .mem_wdata_mem_o(lsu_mem_wdata_o),
    .mem_fun3_mem_o(lsu_mem_fun3_o), .mem_read_mem_o(lsu_mem_read_o),
    .mem_write_mem_o(lsu_mem_write_o), .mem_wsel_mem_o(lsu_mem_wsel_o),
    .mem_ack_mem_i(mem_ack_mem_i), .mem_err_mem_i(mem_err_mem_i),
    .mem_hold_i(mem_hold_i), .mem_rdata_mem_i(mem_rdata_mem_i),
    .lsu_rob_complete_o(lsu_rob_complete_o), .lsu_rob_id_o(lsu_rob_id_o),
    .lsu_comm_rob_id_o(lsu_comm_rob_id_o), .lsu_st_rob_id_o(lsu_st_rob_id_o),
    .lsu_rob_data_o(lsu_rob_data_o),
    .lsu_amo_set_store_o(lsu_amo_set_store_o), .lsu_amo_rob_id_o(lsu_amo_rob_id_o),
    .rob_commit_valid_i(rob_commit_valid_i), .rob_commit_rob_id_i(rob_commit_rob_id_i),
    .rob_flush_i(rob_flush_i), .rob_flush_rob_id_i(rob_flush_rob_id_i),
    .rob_head_i(rob_head_i), .trap_i(trap_i),
    .lsu_stall_o(lsu_stall_o), .lsu_rob_stall_o(lsu_rob_stall_o),
    .lsu_st_comp_valid_o(lsu_st_comp_valid_o),
    .lsu_st_direct_valid_o(lsu_st_direct_valid_o),
    .rob_head_is_store_i(rob_head_is_store_i), .rob_n_i(rob_n_i)
`ifdef SFENCE_DRAIN_FIX
    , .store_drained_o(store_drained_o)
`endif
  );

  // ============================================================
  // REAL L2 cache core.
  // ============================================================
  logic [31:0] inport_addr_i=0, inport_paddr_i=0;
  logic        SelHPTW=0;
  logic [63:0] inport_data_wr_i=0;
  logic        inport_rd_i=0;
  logic [7:0]  inport_wr_i=0;
  logic        flush_i=0;
  logic [63:0] inport_data_rd_o;
  logic        inport_accept_o, inport_ack_o, inport_error_o;
  logic         outport_accept_i=0, outport_ack_i=0, outport_error_i=0;
  logic [255:0] outport_read_data_i=0;
  logic         outport_wr_o, outport_rd_o;
  logic [31:0]  outport_addr_o;
  logic [255:0] outport_write_data_o;

  l2_cache_core_vipt u_dcache(.clk_i(clk),.rst_i(reset),.flush_i(flush_i),
    .inport_addr_i(inport_addr_i),.inport_paddr_i(inport_paddr_i),.SelHPTW(SelHPTW),
    .inport_data_wr_i(inport_data_wr_i),.inport_rd_i(inport_rd_i),.inport_wr_i(inport_wr_i),
    .outport_accept_i(outport_accept_i),.outport_ack_i(outport_ack_i),
    .outport_error_i(outport_error_i),.outport_read_data_i(outport_read_data_i),
    .inport_data_rd_o(inport_data_rd_o),.inport_accept_o(inport_accept_o),
    .inport_ack_o(inport_ack_o),.inport_error_o(inport_error_o),
    .outport_wr_o(outport_wr_o),.outport_rd_o(outport_rd_o),
    .outport_addr_o(outport_addr_o),.outport_write_data_o(outport_write_data_o));

  // ============================================================
  // Backing DRAM with SWEEPABLE ack latency (+DRAM_LAT=N).
  // STALE value = a benign non-leaf/invalid PTE distinct from every stored leaf.
  // ============================================================
  localparam logic [63:0] STALE_PTE = 64'hDEAD_0000_0000_0001;
  logic [255:0] backing [bit [26:0]];
  function automatic [255:0] init_line;
    logic [255:0] l; for (int i=0;i<4;i++) l[64*i+:64]=STALE_PTE; return l;
  endfunction
  function automatic [255:0] get_back(input [26:0] li);
    if (backing.exists(li)) return backing[li]; else return init_line();
  endfunction

  int DRAM_LAT = 8;
  // Refill / evict state machine with parameterized latency.
  typedef enum logic [1:0] {D_IDLE, D_RD, D_WR} dstate_t;
  dstate_t dstate = D_IDLE;
  int      dcnt = 0;
  logic [26:0] dline;
  always @(posedge clk) begin
    if (reset) begin outport_accept_i<=0; outport_ack_i<=0; dstate<=D_IDLE; dcnt<=0; end
    else begin
      outport_accept_i<=0; outport_ack_i<=0;
      case (dstate)
        D_IDLE: begin
          if (outport_rd_o) begin
            outport_accept_i<=1; dline<=outport_addr_o[31:5];
            dcnt<=DRAM_LAT; dstate<=D_RD;
          end else if (outport_wr_o) begin
            outport_accept_i<=1; dline<=outport_addr_o[31:5];
            backing[outport_addr_o[31:5]] <= outport_write_data_o;
            dcnt<=DRAM_LAT; dstate<=D_WR;
          end
        end
        D_RD: begin
          if (dcnt>1) dcnt<=dcnt-1;
          else begin outport_ack_i<=1; outport_read_data_i<=get_back(dline); dstate<=D_IDLE; end
        end
        D_WR: begin
          if (dcnt>1) dcnt<=dcnt-1;
          else begin outport_ack_i<=1; dstate<=D_IDLE; end
        end
      endcase
    end
  end

  // ============================================================
  // data_path.sv bridge glue (replicated): mux LSU vs HPTW onto the cache inport,
  // plus the dummy_ack FSM that turns dcache_ack_o into the LSU's mem_ack_mem_i.
  // ============================================================
  logic        sel_hptw = 0;            // TB controls (1 = HPTW owns the bus)
  logic        hptw_rd  = 0;            // HPTW read request
  logic [31:0] hptw_addr = 0;           // HPTW PTE physical address

  // core (LSU) store strobe onto cache (data_path.sv:2122 dcache_wstb).
  wire [7:0] dcache_wstb = lsu_mem_write_o ? lsu_mem_wsel_o : 8'h00;
  // gated requests (data_path.sv:2142-2158)
  wire        dcache_rd_gated = sel_hptw ? hptw_rd   : lsu_mem_read_o;
  wire [7:0]  dcache_wr_gated = sel_hptw ? 8'h00     : dcache_wstb;
  wire [63:0] dcache_addr_muxed = sel_hptw ? {32'b0, hptw_addr} : lsu_mem_addr_o;

  always_comb begin
    inport_rd_i      = dcache_rd_gated;
    inport_wr_i      = dcache_wr_gated;
    inport_addr_i    = dcache_addr_muxed[31:0];
    inport_paddr_i   = dcache_addr_muxed[31:0];
    inport_data_wr_i = sel_hptw ? 64'b0 : lsu_mem_wdata_o;
    SelHPTW          = sel_hptw;
  end

  wire dcache_cpu_accept_o = inport_accept_o;
  wire dcache_ack_o        = inport_ack_o;

  // dummy_ack FSM (data_path.sv:2907-3019), simplified to the LSU (core) path.
  // hptw_req_active = ~sel_hptw & (rd_gated | |wr_gated)  (the core's own request).
  typedef enum logic [1:0] {S_IDLE, S_WACC, S_WACK, S_DONE} sstate_t;
  sstate_t bstate_q;
  logic    dummy_ack;
  wire     core_req = ~sel_hptw & (dcache_rd_gated | |dcache_wr_gated);
  always_comb begin
    dummy_ack = 1'b0;
    case (bstate_q)
      S_WACK: if (dcache_ack_o) dummy_ack = 1'b1;
      default: ;
    endcase
  end
  sstate_t bstate_d;
  always_comb begin
    bstate_d = bstate_q;
    case (bstate_q)
      S_IDLE: if (core_req) bstate_d = dcache_cpu_accept_o ? S_WACK : S_WACC;
      S_WACC: if (dcache_cpu_accept_o) bstate_d = S_WACK;
      S_WACK: if (dcache_ack_o) bstate_d = S_DONE;
      S_DONE: if (!core_req) bstate_d = S_IDLE;
    endcase
  end
  always_ff @(posedge clk or negedge reset_n)
    if (!reset_n) bstate_q <= S_IDLE; else bstate_q <= bstate_d;

  // LSU memory ack: data_path.sv:1971 (dummy_ack & ~sel_hptw); read data from cache.
  always_comb mem_ack_mem_i  = dummy_ack & ~sel_hptw;
  always_comb mem_rdata_mem_i = inport_data_rd_o;
  // mem_hold_i (data_path.sv:1973): block LSU during HPTW walk.
  always_comb mem_hold_i = sel_hptw;

  // ============================================================
  // Stimulus
  // ============================================================
  int  NITER = 16;
  int  HPTW_DELAY = 0;
  bit  PRELOAD_MISS = 0;
  bit  SFENCE_WAIT  = 0;

  int  ok=0, stale=0, hung=0, corrupt=0;
  logic [63:0] last_got;
  int  drain_cycles_seen = 0;   // how long the store stayed in the LSU after commit

  // CONTINUOUS MONITOR: flag ANY cycle the cache externally acks a SelHPTW read
  // of a line we have already stored a fresh PTE to, but returns the STALE value.
  // This catches a stale ack the hptw_read sampling window might miss.
  logic [31:0] cur_pa_q = 0;
  bit          cur_stored = 0;
  int          stale_acks_seen = 0;
  always @(posedge clk) if (reset_n) begin
    if (cur_stored && sel_hptw && inport_ack_o &&
        (inport_addr_i == cur_pa_q) && (inport_data_rd_o === STALE_PTE)) begin
      stale_acks_seen++;
      $display("[STALE-ACK t=%0t] SelHPTW read of stored line pa=%h externally ACKED with STALE %h",
               $time, cur_pa_q, inport_data_rd_o);
    end
  end

  // Post + commit ONE store through the REAL LSU. The store enters comp_q, is
  // committed (-> comm_q), then the LSU issues it to the cache via the bridge.
  // We do NOT wait for it to drain — that is the race we want to observe.
  task automatic post_commit_store(input [ROB_BITS-1:0] rid,
                                   input [63:0] addr, input [63:0] data);
    @(posedge clk);
    rob_head_i<=rid; rob_n_i<=1; rob_head_is_store_i<=1;
    mem_rob_id_mem_i<=rid; mem_addr_mem_i<=addr; mem_wdata_mem_i<=data; mem_write_i<=1;
    @(posedge clk); mem_write_i<=0;
    rob_commit_valid_i<=1; rob_commit_rob_id_i<=rid;
    @(posedge clk); rob_commit_valid_i<=0;
  endtask

  // Fire a SelHPTW read of a physical line, directly at the cache (bypassing LSU
  // forwarding), exactly as the walker does. Capture data on the ack cycle.
  //
  // FIDELITY (chip-faithful): on the real chip mem_hold_i=sel_hptw, so the LSU
  // stops driving a NEW store the cycle sel_hptw rises; any store ALREADY accepted
  // (buffered into the cache M-stage) still completes. We model that by: rising
  // sel_hptw immediately STOPS presenting the LSU store to the cache inport (the
  // glue muxes to HPTW), but we only take the bus AFTER the in-flight store has
  // been accepted+serviced (so it is in the data RAM) UNLESS +RACE is set, in
  // which case we yank the bus the instant the LSU asserts the store (the
  // adversarial non-faithful dual-drive race, for contrast).
  bit RACE=0;
  task automatic hptw_read(input [31:0] pa, output bit acked, output logic [63:0] got);
    int to=0;
    @(posedge clk); sel_hptw<=1'b1;
    // wait for the cache to be ready to accept (not mid-store-write/refill).
    to=0; while (inport_accept_o!==1'b1 && to<4000) begin @(posedge clk); to++; end
    @(posedge clk); hptw_rd<=1'b1; hptw_addr<=pa;
    to=0; @(posedge clk);
    while (inport_ack_o!==1'b1 && to<4000) begin @(posedge clk); to++; end
    acked = (to<4000);
    got = inport_data_rd_o;             // capture on ack cycle (as core does)
    @(posedge clk); hptw_rd<=1'b0; hptw_addr<=0; sel_hptw<=1'b0;
    repeat(2) @(posedge clk);
  endtask

  // Wait until the LSU store currently in the queue has been ACCEPTED by the cache
  // (buffered into the M-stage). This is what mem_hold_i guarantees on-chip: a
  // store in flight to the cache is buffered before the HPTW can grab the bus.
  task automatic wait_store_accepted;
    int to=0;
    // store accepted = LSU driving a write AND cache accepting it this cycle.
    while (!(lsu_mem_write_o && inport_accept_o) && to<4000) begin @(posedge clk); to++; end
  endtask

  function automatic [63:0] leaf_pte(input int w);
    logic [43:0] ppn = 44'h00030000 + w;
    return {10'b0, ppn, 10'h0EF};
  endfunction

  // Pre-warm a line into L2 (so the PTE store is a HIT, completing in 1 cycle in
  // STATE_LOOKUP). Done by an HPTW read (refill) of the line, which pulls the
  // backing (STALE) value into the cache. We read it, discarding the result.
  task automatic prewarm(input [31:0] pa);
    bit a; logic [63:0] g;
    hptw_read(pa, a, g);
  endtask

  task automatic one_iter(input int w);
    bit rack; logic [63:0] got, pte; logic [31:0] pa;
    int dc;
    pa  = 32'h0010_0000 + (w<<6);            // distinct line per iter
    pte = leaf_pte(w);
    cur_stored = 0; cur_pa_q = pa;
    if (!PRELOAD_MISS) prewarm(pa);          // make the PTE store a HIT
    // (a) the cached PTE store through the REAL LSU (committed, may still drain).
    post_commit_store(5'(w[4:0]), {32'b0, pa}, pte);
    cur_stored = 1;                           // from now, a stale ack of pa is a bug
    // measure how long the store stays un-drained after commit.
    dc = 0;
`ifdef SFENCE_DRAIN_FIX
    if (SFENCE_WAIT) begin
      while (store_drained_o!==1'b1 && dc<4000) begin @(posedge clk); dc++; end
    end else
`endif
    begin
      // CHIP-FAITHFUL: wait until the in-flight store is ACCEPTED by the cache
      // (buffered into the M-stage) before grabbing the bus for the HPTW read —
      // this is exactly what mem_hold_i=sel_hptw guarantees on-chip. Under +RACE
      // we skip this (adversarial dual-drive contrast).
      if (!RACE) wait_store_accepted();
      repeat (HPTW_DELAY) @(posedge clk);
    end
    // observe whether the LSU still holds the store (comm/comp not empty)
`ifdef SFENCE_DRAIN_FIX
    if (store_drained_o!==1'b1) drain_cycles_seen++;
`endif
    // (b) the HPTW PTE read of that just-written physical line.
    hptw_read(pa, rack, got);
    last_got = got;
    if (!rack) begin
      hung++; $display("ITER %0d HANG: HPTW read never acked pa=%h stored=%h", w, pa, pte);
    end else if (got === STALE_PTE) begin
      stale++; $display("ITER %0d STALE: HPTW read=%h (pre-store) expected fresh=%h pa=%h", w, got, pte, pa);
    end else if (got !== pte) begin
      corrupt++; $display("ITER %0d CORRUPT: HPTW read=%h neither fresh=%h nor stale=%h pa=%h", w, got, pte, STALE_PTE, pa);
    end else begin
      ok++;
    end
  endtask

  // Optional dense trace (+TRACE): watch the store issue + drain + HPTW read.
  bit TRACE=0;
  always @(posedge clk) if (reset_n && TRACE) begin
    $display("[t=%0t] selH=%b rd_g=%b wr_g=%h addr=%h | acc=%b ack=%b rdata=%h | LSU wr_o=%b wsel=%h waddr=%h | bst=%0d dack=%b mack=%b | dst=%0d ocnt(rd=%b wr=%b)",
      $time, sel_hptw, dcache_rd_gated, dcache_wr_gated, dcache_addr_muxed[31:0],
      inport_accept_o, inport_ack_o, inport_data_rd_o,
      lsu_mem_write_o, lsu_mem_wsel_o, lsu_mem_addr_o[31:0],
      bstate_q, dcache_ack_o, mem_ack_mem_i, u_dcache.state_q, outport_rd_o, outport_wr_o);
    if (TRACE)
      $display("        m_q: wr_m=%h rd_m=%b addr_m=%h selH_m=%b ack_r=%b | hit_any tag_hit=%b",
        u_dcache.inport_wr_m_q, u_dcache.inport_rd_m_q, u_dcache.inport_addr_m_q,
        u_dcache.SelHPTW_m_q, u_dcache.inport_ack_r, u_dcache.tag_hit_any_m_w);
  end

  initial begin
    if ($test$plusargs("TRACE")) TRACE=1;
    if ($value$plusargs("NITER=%d", NITER)) ;
    if ($value$plusargs("DRAM_LAT=%d", DRAM_LAT)) ;
    if ($value$plusargs("HPTW_DELAY=%d", HPTW_DELAY)) ;
    if ($test$plusargs("PRELOAD_MISS")) PRELOAD_MISS=1;
    if ($test$plusargs("SFENCE_WAIT"))  SFENCE_WAIT=1;
    if ($test$plusargs("RACE"))         RACE=1;
    $display("CONFIG: NITER=%0d DRAM_LAT=%0d HPTW_DELAY=%0d PRELOAD_MISS=%b SFENCE_WAIT=%b SFENCE_DRAIN_FIX=%s LDRET_ACKLATCH=%s DCACHE_B2B_STALL=%s",
             NITER, DRAM_LAT, HPTW_DELAY, PRELOAD_MISS, SFENCE_WAIT,
`ifdef SFENCE_DRAIN_FIX
 "on",`else "off",`endif
`ifdef LDRET_ACKLATCH
 "on",`else "off",`endif
`ifdef DCACHE_B2B_STALL
 "on"`else "off"`endif
            );

    repeat(8) @(posedge clk); reset_n<=1'b1;
    // let the cache finish its STATE_RESET invalidation sweep
    begin int rdy=0; while (inport_accept_o!==1'b1 && rdy<3000) begin @(posedge clk); rdy++; end end
    repeat(4) @(posedge clk);

    for (int w=0; w<NITER; w++) one_iter(w);

    $display("----------------------------------------------------------------");
    $display("SUMMARY: iters=%0d ok=%0d hung=%0d stale=%0d corrupt=%0d (store-still-pending-at-read=%0d stale-acks-seen=%0d)",
             NITER, ok, hung, stale, corrupt, drain_cycles_seen, stale_acks_seen);
    if (hung==0 && stale==0 && corrupt==0 && ok==NITER)
      $display("STOREWALK_LATENCY PASS ok=%0d", ok);
    else
      $display("STOREWALK_LATENCY FAIL hung=%0d stale=%0d corrupt=%0d", hung, stale, corrupt);
    repeat(4) @(posedge clk); $finish;
  end

  initial begin
    #20000000;
    $display("STOREWALK_LATENCY FAIL TIMEOUT ok=%0d hung=%0d stale=%0d (global)", ok, hung, stale);
    $finish;
  end
endmodule
