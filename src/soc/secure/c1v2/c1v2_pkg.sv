// c1v2_pkg: shared types for the C1 v2 core.
//
// Pipeline: IF1 / IF2 / ID / EX / MEM / WB (see docs/c1v2_plan.md).
// Every instruction is decoded once in ID into a ctrl_t bundle that travels
// down the pipeline; later stages only look at bundle fields.
package c1v2_pkg;

  // ---------------------------------------------------------------------
  // Opcodes (inst[6:2], inst[1:0] == 2'b11)
  // ---------------------------------------------------------------------
  localparam logic [4:0] OP_LOAD   = 5'b00000;
  localparam logic [4:0] OP_CUST0  = 5'b00010;  // 0x0B: PQC custom ops
  localparam logic [4:0] OP_MISC   = 5'b00011;  // fence / fence.i
  localparam logic [4:0] OP_OPIMM  = 5'b00100;
  localparam logic [4:0] OP_AUIPC  = 5'b00101;
  localparam logic [4:0] OP_STORE  = 5'b01000;
  localparam logic [4:0] OP_AMO    = 5'b01011;
  localparam logic [4:0] OP_OP     = 5'b01100;
  localparam logic [4:0] OP_LUI    = 5'b01101;
  localparam logic [4:0] OP_BRANCH = 5'b11000;
  localparam logic [4:0] OP_JALR   = 5'b11001;
  localparam logic [4:0] OP_JAL    = 5'b11011;
  localparam logic [4:0] OP_SYSTEM = 5'b11100;

  // ---------------------------------------------------------------------
  // EX-stage simple ALU
  // ---------------------------------------------------------------------
  typedef enum logic [4:0] {
    ALU_ADD, ALU_SUB, ALU_AND, ALU_OR, ALU_XOR, ALU_ANDN, ALU_ORN, ALU_XNOR,
    ALU_SLL, ALU_SRL, ALU_SRA, ALU_ROL, ALU_ROR, ALU_SLT, ALU_SLTU,
    ALU_PACK, ALU_PACKH, ALU_REV8, ALU_BREV8, ALU_ZIP, ALU_UNZIP,
    ALU_PASSB   // result = operand b (LUI)
  } alu_fn_e;

  // Where the instruction's rd value comes from. RES_ALU and RES_LINK are
  // ready at the end of EX; everything else is ready at the end of MEM.
  typedef enum logic [2:0] {
    RES_ALU, RES_LINK, RES_LOAD, RES_CSR, RES_X, RES_MUL, RES_DIV, RES_AMO
  } res_e;

  typedef enum logic [2:0] {
    BR_EQ = 3'b000, BR_NE = 3'b001, BR_LT = 3'b100, BR_GE = 3'b101,
    BR_LTU = 3'b110, BR_GEU = 3'b111
  } br_fn_e;

  // MEM-stage "X" unit (crypto / carry-less multiply / crossbar / PQC).
  typedef enum logic [4:0] {
    X_CLMUL, X_CLMULH, X_XPERM4, X_XPERM8,
    X_AES32ESI, X_AES32ESMI, X_AES32DSI, X_AES32DSMI,
    X_SHA256SIG0, X_SHA256SIG1, X_SHA256SUM0, X_SHA256SUM1,
    X_SHA512SIG0L, X_SHA512SIG0H, X_SHA512SIG1L, X_SHA512SIG1H,
    X_SHA512SUM0R, X_SHA512SUM1R,
    X_PQC
  } x_fn_e;

  typedef enum logic [1:0] { MUL_MUL, MUL_MULH, MUL_MULHSU, MUL_MULHU } mul_fn_e;
  typedef enum logic [1:0] { DIV_DIV, DIV_DIVU, DIV_REM, DIV_REMU } div_fn_e;

  typedef enum logic [1:0] { CSR_RW = 2'b01, CSR_RS = 2'b10, CSR_RC = 2'b11 } csr_op_e;

  // AMO funct5
  localparam logic [4:0] AMO_ADD  = 5'b00000, AMO_SWAP = 5'b00001, AMO_LR   = 5'b00010,
                         AMO_SC   = 5'b00011, AMO_XOR  = 5'b00100, AMO_OR   = 5'b01000,
                         AMO_AND  = 5'b01100, AMO_MIN  = 5'b10000, AMO_MAX  = 5'b10100,
                         AMO_MINU = 5'b11000, AMO_MAXU = 5'b11100;

  // ---------------------------------------------------------------------
  // Exceptions (mcause codes)
  // ---------------------------------------------------------------------
  localparam logic [4:0] EXC_IADDR_MISALIGN = 5'd0, EXC_IACCESS = 5'd1, EXC_ILLEGAL = 5'd2,
                         EXC_BREAK = 5'd3, EXC_LADDR_MISALIGN = 5'd4, EXC_LACCESS = 5'd5,
                         EXC_SADDR_MISALIGN = 5'd6, EXC_SACCESS = 5'd7,
                         EXC_ECALL_U = 5'd8, EXC_ECALL_M = 5'd11;

  // ---------------------------------------------------------------------
  // Decoded control bundle (ID -> EX -> MEM)
  // ---------------------------------------------------------------------
  typedef struct packed {
    // register usage
    logic        use_rs1, use_rs2;
    logic [4:0]  rs1, rs2, rd;
    logic        rd_we;           // writes rd (rd may still be x0)
    res_e        res;
    // EX
    alu_fn_e     alu_fn;
    logic        op1_pc;          // ALU a = pc (auipc)
    logic        op2_imm;         // ALU b = imm
    logic        branch, jal, jalr;
    br_fn_e      br_fn;
    // memory
    logic        load, store, amo;
    logic [1:0]  size;            // 0 byte, 1 half, 2 word
    logic        lunsigned;
    logic [4:0]  amo_fn;
    // MEM-stage units
    x_fn_e       x_fn;
    logic [1:0]  x_bs;            // AES byte select
    logic [2:0]  pqc_fn;          // inst[28:26] for the PQC unit
    mul_fn_e     mul_fn;
    div_fn_e     div_fn;
    // CSR / system
    logic        csr;
    csr_op_e     csr_op;
    logic        csr_imm;         // source is zimm (rs1 field)
    logic        csr_wr, csr_rd;  // csr actually written / read
    logic [11:0] csr_addr;
    logic        ecall, ebreak, mret, mnret, wfi, fence_i;
    // exceptions found up to ID
    logic        exc;
    logic [4:0]  exc_cause;
  } ctrl_t;

  // ---------------------------------------------------------------------
  // CSR addresses
  // ---------------------------------------------------------------------
  localparam logic [11:0]
    CSR_SEED = 12'h015,
    CSR_MSTATUS = 12'h300, CSR_MISA = 12'h301, CSR_MIE = 12'h304, CSR_MTVEC = 12'h305,
    CSR_MCOUNTEREN = 12'h306, CSR_MENVCFG = 12'h30A, CSR_MSTATUSH = 12'h310,
    CSR_MENVCFGH = 12'h31A, CSR_MCOUNTINHIBIT = 12'h320,
    CSR_MSCRATCH = 12'h340, CSR_MEPC = 12'h341, CSR_MCAUSE = 12'h342, CSR_MTVAL = 12'h343,
    CSR_MIP = 12'h344,
    CSR_PMPCFG0 = 12'h3A0, CSR_PMPADDR0 = 12'h3B0,
    CSR_MSECCFG = 12'h747, CSR_MSECCFGH = 12'h757,
    CSR_TSELECT = 12'h7A0, CSR_TDATA1 = 12'h7A1, CSR_TDATA2 = 12'h7A2, CSR_TDATA3 = 12'h7A3,
    CSR_DCSR = 12'h7B0, CSR_DPC = 12'h7B1, CSR_DSCRATCH0 = 12'h7B2, CSR_DSCRATCH1 = 12'h7B3,
    CSR_MNSCRATCH = 12'h740, CSR_MNEPC = 12'h741, CSR_MNCAUSE = 12'h742, CSR_MNSTATUS = 12'h744,
    CSR_CPUCTRL = 12'h7C0,    // custom: [0] DIT [1] dummy insn [4:2] dummy rate [5] NMI on fatal
    CSR_SECSTAT = 12'h7C1,    // custom (RO): alert / countermeasure status
    CSR_DSEED   = 12'h7C2,    // custom (WO): dummy-instruction LFSR seed
    CSR_CRASH_PC = 12'h7C4, CSR_CRASH_CAUSE = 12'h7C5, CSR_CRASH_STAT = 12'h7C6,  // custom (RO)
    CSR_MCYCLE = 12'hB00, CSR_MINSTRET = 12'hB02, CSR_MHPMCOUNTER3 = 12'hB03,
    CSR_MCYCLEH = 12'hB80, CSR_MINSTRETH = 12'hB82,
    CSR_CYCLE = 12'hC00, CSR_TIME = 12'hC01, CSR_INSTRET = 12'hC02,
    CSR_CYCLEH = 12'hC80, CSR_TIMEH = 12'hC81, CSR_INSTRETH = 12'hC82,
    CSR_MHPMEVENT3 = 12'h323,
    CSR_MVENDORID = 12'hF11, CSR_MARCHID = 12'hF12, CSR_MIMPID = 12'hF13,
    CSR_MHARTID = 12'hF14, CSR_MCONFIGPTR = 12'hF15;

  localparam logic [1:0] PRIV_U = 2'b00, PRIV_M = 2'b11;

endpackage
