import riscv_types::*;

module alignment_units (
    input logic in_, 
    output logic out_
);
    assign out_ = in_;
endmodule 

module store_aligner (
    input logic [63:0] wdata,   // INPUT DATA MADE 64 BITS 
    input store_t store_type,  // 2-bit enum type ; what kind of store instruction
    input logic [2:0] addr, //  Addr made of 3 bits
    input logic mem_write,
    output logic [7:0] wsel, // select made of 8 bits
    output logic [63:0] aligned_data // output data 64 bits
);

    logic [3:0] decoded_store_type;  // One-hot output of decoder

    // Instantiate the decoder
    n_bit_dec #(
        .n(2)  // 2-bit input for 4 one-hot outputs
    ) store_type_decoder (
        .in_(store_type),
        .out_(decoded_store_type)
    );

    // shift should now be 6 bits wide!
    logic [5:0] shamt;  // Shift amount

    logic [5:0] shift_amount_for_byte;
    logic [5:0] shift_amount_for_half;
    logic [5:0] shift_amount_for_word; // shift amount for word added

    assign shift_amount_for_byte = addr[2:0] <<3; // shift amount changed
    assign shift_amount_for_half = addr[2:1] << 4 ;  //shift amount changed
    assign shift_amount_for_word = addr[2] <<5; // shift amount changed

    one_hot_mux3x1 #(
        .n(6)
    ) shamt_mux (
        .sel(decoded_store_type[2:0]), // when its store double, the output will be auto-zero
        .in0(shift_amount_for_byte),
        .in1(shift_amount_for_half),
        .in2(shift_amount_for_word),
        .out_(shamt)
    );

    assign aligned_data = wdata << shamt;

    // Generating Write enables based on the type of store and also the address

    logic [7:0] store_byte_wsel;
    n_bit_dec #(
        .n(3)
    ) store_byte_wsel_decoder (
        .in_(addr[2:0]),
        .out_(store_byte_wsel)
    );

    logic [3:0] store_half_wsel_temp;
    n_bit_dec #(
        .n(2)
    ) store_half_wsel_decoder (
        .in_(addr[2:1]),
        .out_(store_half_wsel_temp)
    );
    
    logic [1:0] store_word_wsel_temp;  // mux added for store word select
        n_bit_dec #(
            .n(1)
        ) store_word_wsel_decoder (
            .in_(addr[2]),
            .out_(store_word_wsel_temp)
        );

    logic [7:0] store_half_wsel;
    assign store_half_wsel[0] = store_half_wsel_temp[0];
    assign store_half_wsel[1] = store_half_wsel_temp[0];
    assign store_half_wsel[2] = store_half_wsel_temp[1];
    assign store_half_wsel[3] = store_half_wsel_temp[1];
    assign store_half_wsel[4] = store_half_wsel_temp[2];
    assign store_half_wsel[5] = store_half_wsel_temp[2];
    assign store_half_wsel[6] = store_half_wsel_temp[3];
    assign store_half_wsel[7] = store_half_wsel_temp[3];
    
    logic [7:0] store_word_wsel;
    assign store_word_wsel[0] = store_word_wsel_temp[0];
    assign store_word_wsel[1] = store_word_wsel_temp[0];
    assign store_word_wsel[2] = store_word_wsel_temp[0];
    assign store_word_wsel[3] = store_word_wsel_temp[0];
    assign store_word_wsel[4] = store_word_wsel_temp[1];
    assign store_word_wsel[5] = store_word_wsel_temp[1];
    assign store_word_wsel[6] = store_word_wsel_temp[1];
    assign store_word_wsel[7] = store_word_wsel_temp[1];

    logic [7:0] wsel_temp;
    one_hot_mux4x1 #(
        .n(8)
    ) wsel_mux (
        .sel(decoded_store_type[3:0]),
        .in0(store_byte_wsel),
        .in1(store_half_wsel),
        .in2(store_word_wsel),
        .in3(8'b11111111),
        .out_(wsel_temp)
    );

    assign wsel = wsel_temp & {8{mem_write}};

endmodule




module load_aligner (
    input logic [2:0] addr,
    input logic [2:0] fun3,
    input logic [63:0] rdata,
    output logic [63:0] aligned_data
);

    logic [7:0] selected_byte;
    logic [15:0] selected_half;
    logic [31:0] selected_word;

    mux8x1 # (
        .n(8)
    ) byte_sel_mux (
        .in0(rdata[7:0]),
        .in1(rdata[15:8]),
        .in2(rdata[23:16]),
        .in3(rdata[31:24]),
        .in4(rdata[39:32]),
        .in5(rdata[47:40]),
        .in6(rdata[55:48]),
        .in7(rdata[63:56]),
        .out_(selected_byte),
        .sel(addr[2:0])
    );

    // signed extension or zero extension based on fun3[2]
    logic [63:0] extended_byte;

    assign extended_byte[7:0] = selected_byte;
