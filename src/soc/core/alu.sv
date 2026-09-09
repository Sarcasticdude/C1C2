import riscv_types::*;

module alu (
    input alu_t alu_ctrl,
    // now 64 bits wide!
    input logic [63:0] op1,
    input logic [63:0] op2,
    input logic is_word,
    output logic [63:0] alu_result, 
    output logic zero
);



    // Internal results
    logic [63:0] clmul_o;
    logic [31:0] rev8_o, brev8_o;
    logic [31:0] xperm4_o, xperm8_o;
    logic [31:0] zip_o, unzip_o;
    
    logic [64:0] add_o, sub_o;
    logic [31:0] add_ow, sub_ow;
    logic [31:0] alu_result_w;
    // FEED-FORWARD HIWORD FIX (2026-07-30): non-word full result, produced by the
    // always_comb; the final alu_result is assembled downstream by a continuous
    // assign so the always_comb never reads alu_hiword_buf (which would form a
    // combinational settling loop / UNOPTFLAT — silicon-fatal per SNUG/Sutherland).
    logic [63:0] alu_result_nonword;
    
    //word operands
    logic [31:0] op1_w, op2_w;

    assign op1_w = op1[31:0];
    assign op2_w = op2[31:0];

`ifdef STFWD_HIWORD_FIX
    // ====================================================================
    // STFWD_HIWORD_FIX (2026-06-16) — silicon-physical store-data high-word drop.
    //
    // PINNED BUG (silicon-only, see data_path.sv:1080-1087 EXE->ID forward):
    //   a `*w` ALU result (e.g. addiw producing 0xffff_ffff_82853af7) that is
    //   EXE->ID forwarded into a BACK-TO-BACK `sd` loses its high 32 bits on
    //   silicon — the store lands 0x0000_0000_82853af7. A NOP gap, or a full
    //   `li` producer (genuine 64-bit value, no sign-extend replicate), is
    //   correct. Verilator 70/70 + 4-state VCS + plan_e all PASS, and /8 slow
    //   clock does not help — so it is NOT setup-timing / NOT X-init. The high
    //   word [63:32] below is one 32-FANOUT replication of alu_result_w[31];
    //   on the back-to-back forward that single high-fanout net hold-violates /
    //   skews vs the low word [31:0] (a direct ALU output) at the
    //   reg_rdata2_exe (id_exe) capture.
    //
    // FIX: build the high word from SEVERAL independently-buffered, dont_touch'd
    //   copies of the sign bit, each with a bounded fanout (~8), instead of one
    //   32-way replicate. The 4 buffered sign nets co-route with the low word
    //   and prevent the synthesizer from collapsing them back into a single
    //   high-fanout sign-extension net. Value-EXACT (each net == alu_result_w[31])
    //   and FUNCTIONALLY INERT in zero-delay sim; only silicon placement/timing
    //   of the high bits is stabilized.
    (* keep = "true", dont_touch = "true", max_fanout = 8 *) logic alu_signbit_b0;
    (* keep = "true", dont_touch = "true", max_fanout = 8 *) logic alu_signbit_b1;
    (* keep = "true", dont_touch = "true", max_fanout = 8 *) logic alu_signbit_b2;
    (* keep = "true", dont_touch = "true", max_fanout = 8 *) logic alu_signbit_b3;
    assign alu_signbit_b0 = alu_result_w[31];
    assign alu_signbit_b1 = alu_result_w[31];
    assign alu_signbit_b2 = alu_result_w[31];
    assign alu_signbit_b3 = alu_result_w[31];
    // 4 buffered copies, each driving 8 of the 32 high bits -> co-timed [63:32].
    (* keep = "true", dont_touch = "true" *) logic [31:0] alu_hiword_buf;
    assign alu_hiword_buf = { {8{alu_signbit_b3}}, {8{alu_signbit_b2}},
                              {8{alu_signbit_b1}}, {8{alu_signbit_b0}} };
`endif
    assign add_o = op1 + op2;
    assign add_ow = op1_w + op2_w;
    assign sub_o = op1 - op2;
    assign sub_ow = op1_w - op2_w;

    always_comb begin
        alu_result_w = 32'd0; // default to avoid latch inference (Synth 8-327 fix)
        alu_result_nonword = 64'd0; // default to avoid latch inference (feed-forward hiword fix)
        if(is_word)
        begin
        case(alu_ctrl)
            ADD: alu_result_w    = add_ow;
            SUB: alu_result_w    = sub_ow;
            SLL_: alu_result_w   = op1_w << op2_w[4:0]; // if is_word that max shamt will be 32 not 64, therefore 5 bits
            SRL_: alu_result_w   = op1_w >> op2_w[4:0]; // if is_word that max shamt will be 32 not 64, therefore 5 bits
            SRA_: alu_result_w   = $signed(op1_w) >>> op2_w[4:0]; // if is_word that max shamt will be 32 not 64, therefore 5 bits
            default: alu_result_w = 32'd0;
        endcase
            // FEED-FORWARD FIX: high word NOT assembled here (reading alu_hiword_buf
            // into this always_comb formed the UNOPTFLAT settling loop). alu_result is
            // built by the continuous assign after this block.
        end
        
        else 
        begin
        case(alu_ctrl)
			ADD: alu_result_nonword    = add_o[63:0];
            ROL_: alu_result_nonword   = (op1 << op2[5:0]) | (op1 >> (64 - op2[5:0])); 
            ROR_: alu_result_nonword   = (op1 >> op2[5:0]) | (op1 << (64 - op2[5:0])); 
            SUB: alu_result_nonword    = sub_o[63:0];
      		SLT: alu_result_nonword    = $signed(op1) < $signed(op2) ? 1'b1 : 1'b0;         
	        SLL_: alu_result_nonword   = op1 << op2[5:0];                                   // now 6 bits = 2^6 = 64
            ANDN: alu_result_nonword   = op1 & ~op2;
            ORN: alu_result_nonword    = op1 | ~op2;
            XNORN: alu_result_nonword  = ~op1 ^ op2;


            // what to do?
            PACK: alu_result_nonword   = {op2[15:0], op1[15:0]};                            
            PACKH: alu_result_nonword  = {16'b0, op2[7:0], op1[7:0]};                       

            SRL_: alu_result_nonword   = op1 >> op2[5:0];                                   // now 6 bits ...
            SRA_: alu_result_nonword   = $signed(op1) >>> op2[5:0];                         // now 6 bits ...
            XOR: alu_result_nonword    = op1 ^ op2;
            AND_: alu_result_nonword   = op1 & op2;
            OR: alu_result_nonword     = op1 | op2;
            SLTU: alu_result_nonword   = op1 < op2;                                         // is this ok? (didnt ZE it!)

            // what to do?
            CLMUL: alu_result_nonword  = clmul_o[31:0];                                     
            CLMULH: alu_result_nonword = clmul_o[63:32];                                    
            XPERM4: alu_result_nonword = xperm4_o;                                          
            XPERM8: alu_result_nonword = xperm8_o;
            ZIP   : alu_result_nonword = zip_o;
            UNZIP : alu_result_nonword = unzip_o;
            REV   : alu_result_nonword = rev8_o;
            BREV  : alu_result_nonword = brev8_o;


            
          
            default: alu_result_nonword = 64'd0;
        endcase
        end
    end

    // ====================================================================
    // FEED-FORWARD RESULT ASSEMBLY (2026-07-30 fix). The final 64-bit alu_result
    // is built HERE by a continuous assign, NOT inside the always_comb, so the
    // always_comb never reads alu_hiword_buf -> the combinational settling loop
    // (Verilator UNOPTFLAT at the old alu_result = {alu_hiword_buf,...}) is gone.
    // For *w ops the high word uses the buffered, fanout-controlled sign nets
    // (STFWD_HIWORD_FIX) as a PURE feed-forward path (STA times it, no self-ref);
    // else a plain explicit sign-extension. Value-identical to the old code.
`ifdef STFWD_HIWORD_FIX
    assign alu_result = is_word ? {alu_hiword_buf, alu_result_w} : alu_result_nonword;
`else
    assign alu_result = is_word ? {{32{alu_result_w[31]}}, alu_result_w} : alu_result_nonword;
`endif
    // ====================================================================

    // Instantiations R
    clmul   u_clmul  (.rs1(op1[31:0]), .rs2(op2[31:0]), .rd(clmul_o));
    xperm4  u_xperm4 (.rs1(op1[31:0]), .rs2(op2[31:0]), .rd(xperm4_o));
    xperm8  u_xperm8 (.rs1(op1[31:0]), .rs2(op2[31:0]), .rd(xperm8_o));


    // Instantiations R1
    brev8   u_brev8  (.rs (op1[31:0]),            .rd(brev8_o ));
    rev8    u_rev8   (.rs (op1[31:0]),            .rd(rev8_o  ));
    zip     u_zip    (.rs (op1[31:0]),            .rd(zip_o   ));
    unzip   u_unzip  (.rs (op1[31:0]),            .rd(unzip_o ));
    
    assign zero = (alu_result == 0);
endmodule