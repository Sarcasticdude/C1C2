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
    
    //word operands
    logic [31:0] op1_w, op2_w;
    
    assign op1_w = op1[31:0];
    assign op2_w = op2[31:0];
    assign add_o = op1 + op2;
    assign add_ow = op1_w + op2_w;
    assign sub_o = op1 - op2;
    assign sub_ow = op1_w - op2_w;

    always_comb begin 
        if(is_word)
        begin
        case(alu_ctrl)
            ADD: alu_result_w    = add_ow;
            SUB: alu_result_w    = sub_ow;
            SLL_: alu_result_w   = op1_w << op2_w[4:0]; // if is_word that max shamt will be 32 not 64, therefore 5 bits 
            SRL_: alu_result_w   = op1_w >> op2_w[4:0]; // if is_word that max shamt will be 32 not 64, therefore 5 bits                                   
            SRA_: alu_result_w   = $signed(op1_w) >>> op2_w[4:0]; // if is_word that max shamt will be 32 not 64, therefore 5 bits
        endcase
            alu_result = {{32{alu_result_w[31]}}, alu_result_w};
        end
        
        else 
        begin
        case(alu_ctrl)
			ADD: alu_result    = add_o[63:0];
            ROL_: alu_result   = (op1 << op2[5:0]) | (op1 >> (64 - op2[5:0])); 
            ROR_: alu_result   = (op1 >> op2[5:0]) | (op1 << (64 - op2[5:0])); 
            SUB: alu_result    = sub_o[63:0];
      		SLT: alu_result    = $signed(op1) < $signed(op2) ? 1'b1 : 1'b0;         
	        SLL_: alu_result   = op1 << op2[5:0];                                   // now 6 bits = 2^6 = 64
            ANDN: alu_result   = op1 & ~op2;
            ORN: alu_result    = op1 | ~op2;
            XNORN: alu_result  = ~op1 ^ op2;


            // what to do?
            PACK: alu_result   = {op2[15:0], op1[15:0]};                            
            PACKH: alu_result  = {16'b0, op2[7:0], op1[7:0]};                       

            SRL_: alu_result   = op1 >> op2[5:0];                                   // now 6 bits ...
            SRA_: alu_result   = $signed(op1) >>> op2[5:0];                         // now 6 bits ...
            XOR: alu_result    = op1 ^ op2;
            AND_: alu_result   = op1 & op2;
            OR: alu_result     = op1 | op2;
            SLTU: alu_result   = op1 < op2;                                         // is this ok? (didnt ZE it!)

            // what to do?
            CLMUL: alu_result  = clmul_o[31:0];                                     
            CLMULH: alu_result = clmul_o[63:32];                                    
            XPERM4: alu_result = xperm4_o;                                          
            XPERM8: alu_result = xperm8_o;
            ZIP   : alu_result = zip_o;
            UNZIP : alu_result = unzip_o;
            REV   : alu_result = rev8_o;
            BREV  : alu_result = brev8_o;


            
          
            default: alu_result = 64'd0;
        endcase
        end
    end 
    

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