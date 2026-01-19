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
    
    input  logic                   mem_ack_i,      // Acknowledge from memory for the WRITE phase

    output logic [DATA_WIDTH-1:0]  wdata_o,        // Data to write back
    output logic                   write_req_o,    // Request write operation
    output logic [DATA_WIDTH-1:0]  result_o,       // Original value (to be returned to ROB)
    output logic                   done_o          // AMO operation complete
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
        EXECUTE, // Calculate result
        WRITE    // Wait for write completion
    } state_t;

    state_t state, next_state;

    logic [DATA_WIDTH-1:0] computed_val;
    logic [31:0]           result32;
    logic [31:0]           read_val_w, rs2_val_w;
    
    logic [DATA_WIDTH-1:0] stored_rdata; // Latch read data
    logic [DATA_WIDTH-1:0] stored_addr;  // Latch address

    // Reservation for LR/SC
    logic                  reservation_valid;
    logic [DATA_WIDTH-1:0] reservation_addr;

    assign read_val_w = stored_rdata[31:0];
    assign rs2_val_w  = rs2_data_i[31:0];

    // For AMOs, the result returned to ROB is the *original* memory value.
    // For SC, it is 0 on success, 1 on failure.
    assign result_o = (amo_op_i == AMO_SC) ? (reservation_valid && (reservation_addr == stored_addr) ? 64'd0 : 64'd1) 
                                           : stored_rdata;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= IDLE;
            stored_rdata <= '0;
            stored_addr <= '0;
            wdata_o <= '0;
            reservation_valid <= 1'b0;
            reservation_addr <= '0;
        end else begin
            state <= next_state;
            
            if (state == IDLE && enable_i) begin
                stored_rdata <= rdata_i;
                stored_addr  <= addr_i;
                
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
            
            if (state == EXECUTE) begin
                wdata_o <= computed_val;
            end
        end
    end

    // ALU Logic
    always_comb begin
        computed_val = stored_rdata; // Default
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
                AMO_ADD:  computed_val = stored_rdata + rs2_data_i;
                AMO_XOR:  computed_val = stored_rdata ^ rs2_data_i;
                AMO_OR:   computed_val = stored_rdata | rs2_data_i;
                AMO_AND:  computed_val = stored_rdata & rs2_data_i;
                AMO_MIN:  computed_val = ($signed(stored_rdata) < $signed(rs2_data_i)) ? stored_rdata : rs2_data_i;
                AMO_MAX:  computed_val = ($signed(stored_rdata) > $signed(rs2_data_i)) ? stored_rdata : rs2_data_i;
                AMO_MINU: computed_val = (stored_rdata < rs2_data_i) ? stored_rdata : rs2_data_i;
                AMO_MAXU: computed_val = (stored_rdata > rs2_data_i) ? stored_rdata : rs2_data_i;
                AMO_SWAP: computed_val = rs2_data_i;
                default:  computed_val = stored_rdata;
            endcase
        end
    end

    // FSM Logic
    always_comb begin
        next_state = state;
        write_req_o = 1'b0;
        done_o = 1'b0;

        case (state)
            IDLE: begin
                if (enable_i) begin
                    if (amo_op_i == AMO_LR) begin
                        // LR is Load-only, done after read (which happened to trigger enable_i)
                        done_o = 1'b1;
                        // next_state = IDLE; 
                    end else begin
                        next_state = EXECUTE;
                    end
                end
            end

            EXECUTE: begin
                // One cycle to latch data and calculate
                // Check SC condition here
                if (amo_op_i == AMO_SC) begin
                    // Check if reservation is valid and matches
                    // Note: We used stored_addr and stored_rdata which were latched at IDLE->EXECUTE transition (if synchronous)
                    // But here enable_i was high in IDLE, so we are in EXECUTE now.
                    // The reservation check logic:
                    if (reservation_valid && (reservation_addr == stored_addr)) begin
                        // Valid SC: proceed to write
                        next_state = WRITE;
                    end else begin
                        // Invalid SC: fail, do not write
                        done_o = 1'b1; // Done (returned failure code via result_o)
                        next_state = IDLE;
                    end
                end else begin
                    next_state = WRITE;
                end
            end

            WRITE: begin
                write_req_o = 1'b1;
                if (mem_ack_i) begin
                    done_o = 1'b1;
                    next_state = IDLE;
                end
            end
        endcase
    end

endmodule