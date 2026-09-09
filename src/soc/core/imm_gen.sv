// imm_temp -> imm32
// extend at end!

module imm_gen (
    input logic [31:7] inst,
    input logic j_type, 
    input logic b_type, 
    input logic s_type, 
    input logic lui, 
    input logic auipc,
    input logic csr_inst, 

    output logic [63:0] imm
);

    logic u_type;
    assign u_type = lui | auipc;
    logic i_type;
    assign i_type = ~(j_type | b_type | s_type | u_type);

    // compute 32 bit imm32 first then SE/ZE it!
    logic [31:0] imm32;

    // imm32[0]
    one_hot_mux2x1 #(
        .n(1)
    ) imm_0_mux (
        .sel({s_type, i_type}),
        .in1(inst[7]),
        .in0(inst[20]),
        .out_(imm32[0])
    );

    // imm32[4:1]
    logic [4:1] temp_imm;
    one_hot_mux2x1 #(
        .n(4)
    ) imm_4_to_1_mux (
        .sel({(j_type | i_type),(b_type | s_type)}),
        .in1(inst[24:21]),
        .in0(inst[11:8]),
        .out_(temp_imm[4:1])
    );
    assign imm32[4:1] = temp_imm & ~({4{u_type}});


    // imm32[10:5]
    assign imm32[10:5] = inst[30:25] & ~({6{u_type}});

   
    // imm32[31] the MSB
    assign imm32[31] = inst[31];
    
    
    // imm32[12:19]
    mux2x1 #(
        .n(8)
    ) imm_19_to_12_mux (
        .sel((u_type | j_type)),
        .in0({8{imm32[31]}}),
        .in1(inst[19:12]),
        .out_(imm32[19:12])
    );


    // imm32[30:20]
    mux2x1 #(
        .n(11)
    ) imm_30_to_20_mux (
        .sel(u_type),
        .in0({11{imm32[31]}}),
        .in1(inst[30:20]),
        .out_(imm32[30:20])
    );


    // imm32[11]
    one_hot_mux3x1 #(
        .n(1)
    ) imm_11_mux (
        .sel({(i_type|s_type), b_type, j_type}),
        .in2(imm32[31]),
        .in1(inst[7]),
        .in0(inst[20]),
        .out_(imm32[11])
    );

`ifdef IMM_SEXT_FF
    // FEED-FORWARD sign-ext hardening (2026-07-30). The high word [63:32] was one
    // 32-fanout replication of imm32[31]; buffer it into 4 co-routed, dont_touch,
    // bounded-fanout copies to stop the synthesizer collapsing it into a single
    // high-fanout net that can skew vs the low word on silicon. STRICTLY feed-forward
    // (no read-back into any always block) so NO UNOPTFLAT settling loop — the correct
    // form of the STFWD_HIWORD_FIX intent (per SNUG/Sutherland: explicit sign-ext,
    // feed-forward). Value-IDENTICAL ({8{copy}} == {8{imm32[31]}}).
    (* keep = "true", dont_touch = "true", max_fanout = 8 *) logic imm_sb0, imm_sb1, imm_sb2, imm_sb3;
    assign imm_sb0 = imm32[31];
    assign imm_sb1 = imm32[31];
    assign imm_sb2 = imm32[31];
    assign imm_sb3 = imm32[31];
    (* keep = "true", dont_touch = "true" *) wire [31:0] imm_hi_buf = { {8{imm_sb3}}, {8{imm_sb2}}, {8{imm_sb1}}, {8{imm_sb0}} };
    assign imm = csr_inst ? {59'd0, inst[19:15]} : {imm_hi_buf, imm32};
`else
    assign imm = csr_inst ? {59'd0, inst[19:15]} : {{32{imm32[31]}}, imm32};
`endif

endmodule 