//abstract access
import common_pkg::*;
import debug_pkg::*;

module dm(
  input         rst_i,
  input         clk_i,

  // DMI
  input onebit_sig_e dmi_wr_i,
  input onebit_sig_e dmi_rd_i,
  input dm_addresses_e dmi_ad_i,
  input [31:0]  dmi_di_i,
  output logic[31:0] dmi_do_o,

  // Debug Module Status
  input onebit_sig_e resumeack_i,
  input onebit_sig_e running_i,
  input onebit_sig_e halted_i,

  output onebit_sig_e haltreq_o,
  output onebit_sig_e resumereq_o,
  output onebit_sig_e ndmreset_o,

  output onebit_sig_e ar_en_o,
  output onebit_sig_e ar_wr_o,
  output logic[15:0] ar_ad_o,
  input  onebit_sig_e ar_done_i,
  input [63:0]  ar_di_i,                    // RV64 abstract-cmd result (Issue 11, 2026-06-06)
  output logic[63:0] ar_do_o,               // {data1, data0} for RV64 writes

  output onebit_sig_e am_en_o,
  output onebit_sig_e am_wr_o,
  output logic[2:0] am_st_o,
  output logic[31:0] am_ad_o,
  input [63:0]  am_di_i,                    // widened for port-consistency; only low 32 used
  output logic[63:0] am_do_o,
  input  onebit_sig_e am_done_i
);

//registers
logic [31:0] dmstatus;
logic [31:0] dmcontrol;
logic [31:0] abstractcs;
logic [31:0] command;
logic [31:0] abstractauto;
logic [31:0] data0;
logic [31:0] data1;
// hw_015 (2026-06-07): data2/data3 for XLEN=64 abstract memory address (arg1).
// Per RISC-V Debug Spec §3.6.1.1, for XLEN=64 abstract memory access,
// arg1 (address) lives in data2+data3 (low 32, high 32), NOT data1. Without
// these, OpenOCD's mdw/mww would write the address to non-existent data2/data3
// and the AccessMemory FSM read whatever stale data1 happened to hold.
// Symptom: all mww/mdw silently fail with abstractcs.cmderr=0 + reads return 0
// (or random stale values), because the actual AXI access went to address 0
// or wherever data1 last was. See PARALLEL/findings/silicon_002.md.
logic [31:0] data2;
logic [31:0] data3;

logic ackhavereset;
logic dmactive;
logic busy;
logic [7:0] cmdtype;
logic [15:0] regno;
logic write;
logic transfer;
logic aapostincrement;
logic [2:0]aasize;
enum logic [1:0] {IDLE, DECODE, POST} pstate, nstate;
logic autoexeccmd;


always_ff@(posedge clk_i, posedge rst_i)
begin : dmstatus_reg

  if(rst_i) begin 
    dmstatus[19] <= 'b0;
    dmstatus[18] <= 'b0;
    dmstatus[17] <= 'b0;
    dmstatus[16] <= 'b0;
    dmstatus[11] <= 'b0;
    dmstatus[10] <= 'b0;
    dmstatus[9]  <= 'b0;
    dmstatus[8]  <= 'b0;
  end else begin 
    //ndmreset logic and clear
    if(ndmreset_o)
    begin
      dmstatus[19] <= 1'b1;
      dmstatus[18] <= 1'b1;
    end
    else if(ackhavereset)
    begin
      dmstatus[19] <= 1'b0;
      dmstatus[18] <= 1'b0;
    end
      // hw059 FIX: STICKY resumeack (RISC-V debug spec). The hart now resumes
      // correctly (hw058 resumereq auto-clear -> dmstatus.allrunning=1), but
      // OpenOCD polls allresumeack (bit17) to confirm, and the raw resumeack_i
      // (= transient core RESUME state, ~2 core cycles) is far too brief to
      // catch over slow JTAG. OpenOCD then declares "Failed to resume" and
      // CANCELS the request (re-halting the already-running hart after ~6
      // instr). Per spec, allresumeack/anyresumeack are STICKY: set when the
      // hart resumes, cleared only when a new resumereq is written. Latch them.
      if(dmi_wr_i && dmi_ad_i == DMCONTROL && dmi_di_i[30]) begin
        dmstatus[17] <= 1'b0;          // new resumereq clears the sticky ack
        dmstatus[16] <= 1'b0;
      end else if(resumeack_i) begin
        dmstatus[17] <= 1'b1;          // hart resumed -> latch ack until next req
        dmstatus[16] <= 1'b1;
      end
      dmstatus[11] <= running_i;
      dmstatus[10] <= running_i;
      dmstatus[9]  <= halted_i;
      dmstatus[8]  <= halted_i;
  end
