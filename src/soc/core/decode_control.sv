module decode_control (
    input  logic [6:0] opcode,
    output logic       reg_write, 
    output logic       mem_write, 
    output logic       mem_to_reg, 
    output logic       branch, 
    output logic       alu_src, 
    output logic       jump, 
    output logic [1:0] alu_op,
    output logic       lui, 
    output logic       auipc,
    output logic       jal,
    output logic       r_type,
    output logic       sys_inst,
    output logic       is_atomic,
    output logic       illegal_inst,
    output logic       is_montgomery,
    output logic       is_word,
    output logic       misc_mem
);

always_comb begin
    // Set defaults: if not explicitly enabled, signals are low.
    reg_write     = 1'b0;
    mem_write     = 1'b0;
    mem_to_reg    = 1'b0;
    branch        = 1'b0;
    alu_src       = 1'b0;
    jump          = 1'b0;
    alu_op        = 2'b00;
    lui           = 1'b0;
    auipc         = 1'b0;
    jal           = 1'b0;
    r_type        = 1'b0;
    sys_inst      = 1'b0;
    is_atomic     = 1'b0;
    is_word       = 1'b0;
    illegal_inst  = 1'b0;
    is_montgomery = 1'b0;
    misc_mem      = 1'b0;
    
    case (opcode)
      7'b0110011: begin // R-type
        reg_write = 1'b1;
        alu_src   = 1'b0;
        alu_op    = 2'b11;
        r_type    = 1'b1;
      end
      
      7'b0111011: begin //OP-32 (R-32)
          reg_write = 1'b1;
          alu_src   = 1'b0;
          alu_op    = 2'b11;
          r_type    = 1'b1;
          is_word   = 1'b1;
      end
      
      7'b0011011: begin //OP-IMM-32 (I-32)
          reg_write = 1'b1;
          alu_src   = 1'b1;
          alu_op    = 2'b01;
          is_word   = 1'b1;
      end
      
      7'b0010011: begin // I-type ALU instructions
        reg_write = 1'b1;
        alu_src   = 1'b1;
        alu_op    = 2'b01;
      end

      7'b0000011: begin // LOAD
        reg_write  = 1'b1;
        mem_to_reg = 1'b1;
        alu_src    = 1'b1;
        alu_op     = 2'b00;
      end

      7'b0100011: begin // STORE
        mem_write = 1'b1;
        alu_src   = 1'b1;
        alu_op    = 2'b00;
      end

      7'b1100011: begin // Branch (B-type)
        branch = 1'b1;
        alu_src = 1'b0;
        alu_op  = 2'b10;
      end

      7'b1101111: begin // JAL
        jump      = 1'b1;
        reg_write = 1'b1;  // Write return address
        jal       = 1'b1;
      end

      7'b1100111: begin // JALR
        jump      = 1'b1;
        reg_write = 1'b1;  // Write return address
      end

      7'b0110111: begin // LUI
        reg_write = 1'b1;
        lui       = 1'b1;
        alu_src   = 1'b1;
      end

      7'b0010111: begin // AUIPC
        reg_write = 1'b1;
        auipc     = 1'b1;
        alu_src   = 1'b1;
      end

      7'b1110011: begin // CSR instructions
        sys_inst  = 1'b1;
        reg_write = 1'b1;
      end

      7'b0101111: begin // atomic instructions
        is_atomic  = 1'b1;
        reg_write  = 1'b1;
        mem_to_reg = 1'b1; // AMOs enter LSU via load queue
      end
      7'b1010111: begin 
        is_montgomery = 1'b1;
        reg_write     = 1'b1;
      end
      7'b0001111: begin // MISC-MEM
        misc_mem      = 1'b1;
      end
      // opcode 0 (a fully zero instruction) is ILLEGAL, not a silent no-op.
      // It used to be swallowed here as a "flushed instruction", which meant a genuine
      // all-zero instruction never trapped: measured with dtest2/cillegal_epc.S, a
      // c.illegal (0x0000) at 2-mod-4 AND at 4-mod-4 both executed straight through, and
      // the 4-mod-4 one also consumed the instruction after it. That is what broke ACT
      // ExceptionsS / ExceptionsU / Sstvala / ExceptionsZc, which reported XEPC two bytes
      // high because the illegal instruction was skipped and a later one trapped instead.
      //
      // Safe to fault here because illegal_inst is consumed as
      //   illegal_inst_mem = (...illegal_inst | csr_illegal_access) & inst_valid_mem
      // and a real IADU bubble carries inst_valid = 0: inst_valid_if2 is
      //   (|inst_if2_uncomp) | fetch_fault_deliver | zero_inst_real_if2
      // where zero_inst_real_if2 requires the IADU's o_inst_real, which every placeholder
      // path in iadu.sv clears. So only a GENUINE zero instruction reaches this with
      // inst_valid set.
      default: begin
        illegal_inst = 1'b1;
      end
    endcase
  end

endmodule