`ifdef LDALIGN_HIWORD_FIX
    // LDALIGN_HIWORD_FIX (2026-06-19): the LB/LH/LW sign-extension high word is a
    // bare 1-bit -> N replication ({56{byte[7]}} etc). On silicon this single
    // high-fanout sign-bit net drops to 0 (observed 0xffffffff_xxxx -> 0x00000000_xxxx),
    // corrupting sign-extended negative loads. Mirror STFWD_HIWORD_FIX (alu.sv:54-65):
    // build the replicate from several independently-buffered, dont_touch, bounded
    // max_fanout copies of the sign bit. Value-EXACT (byte-identical to {N{bit}} in
    // zero-delay sim); only the silicon placement of the high bits is stabilized.
    (* keep="true", dont_touch="true", max_fanout=8 *) logic lb_sb0, lb_sb1, lb_sb2, lb_sb3, lb_sb4, lb_sb5, lb_sb6;
    assign lb_sb0 = selected_byte[7];
    assign lb_sb1 = selected_byte[7];
    assign lb_sb2 = selected_byte[7];
    assign lb_sb3 = selected_byte[7];
    assign lb_sb4 = selected_byte[7];
    assign lb_sb5 = selected_byte[7];
    assign lb_sb6 = selected_byte[7];
    (* keep="true", dont_touch="true" *) logic [55:0] lb_hiword_buf;
    assign lb_hiword_buf = { {8{lb_sb6}}, {8{lb_sb5}}, {8{lb_sb4}}, {8{lb_sb3}}, {8{lb_sb2}}, {8{lb_sb1}}, {8{lb_sb0}} };
    mux2x1 #(
        .n(56)
    ) sign_extension_mux (
        .sel(fun3[2]),
        .in0(lb_hiword_buf),
        .in1(56'd0),
        .out_(extended_byte[63:8])
    );
`else
    mux2x1 #(
        .n(56)
    ) sign_extension_mux (
        .sel(fun3[2]),
        .in0({56{selected_byte[7]}}),
        .in1(56'd0),
        .out_(extended_byte[63:8])
    );
`endif

    mux4x1 #(
        .n(16)
    ) half_word_sel_mux_byte (
        .in0(rdata[15:0]),
        .in1(rdata[31:16]),
        .in2(rdata[47:32]),
        .in3(rdata[63:48]),
        .out_(selected_half),
        .sel(addr[2:1])        
    );

    logic [63:0] extended_half_word;

    assign extended_half_word[15:0] = selected_half;
`ifdef LDALIGN_HIWORD_FIX
    (* keep="true", dont_touch="true", max_fanout=8 *) logic lh_sb0, lh_sb1, lh_sb2, lh_sb3;
    assign lh_sb0 = selected_half[15];
    assign lh_sb1 = selected_half[15];
    assign lh_sb2 = selected_half[15];
    assign lh_sb3 = selected_half[15];
    (* keep="true", dont_touch="true" *) logic [47:0] lh_hiword_buf;
    assign lh_hiword_buf = { {12{lh_sb3}}, {12{lh_sb2}}, {12{lh_sb1}}, {12{lh_sb0}} };
    mux2x1 #(
        .n(48)
    ) sign_extension_mux_half_word (
        .sel(fun3[2]),
        .in0(lh_hiword_buf),
        .in1(48'd0),
        .out_(extended_half_word[63:16])
    );
`else
    mux2x1 #(
        .n(48)
    ) sign_extension_mux_half_word (
        .sel(fun3[2]),
        .in0({48{selected_half[15]}}),
        .in1(48'd0),
        .out_(extended_half_word[63:16])
    );
`endif
    
        mux2x1 #(
        .n(32)
    )word_sel_mux_byte (
        .in0(rdata[31:0]),
        .in1(rdata[63:32]),
        .out_(selected_word),
        .sel(addr[2])        
    );

    logic [63:0] extended_word;

    assign extended_word[31:0] = selected_word;
`ifdef LDALIGN_HIWORD_FIX
    (* keep="true", dont_touch="true", max_fanout=8 *) logic lw_sb0, lw_sb1, lw_sb2, lw_sb3;
    assign lw_sb0 = selected_word[31];
    assign lw_sb1 = selected_word[31];
    assign lw_sb2 = selected_word[31];
    assign lw_sb3 = selected_word[31];
    (* keep="true", dont_touch="true" *) logic [31:0] lw_hiword_buf;
    assign lw_hiword_buf = { {8{lw_sb3}}, {8{lw_sb2}}, {8{lw_sb1}}, {8{lw_sb0}} };
    mux2x1 #(
        .n(32)
    ) sign_extension_mux_word (
        .sel(fun3[2]),
        .in0(lw_hiword_buf),
        .in1(32'd0),
        .out_(extended_word[63:32])
    );
`else
    mux2x1 #(
        .n(32)
    ) sign_extension_mux_word (
        .sel(fun3[2]),
        .in0({32{selected_word[31]}}),
        .in1(32'd0),
        .out_(extended_word[63:32])
    );
`endif


    mux4x1 #(
        .n(64)
    ) load_aligner_mux (
        .sel(fun3[1:0]),
        .in0(extended_byte),
        .in1(extended_half_word),
        .in2(extended_word),
        .in3(rdata),
        .out_(aligned_data)
    ); 
endmodule : load_aligner