// Final csr_file.sv with trap-safe delayed CSR writes and PMP registers
// Privilege mode handling
    typedef enum logic [1:0] {
        PRIV_U = 2'b00,  // User mode (optional)
        PRIV_S = 2'b01,  // Supervisor mode
        PRIV_M = 2'b11   // Machine mode
    } priv_lvl_t;
    
module csr_file ( // TODO (addionals csr to be added for linux support)
    input  logic         clk,
    input  logic         reset_n,

    input  logic         csr_en,
    input  logic [1:0]   csr_cmd,
    input  logic [11:0]  csr_addr,
`ifdef DBG_CSR_READ
    input  logic [11:0]  dbg_csr_addr_i,     // DM abstract-access CSR number (2026-09-07)
    output logic [63:0]  dbg_csr_rdata_o,    // instrument CSRs readable over JTAG (the abstract path was undriven)
`endif
`ifdef FAULTWITNESS
    input  logic [31:0]  fault_witness_i,    // {sfence_count[15:0], store_page_fault_count[15:0]}
`endif
`ifdef ROBSTALL_CLASS
`ifdef PCWITNESS
    // PC-triggered commit witness (the watchpoint dm.sv does not implement — no trigger module).
    // 0x7C8 is WRITABLE so the watched PC is set over JTAG with no rebuild per target.
    output logic [63:0]  pcwit_trig_o,       // CSR 0x7C8 (RW) — PC to watch
    input  logic [63:0]  pcwit_v0_i,         // CSR 0x7C9 (RO) — 1st result value committed at it
    input  logic [63:0]  pcwit_v1_i,         // CSR 0x7CA (RO) — 2nd
    input  logic [63:0]  pcwit_v2_i,         // CSR 0x7CB (RO) — 3rd
    input  logic [63:0]  pcwit_cnt_i,
    input  logic [63:0]  pcwit_bad_i,        // CSR 0x7CD (RO) - FIRST out-of-range value seen
    input  logic [63:0]  pcwit_badi_i,       // CSR 0x7CE (RO) - {valid, hit index}
    output logic [63:0]  stw_addr_o,         // CSR 0x7D0 (RW) - store-watch ADDRESS
    input  logic [63:0]  stw_pc_i,           // CSR 0x7D1 (RO) - PC of the first matching store
    input  logic [63:0]  stw_data_i,         // CSR 0x7D2 (RO) - the data it wrote
    input  logic [63:0]  stw_cnt_i,
`ifdef FWDSEL_WITNESS
    input  logic [63:0]  fwdsel_i,      // 0x7CF: {sel[2:0], rst_valid, 0000, value[55:0]} at commit
`endif
`ifdef STWATCH_CADDR
    input  logic [63:0]  stw_caddr_i,   // 0x7C7: addr of the LAST COMMITTED execution of the armed PC
`endif          // CSR 0x7D3 (RO) - {stores_total, matches}
    input  logic [63:0]  bp_pc_i,            // CSR 0x7D4 (RO) - PC of first bad-pointer store
    input  logic [63:0]  bp_data_i,          // CSR 0x7D5 (RO) - the misaligned pointer it wrote
    input  logic [63:0]  bp_info_i,          // CSR 0x7D6 (RO) - {addr[31:0], count[15:0], .., valid}
    output logic [63:0]  bp_val_o,           // CSR 0x7D7 (RW) - EXACT store data to watch for        // CSR 0x7CC (RO) — {commits_total[63:32], hits[31:0]}
`endif
    input  logic [7:0]   rob_stall_code_i,   // sticky ROB-head stall diagnosis (rob.sv)
    input  logic [63:0]  rob_stall_pc_i,     // PC of the never-completing instruction
    input  logic [31:0]  rob_stall_info_i,   // head rd / rob_id / occupancy / flags
    input  logic [31:0]  rob_stall_lsu_i,    // LSU snapshot at arm (waiting-on-mem vs idle)
    input  logic [31:0]  rob_disc_i,         // discarded-completion witness
`endif
`ifdef ROBSTALL_WHY
    input  logic [6:0]   st_blk_why_i,       // which do_enq gate refused the head store
`endif
    input  logic [63:0]  csr_wdata,
    output logic [63:0]  csr_rdata,
    input  logic         csr_inst,
`ifdef ZICNTR_M
    input  logic         instret_inc_i,   // ZICNTR_M: one instruction retired this cycle (commit_reg)
`endif

    input  logic [63:0]  cinst_pc,
`ifdef DFAULT_DEFER_EPC
    // A D-side page fault detected by the MEM-stage pre-check belongs to the STORE, which has
    // already retired (stores commit before they are translated). The exception is delivered
    // on the next, still-live ROB entry, so epc/mtval must be overridden with the store's.
    input  logic         dfault_epc_valid,
    input  logic [63:0]  dfault_epc,
`endif
`ifdef EPC_INT_NEXT
    // ⭐ v3 (2026-08-03). epc on an INTERRUPT = the retiring instruction's TRUE next PC:
    //   * redirecting instr (taken branch/jump/fence/trap-ret) -> commit_next_pc_i
    //   * ordinary sequential instr                            -> cinst_pc + 4
    // v2 used commit_next_pc unconditionally and CRASHED: rob.sv:293 writes
    // `rob_entries[].next_pc` ONLY when (pc_sel_mem|sfencevmaM|fenceiM|exception_mem|
    // trap_mret_mem|trap_sret_mem). For a plain `add` it is NEVER written and holds a STALE
    // value from whatever previously used that ROB slot -> garbage epc (observed: jump to
    // 0x200000e4). v1 used +4 unconditionally: ZERO crashes but hung on taken branches.
    input  logic [63:0]  commit_next_pc_i,
    input  logic         commit_pc_select_i,   // 1 => the retiring instr redirected the PC
`endif
    input  logic         exception_i,
    input  logic [5:0]   e_code,
`ifdef INT_BOUNDARY_GATE
    // AUDIT-FIX INT1/INT2 (cvw trap.sv:70 InterruptM = ...&InstrValidM&~Committed):
    // 1 only when the core is at an instruction-commit boundary AND no committed bus
    // op is in flight. Gates the interrupt half of `trap` so async interrupts latch
    // mepc/sepc = committing PC (cinst_pc) instead of the stale/zero PC.
    input  logic         int_boundary_ok,
`endif

  
    input  wire          irq_timer,
    input  wire  [63:0]  mtime_i,        // CLINT mtime — backs the time CSR (0xC01 / rdtime)
`ifdef GIVEUP_DETECT
    input  logic [7:0]   giveup_ever_i,  // RO CSR 0xFC0: [7:4]=D max-retry,[2]=D wdog-fired,[1]=I giveup,[0]=D giveup
`endif
    input  logic         m_external_irq, // PLIC M-context (drives MEIP)
    input  logic         s_external_irq, // PLIC S-context (drives SEIP)
    input  wire          msip_out,

    output logic         trap,
    output logic [63:0]  tvec,
    output logic [63:0]  epc,
    output logic [5:0]   trap_cause,
`ifdef INT_BOUNDARY_GATE
    // AUDIT-FIX INT4 (cvw trap.sv / cva6 csr_regfile): true "this trap is an
    // interrupt" flag for vectored-mode (4*cause) offset selection, replacing the
    // data_path `~commit_exception` proxy.
    output logic         is_interrupt_o,
`endif
    input  logic         trap_mret,
    input  logic         trap_sret,

    // MEM-stage signals for EPC mux (PC redirect happens at MEM stage)
    input  logic         trap_mret_mem,
    input  logic         trap_sret_mem,

    input  logic         dont_trap,

    output priv_lvl_t    priv_lvl, // Current privilege level of the processeor
    
    input  logic         exe_mem_reg_clr,
    input  logic         exe_mem_reg_en,

    input  logic [63:0]  mtval_i, //
    input  logic [63:0]  stval_i, //


    output logic illegal_access,

    output logic [63:0] misa, // output misa to some enable/disable features

    output logic [63 : 0] SATP_REGW, // supervisor address translation register
    output logic STATUS_MXR, // Status CSR: make executable page readable
    output logic STATUS_SUM, // Status CSR: Supervisor access to user memory
`ifdef SYS_TW_TVM_TRAP
    // AUDIT-FIX CORE-B5 (cvw privdec.sv:79,82-84): expose mstatus.TW(21)/TVM(20) so
    // the decode path can trap WFI (under TW) and SFENCE.VMA (under TVM).
    output logic STATUS_TW,
`ifdef XRET_PRIV_ILLEGAL
    output logic STATUS_TSR,   // mstatus.TSR(22): sret in S-mode is illegal
`endif
`ifdef WFI_WAIT
    output logic wfi_wake_o,   // WFI_WAIT: a locally enabled interrupt is pending (ends WFI)
`endif
    output logic STATUS_TVM,
`endif
    output logic STATUS_MPRV,   // Status CSR: modify machine privilege
    output logic [1 : 0] STATUS_MPP, // Status CSR: previous machine privilege level
`ifdef SRET_PRIV_FETCH
    output logic         STATUS_SPP, // mstatus.SPP (sret return privilege)
`endif
    output logic ENVCFG_PBMTE,   // Page-based memory types enabled
    output logic ENVCFG_ADUE,    // HPTW A/D Update enable

    // PMP=8: port arrays sized to 8 entries to match P.PMP_ENTRIES=8.
    // Connecting side (data_path.sv) declares `[P.PMP_ENTRIES-1:0]` so they
    // must match. Internal csr_file arrays remain 16-entry; unused [15:8]
    // outputs are dead code that synth eliminates.
    output var logic [7 : 0] PMPCFG_ARRAY_REGW [7 : 0],
    output var logic [53 : 0] PMPADDR_ARRAY_REGW [7 : 0]

);



    logic         irq_m_timer;
    logic         irq_m_ext;
    logic         irq_s_ext;   
    logic         irq_s_timer;

    // Current modes
logic is_m_mode;
logic is_s_mode;
logic is_u_mode;

always_comb begin
    if (priv_lvl == PRIV_M)
        is_m_mode = 1'b1;
    else
        is_m_mode = 1'b0;

    if (priv_lvl == PRIV_S)
        is_s_mode = 1'b1;
    else
        is_s_mode = 1'b0;

    if (priv_lvl == PRIV_U)
        is_u_mode = 1'b1;
    else
        is_u_mode = 1'b0;
end

    // CSR Registers
    logic [63:0] mstatus_reg, mtval_reg, mtvec_reg, mepc_reg, mcause_reg, misa_reg;
    logic [63:0] mie_reg, mip_reg, mscratch_reg,  medeleg_reg, mideleg_reg;
`ifdef WFI_WAIT
    // Priv spec §3.3.3: WFI resumes when any interrupt is pending and locally enabled
    // (mie & mip), regardless of the global MIE/SIE bits.
    assign wfi_wake_o = |(mie_reg & mip_reg);
`endif
`ifdef XRET_INT_POSTSTATE
    // XRET_INT_POSTSTATE (2026-09-14): interrupts are taken at a commit boundary together
    // with the retiring instruction (INT_BOUNDARY_GATE + EPC_INT_NEXT: epc = next PC). When
    // that instruction is an mret/sret, interrupt enables must be evaluated with the state
    // AFTER the return (priv = xPP, xIE = xPIE) — otherwise an interrupt unmasked by the
    // return is missed on its boundary and the NEXT instruction retires first (ACT
    // InterruptsU-00: MSI pending, mret M->S, Sail takes MSI with mepc = mret target
    // 0x800025dc; the core ran the sret there first and trapped at 0x800025e0).
    // priv_x / mstatus_x are the post-xRET view (identical to the live state otherwise).
    wire         xret_m_now = trap_mret && (priv_lvl == PRIV_M);
    wire         xret_s_now = trap_sret && (priv_lvl >= PRIV_S);
    priv_lvl_t   priv_x;
    logic [63:0] mstatus_x;
    always_comb begin
        priv_x    = priv_lvl;
        mstatus_x = mstatus_reg;
        if (xret_m_now) begin
            priv_x = priv_lvl_t'(mstatus_reg[12:11]);
            if (mstatus_reg[12:11] < PRIV_M) mstatus_x[17] = 1'b0;   // MPRV
            mstatus_x[3]     = mstatus_reg[7];                          // MIE  <= MPIE
            mstatus_x[7]     = 1'b1;                                    // MPIE <= 1
            mstatus_x[12:11] = 2'b00;                                   // MPP  <= U
        end else if (xret_s_now) begin
            priv_x = priv_lvl_t'({1'b0, mstatus_reg[8]});
`ifdef SRET_MPRV_CLR
            mstatus_x[17] = 1'b0;                                       // MPRV (sret never returns to M)
`else
            if (mstatus_reg[8] == 1'b0) mstatus_x[17] = 1'b0;          // MPRV
`endif
            mstatus_x[1] = mstatus_reg[5];                              // SIE  <= SPIE
            mstatus_x[5] = 1'b1;                                        // SPIE <= 1
            mstatus_x[8] = 1'b0;                                        // SPP  <= U
        end
    end
    wire int_is_m_mode = (priv_x == PRIV_M);
    wire int_is_s_mode = (priv_x == PRIV_S);
    wire int_is_u_mode = (priv_x == PRIV_U);
    wire int_glb_MIE   = mstatus_x[3];
    wire int_glb_SIE   = mstatus_x[1];
`endif
`ifdef PCWITNESS
    logic [63:0] pcwit_trig_reg;
    assign pcwit_trig_o = pcwit_trig_reg;
`endif
`ifdef STWATCH
    logic [63:0] stw_addr_reg;
    assign stw_addr_o = stw_addr_reg;
    logic [63:0] bp_val_reg;
    assign bp_val_o = bp_val_reg;