end : dmstatus_reg


//dmcontrol logic
assign haltreq_o = onebit_sig_e'(dmcontrol[31]);
assign resumereq_o = onebit_sig_e'(dmcontrol[30]);
assign ackhavereset = dmcontrol[28];
assign ndmreset_o = onebit_sig_e'(dmcontrol[1]);
assign dmactive = dmcontrol[0];

always_ff@(posedge clk_i or posedge rst_i)
begin : dmcontrol_reg
  if(rst_i)
  begin
    dmcontrol[31] <= 1'b0;
    dmcontrol[30] <= 1'b0;
    dmcontrol[28] <= 1'b0;
    dmcontrol[1] <= 1'b0;
    dmcontrol[0] <= 1'b0;
  end
  else if(dmi_wr_i && dmi_ad_i == DMCONTROL)
    begin
      dmcontrol[31] <= dmi_di_i[31];
      dmcontrol[30] <= dmi_di_i[30];
      dmcontrol[28] <= dmi_di_i[28];
      dmcontrol[1] <= dmi_di_i[1];
      dmcontrol[0] <= dmi_di_i[0];
    end
  // hw060 FIX: auto-clear haltreq (dmcontrol[31]) once the hart is HALTED.
  // EXACT TWIN of the hw058 resumereq bug: haltreq was a persistent level with
  // no auto-clear, so a resume whose haltreq=0 write doesn't land in time
  // (timing slop after a large abstract-mem load, aggravated by the marginal
  // JTAG link) leaves dbg_haltreq high -> core_dbg_fsm re-halts the instant the
  // first instruction retires (cause=HALTREQ, step=0 — matches silicon dcsr
  // 0x4000b0c3). Per the RISC-V debug spec a HALTED hart ignores haltreq, so
  // clearing it once halted is spec-correct and means haltreq can NEVER persist
  // into the next resume. Guarded by !resumeack_i (resumeack_i = pstate==RESUME,
  // which core_halted also counts as halted) so it never races the resume FSM.
  // A host DMCONTROL write still wins (earlier else-if), so re-halting works.
  else if(halted_i && !resumeack_i)
    dmcontrol[31] <= 1'b0;
  // hw058 FIX: auto-clear resumereq (dmcontrol[30]) on resume-ack. Per the
  // RISC-V debug spec resumereq is write-1-one-shot, but this design left it a
  // persistent level — and core_dbg_fsm reaches RUNNING only when resumereq
  // DROPS (HALTED->RESUME on req=1, RESUME->RUNNING on req=0). Without an
  // auto-clear the core stays stuck in RESUME (halted, 0 instr) unless OpenOCD
  // happens to write resumereq=0 later -> INTERMITTENT resume (R1 sometimes
  // runs free, sometimes 0). resumeack_i = (core pstate==RESUME): the hart has
  // accepted the resume, so dropping resumereq now drives RESUME->RUNNING
  // reliably, independent of host behavior.
  else if(resumeack_i)
    dmcontrol[30] <= 1'b0;
end : dmcontrol_reg

