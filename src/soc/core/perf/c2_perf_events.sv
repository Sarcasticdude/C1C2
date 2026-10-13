// c2_perf_events — PMU event generation and the exclusive commit-slot classifier.
//
// Contract: docs/PERF_COUNTERS.md. This module only OBSERVES the pipeline; none of its
// outputs feed back into core control. The counters themselves live in csr_file.sv.
//
//   cat_o   : exactly one commit-slot category per cycle (index into C2P_CAT_*), meaningful
//             whenever the cycle is counted. Categories sum to mcycle by construction.
//   ev2_o   : retired-instruction events  (HPM event set 2)
//   ev3_o   : memory-system events        (HPM event set 3)
//   ev4_o   : stall diagnostics, cycles   (HPM event set 4)

package c2_perf_pkg;
  // Instruction classes (ROB iclass field)
  localparam logic [3:0] IC_ALU    = 4'd0,  IC_LOAD  = 4'd1,  IC_STORE  = 4'd2,  IC_AMO    = 4'd3,
                         IC_MUL    = 4'd4,  IC_DIV   = 4'd5,  IC_BRANCH = 4'd6,  IC_JAL    = 4'd7,
                         IC_JALR   = 4'd8,  IC_CSR   = 4'd9,  IC_FENCE  = 4'd10, IC_FENCEI = 4'd11,
                         IC_SFENCE = 4'd12, IC_XRET  = 4'd13, IC_SYSTEM = 4'd14;

  // Commit-slot categories, PMU v2 root-cause taxonomy (bit index in HPM event set 1 and
  // classifier-bank index). Reference model: bench/host/cycle_audit.py (v2_attribute).
  localparam int NCAT = 24;
  localparam logic [4:0] CAT_RETIRE          = 5'd0,
                         CAT_TRAP            = 5'd1,
                         CAT_FETCH           = 5'd2,   // fetch handshake / fetch latency (no I$ miss)
                         CAT_ICACHE_MISS     = 5'd3,
                         CAT_ITLB            = 5'd4,
                         CAT_REDIRECT_BRANCH = 5'd5,   // flush + refill after a taken branch / jump
                         CAT_REDIRECT_TRAP   = 5'd6,   // trap entry / xRET
                         CAT_REDIRECT_FENCE  = 5'd7,   // fence.i / sfence.vma / satp write
                         CAT_HAZ_LOAD_USE    = 5'd8,
                         CAT_HAZ_MUL_TRUE    = 5'd9,
                         CAT_HAZ_MUL_FALSE   = 5'd10,  // mul_hazard's unqualified rd_exe term only
                         CAT_HAZ_DIV         = 5'd11,  // div_hazard / div_conflict
                         CAT_HAZ_ROB         = 5'd12,  // ROB full / ROB operand wait / store-forward hazards
                         CAT_HAZ_SERIAL      = 5'd13,  // CSR waits in ID for an empty ROB
                         CAT_LSU_HIT         = 5'd14,  // LSU busy without a D$ miss (hit latency, AMO)
                         CAT_DCACHE_MISS     = 5'd15,
                         CAT_DTLB            = 5'd16,
                         CAT_MMIO            = 5'd17,
                         CAT_MUL             = 5'd18,  // head waiting in the multiplier
                         CAT_DIV             = 5'd19,  // head waiting in the divider
                         CAT_COMMIT_BLOCK    = 5'd20,  // head complete, commit held (fault pre-check, LSU)
                         CAT_WFI             = 5'd21,
                         CAT_UNIT_PHANTOM    = 5'd22,  // internal tag only: slot vacated by MUL/DIV (never counted)
                         CAT_OTHER           = 5'd23;

  // Instruction class from the (decompressed) 32-bit encoding.
  function automatic logic [3:0] iclass_of(input logic [31:0] i);
    logic [6:0] op; logic [2:0] f3; logic [6:0] f7;
    op = i[6:0]; f3 = i[14:12]; f7 = i[31:25];
    unique case (op)
      7'b0000011: iclass_of = IC_LOAD;
      7'b0100011: iclass_of = IC_STORE;
      7'b0101111: iclass_of = IC_AMO;
      7'b0110011,
      7'b0111011: iclass_of = (f7 == 7'b0000001) ? (f3[2] ? IC_DIV : IC_MUL) : IC_ALU;
      7'b1100011: iclass_of = IC_BRANCH;
      7'b1101111: iclass_of = IC_JAL;
      7'b1100111: iclass_of = IC_JALR;
      7'b0001111: iclass_of = (f3 == 3'b001) ? IC_FENCEI : IC_FENCE;
      7'b1110011: begin
        if (f3 != 3'b000)                          iclass_of = IC_CSR;
        else if (f7 == 7'b0001001)                 iclass_of = IC_SFENCE;
        else if (i == 32'h3020_0073 || i == 32'h1020_0073) iclass_of = IC_XRET;   // mret / sret
        else                                       iclass_of = IC_SYSTEM;         // ecall/ebreak/wfi
      end
      default:    iclass_of = IC_ALU;
    endcase
  endfunction
endpackage


module c2_perf_events
  import c2_perf_pkg::*;
#(
  parameter int ROB_ID_W = 5
)(
  input  logic                clk,
  input  logic                reset_n,

  // ---- ROB observation ----
  input  logic                retire,            // rob.commit
  input  logic [3:0]          retire_iclass,
  input  logic                retire_redirect,   // retiring head took a branch/jump
  input  logic                retire_rvc,
  input  logic                head_valid,
  input  logic                head_complete,
  input  logic [3:0]          head_iclass,
  input  logic                head_blocked,
  input  logic [ROB_ID_W-1:0] rob_head,
  input  logic                rob_full,
  input  logic                rob_empty,
  input  logic                rob_insert,        // a dispatch allocates a ROB entry this cycle
  input  logic [ROB_ID_W-1:0] rob_tail,          // the ROB id that dispatch allocates

  // ---- redirects / traps ----
  input  logic                trap,
  input  logic                is_interrupt,
  input  logic                pc_sel_mem,        // taken branch / jump in MEM (level, re-fires while MEM is held)
  input  logic                mem_wb_reg_en,
  input  logic                exe_mem_reg_en,    // EXE advances (a hazard bubble is injected only then)
  input  logic                trap_ret_mem,      // mret/sret redirect
  input  logic                fenceiM,
  input  logic                sfencevmaM,        // includes satp writes

  // ---- MEM-stage ownership ----
  input  logic                inst_valid_mem,
  input  logic [ROB_ID_W-1:0] rob_id_mem,
  input  logic                lsu_complete,      // registered LSU -> ROB completion this cycle
  input  logic [ROB_ID_W-1:0] lsu_complete_id,

  // ---- translation ----
  input  logic                itlb_miss,         // ITLBMissF
  input  logic                itlb_miss_or_upd,  // ITLBMissOrUpdateAF
  input  logic                dtlb_miss,         // DTLBMissM
  input  logic                dtlb_miss_or_upd,  // DTLBMissOrUpdateDAM
  input  logic                ptw_busy,          // sel_hptw
  input  logic                dprecheck_hold,
  input  logic                dmmu_serve_mem,

  // ---- MMIO ----
  input  logic                uncached_stall,
  input  logic                uncached_fire,

  // ---- global pipeline stalls ----
  input  logic                lsu_stall,
  input  logic                atomic_unit_stall,
  input  logic                icache_stall,
  input  logic                wfi_wait_stall,
  input  logic                fencei_drain_stall,
  input  logic                sfence_drain_stall,

  // ---- caches: {CacheMiss pulse, CacheAccess, CacheStall, refill bus request, write-back bus request} ----
  input  logic [4:0]          ic_perf,
  input  logic [4:0]          dc_perf,
  // ---- AXI handshakes at the core boundary (core clock domain, before the SoC CDC) ----
  input  logic [1:0]          ic_axi,            // {AR, last R}
  input  logic [4:0]          dc_axi,            // {AR, R beat, last R, AW, B}

  // ---- ID stage ----
  input  logic                inst_valid_id,
  input  logic                csr_inst_id,
  input  logic                rob_read_stall,
  input  logic                fetch_straddle,    // IADU needs the next word (32-bit instr straddling)

  // ---- control_unit hazard terms:
  //      {div_conflict, div_hazard, mul_rd_exe_nonmul, mul_hazard, load_hazard_lsu, load_hazard_id}
  input  logic [5:0]          haz,

  // ---- divider ownership ----
  input  logic                div_busy,
  input  logic [ROB_ID_W-1:0] div_rob_id,

  // ---- v2 classifier: stage registers, enables and effective clears (data_path.sv) ----
  input  logic                inst_valid_if2,
  input  logic                inst_valid_exe,
  input  logic                inst_valid_wb,
  input  logic [ROB_ID_W-1:0] rob_id_exe,
  input  logic [ROB_ID_W-1:0] rob_id_wb,
  input  logic                if_id_reg_en,
  input  logic                id_exe_reg_en,
  input  logic                clr_id_eff,        // IF2->ID register clear (incl. delayed/persistent flush)
  input  logic                clr_exe_eff,       // ID->EXE register clear
  input  logic                clr_mem_eff,       // EXE->MEM register clear (incl. MUL/DIV leaving the path)
  input  logic                clr_wb_eff,        // MEM->WB register clear
  input  logic                is_mul_exe,
  input  logic                is_div_exe,
  input  logic                stfwd_hazard,
  input  logic                precise_block_raw,

  output logic [4:0]          cat_o,
  output logic [23:0]         ev2_o,
  output logic [23:0]         ev3_o,
  output logic [23:0]         ev4_o
);

  wire ic_miss_pulse = ic_perf[4], ic_access = ic_perf[3], ic_stall = ic_perf[2], ic_refill = ic_perf[1];
  wire dc_miss_pulse = dc_perf[4], dc_access = dc_perf[3], dc_stall = dc_perf[2], dc_refill = dc_perf[1],
       dc_wb_req = dc_perf[0];

  // Outstanding AXI transactions (request handshake +1, completion handshake -1). Their busy
  // cycles measure the full bus round trip: CDC + interconnect + MIG + DDR2.
  logic [2:0] dc_rd_out, dc_wr_out, ic_rd_out;
  always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n) begin
      dc_rd_out <= '0; dc_wr_out <= '0; ic_rd_out <= '0;
    end else begin
      dc_rd_out <= dc_rd_out + {2'b0, dc_axi[4]} - {2'b0, dc_axi[2]};
      dc_wr_out <= dc_wr_out + {2'b0, dc_axi[1]} - {2'b0, dc_axi[0]};
      ic_rd_out <= ic_rd_out + {2'b0, ic_axi[1]} - {2'b0, ic_axi[0]};
    end
  end

  // ---------------- redirect event (counted once per redirecting instruction) ----------------
  // pc_sel_mem is a LEVEL that re-fires while MEM is held; deduplicate on the ROB id.
  wire br_redirect = pc_sel_mem & inst_valid_mem;
  logic                br_redirect_q;
  logic [ROB_ID_W-1:0] br_redirect_id_q;
  wire br_redirect_evt = br_redirect & ~(br_redirect_q & (rob_id_mem == br_redirect_id_q));

  // ---------------- walk type and edges ----------------
  logic dwalk_q, ptw_busy_q, dc_wb_q;
  always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n) begin
      dwalk_q    <= 1'b0;
      ptw_busy_q <= 1'b0;
      dc_wb_q    <= 1'b0;
      br_redirect_q    <= 1'b0;
      br_redirect_id_q <= '0;
    end else begin
      br_redirect_q    <= br_redirect;
      br_redirect_id_q <= rob_id_mem;
      if (!ptw_busy) dwalk_q <= dtlb_miss_or_upd;   // D-side has walker priority; frozen while walking
      ptw_busy_q <= ptw_busy;
      dc_wb_q    <= dc_wb_req;
    end
  end
  wire walk_start = ptw_busy & ~ptw_busy_q;

  // =====================================================================================
  // PMU v2 commit-slot classifier (rules "v2.1"): root-cause accounting (docs/PERF_COUNTERS.md).
  // Bit-exact reference model: bench/host/cycle_audit.py v2_attribute().
  //
  // The "slot" reaching the commit point at cycle u is what the WB register held during u-1:
  //   FREEZE(cause at u-2) if WB was not reloaded at the edge u-2 -> u-1;
  //   BUBBLE(birth tag)    if it was reloaded with a bubble;
  //   an instruction slot  (or a MUL/DIV phantom: the bubble a MUL/DIV leaves in the path).
  // A cycle with no retirement and no trap is charged to the FREEZE/BUBBLE cause; to the cause
  // recorded on an instruction slot whose instruction already retired ("consumed"); and only
  // when the slot is a PENDING instruction slot (the commit point expected an instruction that
  // is not ready) to the unit holding the ROB head. An early retirement (head retires while its
  // own slot is still in MEM/WB) records the covered cause on its own slot: exact pairing.
  // =====================================================================================
  wire csr_serialize = csr_inst_id & ~rob_empty;
  wire mem_cls  = (head_iclass == IC_LOAD) | (head_iclass == IC_STORE) | (head_iclass == IC_AMO);
  wire in_mem   = inst_valid_mem & (rob_id_mem == rob_head);
  wire in_wb    = inst_valid_wb  & (rob_id_wb  == rob_head);
  // PTW ownership: the latched walk side (dwalk_q: D-side has priority, frozen while walking).
  wire dside_tlb = dtlb_miss | (ptw_busy &  dwalk_q);
  wire iside_tlb = itlb_miss | (ptw_busy & ~dwalk_q);

  // Why the pipeline is frozen this cycle (pipeline_controller.sv enable terms).
  logic [4:0] freeze_cause;
  always_comb begin
    if (lsu_stall) begin
      if (dside_tlb)            freeze_cause = CAT_DTLB;
      else if (uncached_stall)  freeze_cause = CAT_MMIO;
      else if (dc_stall)        freeze_cause = CAT_DCACHE_MISS;
      else                      freeze_cause = CAT_LSU_HIT;
    end
    // atomic_unit_stall = page walk | D$ request handshake | uncached access | sfence/fence.i drain
    // | WFI wait (data_path.sv); it has no AMO term. The handshake term (hptw_pipeline_stall, named
    // after the HPTW but asserted for every core D$ request) was high only together with
    // lsu_stall, which is checked first above, on every cycle of the 24 bare-metal audit dumps
    // (bench/results/audit_v2f/atomic_overlap.txt). Not yet checked under Linux (page walks).
    else if (atomic_unit_stall) begin
      if (wfi_wait_stall)                              freeze_cause = CAT_WFI;
      else if (fencei_drain_stall | sfence_drain_stall) freeze_cause = CAT_REDIRECT_FENCE;
      else if (uncached_stall)                         freeze_cause = CAT_MMIO;
      // page walk: while the walker is busy its side is latched (dwalk_q); in the launch cycle
      // (HPTWStall already high, SelHPTW still low) it is the side being requested now.
      else                                             freeze_cause = (ptw_busy ? dwalk_q : dtlb_miss_or_upd)
                                                                      ? CAT_DTLB : CAT_ITLB;
    end
    else if (icache_stall) begin
      if (iside_tlb)            freeze_cause = CAT_ITLB;
      else if (ic_stall)        freeze_cause = CAT_ICACHE_MISS;
      else                      freeze_cause = CAT_FETCH;
    end
    else if (haz[5])            freeze_cause = CAT_HAZ_DIV;       // div_conflict
    else                        freeze_cause = CAT_OTHER;
  end

  logic [4:0] redir_now;
  always_comb begin
    if (trap | trap_ret_mem)        redir_now = CAT_REDIRECT_TRAP;
    else if (fenceiM | sfencevmaM)  redir_now = CAT_REDIRECT_FENCE;
    else if (br_redirect)           redir_now = CAT_REDIRECT_BRANCH;
    else                            redir_now = CAT_OTHER;
  end
  wire redir_any = trap | trap_ret_mem | fenceiM | sfencevmaM | br_redirect;

  logic [4:0] haz_tag;
  always_comb begin
    if (haz[0] | haz[1])            haz_tag = CAT_HAZ_LOAD_USE;
    else if (haz[2])                haz_tag = haz[3] ? CAT_HAZ_MUL_FALSE : CAT_HAZ_MUL_TRUE;
    else if (haz[4] | haz[5])       haz_tag = CAT_HAZ_DIV;
    else if (csr_serialize)         haz_tag = CAT_HAZ_SERIAL;
    else if (rob_full | rob_read_stall | stfwd_hazard) haz_tag = CAT_HAZ_ROB;
    else                            haz_tag = CAT_OTHER;
  end

  // Per stage register: birth tag of the bubble it holds; for MEM/WB also the phantom owner and
  // the "consumed" mark (+ the covered cause) of an early-retired instruction's slot.
  logic [4:0]          tag_id_q, tag_exe_q, tag_mem_q, tag_wb_q;
  logic [ROB_ID_W-1:0] own_mem_q, own_wb_q;
  logic                cons_mem_q, cons_wb_q;
  logic [4:0]          ctag_mem_q, ctag_wb_q;
  logic [4:0]          last_redir_q, refill_q;                 // refill_q == CAT_OTHER: none pending
  logic [4:0]          fetch_tag;
  always_comb begin
    if (iside_tlb)                          fetch_tag = CAT_ITLB;
    else if (ic_stall)                      fetch_tag = CAT_ICACHE_MISS;
    else if (refill_q != CAT_OTHER)         fetch_tag = refill_q;
    else                                    fetch_tag = CAT_FETCH;
  end
  wire [4:0] redir_or_last = redir_any ? redir_now : last_redir_q;

  // Slot reaching the commit point (copies of WB during u-1, and the freeze cause at u-2).
  logic       wbload_q1, wbload_q2, v_wb_q1, cons_wb_q1;
  logic [4:0] fr_q1, fr_q2, tag_wb_q1, ctag_wb_q1;
  logic [ROB_ID_W-1:0] id_wb_q1, own_wb_q1;
  wire        slot_non  = ~wbload_q2 | (~v_wb_q1 & (tag_wb_q1 != CAT_UNIT_PHANTOM));
  wire [4:0]  slot_non_tag = ~wbload_q2 ? fr_q2 : tag_wb_q1;
  wire        slot_cons = ~slot_non & cons_wb_q1;
  wire        slot_pend = ~slot_non & ~cons_wb_q1;
  wire [4:0]  slot_cause = slot_non ? slot_non_tag : ctag_wb_q1;     // valid when ~slot_pend
  wire [ROB_ID_W-1:0] arrival_id = v_wb_q1 ? id_wb_q1 : own_wb_q1;    // owner of a pending slot

  // passed_q[i]: the slot of ROB entry i has reached the commit point (set on arrival, cleared
  // when the entry is re-allocated). Once the head's slot has arrived, the head is "late": any
  // slot arriving after it belongs to a younger instruction that cannot retire first.
  localparam int NROB = 1 << ROB_ID_W;
  logic [NROB-1:0] passed_q;
  wire head_late = head_valid & (passed_q[rob_head] | (slot_pend & (arrival_id == rob_head)));

  // Early retirement: mark the retiring head's own slot if it is still in WB (loaded into this
  // cycle) or MEM, or is its phantom there.
  wire debt      = retire & ~slot_pend & ~passed_q[rob_head];       // head's own slot still upstream
  wire mark_wb   = debt & in_wb & wbload_q1;
  wire mark_mem  = debt & ~mark_wb & (in_mem |
                   (~inst_valid_mem & (tag_mem_q == CAT_UNIT_PHANTOM) & (own_mem_q == rob_head)));
  wire mark_wbp  = debt & ~mark_wb & ~mark_mem & ~inst_valid_wb & (tag_wb_q == CAT_UNIT_PHANTOM) &
                   (own_wb_q == rob_head) & wbload_q1;
  wire cons_mem_m = cons_mem_q | mark_mem;
  wire [4:0] ctag_mem_m = mark_mem ? slot_cause : ctag_mem_q;

  always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n) begin
      tag_id_q <= CAT_OTHER; tag_exe_q <= CAT_OTHER; tag_mem_q <= CAT_OTHER; tag_wb_q <= CAT_OTHER;
      own_mem_q <= '0; own_wb_q <= '0; cons_mem_q <= 1'b0; cons_wb_q <= 1'b0;
      ctag_mem_q <= CAT_OTHER; ctag_wb_q <= CAT_OTHER;
      last_redir_q <= CAT_REDIRECT_BRANCH; refill_q <= CAT_OTHER;
      wbload_q1 <= 1'b0; wbload_q2 <= 1'b0; v_wb_q1 <= 1'b0; cons_wb_q1 <= 1'b0;
      fr_q1 <= CAT_OTHER; fr_q2 <= CAT_OTHER; tag_wb_q1 <= CAT_OTHER; ctag_wb_q1 <= CAT_OTHER;
    end else begin
      if (redir_any) last_redir_q <= redir_now;
      if (if_id_reg_en & inst_valid_if2 & ~clr_id_eff) refill_q <= CAT_OTHER;
      else if (redir_any)                               refill_q <= redir_now;
      // WB
      if (clr_wb_eff) begin
        tag_wb_q <= CAT_REDIRECT_TRAP; cons_wb_q <= 1'b0;
      end else if (mem_wb_reg_en) begin
        tag_wb_q <= tag_mem_q; own_wb_q <= own_mem_q; cons_wb_q <= cons_mem_m; ctag_wb_q <= ctag_mem_m;
      end
      // MEM
      if (clr_mem_eff) begin
        cons_mem_q <= 1'b0;
        if (redir_any)                                           tag_mem_q <= redir_now;
        else if ((is_mul_exe | is_div_exe) & exe_mem_reg_en) begin
          tag_mem_q <= CAT_UNIT_PHANTOM; own_mem_q <= rob_id_exe;
        end
        else if (haz[5])                                         tag_mem_q <= CAT_HAZ_DIV;
        else                                                     tag_mem_q <= last_redir_q;
      end else if (exe_mem_reg_en) begin
        tag_mem_q <= tag_exe_q; cons_mem_q <= 1'b0;
      end else begin
        cons_mem_q <= cons_mem_m; ctag_mem_q <= ctag_mem_m;
      end
      // EXE
      if (clr_exe_eff)         tag_exe_q <= redir_any ? redir_now : haz_tag;
      else if (id_exe_reg_en)  tag_exe_q <= tag_id_q;
      // ID
      if (clr_id_eff)          tag_id_q <= redir_or_last;
      else if (if_id_reg_en)   tag_id_q <= inst_valid_if2 ? CAT_OTHER : fetch_tag;
      // commit-point history
      wbload_q1  <= mem_wb_reg_en | clr_wb_eff;  wbload_q2 <= wbload_q1;
      fr_q1      <= freeze_cause;                fr_q2     <= fr_q1;
      v_wb_q1    <= inst_valid_wb;               tag_wb_q1 <= tag_wb_q;
      cons_wb_q1 <= cons_wb_q | mark_wb | mark_wbp;
      ctag_wb_q1 <= (mark_wb | mark_wbp) ? slot_cause : ctag_wb_q;
      id_wb_q1   <= rob_id_wb;                   own_wb_q1 <= own_wb_q;
    end
  end

  // Unit holding the head, used only when the commit point expected an instruction (slot_pend).
  logic [4:0] unit_cat;
  always_comb begin
    if (!head_valid)                                                unit_cat = CAT_OTHER;
    else if (head_iclass == IC_SYSTEM && in_mem && wfi_wait_stall)  unit_cat = CAT_WFI;
    else if (head_complete)                                         unit_cat = CAT_COMMIT_BLOCK;
    else if (mem_cls) begin
      if (dside_tlb | head_blocked)  unit_cat = CAT_DTLB;
      else if (uncached_stall)       unit_cat = CAT_MMIO;
      else if (dc_stall)             unit_cat = CAT_DCACHE_MISS;
      else                           unit_cat = CAT_LSU_HIT;
    end
    else if (head_iclass == IC_MUL)  unit_cat = CAT_MUL;
    else if (head_iclass == IC_DIV)  unit_cat = CAT_DIV;
    else                             unit_cat = CAT_OTHER;
  end

  always_comb begin
    if (retire)          cat_o = CAT_RETIRE;
    else if (trap)       cat_o = CAT_TRAP;
    else if (head_late)  cat_o = unit_cat;       // the head's own slot arrived; it is not ready
    else if (~slot_pend) cat_o = slot_cause;     // still waiting for slots older than the head's
    else                 cat_o = CAT_OTHER;      // (not reachable in the audited runs)
  end

  always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n) passed_q <= '0;
    else begin
      if (slot_pend)  passed_q[arrival_id] <= 1'b1;
      if (rob_insert) passed_q[rob_tail]   <= 1'b0;   // re-allocated entry (clear wins)
    end
  end

  // Diagnostics: a retirement covered a lost slot after its own slot had passed (loss hidden
  // under the late head), and a covered loss whose own slot could not be located (expect 0).
  wire covered     = retire & ~slot_pend;
  wire cover_dropped    = covered & passed_q[rob_head];
  wire cover_unlocated  = debt & ~mark_wb & ~mark_mem & ~mark_wbp;

  // ---------------- event set 2: retired-instruction events ----------------
  always_comb begin
    ev2_o     = '0;
    ev2_o[0]  = retire;
    ev2_o[1]  = retire & (retire_iclass == IC_LOAD);
    ev2_o[2]  = retire & (retire_iclass == IC_STORE);
    ev2_o[3]  = retire & (retire_iclass == IC_AMO);
    ev2_o[4]  = retire & (retire_iclass == IC_BRANCH);
    ev2_o[5]  = retire & (retire_iclass == IC_BRANCH) & retire_redirect;
    ev2_o[6]  = retire & (retire_iclass == IC_JAL);
    ev2_o[7]  = retire & (retire_iclass == IC_JALR);
    ev2_o[8]  = retire & (retire_iclass == IC_MUL);
    ev2_o[9]  = retire & (retire_iclass == IC_DIV);
    ev2_o[10] = retire & (retire_iclass == IC_CSR);
    ev2_o[11] = retire & ((retire_iclass == IC_FENCE) | (retire_iclass == IC_FENCEI) | (retire_iclass == IC_SFENCE));
    ev2_o[12] = retire & (retire_iclass == IC_XRET);
    ev2_o[13] = retire & retire_rvc;
    ev2_o[14] = trap & ~is_interrupt;
    ev2_o[15] = trap &  is_interrupt;
  end

  // ---------------- event set 3: memory system ----------------
  always_comb begin
    ev3_o     = '0;
    ev3_o[0]  = ic_access;                     // I$ access
    ev3_o[1]  = ic_miss_pulse;                 // I$ miss (one pulse per miss)
    ev3_o[2]  = dc_access & ~ptw_busy;         // D$ demand access
    ev3_o[3]  = dc_miss_pulse & ~ptw_busy;     // D$ demand miss
    ev3_o[4]  = dc_wb_req & ~dc_wb_q;          // D$ dirty line write-back started
    ev3_o[5]  = walk_start & ~dwalk_q;         // ITLB miss -> walk
    ev3_o[6]  = walk_start &  dwalk_q;         // DTLB miss -> walk
    ev3_o[7]  = ptw_busy;                      // PTW busy cycles
    ev3_o[8]  = uncached_fire;                 // MMIO accesses
    ev3_o[9]  = dc_access & ptw_busy;          // D$ accesses made by the PTW
    ev3_o[10] = ic_stall;                      // I$ miss/refill cycles
    ev3_o[11] = dc_stall;                      // D$ miss/refill/flush cycles
    // PMU v1.1 miss-phase breakdown (cycles unless noted)
    ev3_o[12] = dc_refill;                     // D$ refill waiting on the bus
    ev3_o[13] = dc_wb_req;                     // D$ dirty write-back pending
    ev3_o[14] = dc_stall & ~dc_refill & ~dc_wb_req;   // D$ miss detect / install / flush sweep
    ev3_o[15] = dc_rd_out != 0;                // D-side AXI read outstanding (bus+DDR round trip)
    ev3_o[16] = dc_axi[4];                     // D-side AXI read requests (AR handshakes, count)
    ev3_o[17] = dc_axi[3];                     // D-side AXI read data beats (count)
    ev3_o[18] = dc_wr_out != 0;                // D-side AXI write outstanding
    ev3_o[19] = dc_axi[1];                     // D-side AXI write requests (AW handshakes, count)
    ev3_o[20] = ic_refill;                     // I$ refill waiting on the bus
    ev3_o[21] = ic_rd_out != 0;                // I-side AXI read outstanding
    ev3_o[22] = ic_axi[1];                     // I-side AXI read requests (count)
    ev3_o[23] = ic_stall & ~ic_refill;         // I$ miss detect / install
  end

  // ---------------- event set 4: stall diagnostics (cycles) ----------------
  wire bubble = inst_valid_id & exe_mem_reg_en;
  always_comb begin
    ev4_o     = '0;
    ev4_o[0]  = rob_full;
    ev4_o[1]  = rob_empty;
    ev4_o[2]  = icache_stall;
    ev4_o[3]  = lsu_stall;
    ev4_o[4]  = atomic_unit_stall;
    // Hazard bubbles: a valid ID instruction is held while EXE advances (a bubble is injected).
    ev4_o[5]  = bubble & (haz[0] | haz[1]);    // load-use (ID vs EXE load, or vs in-flight LSU load)
    ev4_o[6]  = bubble & haz[2];               // mul_hazard (all terms)
    ev4_o[7]  = bubble & haz[3];               // stalled ONLY by mul_hazard's unqualified rd_exe term
    ev4_o[8]  = haz[5];                        // div structural conflict (cycles)
    ev4_o[9]  = inst_valid_id & csr_inst_id & ~rob_empty;   // CSR waiting in ID for an empty ROB
    ev4_o[10] = rob_read_stall;                // ROB operand not ready
    ev4_o[11] = fencei_drain_stall;
    ev4_o[12] = sfence_drain_stall;
    ev4_o[13] = br_redirect_evt;               // taken branch/jump redirects (one per instruction)
    ev4_o[14] = fetch_straddle;
    ev4_o[15] = ~inst_valid_id;
    ev4_o[16] = bubble & haz[4];               // div_hazard (RAW on in-flight DIV)
    ev4_o[17] = cover_dropped;                 // v2: retirement covered a lost slot behind a late head (loss hidden)
    ev4_o[18] = cover_unlocated;               // v2: covered loss whose own slot was not found upstream (expect 0)
  end

`ifdef PMU_ASSERT
  // Every counted cycle has exactly one category by construction (single encoder); check the
  // retire <-> RETIRE equivalence and that the encoder never produces an out-of-range index.
  always_ff @(posedge clk) if (reset_n) begin
    assert ((cat_o == CAT_RETIRE) == retire) else $error("PMU: RETIRE category != retire");
    assert (cat_o < NCAT)                     else $error("PMU: category out of range %0d", cat_o);
    assert (cat_o != CAT_UNIT_PHANTOM)        else $error("PMU: internal phantom tag counted");
  end
`endif

endmodule