`endif
    logic [63:0] menvcfg_reg;
    logic [63:0] stval_reg, stvec_reg,  sepc_reg, scause_reg;
    logic [63:0] satp_reg , sscratch_reg;
    
    //Assigning the output values for MMU
    assign SATP_REGW = satp_reg;
    assign STATUS_MXR = mstatus_reg[19];
    assign STATUS_SUM = mstatus_reg[18];
`ifdef SYS_TW_TVM_TRAP
    assign STATUS_TW  = mstatus_reg[21]; // AUDIT-FIX CORE-B5: timeout-wait
`ifdef XRET_PRIV_ILLEGAL
    assign STATUS_TSR = mstatus_reg[22];
`endif
    assign STATUS_TVM = mstatus_reg[20]; // AUDIT-FIX CORE-B5: trap virtual memory
`endif
    assign STATUS_MPRV = mstatus_reg[17];
    assign STATUS_MPP = mstatus_reg[12 : 11];
`ifdef SRET_PRIV_FETCH
    assign STATUS_SPP = mstatus_reg[8];
`endif
    assign ENVCFG_PBMTE = menvcfg_reg[62];
    assign ENVCFG_ADUE = 1'b0; // FIX 2026-06-22: HW A/D-update (Svadu) write-back broken -> store-page-fault loop in new_slab (DM: scause=15, sepc=new_slab, pc=_save_context). rv64imac has NO Svadu; the menvcfg-addr fix let OpenSBI set ADUE=1 & expose it. Force OFF -> software A/D (ucp5-proven). // was: menvcfg_reg[61]


    // PMP Registers (16-entry build for 100T fit; flow legal counts: 0, 16, 64)
    logic [63:0] pmpaddr_read_view [0:15]; // Array to hold the corrected read values // <<--- USE THIS AS PMP REGS (these hold legal values)
    logic [63:0] pmpaddr_reg [0:15];  // 16 PMP address registers // (these can hold illegal values)

    // pmpcfg_reg/pmpcfg_wr_mask kept at 8 (CSR address space PMPCFG0..PMPCFG14)
    // remains; entries beyond [0..1] feed unused PMPnCFG[16..63] indices that
    // are no longer instantiated, so synth will optimize the unused cfg slots.
    logic [63:0] pmpcfg_reg [0:7];    // 8 PMP configuration registers (pmpcfg0, pmpcfg2, ..., pmpcfg14)
    logic [7:0] PMPnCFG [0:15];    // csr fields (16-entry)
    logic [5:0] pmpaddr_n;         // 6-bit; gate-checked via `< 16` so high values bypass writes

    logic [63:0] pmpcfg_wr_mask [0:7]; // Each mask is 64 bits representing 8 config bytes
    // AUDIT-FIX PMP-P3 (cvw csrm.sv:118,122-126 CFGLocked[i]/ADDRLocked[i]): per-entry
    // lock vectors replace the former shared `logic pmpncfg_locked`/`pmpaddr_locked`
    // scalars that were assigned-then-consumed within an unrolled 16-iteration loop.
    // Functionally identical today (each iteration set+used its own value), but the
    // shared scalar was a loop-carried hazard — any reader outside the loop, or a
    // different unroll schedule, would see only entry 15's value. Vectorizing removes
    // the hazard and matches upstream.
    logic ADDRLocked [0:15];
    logic CFGLocked  [0:15];

    generate
        genvar i;
        // PMP=8: only wire first 8 entries to the output port. Internal
        // arrays remain 16-deep; remainder is dead code post-synth.
        for (i = 0; i < 8; i++) begin : pmp_map
            assign PMPCFG_ARRAY_REGW[i]  = PMPnCFG[i];
            assign PMPADDR_ARRAY_REGW[i] = pmpaddr_read_view[i];
        end
    endgenerate

    // M-Mode CSR addresses and masks

    localparam ADDR_MSTATUS   = 12'h300;
    localparam ADDR_MISA      = 12'h301;
    localparam ADDR_MIE       = 12'h304;
    localparam ADDR_MTVEC     = 12'h305;
    localparam ADDR_MSCRATCH  = 12'h340;
    localparam ADDR_MEPC      = 12'h341;
    localparam ADDR_MCAUSE    = 12'h342;
    localparam ADDR_MTVAL     = 12'h343;
    localparam ADDR_MIP       = 12'h344;
    
    // PMP CSR addresses
    localparam ADDR_PMPCFG0   = 12'h3A0;
    localparam ADDR_PMPCFG2   = 12'h3A2;
    localparam ADDR_PMPCFG4   = 12'h3A4;
    localparam ADDR_PMPCFG6   = 12'h3A6;
    localparam ADDR_PMPCFG8   = 12'h3A8;
    localparam ADDR_PMPCFG10  = 12'h3AA;
    localparam ADDR_PMPCFG12  = 12'h3AC;
    localparam ADDR_PMPCFG14  = 12'h3AE;
    
    // PMPADDR0-63: 12'h3B0 - 12'h3EF
    localparam ADDR_PMPADDR_BASE = 12'h3B0;
    
    // unimplemented (read-only zeros)
    localparam ADDR_MVENDORID = 12'hf11;  
    localparam ADDR_MARCHID   = 12'hf12;
    localparam ADDR_MIMPID    = 12'hf13;
    localparam ADDR_MHARTID   = 12'hf14;
    // Custom read-only debug CSR: sticky ROB-head stall classification (see rob.sv).
    localparam ADDR_ROBSTALL  = 12'h7c0;
    localparam ADDR_STBLKWHY  = 12'h7c1;
    localparam ADDR_RSPC      = 12'h7c2;
    localparam ADDR_RSINFO    = 12'h7c3;
    localparam ADDR_RSLSU     = 12'h7c4;
    localparam ADDR_RSDISC    = 12'h7c5;
    localparam ADDR_FAULTW    = 12'h7c6;
`ifdef PCWITNESS
    localparam ADDR_PCWTRIG   = 12'h7c8;   // RW  — watched PC
    localparam ADDR_PCWV0     = 12'h7c9;   // RO  — 1st value
    localparam ADDR_PCWV1     = 12'h7ca;   // RO  — 2nd
    localparam ADDR_PCWV2     = 12'h7cb;   // RO  — 3rd
    localparam ADDR_PCWCNT    = 12'h7cc;
    localparam ADDR_PCWBAD    = 12'h7cd;   // RO - first out-of-range value (THE catch)
    localparam ADDR_PCWBADI   = 12'h7ce;   // RO - {valid, hit index}
    localparam ADDR_STWCADDR  = 12'h7c7;
    localparam ADDR_FWDSEL    = 12'h7cf;   // RO - FWDSEL witness   // RO - STWATCH_CADDR: last COMMITTED occurrence's address
    localparam ADDR_STWADDR   = 12'h7d0;   // RW - store-watch address
    localparam ADDR_STWPC     = 12'h7d1;   // RO
    localparam ADDR_STWDATA   = 12'h7d2;   // RO
    localparam ADDR_STWCNT    = 12'h7d3;   // RO {stores_total, matches} POSITIVE CONTROL
    localparam ADDR_BPPC      = 12'h7d4;   // RO - bad-pointer store PC
    localparam ADDR_BPDATA    = 12'h7d5;   // RO - the misaligned pointer value
    localparam ADDR_BPINFO    = 12'h7d6;   // RO - {addr[31:0], count[15:0], valid}
    localparam ADDR_BPVAL     = 12'h7d7;   // RW - exact store DATA to watch for   // RO  — {commits_total, hits}  (POSITIVE CONTROL)
`endif
    localparam ADDR_MCONFIGPTR= 12'hf15;
`ifdef GIVEUP_DETECT
    localparam ADDR_GIVEUP_STAT = 12'hFC0;  // custom M-mode READ-ONLY give-up detector (0xFC0 free)
`endif

    // S mode CSR 
    localparam ADDR_SSTATUS   = 12'h100;
    localparam ADDR_SIE       = 12'h104;
    localparam ADDR_STVEC     = 12'h105;
    localparam ADDR_SSCRATCH  = 12'h140;
    localparam ADDR_SEPC      = 12'h141;
    localparam ADDR_SCAUSE    = 12'h142;
    localparam ADDR_STVAL     = 12'h143;
    localparam ADDR_SIP       = 12'h144;
    localparam ADDR_SATP      = 12'h180;
    localparam ADDR_MEDELEG   = 12'h302;
    localparam ADDR_MIDELEG   = 12'h303;
    localparam ADDR_MENVCFG   = 12'h30A;  // RISC-V Privileged spec: menvcfg @ 0x30A in RV64. (0x31A is menvcfgh, RV32-only.) Assemblers emit `csrs menvcfg, ...` as csrs 0x30A — fixing this avoids an illegal-instruction trap on every menvcfg access.
`ifdef SENVCFG_CSR
    localparam ADDR_SENVCFG   = 12'h10A;  // senvcfg (required when S-mode is implemented)
`endif

    // Zicntr user-mode counter CSRs (read-only, 0xC00-0xC02). RV64 = single
    // 64-bit registers (no *h high-half). `time` (0xC01) backs rdtime, which
    // Linux udelay() spins on; without it the read traps to M-mode and OpenSBI
    // emulates it (which hangs on this SoC). `cycle`/`instret` are aliased to
    // mtime here (no dedicated hardware counters in this build) so they read a
    // monotonically-advancing value rather than trapping.
    localparam ADDR_CYCLE     = 12'hC00;
    localparam ADDR_TIME      = 12'hC01;
    localparam ADDR_INSTRET   = 12'hC02;

`ifdef MSTATUS_WARL
    // MSTATUS_WARL (2026-09-14): rv64ima (no F/V, no UBE/SBE/MBE, UXL/SXL fixed): only
    // SIE,MIE,SPIE,MPIE,SPP,MPP,MPRV,SUM,MXR,TVM,TW,TSR are writable; FS/VS/XS/SD read 0.
    // Matches Sail (all-ones write -> 0x0000000A007E19AA; ACT Sm_mcsr_access/walk, Sm_mstatus_sd).
    localparam MSTATUS_WR_MASK  = 64'h00000000_007E19AA;
`else
    localparam MSTATUS_WR_MASK  = 64'hFFFFFFFF_FFFFFFFF;   // 32'hFFFFFFFF;
`endif
    localparam MIE_WR_MASK      = 64'h00000000_00000AAA;   // 32'h00000AAA; 
    localparam MTVEC_WR_MASK    = 64'hFFFF_FFFF_FFFF_FFFD; // 32'hFFFFFFFD;
    localparam MSCRATCH_WR_MASK = 64'hFFFF_FFFF_FFFF_FFFF; // 32'hFFFFFFFF;
    localparam MCAUSE_WR_MASK   = 64'h8000_0000_0000_003F; // 32'h9000003F;
    localparam MTVAL_WR_MASK    = 64'hFFFF_FFFF_FFFF_FFFF; // 32'hFFFFFFFF;
    // IALIGN=32 (no C): mepc[1:0] hardwired to 0 on write (Priv 1.12 §3.1.16).
    localparam MEPC_WR_MASK     = 64'hFFFF_FFFF_FFFF_FFFC;
    localparam MIP_WR_MASK      = 64'h00000000_00000AAA;   // 32'h00000AAA;

    // S-Mode CSR addresses and masks

    // AUDIT-FIX CSR#2 (cvw csrsr.sv:205-211): sstatus WRITE mask must include
    // MXR(19), SUM(18), FS(14:13) — not just SPP(8)/SPIE(5)/SIE(1). Without SUM,
    // S-mode __uaccess_begin()'s `csrs sstatus,SR_SUM` never sets SUM -> every
    // kernel access to a user page faults (boot blocker once userspace is touched).
    localparam SSTATUS_WR_MASK  = 64'h0000_0000_000C_0122; // MXR|SUM|FS|SPP|SPIE|SIE
    // AUDIT-FIX CSR#1 (cvw csrsr.sv:64-68 SSTATUS_REGW read view): the sstatus READ
    // view must expose SD(63), UXL(34:33), MXR(19), SUM(18), FS(14:13), XS(16:15),
    // SPP(8), SPIE(5), SIE(1). The old 0x122 read dropped MXR/SUM/UXL/SD -> kernel
    // reads SUM=0 and S-XLEN(UXL)=0 (illegal). UXL=2 is OR-in'd on read below
    // (mirrors the mstatus SXL/UXL OR-in at ADDR_MSTATUS).
    localparam SSTATUS_RD_MASK  = 64'h8000_0006_000C_0122; // SD|UXL|MXR|SUM|FS|XS|SPP|SPIE|SIE
    localparam SIE_WR_MASK      = 64'h0000_0000_0000_0222; // 32'h00000222; 
    localparam STVEC_WR_MASK    = 64'hFFFF_FFFF_FFFF_FFFD; // 32'hFFFFFFFD;
    localparam SSCRATCH_WR_MASK = 64'hFFFF_FFFF_FFFF_FFFF; // 32'hFFFFFFFF;
    localparam SEPC_WR_MASK     = 64'hFFFF_FFFF_FFFF_FFFC;
    localparam SCAUSE_WR_MASK   = 64'h8000_0000_0000_003F; // 32'h8000003F;
    localparam STVAL_WR_MASK    = 64'hFFFF_FFFF_FFFF_FFFF; // 32'hFFFFFFFF;
    localparam SIP_WR_MASK      = 64'h0000_0000_0000_0222; // 32'h00000222;
    localparam SATP_WR_MASK     = 64'hFFFF_FFFF_FFFF_FFFF; // Mode[63:60], ASID[59:44], PPN[43:0]
    // AUDIT-FIX CSR#5 (cvw csrm.sv:105 MEDELEG_MASK=16'hB3FF): clear reserved
    // bits 10 and 14 (and keep ECALL-from-M bit 11 clear, already so). Allowing SW
    // to set reserved medeleg bits is a WARL violation; Linux never sets them.
