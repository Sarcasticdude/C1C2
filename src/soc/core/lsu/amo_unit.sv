module amo_unit #(
    parameter DATA_WIDTH = 64
)(
    input  logic                   clk,
    input  logic                   rst_n,

    // Interface with LSU
    input  logic                   enable_i,       // Trigger calculation (load complete)
    input  logic [4:0]             amo_op_i,       // AMO funct5
    input  logic [2:0]             amo_funct3_i,   // AMO funct3 (width)
    input  logic [DATA_WIDTH-1:0]  rdata_i,        // Data read from memory
    input  logic [DATA_WIDTH-1:0]  rs2_data_i,     // Operand from RS2
    input  logic [DATA_WIDTH-1:0]  addr_i,         // Address (needed for LR/SC)
    // F-A3 (2026-06-06): RISC-V Priv 1.12 §8.5: "An LR can be invalidated by any trap that
    // takes the hart to a higher privilege mode." Linux relies on this for cmpxchg
    // correctness across context switches. Plumb the ROB flush + trap from lsu.sv.
    input  logic                   flush_i,        // ROB flush or trap → invalidate reservation

    output logic                   is_word_o,
    output logic [DATA_WIDTH-1:0]  addr_o,         // Address (needed for LR/SC)
    output logic                   mem_write_req_o,
    output logic [DATA_WIDTH-1:0]  wdata_o,        // Data to write back
    output logic [DATA_WIDTH-1:0]  result_o,       // Original value (to be returned to ROB)
    output logic                   done_o          // AMO calculation complete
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

    typedef enum logic [1:0] {
        IDLE,
        EXECUTE // Calculate result
    } state_t;

    state_t state;
    state_t next_state;

    logic [DATA_WIDTH-1:0] computed_val;
    logic [DATA_WIDTH-1:0] computed_val_ff;
    logic [31:0]           result32;
    logic [31:0]           read_val_w, rs2_val_w;

    logic [DATA_WIDTH-1:0] stored_addr;  // Latch address
    logic [DATA_WIDTH-1:0] result_ff;    // Latched result for ROB

    // Reservation for LR/SC
    logic                  reservation_valid;
    logic [DATA_WIDTH-1:0] reservation_addr;
    // hw_009 attempt reverted (2026-06-06): tried tracking reservation_size for
    // Priv 1.12 §8.4 enforcement; spike's behavior is asymmetric — it FAILS
    // LR.D+SC.W but ACCEPTS LR.W+SC.D, so neither match-strict nor reject-strict
    // alignes with spike. Reverting preserves prior 69/70 baseline; iter 8 cross-
    // width divergence is documented as known fuzzy edge in PARALLEL/findings/hw_010.md.
    // Linux uses matched-width LR/SC only (cmpxchg32 = lr.w+sc.w, cmpxchg64 = lr.d+sc.d),
    // so this divergence does not affect silicon Linux boot.

    logic [2:0]             amo_funct3_ff;

    // AMO_W_ADDR2_FIX (2026-06-28): the 32-bit (.w) AMO operand must be selected
    // by addr[2], exactly like load_aligner's word mux (alignment_units.sv:225,
    // selected_word = addr[2] ? rdata[63:32] : rdata[31:0]). `rdata_i` here is the
    // RAW, un-aligned cache doubleword (lsu.sv amo_rdata_latched <= mem_rdata_mem_cache
    // = dcache_rdata_raw); the AMO never passes through load_aligner. Previously
    // `read_val_w`/`result_comb` took rdata_i[31:0] UNCONDITIONALLY, so every .w AMO to
    // an address with addr[2]==1 (a 4-byte atomic_t/refcount_t at struct offset +4)
    // read & returned the WRONG word, then wrote (wrong_word+rs2) into the correct
    // upper slot — the deterministic cgroup_init refcount corruption. The store-back
    // is already correct: lsu.sv re-aligns computed_val via store_aligner(ld_addr_o[2:0]),
    // so ONLY the read-operand selection needs the addr[2] mux. addr_i == ld_addr_o,
    // stable through the AMO. Reproduced + closed by plan_e/amow_hiword_addr2.S.
    logic [31:0] amo_word_in;
    assign amo_word_in = addr_i[2] ? rdata_i[63:32] : rdata_i[31:0];

    assign read_val_w = amo_word_in;
    assign rs2_val_w  = rs2_data_i[31:0];

    assign addr_o = stored_addr;

    // Combinational result (valid during AMO_COMPUTE when enable_i is high)
    // For .w (funct3=010), sign-extend the addr[2]-selected 32-bit old memory value.
    logic [DATA_WIDTH-1:0] result_comb;
    assign result_comb = (amo_op_i == AMO_SC) ? (reservation_valid && (reservation_addr == addr_i) ? 64'd0 : 64'd1)
                                              : (amo_funct3_i == 3'b010) ? {{32{amo_word_in[31]}}, amo_word_in}
                                                                         : rdata_i;

    // Registered result — stable for AMO_COMPLETE cycle
    assign result_o = result_ff;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= IDLE;
            stored_addr <= '0;
            amo_funct3_ff <= '0;
            reservation_valid <= 1'b0;
            reservation_addr <= '0;
            result_ff <= '0;
            computed_val_ff <= '0; // explicit reset to avoid Synth 8-5788 (set+reset same priority)
        end else begin
            state <= next_state;
            amo_funct3_ff <= amo_funct3_i;

            // F-A3 (2026-06-06): invalidate reservation on flush/trap per Priv 1.12 §8.5.
            // This must take priority over the LR-set below so a flushed LR doesn't leave
            // a valid reservation behind.
            if (flush_i) begin
                reservation_valid <= 1'b0;
            end else if (state == IDLE && enable_i) begin
                stored_addr  <= addr_i;
                computed_val_ff <= computed_val;
                result_ff <= result_comb;  // Latch result for ROB

                // Update reservation on LR
                if (amo_op_i == AMO_LR) begin
                    reservation_valid <= 1'b1;
                    reservation_addr  <= addr_i;
                end
                // Invalidate reservation if SC (regardless of success/fail, standard says so usually, or on any write?)
                // Standard: "An SC instruction invalidates the reservation... regardless of success or failure."
                else if (amo_op_i == AMO_SC) begin
                    reservation_valid <= 1'b0;
                end
            end



        end
    end

    // ALU Logic
    always_comb begin
        computed_val = rdata_i; // Default
        result32 = read_val_w;

        // For SC, we write the data from rs2 (rs2_data_i) if successful. 
        // Logic handled in FSM/Output generation? 
        // If SC success: write rs2_data_i to memory.
        // If SC fail: don't write (or write existing value? usually don't write).
        
        if (amo_op_i == AMO_SC) begin
             computed_val = rs2_data_i;
        end else if (amo_funct3_i == 3'b010) begin // 32-bit
            case (amo_op_i)
                AMO_ADD:  result32 = read_val_w + rs2_val_w;
                AMO_XOR:  result32 = read_val_w ^ rs2_val_w;
                AMO_OR:   result32 = read_val_w | rs2_val_w;
                AMO_AND:  result32 = read_val_w & rs2_val_w;
                AMO_MIN:  result32 = ($signed(read_val_w) < $signed(rs2_val_w)) ? read_val_w : rs2_val_w;
                AMO_MAX:  result32 = ($signed(read_val_w) > $signed(rs2_val_w)) ? read_val_w : rs2_val_w;
                AMO_MINU: result32 = (read_val_w < rs2_val_w) ? read_val_w : rs2_val_w;
                AMO_MAXU: result32 = (read_val_w > rs2_val_w) ? read_val_w : rs2_val_w;
                AMO_SWAP: result32 = rs2_val_w;
                default:  result32 = read_val_w;
            endcase
            computed_val = {{32{result32[31]}}, result32}; // Sign-extend
        end else if (amo_funct3_i == 3'b011) begin // 64-bit
            case (amo_op_i)
                AMO_ADD:  computed_val = rdata_i + rs2_data_i;
                AMO_XOR:  computed_val = rdata_i ^ rs2_data_i;
                AMO_OR:   computed_val = rdata_i | rs2_data_i;
                AMO_AND:  computed_val = rdata_i & rs2_data_i;
                AMO_MIN:  computed_val = ($signed(rdata_i) < $signed(rs2_data_i)) ? rdata_i : rs2_data_i;
                AMO_MAX:  computed_val = ($signed(rdata_i) > $signed(rs2_data_i)) ? rdata_i : rs2_data_i;
                AMO_MINU: computed_val = (rdata_i < rs2_data_i) ? rdata_i : rs2_data_i;
                AMO_MAXU: computed_val = (rdata_i > rs2_data_i) ? rdata_i : rs2_data_i;
                AMO_SWAP: computed_val = rs2_data_i;
                default:  computed_val = rdata_i;
            endcase
        end
    end

    // FSM Logic
    always_comb begin
        wdata_o = '0;
        is_word_o = 1'b0;
        next_state = state;
        done_o = 1'b0;
        mem_write_req_o = 1'b0;
        case (state)
            IDLE: begin
                if (enable_i) begin
                is_word_o = ~amo_funct3_i[0];
                    if (amo_op_i == AMO_LR) begin
                        // LR is Load-only, done after read (which happened to trigger enable_i)
                        mem_write_req_o = 1'b0;
                        done_o = 1'b1;
                    end else if (amo_op_i == AMO_SC) begin
                        if (reservation_valid && (reservation_addr == addr_i)) begin
                            wdata_o = computed_val;
                            mem_write_req_o = 1'b1;
                            done_o = 1'b1;
                        end else begin // don't write in mem incase of failed SC
                            mem_write_req_o = 1'b0;
                            done_o = 1'b1;
                        end
                    end
                        else begin
                        next_state = EXECUTE;
                    end
                end
            end

            EXECUTE: begin
                // One cycle to latch data and calculate
                wdata_o = computed_val_ff;
                is_word_o = ~amo_funct3_ff[0];
                mem_write_req_o = 1'b1;
                done_o = 1'b1;
                next_state = IDLE;
            end
        endcase
    end

endmodule
