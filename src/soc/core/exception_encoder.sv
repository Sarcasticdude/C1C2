module exception_encoder (
    input  logic ecall,
    input  logic ebreak,
    input  logic inst_addr_malign,
    input  logic inst_access_fault,
    input  logic load_addr_malign,
    input  logic load_access_fault,
    input  logic store_amo_addr_malign,
    input  logic store_amo_access_fault,
    input  logic illegal_inst,
    input  logic [1:0] current_priv_mode,

    input  logic [63:0] faulting_lsu_addr,   // address that caused access fault/misalignment
    input  logic [63:0] faulting_inst_addr,   // address that caused access fault/misalignment
    input  logic [31:0] faulting_instr,     // illegal instruction / ebreak instruction

    //Faults from hptw
    input  logic instr_page_fault,
    input  logic load_page_fault,
    input  logic store_amo_page_fault,

    output logic exception_o,
    output logic [4:0] exception_code_o,
    output logic [63:0] mtval_value_o,       // value to write to mtval CSR
    output logic [63:0] stval_value_o       // value to write to mtval CSR
);

    // RISC-V exception codes from privileged spec
    localparam logic [4:0] EXC_INST_ADDR_MISALIGNED      = 5'd0;
    localparam logic [4:0] EXC_INST_ACCESS_FAULT         = 5'd1;
    localparam logic [4:0] EXC_ILLEGAL_INSTRUCTION       = 5'd2;
    localparam logic [4:0] EXC_BREAKPOINT                = 5'd3;
    localparam logic [4:0] EXC_LOAD_ADDR_MISALIGNED      = 5'd4;
    localparam logic [4:0] EXC_LOAD_ACCESS_FAULT         = 5'd5;
    localparam logic [4:0] EXC_STORE_AMO_ADDR_MISALIGNED = 5'd6;
    localparam logic [4:0] EXC_STORE_AMO_ACCESS_FAULT    = 5'd7;
    localparam logic [4:0] EXC_ECALL_UMODE               = 5'd8;
    localparam logic [4:0] EXC_ECALL_SMODE               = 5'd9;
    localparam logic [4:0] EXC_ECALL_MMODE               = 5'd11;
    //HPTW access fault exceptions
    localparam logic [4:0] EXC_INSTR_PAGE_FAULT          = 5'd12;
    localparam logic [4:0] EXC_LOAD_PAGE_FAULT           = 5'd13;
    localparam logic [4:0] EXC_STORE_AMO_PAGE_FAULT      = 5'd15;

    logic M_ecall, S_ecall, U_ecall;
    
    assign M_ecall = (current_priv_mode == 2'b11) & ecall;
    assign S_ecall = (current_priv_mode == 2'b01) & ecall;
    assign U_ecall = (current_priv_mode == 2'b00) & ecall;

    // Exception code encoding (priority-based)
    always_comb begin
        unique case (1'b1)
            inst_addr_malign:          exception_code_o = EXC_INST_ADDR_MISALIGNED;
            inst_access_fault:         exception_code_o = EXC_INST_ACCESS_FAULT;
            instr_page_fault:          exception_code_o = EXC_INSTR_PAGE_FAULT;
            illegal_inst:              exception_code_o = EXC_ILLEGAL_INSTRUCTION;
            ebreak:                    exception_code_o = EXC_BREAKPOINT;
            load_addr_malign:          exception_code_o = EXC_LOAD_ADDR_MISALIGNED;
            load_access_fault:         exception_code_o = EXC_LOAD_ACCESS_FAULT;
            load_page_fault:           exception_code_o = EXC_LOAD_PAGE_FAULT;
            store_amo_addr_malign:     exception_code_o = EXC_STORE_AMO_ADDR_MISALIGNED;
            store_amo_access_fault:    exception_code_o = EXC_STORE_AMO_ACCESS_FAULT;
            store_amo_page_fault:      exception_code_o = EXC_STORE_AMO_PAGE_FAULT;
            U_ecall:                   exception_code_o = EXC_ECALL_UMODE;
            S_ecall:                   exception_code_o = EXC_ECALL_SMODE;
            M_ecall:                   exception_code_o = EXC_ECALL_MMODE;
            default:                   exception_code_o = 5'd0;
        endcase
    end

    // Global exception signal
    assign exception_o = inst_addr_malign
                       | inst_access_fault
                       | illegal_inst
                       | instr_page_fault
                       | load_page_fault
                       | store_amo_page_fault
                       | ebreak
                       | load_addr_malign
                       | load_access_fault
                       | store_amo_addr_malign
                       | store_amo_access_fault
                       | ecall;

    // mtval value generation based on exception type
    always_comb begin
        mtval_value_o = 64'd0;
        unique case (1'b1)
            inst_addr_malign,
            inst_access_fault,
            instr_page_fault:         mtval_value_o = faulting_inst_addr;

            illegal_inst,
            ecall,                     
            ebreak:                    mtval_value_o = {32'h0, faulting_instr}; // TODO 3.1.16 Should be 16bits for C inst??

            load_addr_malign,
            load_access_fault,
            load_page_fault,
            store_amo_addr_malign,
            store_amo_access_fault,
            store_amo_page_fault:       mtval_value_o = faulting_lsu_addr;

        default:                        mtval_value_o = 64'b0;
        endcase
    end
    always_comb begin
        stval_value_o = 64'b0;
        unique case (1'b1)
            inst_addr_malign,
            inst_access_fault,
            instr_page_fault:           stval_value_o = faulting_inst_addr;

            illegal_inst,
            ecall,                     
            ebreak:                     stval_value_o = {32'h0, faulting_instr}; // TODO 3.1.16 Should be 16bits for C inst??

            load_addr_malign,
            load_access_fault,
            load_page_fault,
            store_amo_addr_malign,
            store_amo_access_fault,
            store_amo_page_fault:       stval_value_o = faulting_lsu_addr;

            default:                   stval_value_o = 64'b0;
        endcase
    end

endmodule