`ifdef MEDELEG_18_19
    localparam MEDELEG_WR_MASK  = 64'h0000_0000_000C_B3FF; // + software-check(18)/hardware-error(19): Sail 0xcb3fe (ACT Sm_mcsr_access)
`else
    localparam MEDELEG_WR_MASK  = 64'h0000_0000_0000_B3FF; // match Wally (clear reserved 10/14 + ECALL-M 11)
`endif
    localparam MIDELEG_WR_MASK  = 64'h0000_0000_0000_0222; // 32'h00000222;
`ifdef MENVCFG_FIOM
    localparam MENVCFG_WR_MASK  = 64'h0000_0000_0000_0001; // FIOM(0) only; PBMTE(62)/ADUE(61) read-only 0 (Sail; ACT Sm_mcsr_walk-10, Sm_mcsr_access)
`else
    localparam MENVCFG_WR_MASK  = 64'h6000_0000_0000_0000; // only 62(PMBTE) and 61(ADUE) but writeable
`endif

    // PMP masks - bits 2 and 6 are reserved and hardwired to zero in each pmpcfg byte
    // Each pmpcfg register contains 8 configuration bytes
    localparam PMPNCFG_BYTE_MASK = 8'h9F;  // 10011111 - bits 6 and 7 are zero
`ifdef PMPADDR_WARL_54
    // PMPADDR_WARL_54 (2026-09-14): RV64 pmpaddrN is WARL with only bits 53:0 implemented
    // (Priv spec §3.7.1); bits 63:54 must read zero. The PMP checker already uses [53:0], so
    // only the CSR read-back was wrong (ACT PMPSm_pmpaddr_upper-00: all-ones write read back
    // with 0xffc0000000000000 in the upper bits; Sail reads 0x003FFFFFFFFFFFF8).
    localparam PMPADDR_WR_MASK  = 64'h003FFFFF_FFFFFFFF;
`else
    localparam PMPADDR_WR_MASK  = 64'hFFFFFFFF_FFFFFFFF;  // Full 64-bit address
`endif

    // PMP Granularity
    // G=3 implies 2^(3+2) = 32 bytes = 256 bits (One Cache Line)
    localparam int PMP_G = 3; // Tested with 0

    // HELPER CONSTANTS FOR SYNTAX SAFETY
    // If G > 1, use G-1. Otherwise use 1 (just to keep syntax valid, logic will ignore it).
    localparam int Gm1_SAFE = (PMP_G > 1) ? (PMP_G - 1) : 1;
    // If G > 0, use G. Otherwise use 1 (just to keep syntax valid).
    localparam int G_SAFE   = (PMP_G > 0) ? PMP_G : 1;


    logic [63:0] csrdata;
    
    logic illegal_decode, illegal_exec;

    
    //M-Mode CSR logic
    // MISA is hardcoded as 32'h40001005
    logic [1:0] trap_priv;
    logic trap_to_s_mode;
    assign trap_priv = trap_to_s_mode ? PRIV_S : PRIV_M;
    assign pmpaddr_n = csr_addr - ADDR_PMPADDR_BASE;  // adjust offset // 0x3B0 has lower 6 bits = 0x30, so we need to subtract to get index 0
    
    // Extract individual PMP configuration bytes from pmpcfg registers
    always_comb begin
        int cfg_reg_idx;
        int byte_idx;
        // Default-tie pmpcfg_wr_mask entries that the n=0..15 loop does not
        // assign (only [0] and [1] used at PMP_ENTRIES=16). Removes
        // Synth 8-3848 "no driver" warnings on pmpcfg_wr_mask[2..7].
        for (int k = 2; k < 8; k++) begin
            pmpcfg_wr_mask[k] = 64'd0;
        end
        for(int n = 0; n < 16; n++) begin
            cfg_reg_idx = n / 8;  // Which pmpcfg register (0-1 for 16 entries)
            byte_idx = n % 8;      // Which byte within that register (0-7)
            PMPnCFG[n] = pmpcfg_reg[cfg_reg_idx][(byte_idx*8) +: 8];

            // AUDIT-FIX PMP-P3: per-entry CFGLocked[n] (was shared scalar pmpncfg_locked).
            // Check if this entry is locked
`ifdef PMP_LOCK_RULES
            // PMP_LOCK_RULES (2026-09-14), Priv spec §3.7.1: pmpcfg[i] is locked ONLY by its own
            // L bit. A locked TOR entry i+1 locks pmpaddr[i], not pmpcfg[i] (ACT
            // PMPSm_cfg_L_modify_tor-00 test 44: writing pmpcfg[0] under a locked TOR entry 1 was
            // dropped; Sail accepts it and reads back 0x9F00000000008F07).
            CFGLocked[n] = PMPnCFG[n][7];
