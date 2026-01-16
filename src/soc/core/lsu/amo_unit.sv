/*
 * Atomic Access Controller for RISC-V AMO/LR/SC Instructions
 *
 * Developed entirely by Qamar Moavia using ChatGPT (OpenAI GPT-4).
 * This code implements atomic memory operation handling (AMOs and LR/SC)
 * for single-core RISC-V pipelines with memory-mapped interfaces such as Wishbone.
 */

 module atomic_access_controller (
    input         clk,
    input         rst,

    input logic core_halted_i,
    // Inputs from MEM stage
    input         is_atomic_mem_i,          // Is this an atomic instruction?
    input  [4:0]  amo_funct5_mem_i,         // AMO funct5 field (from funct7[6:2])
    input  [2:0]  amo_funct3_mem_i,
    // input         mem_read_req_i,           // read enable from MEM stage
    // input         mem_write_req_i,          // write enable from MEM stage
    input  [31:0] mem_addr_req_i,           // address from MEM stage
    input  [63:0] mem_wdata_req_i,          // write data from MEM stage

    // Interface to memory bus or Wishbone controller
    // output reg         mem_read,
    output reg         mem_write,
    output reg [31:0]  mem_addr,
    output reg [63:0]  mem_wdata,
    input      [63:0]  mem_rdata_i,
    // input              mem_ack_i,
    // input              mem_err_i,
    // Output to pipeline
    output reg         amo_busy,
    output reg [63:0]  result_rd,         // Data to write back to rd
    output reg         valid_rd           // High when result_rd is valid


    // // Memory Access exceptions 
    // output logic load_addr_malign,
    // output logic store_amo_addr_malign,
    // output logic load_access_fault,
    // output logic store_amo_access_fault
);


    // AMO Operation Encoding
    localparam AMO_LR   = 5'b00010;
    localparam AMO_SC   = 5'b00011;
    localparam AMO_SWAP = 5'b00001;
    localparam AMO_ADD  = 5'b00000;
    localparam AMO_XOR  = 5'b00100;
    localparam AMO_AND  = 5'b01100;
    localparam AMO_OR   = 5'b01000;
    localparam AMO_MIN  = 5'b10000;
    localparam AMO_MAX  = 5'b10100;
    localparam AMO_MINU = 5'b11000;
    localparam AMO_MAXU = 5'b11100;

    typedef enum logic [2:0] {
        IDLE,       // 000
        READ,       // 001
        EXECUTE,    // 010
        WRITE,      // 011
        LR_DONE,    // 101
        SC_WRITE    // 110
    } state_t;

    state_t state, next_state;

    reg  [63:0] read_val;
    reg  [63:0] computed_val, computed_val_ff;
    wire [64:0] add_o;
    reg         reservation_valid;
    reg  [31:0] reservation_addr;

        // Mask inputs to 32-bit
    logic signed [31:0] read_val_w;
    logic signed [31:0] rs2_val_w;
    logic [31:0] result32;
    logic [2:0]  mem_op_mem_i,

    assign mem_op_mem_i = amo_funct3_mem_i;
    assign read_val_w   = read_val[31:0];
    assign rs2_val_w    = mem_wdata_req_i[31:0];

    assign add_o = read_val + mem_wdata_req_i;

    // FSM state transition and data register updates
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            reservation_valid <= 1'b0;
            read_val <= 64'b0;
            reservation_addr <= 'b0;
        end else begin
            state <= next_state;

            if (state == IDLE && is_atomic_mem_i) begin
                if (amo_funct5_mem_i == AMO_LR) begin // LR_DONE
                    read_val <= mem_rdata_i;
                    reservation_valid <= 1'b1;
                    reservation_addr <= mem_addr_req_i;
                end else if (amo_funct5_mem_i == AMO_SC) begin // SC_WRITE
                    reservation_valid <= 1'b0; // Always drop reservation after SC
                end else begin
                    read_val <= mem_rdata_i; // READ
                end
            end
        end
    end

    // Combinational logic (The output logic and the next state logic both are in one always block which is not recommended)
    always_comb begin
        next_state = state;
        amo_busy  = 1'b0;
        // mem_read   = mem_read_req_i;
        mem_write  = 'd0;
        mem_addr   = mem_addr_req_i;
        mem_wdata  = mem_wdata_req_i;
        result_rd  = read_val;
        valid_rd   = 'd0;
        computed_val = 'd0;

        if(core_halted) begin 
            next_state = IDLE;
        end else begin 
            case (state)
                IDLE: begin
                    if (is_atomic_mem_i) begin
                        case (amo_funct5_mem_i)
                            AMO_LR: next_state = LR_DONE;
                            AMO_SC: next_state = SC_WRITE;
                            default: next_state = EXECUTE;
                        endcase
                        amo_busy = 1'b1;
                    end
                end

                LR_DONE: begin 
                    next_state = IDLE;
                    valid_rd   = 1'b1;
                    result_rd  = read_val;
                end

                SC_WRITE: begin
                    valid_rd = 1'b1;
                    next_state = IDLE;
                    amo_busy = 1'b0;
                    if (reservation_valid && reservation_addr == mem_addr_req_i) begin
                        result_rd = 64'b0; // success = rd = 0
                        mem_write = 1'b1;
                        mem_wdata = mem_wdata_req_i;

                    end else begin
                        result_rd = 64'b1; // failure = rd = non-zero
                    end
                end

                EXECUTE: begin                
                if (amo_funct3_mem_i == 3'b010) begin  // AMO.W (32-bit)

                
                    case (amo_funct5_mem_i)
                        AMO_ADD:  result32 = read_val_w + rs2_val_w;
                        AMO_XOR:  result32 = read_val_w ^ rs2_val_w;
                        AMO_OR:   result32 = read_val_w | rs2_val_w;
                        AMO_AND:  result32 = read_val_w & rs2_val_w;
                        AMO_MIN:  result32 = (read_val_w < rs2_val_w) ? read_val_w : rs2_val_w;
                        AMO_MAX:  result32 = (read_val_w > rs2_val_w) ? read_val_w : rs2_val_w;
                        AMO_MINU: result32 = ($unsigned(read_val_w) < $unsigned(rs2_val_w)) ? read_val_w : rs2_val_w;
                        AMO_MAXU: result32 = ($unsigned(read_val_w) > $unsigned(rs2_val_w)) ? read_val_w : rs2_val_w;
                        AMO_SWAP: result32 = rs2_val_w;
                        default:  result32 = read_val_w;
                    endcase
                
                    computed_val = {{32{result32[31]}}, result32};  // Sign-extend to 64-bit
                
                end else if (amo_funct3_mem_i == 3'b011) begin  // AMO.D (64-bit)
                    case (amo_funct5_mem_i)
                        AMO_ADD:  computed_val = read_val + mem_wdata_req_i;
                        AMO_XOR:  computed_val = read_val ^ mem_wdata_req_i;
                        AMO_OR:   computed_val = read_val | mem_wdata_req_i;
                        AMO_AND:  computed_val = read_val & mem_wdata_req_i;
                        AMO_MIN:  computed_val = ($signed(read_val) < $signed(mem_wdata_req_i)) ? read_val : mem_wdata_req_i;
                        AMO_MAX:  computed_val = ($signed(read_val) > $signed(mem_wdata_req_i)) ? read_val : mem_wdata_req_i;
                        AMO_MINU: computed_val = (read_val < mem_wdata_req_i) ? read_val : mem_wdata_req_i;
                        AMO_MAXU: computed_val = (read_val > mem_wdata_req_i) ? read_val : mem_wdata_req_i;
                        AMO_SWAP: computed_val = mem_wdata_req_i;
                        default:  computed_val = read_val;
                    endcase
                end
                
                    next_state = IDLE;
                    mem_write = 1'b1;
                    mem_wdata = computed_val;
                    result_rd = read_val; 
                    valid_rd  = 1'b1;
                    next_state = IDLE;
                    amo_busy = 1'b0;
                end
            endcase
        end
    end

    // always_ff @(posedge clk, posedge rst) begin
    // if(rst)
    //     computed_val_ff <= 'b0;
    // else
    //     if(state == EXECUTE ) computed_val_ff <= computed_val;
    // end 



    // // Alignment check for non-atomic accesses only
    // assign load_addr_malign = !is_atomic_mem_i && mem_read_req_i &&
    //                            ((mem_op_mem_i == 3'b010 && mem_addr_req_i[1:0] != 2'b00) || // lw and not word aligned
    //                             (mem_op_mem_i == 3'b001 && mem_addr_req_i[0]   != 1'b0));  //  lh and not half word aligned

    // assign store_amo_addr_malign = !is_atomic_mem_i && mem_write_req_i &&
    //                                ((mem_op_mem_i == 3'b010 && mem_addr_req_i[1:0] != 2'b00) || // sw and not word aligned (amo not checked, as its always aligned in RV32)
    //                                 (mem_op_mem_i == 3'b001 && mem_addr_req_i[0]   != 1'b0));   // sh and not half word algiend (amo not checked)

    // assign load_access_fault = (state == IDLE) ? mem_read & mem_err_i : 1'b0;
    // assign store_amo_access_fault = (state == IDLE) ? 
    //                                 (mem_write & mem_err_i) : 
    //                                 ((mem_write | mem_read) & mem_err_i);

endmodule