//abstractcs
logic aaccess;
// hw_015 (2026-06-07): include DATA2/DATA3 (XLEN=64 abstract mem address) in the
// "abstract command in flight; data-reg access not allowed" gate.
assign aaccess = (dmi_wr_i && (dmi_ad_i == ABSTRACTCS || dmi_ad_i == COMMAND || dmi_ad_i == DATA0 || dmi_ad_i == DATA1 || dmi_ad_i == DATA2 || dmi_ad_i == DATA3 || dmi_ad_i == ABSTRACTAUTO)) ||
                 (dmi_rd_i && (dmi_ad_i == DATA0 || dmi_ad_i == DATA1 || dmi_ad_i == DATA2 || dmi_ad_i == DATA3));
always_ff@(posedge clk_i or posedge rst_i)
begin : abstractcs_reg
  if(rst_i)
    abstractcs[10:8] <= 3'd0;
  else if(!abstractcs[12] && dmi_wr_i && dmi_ad_i == ABSTRACTCS)
    abstractcs[10:8] <= (~dmi_di_i[10:8]) & abstractcs[10:8];
  else if(abstractcs[12] && abstractcs[10:8] == 3'd0 && aaccess)
    abstractcs[10:8] <= 3'd1;
  else if(ar_en_o && (aasize != 3'd2 && aasize != 3'd3))
    abstractcs[10:8] <= 3'd2;             // cmderr=2: unsupported aarsize (Issue 11 part 2, 2026-06-06)
  // hw_015 (2026-06-07): memory-side gate now ACCEPTS aamsize=3 (8-byte).
  // OpenOCD's load_image uses aamsize=3 for 64-bit-aligned writes on XLEN=64.
  // The DBGA bridge supplies {data1, data0} as the 64-bit write payload and
  // wstrb=8'hFF (handled in soc_top.sv DBGA FSM for aamsize=3).
  // For reads, data0+data1 capture the low+high halves of am_di_i.
  // Original F-A10 (2026-06-06) gated aamsize=3 because the store_aligner only
  // handled byte/half/word; we now bypass the aligner for size=3.
  // Sizes > 3 (i.e. 128-bit etc.) still rejected.
  else if(am_en_o && (aasize != 3'd0 && aasize != 3'd1 && aasize != 3'd2 && aasize != 3'd3))
    abstractcs[10:8] <= 3'd2;             // cmderr=2: unsupported aamsize for memory
  /*else
    abstractcs[10:8] <= 3'd0;*/
end : abstractcs_reg
always_ff@(posedge clk_i or posedge rst_i)
begin
  if(rst_i)
    abstractcs[12]  <= 1'b0;
  else
    abstractcs[12] <= busy;
end

//command
assign cmdtype = command[31:24];
assign regno = command[15:0];
assign write = command[16];
assign transfer = command[17];
assign aapostincrement = command[19];
assign aasize = command[22:20];

always_ff@(posedge clk_i or posedge rst_i)
begin : command_reg
  if(rst_i)
    command <= 0;
  else if(!abstractcs[12] && dmi_wr_i && dmi_ad_i == COMMAND)
    command <= dmi_di_i;
  else if(pstate == POST && aapostincrement && cmdtype == 8'd0)
    if(aasize == 3'd2)
      command[15:0] <= command[15:0] + 16'd1;
end : command_reg

//fsm
always_ff@(posedge clk_i or posedge rst_i)
begin
  if(rst_i)
    pstate <= IDLE;
  else
    pstate <= nstate;
end
always_comb
begin
  case(pstate)
    IDLE: begin
            if(dmi_wr_i && dmi_ad_i == COMMAND || autoexeccmd)
              nstate = DECODE;
            else
              nstate = IDLE;
            ar_en_o = FALSE;
            ar_wr_o = FALSE;
            ar_ad_o = 16'd0;
            ar_do_o = 0;
            am_en_o = FALSE;
            am_wr_o = FALSE;
            am_st_o = 'd0;
            am_ad_o = 0;
            am_do_o = 0;
            busy = 1'b0;
          end
    DECODE: begin
              ar_en_o = onebit_sig_e'((cmdtype == 8'd0) & transfer);
              ar_wr_o = onebit_sig_e'(transfer & write);
              ar_ad_o = regno;
              ar_do_o = {data1, data0};         // Issue 11: RV64 64-bit register writes
              am_en_o = onebit_sig_e'((cmdtype == 8'd2));
              am_wr_o = onebit_sig_e'(write);
              am_st_o = aasize;
              // hw_015 (2026-06-07): for XLEN=64, OpenOCD writes the address to
              // data2 (arg1 low) and data3 (arg1 high). The SoC has 32-bit physical
              // addresses, so we take only data2; data3 is captured but ignored.
              am_ad_o = data2;
              // hw_015 (2026-06-07): full 64-bit write data — data0 is low 32,
              // data1 is high 32. For aamsize<3, the DBGA bridge's store_aligner
              // selects only the low slice via wstrb; for aamsize=3 the full 64
              // bits flow through with wstrb=8'hFF.
              am_do_o = {data1, data0};
              nstate = ((cmdtype == 8'd2) && !am_done_i)? DECODE : POST; // Assumes that abstract reg access only take one cycle
              busy = 1'b1;
            end
    POST: begin
            ar_en_o = FALSE;
            ar_wr_o = FALSE;
            ar_ad_o = 16'd0;
            ar_do_o = 0;
            am_en_o = FALSE;
            am_wr_o = FALSE;
            am_st_o = 'd0;
            am_ad_o = 0;
            am_do_o = 0;
            busy = 1'b0;
            nstate = (dmi_wr_i && !aapostincrement)? POST : IDLE;
          end
    default:begin
              nstate = IDLE;
              ar_en_o = FALSE;
              ar_wr_o = FALSE;
              ar_ad_o = 16'd0;
              ar_do_o = 0;
              am_en_o = FALSE;
              am_wr_o = FALSE;
              am_st_o = 'd0;
              am_ad_o = 0;
              am_do_o = 0;
              busy = 1'b0;
            end
  endcase
end

//data0 — low 32 bits of abstract-cmd result
always_ff@(posedge clk_i or posedge rst_i)
begin : data0_reg
  if(rst_i)
    data0 <= 0;
  else if(!abstractcs[12] && dmi_wr_i && dmi_ad_i == DATA0)
    data0 <= dmi_di_i;
  else if(ar_done_i)
    data0 <= ar_di_i[31:0];
  // F-A5 (2026-06-06): guard with !am_wr_o — for memory WRITES am_di_i is stale read-buffer
  // data, which would corrupt data0 between successive accesses. For READS we must still
  // capture. Audit 2 confirmed against RISC-V Debug Spec §3.7.1.2 (abstract memory access).
  else if(am_done_i && !am_wr_o)
    data0 <= am_di_i[31:0];
end : data0_reg

//data1 — RV64 abstract-CSR/GPR high 32 (cmdtype=0)
//        Per RISC-V Debug Spec §3.7.1.1: for aarsize=3, data1 holds bits[63:32]
//        of the register being read. Without the ar_done_i path data1 stayed at
//        whatever the host last wrote, so OpenOCD read misa = 0x00000000_00001105
//        and mis-detected MXLEN=32 (Issue 11, 2026-06-06).
// NOTE (hw_015 2026-06-07): data1 is NO LONGER the memory address for cmdtype=2
// on XLEN=64. The address now lives in data2/data3 per spec. Postincrement for
// cmdtype=2 moves to data2 below.
always_ff@(posedge clk_i or posedge rst_i)
begin : data1_reg
  if(rst_i)
    data1 <= 0;
  else if(!abstractcs[12] && dmi_wr_i && dmi_ad_i == DATA1)
    data1 <= dmi_di_i;
  else if(ar_done_i)
    data1 <= ar_di_i[63:32];
  // hw_015 (2026-06-07): for aamsize=3 (8-byte memory READ), capture the high
  // 32 bits of am_di_i into data1. For aamsize<3 the high bits are zero and
  // data1 keeps its prior value (used as arg0 high for writes, or untouched).
  else if(am_done_i && !am_wr_o && aasize == 3'd3)
    data1 <= am_di_i[63:32];
end : data1_reg

// hw_015 (2026-06-07): data2 holds the LOW 32 bits of the abstract memory
// address (arg1 low) for XLEN=64. Postincrement for cmdtype=2 happens here.
always_ff@(posedge clk_i or posedge rst_i)
begin : data2_reg
  if(rst_i)
    data2 <= 0;
  else if(!abstractcs[12] && dmi_wr_i && dmi_ad_i == DATA2)
    data2 <= dmi_di_i;
  else if(pstate == POST && aapostincrement && cmdtype == 8'd2)
  begin
    if(aasize == 3'd1)
      data2 <= data2 + 2;
    else if(aasize == 3'd2)
      data2 <= data2 + 4;
    else if(aasize == 3'd3)            // hw_015: 8-byte stride for aamsize=3
      data2 <= data2 + 8;
  end
end : data2_reg

// hw_015 (2026-06-07): data3 holds the HIGH 32 bits of the abstract memory
// address (arg1 high). Captured for spec compliance; SoC has 32-bit PA so
// data3 is currently unused by am_ad_o.
always_ff@(posedge clk_i or posedge rst_i)
begin : data3_reg
  if(rst_i)
    data3 <= 0;
  else if(!abstractcs[12] && dmi_wr_i && dmi_ad_i == DATA3)
    data3 <= dmi_di_i;
end : data3_reg

//abstarctauto
always_ff@(posedge clk_i or posedge rst_i)
begin : abstarctauto_reg
  if(rst_i)
    abstractauto[1:0] <= 0;
  else if(!abstractcs[12] && dmi_wr_i && dmi_ad_i == ABSTRACTAUTO)
    abstractauto[1:0] <= dmi_di_i[1:0];
end : abstarctauto_reg

assign autoexeccmd = (dmi_wr_i || dmi_rd_i) &&  ((abstractauto[0] && dmi_ad_i == DATA0) ||
                                                 (abstractauto[1] && dmi_ad_i == DATA1));

//readlogic
always_ff@(posedge clk_i or posedge rst_i)
begin : dm_readlogic
  if(rst_i)
    dmi_do_o <= 0;
  else if(dmi_rd_i)
    case(dmi_ad_i)
      DATA0:        dmi_do_o <= data0;
      DATA1:        dmi_do_o <= data1;
      // hw_015 (2026-06-07): data2/data3 readback for XLEN=64 memory address.
      DATA2:        dmi_do_o <= data2;
      DATA3:        dmi_do_o <= data3;
      DMCONTROL:    dmi_do_o <= {dmcontrol[31:30], 1'b0, dmcontrol[28], 26'd0, dmcontrol[1:0]};
      DMSTATUS:     dmi_do_o <= {12'd0,dmstatus[19:16],4'd0,dmstatus[11:8],1'b1,3'd0,4'd2};
      // hw_015 (2026-06-07): datacount=4 to expose data2/data3 for XLEN=64
      // memory address. OpenOCD's RV64 mdw/mww now writes the address to
      // data2/data3 and reads will use data0/data1 for the read result. The
      // abstract register access (cmdtype=0) still uses data0+data1 for the
      // 64-bit register value; datacount=4 just allows higher-XLEN ops.
      ABSTRACTCS:   dmi_do_o <= {3'd0, 5'd0, 11'd0, abstractcs[12], 1'b0, abstractcs[10:8], 4'd0, 4'd4}; // datacount=4 (data0..data3) — needed for RV64 abstract memory address per Debug Spec §3.6.1.1
      COMMAND:      dmi_do_o <= command;
      ABSTRACTAUTO: dmi_do_o <= {30'd0, abstractauto[1:0]};
      default:      dmi_do_o <= 0;
    endcase
end : dm_readlogic

endmodule