`else
            if (PMPnCFG[n][7]) begin
                CFGLocked[n] = 1'b1;
            end
            // Check if next entry locks this one (TOR mode)
            else if (n < 15) begin
                if (PMPnCFG[n + 1][7] && PMPnCFG[n + 1][4:3] == 2'b01) CFGLocked[n] = 1'b1;
                else CFGLocked[n] = 1'b0;
            end else CFGLocked[n] = 1'b0;
`endif

            // Set write mask: if CFGLocked[n], mask = 0x00 (no writes allowed)
            if (!CFGLocked[n]) begin
                pmpcfg_wr_mask[cfg_reg_idx][(byte_idx*8) +: 8] = PMPNCFG_BYTE_MASK;
            end else pmpcfg_wr_mask[cfg_reg_idx][(byte_idx*8) +: 8] = 8'h00;
        end
    end

    // AUDIT-FIX PMP-P3: per-entry ADDRLocked[i] vector (was the shared scalar
    // pmpaddr_locked computed only for the currently-addressed pmpaddr_n). Mirrors CVW
    // csrm.sv ADDRLocked[i]. A pmpaddr is locked if:
    // 1. Its own L bit (bit 7) is set, OR
    // 2. The next entry's L bit is set AND next entry's A field is TOR (01)
    // (Note: ADDRLocked is currently informational — the address write path gates on
    //  ~PMPnCFG[..][7] directly; the vector removes the loop-carried-scalar smell and
    //  is available for a future write-gate that needs the TOR-lock-of-previous case.)
    always_comb begin
        for (int a = 0; a < 16; a++) begin
            // Check own lock bit
            if (PMPnCFG[a][7]) begin
                ADDRLocked[a] = 1'b1;
            end
            // Check if next entry locks this one (TOR mode)
            else if (a < 15 && PMPnCFG[a + 1][7] && PMPnCFG[a + 1][4:3] == 2'b01) begin
                ADDRLocked[a] = 1'b1;
            end
            else begin
                ADDRLocked[a] = 1'b0;
            end
        end
    end

    // PMP Address Read Correction (Grain Alignment)
    always_comb begin
        for(int i = 0; i < 16; i++) begin
            logic [63:0] raw_val;
            raw_val = pmpaddr_reg[i];

            // Check PMP Mode (Bit 4 of CFG is 1 for NAPOT/NA4, 0 for TOR/OFF)
            if (PMPnCFG[i][4]) begin
                // NAPOT: Force bottom G-1 bits to 1s
                // Use Gm1_SAFE to ensure we never have a negative replication count
                if (PMP_G > 1) 
                    pmpaddr_read_view[i] = {raw_val[63:Gm1_SAFE], {(Gm1_SAFE){1'b1}}};
                else 
                    pmpaddr_read_view[i] = raw_val;
            end 
            else begin
                // TOR or OFF: Force bottom G bits to 0s
                // Use G_SAFE to ensure we never replicate 0 times (some tools hate {0{1'b0}})
                if (PMP_G > 0)
                    pmpaddr_read_view[i] = {raw_val[63:G_SAFE], {(G_SAFE){1'b0}}};
                else
                    pmpaddr_read_view[i] = raw_val;
            end
        end
    end

    // MSTATUS and SSTATUS
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin mstatus_reg <= 64'h0; priv_lvl <= PRIV_M; end
        else if (trap) begin
`ifdef XRET_INT_POSTSTATE
            // A trap on an xRET commit boundary wins over the xRET, so fold the xRET's own
            // effects in first (mstatus_x/priv_x == live state when no xRET commits).
            mstatus_reg <= mstatus_x;
            case (trap_priv)
            PRIV_M: begin
                    mstatus_reg[7] <= mstatus_x[3];     // MPIE <= MIE (post-xRET)
                    mstatus_reg[3] <= 1'b0;             // MIE <= 0
                    mstatus_reg[12:11] <= priv_x;       // MPP <= priv (post-xRET)
                    priv_lvl <= PRIV_M;
                end
            PRIV_S: begin
                    mstatus_reg[5] <= mstatus_x[1];     // SPIE <= SIE (post-xRET)
                    mstatus_reg[1] <= 1'b0;             // SIE <= 0
                    mstatus_reg[8] <= priv_x[0];        // SPP <= priv (post-xRET)
                    priv_lvl <= PRIV_S;
                end
            endcase
`else
            case (trap_priv)
            PRIV_M: begin       
                    mstatus_reg[7] <= mstatus_reg[3]; // MPIE <= MIE
                    mstatus_reg[3] <= 1'b0;             // MIE <= 0
                    mstatus_reg[12:11] <= priv_lvl;     // MPP <= previous priv level
                    priv_lvl <= PRIV_M;
                end
            PRIV_S: begin                    
                    mstatus_reg[5] <= mstatus_reg[1]; // SPIE <= SIE
                    mstatus_reg[1] <= 1'b0;             // SIE <= 0
                    mstatus_reg[8] <= priv_lvl[0];      // SPP <= previous priv level (1 bit)
                    priv_lvl <= PRIV_S;
                end
            endcase
`endif
        end else if (trap_mret && priv_lvl == PRIV_M) begin 
             // mret
                    priv_lvl <= priv_lvl_t'(mstatus_reg[12:11]);
                if (mstatus_reg[12:11] < PRIV_M) mstatus_reg[17] <= 1'b0; // if leaving M-mode Clear MPRV
                    mstatus_reg[3] <= mstatus_reg[7];  // MIE <= MPIE
                    mstatus_reg[7] <= 1'b1;            // MPIE <= 1
                    mstatus_reg[12:11] <= 2'b00;       // MPP cleared
        end else if (trap_sret && priv_lvl >= PRIV_S) begin
            // sret
                    priv_lvl <= priv_lvl_t'({1'b0, mstatus_reg[8]}); // SPP is 1 bit
                    // F-A2 (2026-06-06): Priv 1.12 §3.3.2 — xRET sets MPRV=0 if xPP ≠ M.
                    // SRET returns to S or U mode (never M), so when SPP=U (=0) we MUST clear
                    // MPRV. (When SPP=S we may still keep MPRV as it gates the SAME-priv-as-M
                    // memory translation behavior; only U-mode return must clear.) MRET path at
                    // line 335 already handles its case correctly.
`ifdef SRET_MPRV_CLR
                    // SRET_MPRV_CLR (2026-09-14): Priv §3.1.6.3 — an xRET to a mode < M clears MPRV,
                    // and sret always returns to S or U. ACT Sm_xret-00 spp_1_mprv_1: Sail 0x..000a0.
                    mstatus_reg[17] <= 1'b0;
`else
                    if (mstatus_reg[8] == 1'b0) mstatus_reg[17] <= 1'b0;
`endif
                    mstatus_reg[1] <= mstatus_reg[5];  // SIE <= SPIE
                    mstatus_reg[5] <= 1'b1;            // SPIE <= 1
                    mstatus_reg[8] <= 1'b0;            // SPP cleared
        end
        else if ((csr_en && csr_addr == ADDR_MSTATUS)) begin
                if (priv_lvl == PRIV_M) begin
`ifdef MSTATUS_WARL
                // MPP is WARL: the reserved value 2'b10 is not stored (keep the old MPP), as in
                // Sail (ACT Sm_mcsr_walk-00 mstatus_set_bit_12_mpp_legal).
                mstatus_reg <= {mstatus_wr_new[63:13],
                                (mstatus_wr_new[12:11] == 2'b10) ? mstatus_reg[12:11] : mstatus_wr_new[12:11],
                                mstatus_wr_new[10:0]};
`else
                case (csr_cmd)
                    2'b01: mstatus_reg <= csr_wdata & MSTATUS_WR_MASK;
                    2'b10: mstatus_reg <= mstatus_reg | (csr_wdata & MSTATUS_WR_MASK);
                    2'b11: mstatus_reg <= mstatus_reg & ~(csr_wdata & MSTATUS_WR_MASK);
                endcase
`endif
            end 
        end else if ((csr_en && csr_addr == ADDR_SSTATUS)) begin
            if (priv_lvl >= PRIV_S) begin
                case (csr_cmd)
                    2'b01: mstatus_reg <= (mstatus_reg & ~SSTATUS_WR_MASK) | (csr_wdata & SSTATUS_WR_MASK);
                    2'b10: mstatus_reg <= mstatus_reg | (csr_wdata & SSTATUS_WR_MASK);
                    2'b11: mstatus_reg <= mstatus_reg & ~(csr_wdata & SSTATUS_WR_MASK);
                endcase
            end 
        end
    end 

    // MIE SIE  //which interrupts are enabled
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) mie_reg <= 64'h0;
        else if ((csr_en && csr_addr == ADDR_MIE)) begin
            if (priv_lvl == PRIV_M) begin
                case (csr_cmd)
                    2'b01: mie_reg <= csr_wdata & MIE_WR_MASK;
                    2'b10: mie_reg <= mie_reg | (csr_wdata & MIE_WR_MASK);
                    2'b11: mie_reg <= mie_reg & ~(csr_wdata & MIE_WR_MASK);
                endcase
            end 
        end else if ((csr_en && csr_addr == ADDR_SIE)) begin
            if (priv_lvl >= PRIV_S) begin
                case (csr_cmd)
                    2'b01: mie_reg <= (mie_reg & ~(mideleg_reg & SIE_WR_MASK)) | (csr_wdata & (SIE_WR_MASK & mideleg_reg));
                    2'b10: mie_reg <= mie_reg | (csr_wdata & SIE_WR_MASK & mideleg_reg);
                    2'b11: mie_reg <= mie_reg & ~(csr_wdata & SIE_WR_MASK & mideleg_reg);
                endcase
            end
        end
    end

`ifdef MRET_PRIV_DBG
    // mret-priv-vs-fetch race probe (2026-06-20): observe the cycle on which the
    // COMMIT-stage mret updates priv_lvl, alongside the MEM-stage mret (which
    // drives the PC redirect one or more cycles earlier). This pins the lag
    // between fetch-redirect (trap_mret_mem) and priv-update (trap_mret/commit).
    always @(posedge clk) begin
        if (trap_mret_mem || (trap_mret && priv_lvl == PRIV_M)) begin
            $display("CSR_RACE @t=%0t trap_mret_mem=%b trap_mret_commit=%b priv_lvl(pre)=%b mepc=%h MPP=%b",
                     $time, trap_mret_mem, (trap_mret && priv_lvl == PRIV_M), priv_lvl, mepc_reg, mstatus_reg[12:11]);
        end
    end
`endif

     // MIP SIP Write logic
    logic mip_SEIP;
    logic mip_SSIP;
    logic mip_STIP;

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin 
            mip_SEIP <= 1'b0;
            mip_SSIP <= 1'b0;
            mip_STIP <= 1'b0;
        end
        else if (csr_en && csr_addr == ADDR_MIP) begin
            if (priv_lvl == PRIV_M) begin
                case (csr_cmd)
                    2'b01: begin
                        mip_SSIP <= csr_wdata[1];
                        mip_STIP <= csr_wdata[5];
                        mip_SEIP <= csr_wdata[9];
                    end
                    2'b10: begin
                        mip_SSIP <= mip_SSIP | csr_wdata[1];
                        mip_STIP <= mip_STIP | csr_wdata[5];
                        mip_SEIP <= mip_SEIP | csr_wdata[9];
                    end
                    2'b11: begin
                        mip_SSIP <= mip_SSIP & ~csr_wdata[1];
                        mip_STIP <= mip_STIP & ~csr_wdata[5];
                        mip_SEIP <= mip_SEIP & ~csr_wdata[9];
                    end
                endcase
            end 
        end else if (csr_en && csr_addr == ADDR_SIP) begin
            if (priv_lvl >= PRIV_S) begin
                case (csr_cmd)
                    2'b01: if (mideleg_reg[1]) mip_SSIP <= csr_wdata[1];
                    2'b10: if (mideleg_reg[1]) mip_SSIP <= mip_SSIP | csr_wdata[1];
                    2'b11: if (mideleg_reg[1]) mip_SSIP <= mip_SSIP & ~csr_wdata[1];
                endcase
            end 
        end
    end

    
    //MIP SIP
    // This register indicates which interrupts are currently pending.
    logic irq_m_ext_ff, irq_m_timer_ff;
    logic irq_s_ext_ff, irq_s_timer_ff;
    
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            irq_m_ext_ff      <= 'b0;
            irq_s_ext_ff      <= 'b0;
            irq_m_timer_ff    <= 'b0;
            irq_s_timer_ff    <= 'b0;
    end  else begin 
            irq_m_ext_ff      <= irq_m_ext;
            irq_s_ext_ff      <= irq_s_ext;
            irq_m_timer_ff    <= irq_m_timer;
            irq_s_timer_ff    <= irq_s_timer;
    end
end
   
    assign irq_m_timer = (~mideleg_reg[5]) & irq_timer;
    assign irq_s_timer = (mideleg_reg[5])  & irq_timer; // stimecmp can be added
    // External IRQs come from PLIC contexts directly; no mideleg demux needed.
    // mideleg[11] still controls trap-delegation routing in the trap-vector logic.
    assign irq_m_ext = m_external_irq;
    assign irq_s_ext = s_external_irq;
    // MIP logic:
    
    assign mip_reg[1]  = mip_SSIP || (msip_out & (mideleg_reg[1]));// SSIP (Software interrupt pending)
    assign mip_reg[3]  = msip_out & (~mideleg_reg[1]);      // MSIP  
    assign mip_reg[5]  = irq_s_timer_ff || mip_STIP;     // STIP: CLINT-driven (via mideleg[5] demux) OR software-injected via M-mode write to mip[5]. Mirrors mip_reg[9] (SEIP) — required so OpenSBI's MTIP→STIP promotion flow works without relying on mtimecmp clear.
    assign mip_reg[7]  = irq_m_timer_ff;                 // MTIP
    assign mip_reg[9]  = irq_s_ext_ff || mip_SEIP;      // SEIP
    assign mip_reg[11] = irq_m_ext_ff;                  // MEIP

    // clear unused bits
    assign mip_reg[0]   = 1'b0;
    assign mip_reg[2]   = 1'b0;
    assign mip_reg[4]   = 1'b0;
    assign mip_reg[6]   = 1'b0;
    assign mip_reg[8]   = 1'b0;
    assign mip_reg[10]   = 1'b0;
    assign mip_reg[63:12] = 20'b0;
   
    // MSCRATCH SCRATCH// Scratch register for M-mode, can be used by the trap handler
    // This register is often used to save the context of the interrupted program.
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin 
            mscratch_reg <= 64'h0;
            sscratch_reg <= 64'h0;
`ifdef STWATCH
`ifdef BAKED_TRIGGERS
            stw_addr_reg <= 64'hffffffff80016828;    // 2026-09-07: PCMODE arm = the LOST store `sd a3,376(a5)` in copy_process (p->signal->pids[SID])
`else
            stw_addr_reg <= 64'h0;
`endif
`ifdef BADPTR_SIMVAL
            // SIM-ONLY: preset the watched value to one the ebreak test is known to store, so the
            // exact-match latch can be exercised. NEVER for silicon (there 0x7D7 is set over JTAG).
            bp_val_reg   <= 64'hfffffffffffffff2;
`else
`ifdef BAKED_TRIGGERS
            bp_val_reg   <= 64'hffffffff8260fee8;    // 2026-09-07: the value that vanished = &init_struct_pid
`else
            bp_val_reg   <= 64'h0;
`endif
`endif
`endif
`ifdef PCWITNESS
`ifdef PCWITNESS_SIMTRIG
            // SIM-ONLY POSITIVE CONTROL: preset the watched PC to the riscv-dv reset vector, which
            // every test executes. Proves compare+latch+counter all work end to end. MUST NEVER be
            // set for silicon (there the PC is written over JTAG into CSR 0x7C8).
            pcwit_trig_reg <= 64'h0000000080000000;
`elsif BAKED_TRIGGERS
            // BAKED_TRIGGERS (2026-08-08): the trimmed cycle-36 bitstream stopped accepting JTAG
            // CSR writes (A/B-proven against the previous bitstream: same board, same OpenOCD,
            // triaddr accepts all three, trimmed rejects all three). Rather than binary-search
            // 24 dropped defines at ~45 min per build, remove the dependency: preset the three
            // watched PCs at RESET so no JTAG CSR write is needed to arm.
            pcwit_trig_reg <= 64'hffffffff80016820;   // 2026-09-07: the PRODUCER load `ld a3,376(a5)` (current->signal->pids[SID])
`else
            pcwit_trig_reg <= 64'h0;
`endif
`endif
        end
`ifdef STWATCH
        else if (csr_en && csr_addr == ADDR_BPVAL) begin
            case (csr_cmd)
                2'b01: bp_val_reg <= csr_wdata;
                2'b10: bp_val_reg <= bp_val_reg | csr_wdata;
                2'b11: bp_val_reg <= bp_val_reg & ~csr_wdata;
                default: ;
            endcase
        end
        else if (csr_en && csr_addr == ADDR_STWADDR) begin
            case (csr_cmd)
                2'b01: stw_addr_reg <= csr_wdata;
                2'b10: stw_addr_reg <= stw_addr_reg | csr_wdata;
                2'b11: stw_addr_reg <= stw_addr_reg & ~csr_wdata;
                default: ;
            endcase
        end
`endif
`ifdef PCWITNESS
        else if (csr_en && csr_addr == ADDR_PCWTRIG) begin
            // No privilege gate: this is a debug instrument and is written over JTAG (which drives
            // csr writes at whatever priv the core happens to be in). 0 disables the witness.
            case (csr_cmd)
                2'b01: pcwit_trig_reg <= csr_wdata;
                2'b10: pcwit_trig_reg <= pcwit_trig_reg | csr_wdata;
                2'b11: pcwit_trig_reg <= pcwit_trig_reg & ~csr_wdata;
                default: ;
            endcase
        end
`endif
        else if (csr_en && csr_addr == ADDR_MSCRATCH) begin
            if (priv_lvl == PRIV_M) begin
                case (csr_cmd)
                    2'b01: mscratch_reg <= csr_wdata & MSCRATCH_WR_MASK;
                    2'b10: mscratch_reg <= mscratch_reg | (csr_wdata & MSCRATCH_WR_MASK);
                    2'b11: mscratch_reg <= mscratch_reg & ~(csr_wdata & MSCRATCH_WR_MASK);
                endcase
            end 
        end else if (csr_en && csr_addr == ADDR_SSCRATCH) begin
            if (priv_lvl >= PRIV_S) begin
                case (csr_cmd)
                    2'b01: sscratch_reg <= csr_wdata & SSCRATCH_WR_MASK;
                    2'b10: sscratch_reg <= sscratch_reg | (csr_wdata & SSCRATCH_WR_MASK);
                    2'b11: sscratch_reg <= sscratch_reg & ~(csr_wdata & SSCRATCH_WR_MASK);
                endcase
            end 
        end
    end

`ifdef MSTATUS_WARL
    logic [63:0] mstatus_wr_new;
    always_comb begin
        case (csr_cmd)
            2'b10:   mstatus_wr_new = mstatus_reg | (csr_wdata & MSTATUS_WR_MASK);
            2'b11:   mstatus_wr_new = mstatus_reg & ~(csr_wdata & MSTATUS_WR_MASK);
            default: mstatus_wr_new = csr_wdata & MSTATUS_WR_MASK;
        endcase
    end
`endif

`ifdef ZICNTR_M
    // ZICNTR_M (2026-09-14): machine counters mcycle(0xB00)/minstret(0xB02) and mcountinhibit
    // (0x320, CY=bit0/IR=bit2 writable). cycle/instret (0xC00/0xC02) read these. mcycle counts
    // retired instructions (like minstret, as Sail does). Before: no mcycle/minstret (illegal
    // instruction) and cycle/instret aliased mtime (ACT Sm_mcsr_cntr-00).
    logic [63:0] mcycle_reg, minstret_reg;
    logic [2:0]  mcountinhibit_reg;
    logic        cy_skip, ir_skip;
    wire [63:0]  cntr_wdata_cy = (csr_cmd == 2'b10) ? (mcycle_reg   |  csr_wdata) :
                                 (csr_cmd == 2'b11) ? (mcycle_reg   & ~csr_wdata) : csr_wdata;
    wire [63:0]  cntr_wdata_ir = (csr_cmd == 2'b10) ? (minstret_reg |  csr_wdata) :
                                 (csr_cmd == 2'b11) ? (minstret_reg & ~csr_wdata) : csr_wdata;
    wire [63:0]  cntr_wdata_ih = (csr_cmd == 2'b10) ? ({61'd0, mcountinhibit_reg} |  csr_wdata) :
                                 (csr_cmd == 2'b11) ? ({61'd0, mcountinhibit_reg} & ~csr_wdata) : csr_wdata;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            mcycle_reg <= 64'd0; minstret_reg <= 64'd0; mcountinhibit_reg <= 3'd0; cy_skip <= 1'b0; ir_skip <= 1'b0;
        end else begin
            // The CSR write lands in MEM, before the writing instruction retires; that
            // instruction's own retire pulse must not count (Sail: csrw minstret,-1; nop;
            // csrr -> 0; ACT minstret_wrap). cy_skip/ir_skip drop the next retire pulse.
            if (csr_en && csr_addr == 12'hB00 && priv_lvl == PRIV_M) begin mcycle_reg <= cntr_wdata_cy; cy_skip <= 1'b1; end
            else if (instret_inc_i) begin
                if (cy_skip) cy_skip <= 1'b0;
                else if (!mcountinhibit_reg[0]) mcycle_reg <= mcycle_reg + 64'd1;  // per retired instr, as Sail
            end
            if (csr_en && csr_addr == 12'hB02 && priv_lvl == PRIV_M) begin minstret_reg <= cntr_wdata_ir; ir_skip <= 1'b1; end
            else if (instret_inc_i) begin
                if (ir_skip) ir_skip <= 1'b0;
                else if (!mcountinhibit_reg[2]) minstret_reg <= minstret_reg + 64'd1;
            end
            if (csr_en && csr_addr == 12'h320 && priv_lvl == PRIV_M)
                mcountinhibit_reg <= {cntr_wdata_ih[2], 1'b0, cntr_wdata_ih[0]};
        end
    end
`endif

     // MEDELEG // Machine Exception Delegation Register
    // This register indicates which exceptions are delegated to S-mode.
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) medeleg_reg <= 64'h0;
        else if (csr_en && csr_addr == ADDR_MEDELEG) begin
            if (priv_lvl == PRIV_M) begin
                case (csr_cmd)
                    2'b01: medeleg_reg <= csr_wdata & MEDELEG_WR_MASK;
                    2'b10: medeleg_reg <= medeleg_reg | (csr_wdata & MEDELEG_WR_MASK);
                    2'b11: medeleg_reg <= medeleg_reg & ~(csr_wdata & MEDELEG_WR_MASK);
                endcase
            end 
        end
    end

    // MIDELEG //   Machine Interrupt Delegation Register
    // This register indicates which interrupts are delegated to S-mode.
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) mideleg_reg <= 64'h0;
        else if (csr_en && csr_addr == ADDR_MIDELEG) begin
            if (priv_lvl == PRIV_M) begin
                case (csr_cmd)
                    2'b01: mideleg_reg <= csr_wdata & MIDELEG_WR_MASK;
                    2'b10: mideleg_reg <= mideleg_reg | (csr_wdata & MIDELEG_WR_MASK);
                    2'b11: mideleg_reg <= mideleg_reg & ~(csr_wdata & MIDELEG_WR_MASK);
                endcase
            end 
        end
    end

`ifdef SENVCFG_CSR
    // SENVCFG_CSR (2026-09-14): senvcfg (0x10A) is required whenever S-mode is implemented
    // (Priv spec §4.1.10) but did not exist; accesses returned 0 and, since
    // CSR_NONEXIST_READ_TRAP, trapped (ACT Sm_scsr_from_m-00: csrr senvcfg @0x80000614 ->
    // illegal; InterruptsU-00: boot `csrw senvcfg` trapped). Only FIOM (bit 0) is implemented,
    // matching Sail (sail.json "writable_fiom": true; all-ones write reads back 0x1). CBIE/CBCFE/
    // CBZE, PMM, LPE, SSE stay read-only zero. FIOM has no hardware effect here (no H, no I/O
    // trapping of U-mode CSRs), which the spec permits for a storage-only bit.
    logic senvcfg_fiom;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) senvcfg_fiom <= 1'b0;
        else if (csr_en && csr_addr == ADDR_SENVCFG && priv_lvl >= PRIV_S) begin
            case (csr_cmd)
                2'b01: senvcfg_fiom <= csr_wdata[0];
                2'b10: senvcfg_fiom <= senvcfg_fiom |  csr_wdata[0];
                2'b11: senvcfg_fiom <= senvcfg_fiom & ~csr_wdata[0];
                default: ;
            endcase
        end
    end
`endif
    // MENVCFG 
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) menvcfg_reg <= 64'h0;
        else if (csr_en && csr_addr == ADDR_MENVCFG) begin
            if (priv_lvl == PRIV_M) begin
                case (csr_cmd)
                    2'b01: menvcfg_reg <= csr_wdata & MENVCFG_WR_MASK;
                    2'b10: menvcfg_reg <= menvcfg_reg | (csr_wdata & MENVCFG_WR_MASK);
                    2'b11: menvcfg_reg <= menvcfg_reg & ~(csr_wdata & MENVCFG_WR_MASK);
                endcase
            end
        end
    end

`ifdef COUNTEREN_TM
    // MCOUNTEREN / SCOUNTEREN — only TM (bit 1) is implemented; CY (bit 0) and IR (bit 2)
    // are read-only zero, which Priv 1.12 §3.1.11 permits. TM must be real: OpenSBI writes
    // mcounteren=-1 before entering S-mode, and both its own rdtime emulation
    // (sbi_emulate_csr.c hpm_allowed) and native S-mode rdtime depend on the bit sticking.
    // Linux later writes scounteren=0x2 so user-mode rdtime (vDSO) works.
    logic mcounteren_tm, scounteren_tm;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) mcounteren_tm <= 1'b0;
        else if (csr_en && csr_addr == 12'h306 && priv_lvl == PRIV_M) begin
            case (csr_cmd)
                2'b01: mcounteren_tm <= csr_wdata[1];
                2'b10: mcounteren_tm <= mcounteren_tm |  csr_wdata[1];
                2'b11: mcounteren_tm <= mcounteren_tm & ~csr_wdata[1];
            endcase
        end
    end
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) scounteren_tm <= 1'b0;
        else if (csr_en && csr_addr == 12'h106 && priv_lvl >= PRIV_S) begin
            case (csr_cmd)
                2'b01: scounteren_tm <= csr_wdata[1];
                2'b10: scounteren_tm <= scounteren_tm |  csr_wdata[1];
                2'b11: scounteren_tm <= scounteren_tm & ~csr_wdata[1];
            endcase
        end
    end
`endif
    
    // SATP // S-Mode Address Translation and Protection Register
    // WARL on MODE: only Bare (0) and Sv39 (8) are legal in this configuration.
    // An illegal MODE write preserves the previous MODE field; other fields update normally.
    logic [63:0] next_satp_pre;
    logic [3:0]  next_satp_mode;
    always_comb begin
        case (csr_cmd)
            2'b01:   next_satp_pre = csr_wdata & SATP_WR_MASK;
            2'b10:   next_satp_pre = satp_reg | (csr_wdata & SATP_WR_MASK);
            2'b11:   next_satp_pre = satp_reg & (~csr_wdata & SATP_WR_MASK);
            default: next_satp_pre = satp_reg;
        endcase
        next_satp_mode = next_satp_pre[63:60];
    end

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) satp_reg <= 64'h0;
        else if (csr_en && csr_addr == ADDR_SATP && priv_lvl >= PRIV_S) begin
            if (next_satp_mode == 4'd0 || next_satp_mode == 4'd8)
                satp_reg <= next_satp_pre;
            else
                satp_reg <= {satp_reg[63:60], next_satp_pre[59:0]};
        end
    end
    // -------------------------------------------------------------
    // PMP Write Legalization Logic
    // -------------------------------------------------------------
    
    // 1. Select the registers to modify based on the Address
    logic [63:0] target_pmp_old_val;
    logic [63:0] target_pmp_mask;
    logic [63:0] next_pmp_val;     // Output from the module

    always_comb begin
        target_pmp_old_val = 64'h0;
        target_pmp_mask    = 64'h0;
        
        // Simple Mux to pick the right register and mask
        case (csr_addr)
            ADDR_PMPCFG0:  begin target_pmp_old_val = pmpcfg_reg[0]; target_pmp_mask = pmpcfg_wr_mask[0]; end
            ADDR_PMPCFG2:  begin target_pmp_old_val = pmpcfg_reg[1]; target_pmp_mask = pmpcfg_wr_mask[1]; end
            ADDR_PMPCFG4:  begin target_pmp_old_val = pmpcfg_reg[2]; target_pmp_mask = pmpcfg_wr_mask[2]; end
            ADDR_PMPCFG6:  begin target_pmp_old_val = pmpcfg_reg[3]; target_pmp_mask = pmpcfg_wr_mask[3]; end
            ADDR_PMPCFG8:  begin target_pmp_old_val = pmpcfg_reg[4]; target_pmp_mask = pmpcfg_wr_mask[4]; end
            ADDR_PMPCFG10: begin target_pmp_old_val = pmpcfg_reg[5]; target_pmp_mask = pmpcfg_wr_mask[5]; end
            ADDR_PMPCFG12: begin target_pmp_old_val = pmpcfg_reg[6]; target_pmp_mask = pmpcfg_wr_mask[6]; end
            ADDR_PMPCFG14: begin target_pmp_old_val = pmpcfg_reg[7]; target_pmp_mask = pmpcfg_wr_mask[7]; end
            default:       begin target_pmp_old_val = 64'h0;         target_pmp_mask = 64'h0;             end
        endcase
    end

    // 2. Instantiate the Legalizer Module
    pmp_legalizer #(
        .PMP_G(PMP_G)
    ) legalizer_inst (
        .old_val   (target_pmp_old_val),
        .wdata     (csr_wdata),
        .mask      (target_pmp_mask),
        .cmd       (csr_cmd),
        .final_val (next_pmp_val) // This is the calculated result
    );

    // RV64: only even-numbered pmpcfg registers exist
    // PMP Configuration Registers (pmpcfg0, pmpcfg2, ..., pmpcfg14)
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            for (int i = 0; i < 8; i++) begin
                pmpcfg_reg[i] <= 64'h0;
            end
        end
        else if (csr_en && priv_lvl == PRIV_M) begin
            // Simply assign the pre-calculated 'next_pmp_val' to the correct register
            case (csr_addr)
                ADDR_PMPCFG0:  pmpcfg_reg[0] <= next_pmp_val;
                // AUDIT-FIX PMP-P2: PMP_ENTRIES=8 (config.vh:141) and only PMPnCFG[0:7]
                // are exported to pmpchecker (the i<8 map loop). Entries 8..15 live in
                // pmpcfg2 (= pmpcfg_reg[1]); they are UNIMPLEMENTED. Per priv spec an
                // unimplemented pmpcfg must ignore writes and read 0. Drop the write to
                // pmpcfg_reg[1] (and don't write [2..7], already dead) so OpenSBI's
                // PMP-count probe (write 1s, read back) sees a consistent 8-entry count
                // instead of 16 "writable but never enforced" entries.
                // ADDR_PMPCFG2:  pmpcfg_reg[1] <= next_pmp_val;  // PMP-P2: unimplemented (entries 8-15) — WARL ignore
                ADDR_PMPCFG4:  pmpcfg_reg[2] <= next_pmp_val;
                ADDR_PMPCFG6:  pmpcfg_reg[3] <= next_pmp_val;
                ADDR_PMPCFG8:  pmpcfg_reg[4] <= next_pmp_val;
                ADDR_PMPCFG10: pmpcfg_reg[5] <= next_pmp_val;
                ADDR_PMPCFG12: pmpcfg_reg[6] <= next_pmp_val;
                ADDR_PMPCFG14: pmpcfg_reg[7] <= next_pmp_val;
            endcase
        end
    end

    // PMP Address Registers (pmpaddr0-15 in this 16-entry build)
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            for (int i = 0; i < 16; i++) begin
                pmpaddr_reg[i] <= 64'h0;
            end
        end
        else if (csr_en && priv_lvl == PRIV_M) begin
            // Address must be in pmpaddr0-7 range AND lock bit clear.
            // AUDIT-FIX PMP-P2: only entries 0..7 are implemented (PMP_ENTRIES=8); the
            // pmpchecker map loop exports PMPnCFG[0:7] only. pmpaddr8..15 (and higher) are
            // unimplemented: ignore writes (and read 0, see read path). Gate changed from
            // < 16 to < PMP_ENTRIES(8) so writes to pmpaddr8-15 are dropped (WARL), keeping
            // the implemented-register count consistent for the OpenSBI probe.
            if ((csr_addr >= ADDR_PMPADDR_BASE && csr_addr < (ADDR_PMPADDR_BASE + 8))
`ifdef PMP_LOCK_RULES
                // pmpaddr[i] is locked by its own L bit OR by a locked TOR entry i+1 (ADDRLocked)
                && (pmpaddr_n < 8) && ~ADDRLocked[pmpaddr_n[3:0]]) begin
`else
                && (pmpaddr_n < 8) && ~PMPnCFG[pmpaddr_n[3:0]][7]) begin
`endif
                case (csr_cmd)
                    2'b01: pmpaddr_reg[pmpaddr_n[3:0]] <= csr_wdata & PMPADDR_WR_MASK;
                    2'b10: pmpaddr_reg[pmpaddr_n[3:0]] <= pmpaddr_reg[pmpaddr_n[3:0]] | (csr_wdata & PMPADDR_WR_MASK);
                    2'b11: pmpaddr_reg[pmpaddr_n[3:0]] <= pmpaddr_reg[pmpaddr_n[3:0]] & ~(csr_wdata & PMPADDR_WR_MASK);
                endcase
            end
        end
    end

//____________________________________________________________//

    // MTVEC // Machine Trap Vector Base Address Register
    // This register holds the base address of the trap handler.
   
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin 
            mtvec_reg <= 64'h0;
            stvec_reg <= 64'h0;
        end
        else if (csr_en && csr_addr == ADDR_MTVEC) begin
            if (priv_lvl == PRIV_M) begin
                case (csr_cmd)
                    2'b01: mtvec_reg <= csr_wdata & MTVEC_WR_MASK;
                    2'b10: mtvec_reg <= mtvec_reg | (csr_wdata & MTVEC_WR_MASK);
                    2'b11: mtvec_reg <= mtvec_reg & ~(csr_wdata & MTVEC_WR_MASK);
                endcase
            end 
        end else if (csr_en && csr_addr == ADDR_STVEC) begin
            if (priv_lvl >= PRIV_S) begin
                case (csr_cmd)
                    2'b01: stvec_reg <= csr_wdata & STVEC_WR_MASK;
                    2'b10: stvec_reg <= stvec_reg | (csr_wdata & STVEC_WR_MASK);
                    2'b11: stvec_reg <= stvec_reg & ~(csr_wdata & STVEC_WR_MASK);
                endcase
            end 
        end
    end
    
    // This register holds additional information about the trap, such as the address that caused it
    // MTVAL STVAL // Trap Value Register
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin 
            mtval_reg <= 64'h0;
            stval_reg <= 64'h0;
        end
        else if (trap) begin
            case(trap_priv) 
                PRIV_M: mtval_reg <= mtval_i;
                PRIV_S: stval_reg <= stval_i;
            endcase
        end 
        else if (csr_en && csr_addr == ADDR_MTVAL) begin
            if (priv_lvl == PRIV_M) begin
                case (csr_cmd)
                    2'b01: mtval_reg <= csr_wdata & MTVAL_WR_MASK;
                    2'b10: mtval_reg <= mtval_reg | (csr_wdata & MTVAL_WR_MASK);
                    2'b11: mtval_reg <= mtval_reg & ~(csr_wdata & MTVAL_WR_MASK);
                endcase
            end 
        end else if (csr_en && csr_addr == ADDR_STVAL) begin
            if (priv_lvl >= PRIV_S) begin
                case (csr_cmd)
                    2'b01: stval_reg <= csr_wdata & STVAL_WR_MASK;
                    2'b10: stval_reg <= stval_reg | (csr_wdata & STVAL_WR_MASK);
                    2'b11: stval_reg <= stval_reg & ~(csr_wdata & STVAL_WR_MASK);
                endcase
            end 
        end
    end

    // MCAUSE // Machine Cause Register
    // This register indicates the cause of the last trap.
    // SCAUSE
    // VCS-parse: take_interrupt used at the mcause/scause write below but its
    // `logic` declaration lives near the trap assigns ~140 lines down. Hoist a
    // single declaration; the per-branch declarations are demoted to `assign`.
    logic take_interrupt;
     always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin 
            mcause_reg <= 64'h0;
            scause_reg <= 64'h0;
        end
        else if (trap)  begin
            case(trap_priv)
                // F-A1 (2026-06-06): `~exception_i` is a 1-bit value; left-shifting by 63
                // keeps the LHS width (1-bit) per IEEE-1800 §11.6.1 → result 0 → mcause/scause
                // bit 63 (interrupt vs exception) was permanently 0, breaking Linux's interrupt
                // dispatch. Use explicit concatenation: 1 (irq bit) + 57'd0 + 6 (trap_cause) = 64.
                // AUDIT-FIX INT1/INT2: the interrupt bit follows take_interrupt (the
                // winning trap), not ~exception_i — so a take_interrupt + exception_i
                // collision (interrupt wins the cause) sets bit 63 correctly.
                // Define-gated to keep the macro-off path byte-identical.
`ifdef INT_BOUNDARY_GATE
                PRIV_M: mcause_reg <= {take_interrupt, 57'd0, trap_cause};
                PRIV_S: scause_reg <= {take_interrupt, 57'd0, trap_cause};
`else
                PRIV_M: mcause_reg <= {~exception_i, 57'd0, trap_cause};
                PRIV_S: scause_reg <= {~exception_i, 57'd0, trap_cause};
`endif
            endcase
        end
        else if (csr_en && csr_addr == ADDR_MCAUSE) begin
            if (priv_lvl == PRIV_M) begin
                case (csr_cmd)
                    2'b01: mcause_reg <= csr_wdata & MCAUSE_WR_MASK;
                    2'b10: mcause_reg <= mcause_reg | (csr_wdata & MCAUSE_WR_MASK);
                    2'b11: mcause_reg <= mcause_reg & ~(csr_wdata & MCAUSE_WR_MASK);
                endcase
            end
        end else if (csr_en && csr_addr == ADDR_SCAUSE) begin
            if (priv_lvl >= PRIV_S) begin
                case (csr_cmd)
                    2'b01: scause_reg <= csr_wdata & SCAUSE_WR_MASK;
                    2'b10: scause_reg <= scause_reg | (csr_wdata & SCAUSE_WR_MASK);
                    2'b11: scause_reg <= scause_reg & ~(csr_wdata & SCAUSE_WR_MASK);
                endcase
            end 
        end
    end

    // ==================================================================================
    // ⭐ ROOT-CAUSE FIX (2026-08-03): EPC ON AN *INTERRUPT* MUST BE THE NEXT INSTRUCTION.
    //
    // RISC-V: sepc/mepc holds the address of the instruction that was INTERRUPTED or that
    // encountered the exception.
    //   * EXCEPTION  -> the faulting instruction must RE-EXECUTE after the handler fixes
    //                   the cause, so epc = cinst_pc (the faulting PC).  CORRECT already.
    //   * INTERRUPT  -> INT_BOUNDARY_GATE deliberately defers interrupts to a COMMIT
    //                   BOUNDARY, i.e. the instruction at cinst_pc has ALREADY RETIRED.
    //                   epc must therefore be the NEXT instruction (cinst_pc+4). Using
    //                   cinst_pc makes `sret` RE-EXECUTE an already-committed instruction.
    //
    // PROVEN ON SILICON (dump ctw_dump_cmtonly_0803_0640, idr_get_free):
    //     seq 63281922  add a5,s1,a5  -> a5 = 0xffffffd803402218   (COMMITS correctly)
    //     seq 63281923  handle_exception, scause=0x8000000000000005 (S-TIMER INTERRUPT)
    //     seq 63281991  csrr s2,sepc  -> 0xffffffff80bff594        (the ADD's own PC)
    //     seq 63285745  add a5,s1,a5  -> a5 = 0xffffffb006804218   (RE-EXECUTED on its
    //                   own result: s1 + (s1+0x218) -> non-canonical -> instant fault)
    // `add a5,s1,a5` is NON-IDEMPOTENT (rd is also a source), so double execution
    // corrupts the register. Idempotent instrs (auipc/lui/li/jal/jalr) are unaffected,
    // which is why 79793 golden-compare commits showed 0 mismatches while the machine
    // still died: the bug is invisible to any check that does not compare an instruction
    // against its OWN previous execution.
    // ==================================================================================
    logic [63:0] sync_epc_on_trap;
    always_comb begin
        sync_epc_on_trap = cinst_pc;
`ifdef DFAULT_DEFER_EPC
        if (dfault_epc_valid)
            sync_epc_on_trap = dfault_epc;
        else
`endif
            sync_epc_on_trap = cinst_pc;
    end

    logic [63:0] epc_on_trap;
`ifdef EPC_INT_NEXT
    // v4 (2026-08-03): interrupt epc only when the trap is actually taken as an interrupt.
    always_comb begin
        if (take_interrupt & ~exception_i)
`ifdef XRET_INT_POSTSTATE
            // Interrupt taken on an mret/sret commit boundary: the retiring xRET "continues" at its
            // return target, so epc = mepc/sepc (not yet overwritten this cycle). An xRET commit is
            // not flagged by commit_pc_select_i, so without this epc became xRET_pc+4 (ACT
            // InterruptsU-00: mepc 0x80001d14, Sail 0x800025dc).
            epc_on_trap = xret_m_now ? mepc_reg :
                          xret_s_now ? sepc_reg :
                          (commit_pc_select_i ? commit_next_pc_i : (cinst_pc + 64'd4));
`else
            epc_on_trap = commit_pc_select_i ? commit_next_pc_i : (cinst_pc + 64'd4);
`endif
        else
            epc_on_trap = sync_epc_on_trap;
    end
`else
    assign epc_on_trap = sync_epc_on_trap;
`endif

    // MEPC
    // SEPC // S-Mode Exception Program Counter
    // This register holds the address of the instruction that caused the last exception in S-mode.
     always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin 
            mepc_reg <= 64'h0;
            sepc_reg <= 64'h0;
        end
        else if (trap) begin
            case(trap_priv)
                PRIV_M: begin
                    mepc_reg <= epc_on_trap & MEPC_WR_MASK;
                    // hw_013 diag (2026-06-06): print mtval_i + satp_reg to surface
                    // sv39 translation bugs (kernel fetch fault right after MMU enable).
                    $display("CSR_DBG: trap! mepc <= epc_on_trap=%h (cinst_pc=%h) exception_i=%b trap_priv=%b e_code=%0d trap_cause=%0d mtval=%h satp=%h mie=%h mip=%h mstatus=%h",
                             epc_on_trap, cinst_pc, exception_i, trap_priv, e_code, trap_cause, mtval_i, satp_reg, mie_reg, mip_reg, mstatus_reg);
                end
                PRIV_S: begin
                    sepc_reg <= epc_on_trap & SEPC_WR_MASK;
                    $display("CSR_DBG: strap! sepc <= epc_on_trap=%h (cinst_pc=%h) exception_i=%b dfault_v=%b dfault_epc=%h trap_cause=%0d priv=%0d",
                             epc_on_trap, cinst_pc, exception_i, dfault_epc_valid, dfault_epc, trap_cause, priv_lvl);
                end
            endcase
        end
        else if (csr_en && csr_addr == ADDR_MEPC) begin
            if (priv_lvl == PRIV_M) begin
                case (csr_cmd)
                    2'b01: mepc_reg <= csr_wdata & MEPC_WR_MASK;
                    2'b10: mepc_reg <= mepc_reg | (csr_wdata & MEPC_WR_MASK);
                    2'b11: mepc_reg <= mepc_reg & ~(csr_wdata & MEPC_WR_MASK);
                endcase
            end 
        end else if (csr_en && csr_addr == ADDR_SEPC) begin
            if (priv_lvl >= PRIV_S) begin
                case (csr_cmd)
                    2'b01: sepc_reg <= csr_wdata & SEPC_WR_MASK;
                    2'b10: sepc_reg <= sepc_reg | (csr_wdata & SEPC_WR_MASK);
                    2'b11: sepc_reg <= sepc_reg & ~(csr_wdata & SEPC_WR_MASK);
                endcase
            end 
        end
    end



// mstatus + sstatus fields
logic glb_MIE, glb_SIE;
assign glb_MIE = mstatus_reg[3];
assign glb_SIE = mstatus_reg[1];  // sstatus.SIE (masked view of mstatus)

// MIP & MIE bits
logic msip, mtip, meip; // M_mode interrupt pending bits
logic ssip, stip, seip; // S_mode interrupt pending bits
logic msie, mtie, meie; // M_mode interrupt enable bits
logic ssie, stie, seie; // S_mode interrupt enable bits

// Assigning M mode bits
assign msip = mip_reg[3];  assign msie = mie_reg[3];
assign mtip = mip_reg[7];  assign mtie = mie_reg[7];
assign meip = mip_reg[11]; assign meie = mie_reg[11];
// Assigning S mode bits
assign ssip = mip_reg[1];  assign ssie = mie_reg[1];
assign stip = mip_reg[5];  assign stie = mie_reg[5];
assign seip = mip_reg[9];  assign seie = mie_reg[9];

// Delegation (only valid for supervisor-level interrupts)
logic deleg_s_soft, deleg_s_timer, deleg_s_ext;
assign deleg_s_soft  = mideleg_reg[1];
assign deleg_s_timer = mideleg_reg[5];
assign deleg_s_ext   = mideleg_reg[9];
logic valid_s_soft_S, valid_s_timer_S, valid_s_ext_S, valid_s_soft_M, valid_s_timer_M, valid_s_ext_M;
logic valid_m_soft_M, valid_m_timer_M, valid_m_ext_M;
// Last letter show which mode it should trap into like valid_s_soft_S <-- this S show it should trap to S mode
// -----------------------------
// S-mode interrupts (only from U or S-mode)
`ifdef XRET_INT_POSTSTATE
assign valid_s_soft_S  = ((int_is_u_mode) || (int_is_s_mode && int_glb_SIE)) && deleg_s_soft  && ssie && ssip;
assign valid_s_timer_S = ((int_is_u_mode) || (int_is_s_mode && int_glb_SIE)) && deleg_s_timer && stie && stip;
assign valid_s_ext_S   = ((int_is_u_mode) || (int_is_s_mode && int_glb_SIE)) && deleg_s_ext   && seie && seip;

assign valid_s_soft_M  =  ~deleg_s_soft  && ssie && ssip && ((int_is_m_mode) ? int_glb_MIE : 1'b1);
assign valid_s_timer_M =  ~deleg_s_timer && stie && stip && ((int_is_m_mode) ? int_glb_MIE : 1'b1);
assign valid_s_ext_M   =  ~deleg_s_ext   && seie && seip && ((int_is_m_mode) ? int_glb_MIE : 1'b1);

assign valid_m_soft_M  = msie && msip && (int_is_m_mode ? int_glb_MIE : 1'b1);
assign valid_m_timer_M = mtie && mtip && (int_is_m_mode ? int_glb_MIE : 1'b1);
assign valid_m_ext_M   = meie && meip && (int_is_m_mode ? int_glb_MIE : 1'b1);
`else
assign valid_s_soft_S  = ((is_u_mode) || (is_s_mode && glb_SIE)) && deleg_s_soft  && ssie && ssip;
assign valid_s_timer_S = ((is_u_mode) || (is_s_mode && glb_SIE)) && deleg_s_timer && stie && stip;
assign valid_s_ext_S   = ((is_u_mode) || (is_s_mode && glb_SIE)) && deleg_s_ext   && seie && seip;

assign valid_s_soft_M  =  ~deleg_s_soft  && ssie && ssip && ((is_m_mode) ? glb_MIE : 1'b1);
assign valid_s_timer_M =  ~deleg_s_timer && stie && stip && ((is_m_mode) ? glb_MIE : 1'b1);
assign valid_s_ext_M   =  ~deleg_s_ext   && seie && seip && ((is_m_mode) ? glb_MIE : 1'b1);

// M-mode interrupts (machine-level or not delegated)
assign valid_m_soft_M  = msie && msip && (is_m_mode ? glb_MIE : 1'b1);
assign valid_m_timer_M = mtie && mtip && (is_m_mode ? glb_MIE : 1'b1);
assign valid_m_ext_M   = meie && meip && (is_m_mode ? glb_MIE : 1'b1);
`endif

logic delegated_exception;
// Exception is delegated only if from U/S mode AND bit set in medeleg
assign delegated_exception = exception_i && (priv_lvl < PRIV_M) && medeleg_reg[e_code[4:0]];

// AUDIT-FIX INT1/INT2 (cvw trap.sv:69-70): the raw OR of all interrupt sources is
// "interrupt pending"; an interrupt may only be TAKEN at an instruction-commit
// boundary with no committed bus op in flight (int_boundary_ok). Exceptions are
// already commit-gated upstream (commit_exception/_pc from the ROB head) so they
// stay ungated here.
logic interrupt_pending;
assign interrupt_pending = valid_s_soft_S | valid_s_timer_S | valid_s_ext_S |
                           valid_m_soft_M | valid_m_timer_M | valid_m_ext_M |
                           valid_s_ext_M  | valid_s_soft_M  | valid_s_timer_M;
`ifdef INT_BOUNDARY_GATE
assign take_interrupt = interrupt_pending & int_boundary_ok;
// Trap fired when a (boundary-qualified) interrupt or a committed exception occurs
assign trap = (take_interrupt | exception_i) & ~dont_trap;
assign is_interrupt_o = take_interrupt; // AUDIT-FIX INT4: real interrupt flag
`else
assign take_interrupt = interrupt_pending;
// Trap fired when any interrupt or exception occurs
assign trap = (interrupt_pending | exception_i) & ~dont_trap;
`endif

// Trap privilege target
// AUDIT-FIX CSR#4 (cvw trap.sv): keep routing consistent with the reordered
// trap_cause priority. An interrupt outranks the exception for the slot; M-level
// interrupts (incl. undelegated-S taken in M) trap to M and must NOT route to S
// even if a delegated exception is also pending. Route to S only when the WINNING
// cause is a delegated-S-mode interrupt, or (no M/S-interrupt winning) a delegated
// exception.
// AUDIT-FIX INT1/INT2: gate the interrupt-winner terms with take_interrupt so a
// pending-but-not-yet-takeable interrupt cannot hijack the cause/routing of a
// synchronous exception that IS committing this cycle. (take_interrupt == the raw
// pending OR when INT_BOUNDARY_GATE is off, so behavior is byte-identical there.)
logic g_m_ext_M, g_m_soft_M, g_m_timer_M;
logic g_s_ext_M, g_s_soft_M, g_s_timer_M;
logic g_s_ext_S, g_s_soft_S, g_s_timer_S;
assign g_m_ext_M   = valid_m_ext_M   & take_interrupt;
assign g_m_soft_M  = valid_m_soft_M  & take_interrupt;
assign g_m_timer_M = valid_m_timer_M & take_interrupt;
assign g_s_ext_M   = valid_s_ext_M   & take_interrupt;
assign g_s_soft_M  = valid_s_soft_M  & take_interrupt;
assign g_s_timer_M = valid_s_timer_M & take_interrupt;
assign g_s_ext_S   = valid_s_ext_S   & take_interrupt;
assign g_s_soft_S  = valid_s_soft_S  & take_interrupt;
assign g_s_timer_S = valid_s_timer_S & take_interrupt;

logic any_m_target_int;
assign any_m_target_int = g_m_ext_M | g_m_soft_M | g_m_timer_M |
                          g_s_ext_M | g_s_soft_M | g_s_timer_M;
assign trap_to_s_mode = g_s_soft_S | g_s_timer_S | g_s_ext_S |
                        (delegated_exception & ~any_m_target_int);



// AUDIT-FIX CSR#4 (cvw trap.sv:99-108): spec interrupt priority is
// MEI>MSI>MTI > [undelegated] SEI>SSI>STI > [delegated] SEI>SSI>STI, and
// interrupts OUTRANK synchronous exceptions in the same slot. The old order
// ranked exceptions first and S-to-S interrupts above M interrupts, which can
// starve an M-level IPI/timer behind S work and mis-report cause on collision.
assign trap_cause = g_m_ext_M       ? 6'd11  :   // M external
                    g_m_soft_M      ? 6'd3   :   // M software (IPI)
                    g_m_timer_M     ? 6'd7   :   // M timer
                    g_s_ext_M       ? 6'd9   :   // undelegated S-ext taken in M
                    g_s_soft_M      ? 6'd1   :
                    g_s_timer_M     ? 6'd5   :
                    g_s_ext_S       ? 6'd9   :   // delegated S-ext taken in S
                    g_s_soft_S      ? 6'd1   :
                    g_s_timer_S     ? 6'd5   :
                    exception_i     ? e_code :   // exceptions LAST
                    6'd0; // fallback



    // REG READ LOGIC
    assign epc = trap_mret_mem ? mepc_reg : sepc_reg; // use MEM-stage signal for EPC selection (PC redirect at MEM stage)
    assign tvec = trap_to_s_mode ? stvec_reg : mtvec_reg;

    logic non_existent;
    assign non_existent = ~((csr_addr == ADDR_MSTATUS)
                            |(csr_addr == ADDR_MIE)
                            |(csr_addr == ADDR_MTVEC)
                            |(csr_addr == ADDR_MSCRATCH)
                            |(csr_addr == ADDR_MEPC)
                            |(csr_addr == ADDR_MCAUSE)
                            |(csr_addr == ADDR_MTVAL)
                            |(csr_addr == ADDR_MIP)
                            |(csr_addr == ADDR_MISA)
                            |(csr_addr == ADDR_MEDELEG)
                            |(csr_addr == ADDR_MIDELEG)
                            |(csr_addr == ADDR_MENVCFG)
`ifdef SENVCFG_CSR
                            |(csr_addr == ADDR_SENVCFG)
`endif

                            |(csr_addr == ADDR_SSTATUS)
                            |(csr_addr == ADDR_SIE)
                            |(csr_addr == ADDR_STVEC)
                            |(csr_addr == ADDR_SSCRATCH)
                            |(csr_addr == ADDR_SEPC)
                            |(csr_addr == ADDR_SCAUSE)
                            |(csr_addr == ADDR_STVAL)
                            |(csr_addr == ADDR_SIP)
                            |(csr_addr == ADDR_SATP)

                            // read-only zeros
                            |(csr_addr == ADDR_MVENDORID)
                            |(csr_addr == ADDR_MARCHID)
                            |(csr_addr == ADDR_MIMPID)
                            |(csr_addr == ADDR_MHARTID)
                            |(csr_addr == ADDR_MCONFIGPTR)
`ifdef ROBSTALL_CLASS
                            |(csr_addr == ADDR_ROBSTALL)
                            |(csr_addr == ADDR_RSPC)
                            |(csr_addr == ADDR_RSINFO)
                            |(csr_addr == ADDR_RSLSU)
                            |(csr_addr == ADDR_RSDISC)
`ifdef FAULTWITNESS
                            |(csr_addr == ADDR_FAULTW)
`endif
`ifdef PCWITNESS
                            |(csr_addr == ADDR_PCWTRIG)
                            |(csr_addr == ADDR_PCWV0)
                            |(csr_addr == ADDR_PCWV1)
                            |(csr_addr == ADDR_PCWV2)
                            |(csr_addr == ADDR_PCWCNT)
                            |(csr_addr == ADDR_PCWBAD)
                            |(csr_addr == ADDR_PCWBADI)
`endif
`ifdef STWATCH
                            |(csr_addr == ADDR_STWADDR)
                            |(csr_addr == ADDR_STWPC)
                            |(csr_addr == ADDR_STWDATA)
                            |(csr_addr == ADDR_STWCNT)
                            |(csr_addr == ADDR_BPPC)
                            |(csr_addr == ADDR_BPDATA)
                            |(csr_addr == ADDR_BPINFO)
                            |(csr_addr == ADDR_BPVAL)
`endif
`endif
`ifdef ROBSTALL_WHY
                            |(csr_addr == ADDR_STBLKWHY)
`ifdef STWATCH_CADDR
                            |(csr_addr == ADDR_STWCADDR)
`endif
`ifdef FWDSEL_WITNESS
                            |(csr_addr == ADDR_FWDSEL)
`endif
`endif

                            |(csr_addr == ADDR_PMPCFG0)
                            |(csr_addr == ADDR_PMPCFG2)
                            |(csr_addr == ADDR_PMPCFG4)
                            |(csr_addr == ADDR_PMPCFG6)
                            |(csr_addr == ADDR_PMPCFG8)
                            |(csr_addr == ADDR_PMPCFG10)
                            |(csr_addr == ADDR_PMPCFG12)
                            |(csr_addr == ADDR_PMPCFG14)

                            |(csr_addr >= ADDR_PMPADDR_BASE && csr_addr < (ADDR_PMPADDR_BASE + 64)) // pmpaddr_regs

                            // 2026-06-06 RTL fix: spec-compliance for unimplemented but-required CSRs.
                            // Reads return 0, writes no-op (handled below).
                            |(csr_addr == 12'h106)  // scounteren (Issue 12)
                            |(csr_addr == 12'h306)  // mcounteren (Issue 8 — WARL hardwired-0)
                            |(csr_addr == 12'h320)  // mcountinhibit
                            |(csr_addr == 12'h30C)  // mstateen0 (Issue 13)
                            |(csr_addr == 12'h31C)  // mstateen0h (RV32 only — present as zero in RV64)
`ifdef ZICNTR_M
                            |(csr_addr == 12'hB00)  // mcycle
                            |(csr_addr == 12'hB02)  // minstret
                            // mhpmcounter3..31 / mhpmevent3..31: not implemented (no Zihpm) -> illegal, as Sail
`else
                            |(csr_addr >= 12'hB03 && csr_addr <= 12'hB1F) // mhpmcounter3..31
                            |(csr_addr >= 12'h323 && csr_addr <= 12'h33F) // mhpmevent3..31
`endif

                            // Zicntr user counters (read-only). `time` backs
                            // rdtime; making these existent here means a read
                            // from M/S/U mode is decoded as legal (priv check
                            // in illegal_decode only requires PRIV_U for the
                            // 0xCxx user-RO block), so S-mode rdtime no longer
                            // traps to M-mode (where OpenSBI emulation hangs).
                            // counter-enable (mcounteren/scounteren) is left
                            // hardwired-0 per the existing Issue 8/12 intent;
                            // this RTL does not gate `time` on it — unless
                            // COUNTEREN_TM, which implements the TM bit and
                            // gates S/U access in illegal_decode.
                            |(csr_addr == ADDR_CYCLE)
                            |(csr_addr == ADDR_TIME)
                            |(csr_addr == ADDR_INSTRET)
`ifdef GIVEUP_DETECT
                            |(csr_addr == ADDR_GIVEUP_STAT)   // legal in-band read (no illegal-inst trap)
`endif
    );

    always_comb begin
        illegal_decode = 1'b0;
        if (csr_inst) begin
            case (csr_addr[9:8])
                2'b11: if (priv_lvl < PRIV_M) illegal_decode = 1'b1;
                2'b01: if (priv_lvl < PRIV_S) illegal_decode = 1'b1;
                2'b00: if (priv_lvl < PRIV_U) illegal_decode = 1'b1;
                2'b10: illegal_decode = 1'b1;
            endcase
            // F-A4 (2026-06-06): Priv 1.12 §2.1 — writes to RO CSRs trap as
            // illegal-instruction. csr_addr[11:10]==2'b11 marks RO CSRs.
            // csr_en is asserted only when the instruction actually writes
            // (CSRRW, or CSRRS/CSRRC with rs1!=x0 / CSRRSI/CSRRCI with imm!=0),
            // so this naturally excludes the spec-allowed "read with no write".
            // Debug-side abstract CSR access does not set csr_inst, so this
            // gate does not block OpenOCD reads of RO CSRs.
            if (csr_en && csr_addr[11:10] == 2'b11)
                illegal_decode = 1'b1;
`ifdef COUNTEREN_TM
            // Priv 1.12 §3.1.11/§4.1.5: below M-mode, cycle/time/instret are accessible only
            // when the matching counter-enable bit is set — mcounteren for S-mode, and both
            // mcounteren and scounteren for U-mode. CY/IR are hardwired 0, so S/U reads of
            // cycle and instret always trap. A read with no write still traps.
            if ((csr_addr == ADDR_CYCLE || csr_addr == ADDR_TIME || csr_addr == ADDR_INSTRET)
                && priv_lvl < PRIV_M) begin
                if (csr_addr != ADDR_TIME || !mcounteren_tm ||
                    (priv_lvl == PRIV_U && !scounteren_tm))
                    illegal_decode = 1'b1;
            end
`endif
`ifdef TVM_SATP_READ_TRAP
            // Priv spec §3.1.6.5: with mstatus.TVM=1, attempts to READ or WRITE satp while in
            // S-mode raise illegal-instruction. illegal_exec checks this only when csr_en (a
            // write) is set, so `csrr satp` / `csrc satp,zero` in S-mode ran (ACT
            // sv_mstatus_tvm_test: traps expected at 0x800000f8/0x800000fc, none taken).
            if (csr_addr == ADDR_SATP && priv_lvl == PRIV_S && mstatus_reg[20])
                illegal_decode = 1'b1;
`endif
`ifdef CSR_NONEXIST_READ_TRAP
            // Priv 1.12 §2.1: ANY access to a non-existent CSR raises illegal-instruction,
            // including the read-only forms (CSRRS/CSRRC with rs1=x0, CSRRSI/CSRRCI with
            // uimm=0). illegal_exec only checks non_existent when csr_en (a write) is set, so
            // those reads silently returned 0. Found by ACT ExceptionsSm-00: the four reads
            // of `seed` (0x015, Zkr not implemented) did not trap.
            if (non_existent)
                illegal_decode = 1'b1;
`endif
        end
    end
   always_comb begin
        illegal_exec = 1'b0;
        // Extract required privilege from address
        if(csr_en) begin
            if((csr_addr == ADDR_MSCRATCH && priv_lvl < PRIV_M)
                | (csr_addr == ADDR_SSCRATCH && priv_lvl < PRIV_S)
                | (csr_addr == ADDR_SATP && (priv_lvl == PRIV_U || (priv_lvl == PRIV_S && mstatus_reg[20])))
                | (csr_addr == ADDR_MEDELEG && priv_lvl < PRIV_M)
                | (csr_addr == ADDR_MIDELEG && priv_lvl < PRIV_M)
                | (csr_addr == ADDR_MIP && priv_lvl < PRIV_M)
                | (csr_addr == ADDR_SIP && priv_lvl <  PRIV_S)
                | (csr_addr == ADDR_MTVEC && priv_lvl < PRIV_M)
                | (csr_addr == ADDR_STVEC && priv_lvl < PRIV_S)
                | (csr_addr == ADDR_MEPC && priv_lvl < PRIV_M)
                | (csr_addr == ADDR_SEPC && priv_lvl < PRIV_S)
                | (csr_addr == ADDR_MTVAL && priv_lvl < PRIV_M)
                | (csr_addr == ADDR_STVAL && priv_lvl < PRIV_S)
                | (csr_addr == ADDR_MCAUSE && priv_lvl < PRIV_M)
                | (csr_addr == ADDR_SCAUSE && priv_lvl < PRIV_S)
                | (csr_addr == ADDR_MSTATUS && priv_lvl < PRIV_M)
                | (csr_addr == ADDR_SSTATUS && priv_lvl < PRIV_S)
                | (csr_addr == ADDR_MIE && priv_lvl < PRIV_M)
                | (csr_addr == ADDR_SIE && priv_lvl < PRIV_S)
                | (trap_mret && priv_lvl < PRIV_M)
                | (trap_sret && priv_lvl < PRIV_S)
                | (trap_sret && (priv_lvl == PRIV_S && mstatus_reg[22]))
                | non_existent)  // Access to unimplemented CSR → illegal instruction
                         illegal_exec = 1'b1;
        end
    end

    assign illegal_access = (csr_inst) ? (illegal_decode | illegal_exec) : 1'b0;

    assign misa = 64'h8000_0000_0014_1105; // MXL=2 (RV64), I+M+A+C + S(bit18) + U(bit20) — Fix Issue 10 (2026-06-06)
    assign misa_reg = misa;

    // CSR read
    always_comb begin
        unique case (csr_addr)
            // RV64 hardwires SXL[33:32]=2'b10 and UXL[35:34]=2'b10 (XLEN=64).
            // mstatus_reg never sets these; OR-in on read so Spike compares match.
            ADDR_MSTATUS:  csrdata = mstatus_reg | 64'h0000_000a_0000_0000;
            ADDR_MIE:      csrdata = mie_reg;
            ADDR_MTVEC:    csrdata = mtvec_reg;
            ADDR_MSCRATCH: csrdata = mscratch_reg;
            ADDR_MEPC:     csrdata = mepc_reg;
            ADDR_MCAUSE:   csrdata = mcause_reg;
            ADDR_MTVAL:    csrdata = mtval_reg;
            ADDR_MIP:      csrdata = mip_reg;
            ADDR_MISA:     csrdata = misa_reg;
`ifdef ROBSTALL_CLASS
            ADDR_ROBSTALL: csrdata = {56'b0, rob_stall_code_i};
            ADDR_RSPC:     csrdata = rob_stall_pc_i;
            ADDR_RSINFO:   csrdata = {32'b0, rob_stall_info_i};
            ADDR_RSLSU:    csrdata = {32'b0, rob_stall_lsu_i};
            ADDR_RSDISC:   csrdata = {32'b0, rob_disc_i};
`ifdef FAULTWITNESS
            ADDR_FAULTW:   csrdata = {32'b0, fault_witness_i};
`endif
`ifdef PCWITNESS
            ADDR_PCWTRIG:  csrdata = pcwit_trig_reg;
            ADDR_PCWV0:    csrdata = pcwit_v0_i;
            ADDR_PCWV1:    csrdata = pcwit_v1_i;
            ADDR_PCWV2:    csrdata = pcwit_v2_i;
            ADDR_PCWCNT:   csrdata = pcwit_cnt_i;
            ADDR_PCWBAD:   csrdata = pcwit_bad_i;
            ADDR_PCWBADI:  csrdata = pcwit_badi_i;
`endif
`ifdef STWATCH
            ADDR_STWADDR:  csrdata = stw_addr_reg;
            ADDR_STWPC:    csrdata = stw_pc_i;
            ADDR_STWDATA:  csrdata = stw_data_i;
            ADDR_STWCNT:   csrdata = stw_cnt_i;
            ADDR_BPPC:     csrdata = bp_pc_i;
            ADDR_BPDATA:   csrdata = bp_data_i;
            ADDR_BPINFO:   csrdata = bp_info_i;
            ADDR_BPVAL:    csrdata = bp_val_reg;
`endif
`endif
`ifdef ROBSTALL_WHY
            ADDR_STBLKWHY: csrdata = {57'b0, st_blk_why_i};
`ifdef STWATCH_CADDR
            ADDR_STWCADDR: csrdata = stw_caddr_i;
`endif
`ifdef FWDSEL_WITNESS
            ADDR_FWDSEL: csrdata = fwdsel_i;
`endif
`endif
            // AUDIT-FIX CSR#1 (cvw csrsr.sv:64-68): widen sstatus read view + UXL=2.
            ADDR_SSTATUS:  csrdata = (mstatus_reg & SSTATUS_RD_MASK) | 64'h0000_0002_0000_0000;
            ADDR_SIE:      csrdata = mie_reg & SIE_WR_MASK & mideleg_reg;
            ADDR_STVEC:    csrdata = stvec_reg;
            ADDR_SSCRATCH: csrdata = sscratch_reg;
            ADDR_SEPC:     csrdata = sepc_reg;
            ADDR_SCAUSE:   csrdata = scause_reg;
            ADDR_STVAL:    csrdata = stval_reg;
            ADDR_SIP:      csrdata = mip_reg & SIP_WR_MASK & mideleg_reg;
            ADDR_SATP:     csrdata = satp_reg;
            ADDR_MEDELEG:  csrdata = medeleg_reg;
            ADDR_MIDELEG:  csrdata = mideleg_reg;
            ADDR_MENVCFG:  csrdata = menvcfg_reg;
`ifdef SENVCFG_CSR
            ADDR_SENVCFG:  csrdata = {63'd0, senvcfg_fiom};
`endif

            // Zicntr user counters. `time` returns the live 64-bit CLINT mtime.
            // cycle/instret alias mtime (no dedicated counters in this build) so
            // they read a monotonically-advancing value instead of trapping.
            ADDR_TIME:     csrdata = mtime_i;
`ifdef ZICNTR_M
            ADDR_CYCLE:    csrdata = mcycle_reg;
            ADDR_INSTRET:  csrdata = minstret_reg;
            12'hB00:       csrdata = mcycle_reg;
            12'hB02:       csrdata = minstret_reg;
            12'h320:       csrdata = {61'd0, mcountinhibit_reg};
`else
            ADDR_CYCLE:    csrdata = mtime_i;
            ADDR_INSTRET:  csrdata = mtime_i;
`endif
`ifdef COUNTEREN_TM
            12'h306:       csrdata = {62'd0, mcounteren_tm, 1'b0};
            12'h106:       csrdata = {62'd0, scounteren_tm, 1'b0};
`endif
`ifdef GIVEUP_DETECT
            ADDR_GIVEUP_STAT: csrdata = {56'd0, giveup_ever_i};  // 0xFC0: [2]=D wdog-fired(#1 armed?), [7:4]=D max-retry, [1]=I giveup, [0]=D giveup
`endif

            ADDR_PMPCFG0:  csrdata = pmpcfg_reg[0];
            // AUDIT-FIX PMP-P2: pmpcfg2 holds the unimplemented entries 8..15; read 0
            // (writes are also dropped above) so it never reports enforced config.
            ADDR_PMPCFG2:  csrdata = 64'h0;
            ADDR_PMPCFG4:  csrdata = pmpcfg_reg[2];
            ADDR_PMPCFG6:  csrdata = pmpcfg_reg[3];
            ADDR_PMPCFG8:  csrdata = pmpcfg_reg[4];
            ADDR_PMPCFG10: csrdata = pmpcfg_reg[5];
            ADDR_PMPCFG12: csrdata = pmpcfg_reg[6];
            ADDR_PMPCFG14: csrdata = pmpcfg_reg[7];
            
            default: begin
                // PMP Address range — AUDIT-FIX PMP-P2: only pmpaddr0..7 are implemented
                // (PMP_ENTRIES=8). pmpaddr8..15 (and higher pmpaddr16..63) are
                // unimplemented and read as zero (writes ignored above), so the probed
                // register count is consistent with the 8 entries the checker enforces.
                if (csr_addr >= ADDR_PMPADDR_BASE && csr_addr < (ADDR_PMPADDR_BASE + 8)) begin
                    csrdata = pmpaddr_read_view[pmpaddr_n[2:0]];
                end else begin
                    csrdata = 64'h0;
                end
            end
        endcase
         // If privilege check fails, override
        if (illegal_decode)
            csr_rdata = 64'h0; // or raise trap in CPU logic
        else
            csr_rdata = csrdata;
    end
    // // PMP Registers
    // logic [63:0] pmpaddr_reg [0:63];  // 64 PMP address registers
    // logic [7:0] PMPnCFG [0:63];    // csr fields

    // logic [63:0] pmpcfg_reg [0:7];    // 8 PMP configuration registers (pmpcfg0, pmpcfg2, pmpcfg4, ..., pmpcfg14)
    // logic [63:0] pmpcfg_wr_mask [0:7]; // Each mask is 64 bits representing 8 config bytes

    // dump rst enteries 
    `ifdef tracer
        // genvar i already declared above in module scope
        generate
          for (i = 0; i < 16; i++) begin : pmp16_dump
                logic [63:0] pmpaddr_reg_;
                logic [7:0] PMPnCFG_;
                assign pmpaddr_reg_  = pmpaddr_reg[i];
                assign PMPnCFG_ = PMPnCFG[i];
            end
        endgenerate
        genvar j;
        generate
          for (j = 0; j < 8; j++) begin : pmp8_dump
                wire [63:0] pmpcfg_reg_;
                wire [63:0] pmpcfg_wr_mask_;
                assign pmpcfg_reg_  = pmpcfg_reg[j];
                assign pmpcfg_wr_mask_ = pmpcfg_wr_mask[j];
            end
        endgenerate
    `endif
    
   

`ifdef DBG_CSR_READ
    // Debug-side read mux for the instrument CSRs (2026-09-07). The DM's abstract CSR access
    // returned an UNDRIVEN value for every CSR except dcsr/dpc, so nothing in 0x7C0-0x7DF could
    // be read over JTAG. Same RHS expressions as the architectural mux above; RO, no side effects.
    always_comb begin
        dbg_csr_rdata_o = 64'd0;
        case (dbg_csr_addr_i)
            ADDR_STWADDR:  dbg_csr_rdata_o = stw_addr_reg;
            ADDR_STWPC:    dbg_csr_rdata_o = stw_pc_i;
            ADDR_STWDATA:  dbg_csr_rdata_o = stw_data_i;
            ADDR_STWCNT:   dbg_csr_rdata_o = stw_cnt_i;
            ADDR_STWCADDR: dbg_csr_rdata_o = stw_caddr_i;
            ADDR_BPPC:     dbg_csr_rdata_o = bp_pc_i;
            ADDR_BPDATA:   dbg_csr_rdata_o = bp_data_i;
            ADDR_BPINFO:   dbg_csr_rdata_o = bp_info_i;
            ADDR_BPVAL:    dbg_csr_rdata_o = bp_val_reg;
            ADDR_PCWTRIG:  dbg_csr_rdata_o = pcwit_trig_reg;
            ADDR_PCWV0:    dbg_csr_rdata_o = pcwit_v0_i;
            ADDR_PCWV1:    dbg_csr_rdata_o = pcwit_v1_i;
            ADDR_PCWV2:    dbg_csr_rdata_o = pcwit_v2_i;
            ADDR_PCWCNT:   dbg_csr_rdata_o = pcwit_cnt_i;
            default: dbg_csr_rdata_o = 64'd0;
        endcase
    end
`endif

endmodule

// -------------------------------------------------------------------
// PMP Configuration Legalization Function (Synthesizable)
// Handles WARL (Write Any Read Legal) requirements:
// 1. Legalizes R/W/X bits (W=1, R=0 is illegal -> W=0)
// 2. Checks Granularity (If G > 0, NA4 mode is illegal -> Keep old mode)
// -------------------------------------------------------------------

module pmp_legalizer #(
    parameter int PMP_G = 3
)(
    input  logic [63:0] old_val,    // Current Register Value
    input  logic [63:0] wdata,      // Data from CPU
    input  logic [63:0] mask,       // Lock Mask (0=Locked, 1=Writable)
    input  logic [1:0]  cmd,        // CSR Command (01=RW, 10=RS, 11=RC)
    output logic [63:0] final_val   // The Clean, Legalized Result
);

    logic [63:0] intended_write;
    
    // 1. Determine what the CPU *wants* to write based on the command
    always_comb begin
        case (cmd)
            2'b01: intended_write = wdata;                // CSRRW
            2'b10: intended_write = old_val | wdata;      // CSRRS
            2'b11: intended_write = old_val & ~wdata;     // CSRRC
            default: intended_write = old_val;
        endcase
    end

    // 2. Apply Locks and Legalize (Byte by Byte)
    always_comb begin
        for (int i = 0; i < 8; i++) begin
            logic [7:0] old_byte;
            logic [7:0] new_byte;
            logic [7:0] mask_byte;
            logic [7:0] result_byte;

            old_byte  = old_val[i*8 +: 8];
            new_byte  = intended_write[i*8 +: 8];
            mask_byte = mask[i*8 +: 8];

            // A. Apply Lock Mask
            // If mask bit is 0, keep old. If mask bit is 1, take new.
            result_byte = (old_byte & ~mask_byte) | (new_byte & mask_byte);

            // B. Legalize RW (Write-Only check)
            // If Write=1 and Read=0 (Binary 10 in bits 1:0), force Write=0
            if (result_byte[1:0] == 2'b10) begin
                result_byte[1] = 1'b0;
            end

            // C. Legalize NA4 (Granularity check)
            // If G > 0 and Mode (bits 4:3) is NA4 (Binary 10), keep OLD mode
            if (PMP_G > 0 && result_byte[4:3] == 2'b10) begin
                result_byte[4:3] = old_byte[4:3];
            end

            // Assign to output
            final_val[i*8 +: 8] = result_byte;
        end
    end


endmodule