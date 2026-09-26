// Instruction Alignment and Decompression Unit (IADU)
// Handles 16-bit compressed (RVC) and 32-bit instruction alignment
// from a 32-bit word-aligned I-cache/memory interface.
//
// The I-cache returns 32-bit words at 4-byte aligned addresses. Compressed
// instructions are 16 bits and may start at any 2-byte boundary within a word.
// A 32-bit instruction may straddle two consecutive 32-bit words when it starts
// at the upper halfword of one word and continues into the lower halfword of
// the next word.
//
// FSM States:
//   STATE_NORMAL      - Default: process aligned/misaligned instructions from current word
//   STATE_FETCH_UPPER - Wait for next word, then assemble straddling 32-bit instruction
//   STATE_HOLD        - Serve upper-half compressed instruction from previously saved word
//
// Key Fix: When an aligned compressed instruction is followed by a 32-bit instruction
// that straddles two words, do NOT set increment_pc_by_2. Let PC advance by 4 so the
// I-cache fetches the NEXT 32-bit word (not the same word, which would happen with -2).

module iadu (
    input logic clk,   
    input logic reset_n,  
    input logic [31:0] i_inst,      // 32-bit word from I-cache/memory (IF2 stage)
    input logic [63:0] i_misa,      // MISA CSR value
    input logic [63:0] i_pc,        // PC from IF1-IF2 pipeline register (current_pc_if2)
    input logic [63:0] i_pc_if1,    // Current PC register value in IF1 (current_pc_if1)
    input logic        i_decode_busy, // Pipeline stall - don't advance state
    input logic        i_flush,      // Pipeline flush (branch/trap/etc) - reset FSM even during stalls

    output logic [31:0] o_inst,             // Decompressed/aligned 32-bit instruction
    output logic        o_is_comp,          // Current instruction was compressed
    output logic [63:0] o_pc_corrected,     // Corrected PC for this instruction
    output logic        o_hold,             // Hold PC (don't advance) - for STATE_HOLD transition
    output logic        o_increment_pc_by_2, // Subtract 2 from PC in IF1 (compressed PC correction)
    output logic        o_fetch_busy        // IADU is busy assembling - stall downstream pipeline
`ifdef ZERO_INST_ILLEGAL
    ,output logic       o_inst_real         // o_inst is a real decode, not a NOP placeholder
`endif
);

    parameter NOP = 32'h00000000; // All-zeros: makes inst_valid_if2=0 to squash this bubble

    logic o_is_illegal;
    logic pc_misaligned;
    logic is_comp, next_is_comp;
    logic its_a_jump;
    logic mxl_misa;
    
    assign pc_misaligned = i_pc[1]; // PC bit[1] indicates 2-byte misalignment
    // AUDIT-FIX RVC-note (AUDIT_RVC_VS_UPSTREAM.md C1): the previous
    // `assign mxl_misa = i_misa[63:62];` truncated a 2-bit MXL field into a 1-bit net
    // (lint width-mismatch; relied on lossy truncation keeping bit[62]). Decode MXL
    // explicitly: the decompressor uses mxl_misa==1 to select the RV32 (c.jal) path,
    // so mxl_misa = (MXL == 2'b01). RV64 MXL=2'b10 -> 0 (c.addiw path), RV32 MXL=2'b01
    // -> 1 (c.jal). Same result for both real cases, no truncation.
    assign mxl_misa = (i_misa[63:62] == 2'b01);

    // Register to save the previous 32-bit word from I-cache
    // Used by STATE_FETCH_UPPER and STATE_HOLD to access prev word's upper half
    logic [31:0] prev_inst;
    n_bit_reg #(
        .n(32)
    ) inst_reg (
        .clk(clk),
        .reset_n(reset_n),
        .wen(~i_decode_busy),
        .data_i(i_inst),
        .data_o(prev_inst)
    );

    // Decompressor: converts 16-bit compressed instruction to 32-bit equivalent
    logic [15:0] decomp_in;
    logic [31:0] decomp_out;
    decompressor decompressor_inst (
        .mxl_misa(mxl_misa),
        .ins_16(decomp_in),
        .ins_32(decomp_out)
    );
    
    // is_comp: true if decomp_in is a compressed instruction (bits[1:0] != 11)
    assign is_comp = ~(decomp_in[1:0] == 2'b11);
    // o_is_illegal: true if decomp_in is all zeros
    assign o_is_illegal = ~|decomp_in;
    // next_is_comp: true if upper half of current word is compressed (bits[17:16] != 11)
    assign next_is_comp = ~(i_inst[17:16] == 2'b11);

    // Detect PC redirect (branch, trap, etc.)
    // If IF1's current PC doesn't match the expected sequential PC from IF2, a redirect occurred
    assign its_a_jump = (i_pc + 4) != i_pc_if1;

    // =============================
    //        FSM Controller
    // =============================
    typedef enum logic [1:0] {
        STATE_NORMAL      = 2'b00,
        STATE_FETCH_UPPER = 2'b01,
        STATE_HOLD        = 2'b10
    } iadu_state_t;

    iadu_state_t state, next_state;

    // Sticky flag: stays high until the IADU processes one non-stalled cycle
    // after a flush.  While high, all outputs are forced to safe defaults so
    // that the corrected_pc_if1 feedback is not corrupted by stale IF2 data.
    logic flushed_sticky;
    always_ff @(posedge clk or negedge reset_n) begin
        if (~reset_n)
            flushed_sticky <= 1'b0;
        else if (i_flush)
            flushed_sticky <= 1'b1;
        else if (~i_decode_busy)
            flushed_sticky <= 1'b0;
    end

    always_ff @(posedge clk or negedge reset_n) begin
        if (~reset_n) begin
            state <= STATE_NORMAL;
        end else if (i_flush) begin
            state <= STATE_NORMAL;  // Flush overrides stall - prevent ghost instructions
        end else if (~i_decode_busy & ~flushed_sticky) begin
            state <= next_state;    // Block transition while recovering from flush
        end
    end

    // =============================
    //      Next State Logic
    // =============================
    always_comb begin 
        next_state = STATE_NORMAL; // default
        case (state) 
        STATE_NORMAL: begin 
            if (its_a_jump) begin
                next_state = STATE_NORMAL;
            end
            else if (pc_misaligned) begin 
                // PC bit[1]=1: instruction at upper half of word
                // Check upper half bits [1:0] via next_is_comp (checks i_inst[17:16])
                if (next_is_comp)
                    next_state = STATE_NORMAL;      // upper half is compressed, done in one cycle
                else
                    next_state = STATE_FETCH_UPPER;  // 32-bit inst straddling two words
            end
            else begin 
                // PC aligned (bit[1]=0): instruction at lower half
                if (is_comp & ~o_is_illegal) begin 
                    if (next_is_comp)
                        next_state = STATE_HOLD;         // upper half also compressed
                    else
                        next_state = STATE_FETCH_UPPER;  // upper half starts 32-bit inst
                end else
                    next_state = STATE_NORMAL;           // normal 32-bit instruction
            end 
        end

        STATE_FETCH_UPPER: begin 
            if (its_a_jump)
                next_state = STATE_NORMAL;
            else if (next_is_comp)
                next_state = STATE_HOLD;         // upper half of new word is compressed
            else
                next_state = STATE_FETCH_UPPER;  // upper half starts ANOTHER 32-bit straddling instruction
        end

        STATE_HOLD: begin 
            // Always return to NORMAL after serving the held compressed instruction
            next_state = STATE_NORMAL;
        end

        default: next_state = STATE_NORMAL;
        endcase
    end

    // =============================
    //        Output Logic
    // =============================
    always_comb begin 
        // Defaults
        o_increment_pc_by_2 = 1'b0;
        decomp_in           = i_inst[15:0];  // default: lower half of fetched word
        o_hold              = 1'b0; 
        o_pc_corrected      = 64'd0;
        o_is_comp           = 1'b0;
        o_inst              = 32'd0;
        o_fetch_busy        = 1'b0;  
`ifdef ZERO_INST_ILLEGAL
        // ZERO_INST_ILLEGAL: o_inst == 0 is also this module's bubble marker (NOP), so a
        // real all-zero word (c.illegal 0x0000 / 32-bit 0x00000000) was indistinguishable
        // from a placeholder and dropped. Every placeholder path below clears this flag.
        o_inst_real         = 1'b1;
`endif

        case (state) 
        // ==========================================================
        //  STATE_NORMAL: Process instruction from current word
        // ==========================================================
        STATE_NORMAL: begin 
            o_pc_corrected = i_pc;

            if (pc_misaligned) begin 
                // ---- Misaligned PC (bit[1]=1): use upper halfword ----
                decomp_in = i_inst[31:16];

                if (is_comp) begin 
                    // Upper half is compressed -> decompress and output
                    o_inst    = decomp_out;
                    o_is_comp = 1'b1;
                    // PC advanced by 4 in IF1, but we only consumed 2 bytes.
                    // Set increment_pc_by_2 to subtract 2 from IF1 PC.
                    o_increment_pc_by_2 = 1'b1;
                end
                else begin 
                    // Upper half starts a 32-bit instruction that straddles two words.
                    // We need the next 32-bit word to assemble it.
                    // Output NOP placeholder and stall downstream with fetch_busy.
                    // Do NOT set increment_pc_by_2 - let PC advance by 4 to fetch next word.
                    o_inst       = NOP;
                    o_fetch_busy = 1'b1;
                    o_is_comp    = 1'b0;
`ifdef ZERO_INST_ILLEGAL
                    o_inst_real  = 1'b0;
`endif
                end
            end
            // The `& ~o_is_illegal` guard that used to be here routed an all-zero lower
            // half (a real c.illegal) into the 32-bit branch below, which emitted the RAW
            // FETCHED WORD. Two consequences, both measured:
            //   * the PC advanced by 4, swallowing the instruction after the c.illegal;
            //   * mtval/stval reported that whole word instead of the 16-bit encoding
            //     zero-extended -- ACT ExceptionsZc expected stval=0 and got 0x05130000,
            //     where 0x0513 is simply the NEXT halfword.
            // Dropping the guard is safe: a genuine 32-bit instruction has bits[1:0]==11,
            // so is_comp is already 0 for it and it still takes the 32-bit branch. The only
            // encoding the guard changed was decomp_in==0, which IS a compressed illegal.
            else if (is_comp) begin 
                // ---- Aligned PC (bit[1]=0): lower half is compressed ----
                o_inst    = decomp_out;
                o_is_comp = 1'b1;

                if (next_is_comp & ~its_a_jump) begin
                    // Upper half is also compressed -> will serve it in STATE_HOLD.
                    // Do NOT set increment_pc_by_2. With incr=0, hold=1:
                    //   corrected_pc_if1 = current_pc_if1 = Y+4
                    //   pc_plus_4_if1 = Y+4 (held)
                    //   IF1-IF2 captures Y+4
                    // In STATE_HOLD: i_pc = Y+4, o_pc_corrected = i_pc - 2 = Y+2 (correct).
                    // If we set incr=1 instead, corrected_pc_if1 = Y+2, which sends
                    // the I-cache back to the same word (Y+2 maps to Y), and STATE_HOLD
                    // would compute o_pc_corrected = (Y+2) - 2 = Y (wrong).
                    o_increment_pc_by_2 = 1'b0;
                    o_hold = 1'b1;
                end
                else begin
                    // Upper half starts a 32-bit instruction -> STATE_FETCH_UPPER.
                    // CRITICAL FIX: Do NOT set increment_pc_by_2!
                    // The PC register already has old_PC + 4, which is the address of
                    // the NEXT 32-bit word. If we set increment_pc_by_2, IF1 would
                    // issue corrected_pc_if1 = (old_PC+4) - 2 = old_PC+2, which maps
                    // to the SAME 32-bit word in the I-cache (word-aligned at old_PC).
                    // STATE_FETCH_UPPER would then get the same data and produce garbage
                    // like {same_word[15:0], same_word[31:16]} = 0x43018263.
                    // By leaving increment_pc_by_2 = 0, the I-cache fetches old_PC+4
                    // (the next word), which is what STATE_FETCH_UPPER needs.
                    o_increment_pc_by_2 = 1'b0;
                    o_hold = 1'b0;
                end
            end
            else begin 
                // ---- Aligned PC, lower half is 32-bit instruction ----
                o_inst    = i_inst;
                o_is_comp = 1'b0;
            end
        end

        // ==========================================================
        //  STATE_FETCH_UPPER: Assemble straddling 32-bit instruction
        // ==========================================================
        STATE_FETCH_UPPER: begin
            // The 32-bit instruction straddles two words:
            //   upper half = prev_inst[31:16] (from previous word)
            //   lower half = i_inst[15:0]     (from current word)
            o_inst    = {i_inst[15:0], prev_inst[31:16]};
            o_is_comp = 1'b0;
            decomp_in = 16'b0; // not decompressing

            if (pc_misaligned) begin 
                // Entered from misaligned NORMAL: the instruction started at prev_word[31:16]
                // Its PC is 4 behind the current IF2 PC (which fetched the next word)
                o_pc_corrected      = i_pc - 4;
                o_increment_pc_by_2 = 1'b1;
            end 
            else begin
                // Entered from aligned compressed: the straddling instruction starts at
                // prev_word[31:16], which is 2 bytes into the previous word.
                // IF2 PC points to the current word, so instruction PC = i_pc - 2.
                o_pc_corrected      = i_pc - 2;
                o_increment_pc_by_2 = 1'b0;
            end

            // Check if upper half of current word has a compressed instruction
            if (next_is_comp & ~its_a_jump)
                o_hold = 1'b1;   // will serve it in STATE_HOLD
            else
                o_hold = 1'b0;
        end

        // ==========================================================
        //  STATE_HOLD: Serve compressed instruction from prev word's upper half
        // ==========================================================
        STATE_HOLD: begin
            o_hold    = 1'b0;
            decomp_in = prev_inst[31:16]; // decompress upper half of previous word
            o_is_comp = 1'b1;
            o_inst    = decomp_out;

            // PC for the held instruction:
            // Both entry paths (STATE_NORMAL and STATE_FETCH_UPPER) set hold=1
            // and increment_pc_by_2=0. This means:
            //   corrected_pc_if1 = current_pc_if1 (no -2 correction)
            //   pc_plus_4_if1 = corrected_pc_if1 (held, no +4)
            //   IF1-IF2 captures corrected_pc_if1 = current_pc_if1
            // The held instruction is in the upper half of the PREVIOUS word,
            // at address (current_pc_if1 - 2). So o_pc_corrected = i_pc - 2.
            //
            // Example: STATE_NORMAL at Y with two compressed instructions:
            //   current_pc_if1 = Y+4, IF1-IF2 = Y+4, i_pc = Y+4
            //   Held instruction at Y+2: o_pc_corrected = Y+4 - 2 = Y+2 ✓
            // Example: STATE_FETCH_UPPER after assembling at Y+2:
            //   current_pc_if1 = Y+4, IF1-IF2 = Y+4, i_pc = Y+4
            //   Held instruction at Y+2: o_pc_corrected = Y+4 - 2 = Y+2 ✓
            o_pc_corrected = i_pc - 2;

            // After serving the held instruction, the next instruction is at
            // (held_PC + 2) = (i_pc - 2 + 2) = i_pc. With increment_pc_by_2=0:
            //   corrected_pc_if1 = current_pc_if1 (= i_pc, since PC was held)
            //   I-cache fetches at corrected_pc_if1 = i_pc (correct next word)
            //   pc_plus_4_if1 = i_pc + 4
            //   PC ← i_pc + 4
            // In next STATE_NORMAL: i_pc = i_pc (from IF1-IF2), instruction from
            // I-cache matches. ✓
            o_increment_pc_by_2 = 1'b0;
        end

        default: begin 
            o_hold              = 1'b0; 
            o_pc_corrected      = 64'd0;
            decomp_in           = 16'd0;
            o_is_comp           = 1'b0;
            o_inst              = 32'd0;        
`ifdef ZERO_INST_ILLEGAL
            o_inst_real         = 1'b0;
`endif
        end
        endcase

        // Override all outputs when recovering from a pipeline flush.
        // The IF2 data is stale (from the wrong path) so the IADU must produce
        // safe defaults to prevent corrupting the corrected_pc_if1 feedback
        // (increment_pc_by_2 / hold signals feed back into IF1 PC generation).
        if (flushed_sticky) begin
            o_increment_pc_by_2 = 1'b0;
            o_hold              = 1'b0;
            o_inst              = NOP;
            o_is_comp           = 1'b0;
            o_fetch_busy        = 1'b0;
            o_pc_corrected      = i_pc;
`ifdef ZERO_INST_ILLEGAL
            o_inst_real         = 1'b0;
`endif
        end
    end

endmodule 
