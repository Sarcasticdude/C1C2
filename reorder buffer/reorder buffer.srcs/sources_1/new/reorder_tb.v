`timescale 1ns/1ps

module tb_ooo;

  // Clock and reset
  logic clk, rst;
  initial clk = 0;
  always #5 clk = ~clk;

  initial begin
    rst = 1; #20;
    rst = 0;
  end

  // Signals for decode pipeline
  logic decode;
  logic [4:0] raddr1, raddr2, rdaddr;
  logic [63:0] pc;
  logic exception;
  logic [5:0] new_pr;
  logic pop_ok;
  logic [5:0] praddr1, praddr2, prd;
  logic valid_rs1, valid_rs2;
  logic [5:0] tag_rs1, tag_rs2;
  logic [5:0] tag_rd;
  logic [5:0] rob_pr;
  logic reorder;
  logic writeback;
  logic [5:0] result_rd_tag;
  logic wb_en;
  logic [4:0] rd_id;
  logic we_pr;
  logic reg_write;
  logic [5:0] wb_pr;
  logic [63:0] wdata;
  logic free_en;
  logic [5:0] free_pr;

  // Pipeline stage registers
  logic s1_valid, s2_valid, s3_valid, s4_valid, s5_valid;
  logic [4:0] s1_raddr1, s1_raddr2, s1_rdaddr;
  logic [63:0] s1_pc;
  logic s1_exception, s1_decode;
  logic [5:0] s2_praddr1, s2_praddr2;
  logic [4:0] s2_raddr1, s2_raddr2, s2_rdaddr;
  logic [63:0] s2_pc;
  logic s2_exception, s2_decode;
  logic [5:0] s3_praddr1, s3_praddr2;
  logic [4:0] s3_rdaddr;
  logic [63:0] s3_pc;
  logic s3_exception, s3_decode;
  logic [5:0] s3_tag_rd, s3_prd;
  logic s3_pop_ok;
  logic [5:0] s4_tag_rd, s4_prd;
  logic [4:0] s4_rdaddr;
  logic s4_decode;
  logic [5:0] s5_tag_rd, s5_prd;
  logic [4:0] s5_rdaddr;
  logic s5_decode;

  // Instantiate modules
  free_list freel(
    .clk(clk), 
    .rst(rst), 
    .push(free_en), 
    .pop(s3_decode), 
    .push_rd(free_pr), 
    .pop_ok(pop_ok), 
    .phy_rd(new_pr)
  );

  reg_file arf(
    .clk(clk), 
    .reset_n(rst), 
    .decode(s1_decode), 
    .tag_rd(s4_tag_rd), 
    .raddr1(s1_raddr1), 
    .raddr2(s1_raddr2), 
    .rdaddr(s4_rdaddr), 
    .reg_write(reg_write), 
    .valid_rs1(valid_rs1), 
    .valid_rs2(valid_rs2), 
    .tag_rs1(tag_rs1), 
    .tag_rs2(tag_rs2)
  );

  RAT rat(
    .clk(clk), 
    .rst(rst), 
    .raddr1(s2_raddr1), 
    .raddr2(s2_raddr2), 
    .rdaddr(s4_rdaddr), 
    .new_pr(s4_prd), 
    .valid_rs1(valid_rs1), 
    .valid_rs2(valid_rs2), 
    .tag_rs1(tag_rs1), 
    .tag_rs2(tag_rs2), 
    .wb_en(wb_en), 
    .reorder(reorder), 
    .rd_id(rd_id), 
    .tag_rd(s4_tag_rd), 
    .decode(s4_decode), 
    .rob_pr(rob_pr), 
    .praddr1(praddr1), 
    .praddr2(praddr2), 
    .prd(prd), 
    .free_pr(free_pr), 
    .free_en(free_en), 
    .we_pr(we_pr), 
    .wb_pr(wb_pr)
  );

  rob rOb(
    .clk(clk), 
    .rst(rst), 
    .decode(s3_decode), 
    .rdaddr(s3_rdaddr), 
    .pr(s3_prd), 
    .current_pc(s3_pc), 
    .exception(s3_exception), 
    .result_rd_tag(result_rd_tag), 
    .writeback(writeback), 
    .tag_rd(tag_rd), 
    .rob_pr(rob_pr), 
    .reorder(reorder), 
    .wb_ready(wb_en), 
    .rd_id(rd_id)
  );

  prf #(64,64,6) prf0(
    .clk(clk), 
    .raddr1(praddr1), 
    .raddr2(praddr2), 
    .rdata1(), 
    .rdata2(), 
    .we(we_pr), 
    .rob_pr(rob_pr), 
    .rd_arf(wb_pr), 
    .wdata(wdata), 
    .reorder(reorder), 
    .writeback(writeback), 
    .wb_en(wb_en)
  );

  // Pipeline stage logic
  always_ff @(posedge clk) begin
    if (rst) begin
      s1_valid <= 0; s2_valid <= 0; s3_valid <= 0; s4_valid <= 0; s5_valid <= 0;
      s1_decode <= 0; s2_decode <= 0; s3_decode <= 0; s4_decode <= 0; s5_decode <= 0;
      s3_prd <= 0; s4_prd <= 0; s3_tag_rd <= 0; s4_tag_rd <= 0;
    end else begin
      // Stage 1: Get valid bits from reg_file
      s1_valid <= decode;
      s1_raddr1 <= raddr1;
      s1_raddr2 <= raddr2;
      s1_rdaddr <= rdaddr;
      s1_pc <= pc;
      s1_exception <= exception;
      s1_decode <= decode;

      // Stage 2: Generate praddr
      s2_valid <= s1_valid;
      s2_raddr1 <= s1_raddr1;
      s2_raddr2 <= s1_raddr2;
      s2_rdaddr <= s1_rdaddr;
      s2_pc <= s1_pc;
      s2_exception <= s1_exception;
      s2_decode <= s1_decode;
      s2_praddr1 <= praddr1;
      s2_praddr2 <= praddr2;

      // Stage 3: Allocate ROB, generate tag_rd, get new_pr
      s3_valid <= s2_valid && pop_ok;
      s3_praddr1 <= s2_praddr1;
      s3_praddr2 <= s2_praddr2;
      s3_rdaddr <= s2_rdaddr;
      s3_pc <= s2_pc;
      s3_exception <= s2_exception;
      s3_decode <= s2_decode && pop_ok;
      s3_tag_rd <= tag_rd;
      s3_prd <= new_pr;
      s3_pop_ok <= pop_ok;

      // Stage 4: Allocate PR, store tag_rd in reg_file
      s4_valid <= s3_valid;
      s4_tag_rd <= s3_tag_rd;
      s4_rdaddr <= s3_rdaddr;
      s4_prd <= s3_prd;
      s4_decode <= s3_decode;

      // Stage 5: ROB bookkeeping (handled in rob module)
      s5_valid <= s4_valid;
      s5_tag_rd <= s4_tag_rd;
      s5_prd <= s4_prd;
      s5_rdaddr <= s4_rdaddr;
      s5_decode <= s4_decode;
    end
  end

  // Test sequence
  initial begin
    decode = 0;
    writeback = 0;
    result_rd_tag = 0;
    raddr1 = 0;
    raddr2 = 0;
    rdaddr = 0;
    pc = 0;
    exception = 0;
    reorder = 0;
    reg_write = 0;
    wdata = 0;

    #30;
    // Decode instruction 1
    rdaddr = 5'd1;
    raddr1 = 5'd2;
    raddr2 = 5'd3;
    pc = 64'h100;
    decode = 1;
    #10;
    decode = 0;

    // Decode instruction 2
    rdaddr = 5'd4;
    raddr1 = 5'd1;
    raddr2 = 5'd5;
    pc = 64'h104;
    decode = 1;
    #10;
    decode = 0;

    // Wait for pipeline to process (5 stages * 10ns = 50ns)
    #50;

    // Simulate execution write to PRF for instruction 1
    wdata = 64'hABCD;
    result_rd_tag = 6'd32;
    reorder = 1;
    #10;
    reorder = 0;

    // Simulate execution write to PRF for instruction 2
    wdata = 64'h1234;
    result_rd_tag = 6'd33;
    reorder = 1;
    #10;
    reorder = 0;

    // Commit instruction 1
    #10;
    writeback = 1;
    reg_write = 1;
    #10;
    writeback = 0;
    reg_write = 0;

    // Commit instruction 2
    #10;
    writeback = 1;
    reg_write = 1;
    #10;
    writeback = 0;
    reg_write = 0;

    // Wait to observe results
    #50;
    $finish;
  end

  // Display
  initial begin
    $monitor("Time=%0t rst=%b decode=%b s3_decode=%b s4_decode=%b s5_valid=%b tag_rd=%h prd=%h new_pr=%h rob_pr=%h wb_en=%b pop_ok=%b free_pr=%h free_en=%b",
             $time, rst, decode, s3_decode, s4_decode, s5_valid, tag_rd, prd, new_pr, rob_pr, wb_en, pop_ok, free_pr, free_en);
  end

endmodule

// ROB Module
module rob(
    input clk, rst,
    input decode,
    input logic [4:0] rdaddr,
    input logic [5:0] pr,
    input logic [63:0] current_pc,
    input logic exception,
    input logic [5:0] result_rd_tag,
    input logic writeback,
    input logic reorder,
    output logic [5:0] tag_rd,
    output logic [5:0] rob_pr,
    output logic wb_ready,
    output logic [4:0] rd_id
);
    typedef struct packed {
        logic v;
        logic [4:0] rd_id;
        logic rd_v;
        logic [5:0] pr;
        logic [63:0] pc;
        logic exception;
        logic [5:0] tag;
    } rob_entry_t;

    rob_entry_t ROB[32];
    logic [4:0] head, tail;
    integer i;
    integer x = 6'd32;

    always_ff @(posedge clk) begin
        if (rst) begin
            for (i = 0; i < 32; i++) begin
                ROB[i] <= '{v:0, rd_id:0, rd_v:0, pr:0, pc:0, exception:0, tag:x+i};
            end
            head <= 0;
            tail <= 0;
        end else begin
            if (decode) begin
                ROB[tail].v <= 1;
                ROB[tail].rd_id <= rdaddr;
                ROB[tail].rd_v <= 0;
                ROB[tail].pr <= pr;
                ROB[tail].pc <= current_pc;
                ROB[tail].exception <= exception;
                tag_rd <= x + tail;
                $display("ROB Update: t=%0t, tail=%0d, pr=%0d, tag_rd=%0d", $time, tail, pr, x + tail);
                tail <= tail + 1;
            end
            if (reorder) begin
                rob_pr <= ROB[result_rd_tag - x].pr;
                ROB[result_rd_tag - x].rd_v <= 1;
                rd_id <= ROB[result_rd_tag - x].rd_id;
                $display("ROB Reorder: t=%0t, result_rd_tag=%0d, rob_pr=%0d, rd_id=%0d", $time, result_rd_tag, rob_pr, rd_id);
            end
            if (writeback && ROB[head].rd_v == 1 && ROB[head].v == 1) begin
                wb_ready <= 1;
                tag_rd <= ROB[head].tag;
                rob_pr <= ROB[head].pr;
                rd_id <= ROB[head].rd_id;
                $display("ROB Writeback: t=%0t, head=%0d, pr=%0d, tag_rd=%0d, rd_id=%0d", $time, head, rob_pr, tag_rd, rd_id);
                ROB[head] <= '0;
                head <= head + 1;
            end else begin
                wb_ready <= 0;
            end
        end
    end
endmodule

// Register File Module
module reg_file #(
    parameter DEPTH = 32,
    parameter WIDTH = 32
) (
    input logic clk,
    input logic reset_n,
    input logic decode,
    input logic [5:0] tag_rd,
    input logic reg_write,
    input logic [4:0] raddr1,
    input logic [4:0] raddr2,
    input logic [4:0] rdaddr,
    output logic valid_rs1,
    output logic valid_rs2,
    output logic [5:0] tag_rs1,
    output logic [5:0] tag_rs2
);
    typedef struct packed {
        logic v;
        logic [5:0] tag;
    } arch_reg;

    arch_reg reg_file [0:DEPTH-1];

    integer i;
    always_ff @(posedge clk) begin
        if (reset_n) begin
            for (i = 0; i < DEPTH; i = i + 1) begin
                reg_file[i].v <= (i == 0) ? 1 : 1;
                reg_file[i].tag <= 0;
            end
        end else begin
            if (decode) begin
                valid_rs1 <= reg_file[raddr1].v;
                tag_rs1 <= reg_file[raddr1].tag;
                valid_rs2 <= reg_file[raddr2].v;
                tag_rs2 <= reg_file[raddr2].tag;
            end
            if (rdaddr != 0) begin
                reg_file[rdaddr].v <= 0;
                reg_file[rdaddr].tag <= tag_rd;
                $display("Reg File Update: t=%0t, rdaddr=%0d, tag_rd=%0d", $time, rdaddr, tag_rd);
            end
            if (reg_write && rdaddr != 0) begin
                reg_file[rdaddr].v <= 1;
                $display("Reg File Writeback: t=%0t, rdaddr=%0d, v=%b", $time, rdaddr, reg_file[rdaddr].v);
            end
        end
    end
endmodule

// PRF Module
module prf #(
    parameter XLEN = 64,
    parameter PHYS = 64,
    parameter PW = 6
)(
    input logic clk,
    input logic [PW-1:0] raddr1, raddr2, rd_arf, rob_pr,
    output logic [XLEN-1:0] rdata1, rdata2,
    input logic we,
    input logic reorder,
    input logic writeback,
    input logic wb_en,
    input logic [PW-1:0] waddr,
    input logic [XLEN-1:0] wdata
);
    logic [XLEN-1:0] phys [PHYS-1:0];
    assign rdata1 = phys[raddr1];
    assign rdata2 = phys[raddr2];
    always_ff @(posedge clk) begin
        if (reorder) begin
            phys[rob_pr] <= wdata;
            $display("PRF Write: t=%0t, rob_pr=%0d, wdata=%h", $time, rob_pr, wdata);
        end
        if (writeback && wb_en) begin
            phys[rd_arf] <= phys[rob_pr];
            $display("PRF Writeback: t=%0t, rd_arf=%0d, rob_pr=%0d", $time, rd_arf, rob_pr);
        end
    end
endmodule

// Free List Module
module free_list (
    input clk, rst,
    input push,
    input pop,
    input logic [5:0] push_rd,
    output logic pop_ok,
    output logic [5:0] phy_rd
);
    logic [5:0] list [63:0];
    logic [5:0] head, tail;
    logic [6:0] cnt;

    assign pop_ok = (cnt != 0);
    assign phy_rd = list[head];

    integer i;
    always_ff @(posedge clk) begin
        if (rst) begin
            head <= 0;
            tail <= 0;
            cnt <= 6'd63;
            for (i = 0; i < 64; i++) begin
                list[i] <= 6'd32 + i;
            end
        end else begin
            if (pop && pop_ok) begin
                $display("Free List Pop: t=%0t, phy_rd=%0d, head=%0d, cnt=%0d", $time, phy_rd, head, cnt);
                head <= (head + 1 > 6'd63) ? 0 : head + 1;
                cnt <= cnt - 1;
            end
            if (push) begin
                $display("Free List Push: t=%0t, push_rd=%0d, tail=%0d, cnt=%0d", $time, push_rd, tail, cnt);
                list[tail] <= push_rd;
                tail <= (tail + 1 > 6'd63) ? 0 : tail + 1;
                cnt <= cnt + 1;
            end
            // Check for duplicate PR allocation
            for (i = 0; i < 63; i++) begin
                for (int j = i + 1; j < 64; j++) begin
                    if (list[i] == list[j] && list[i] != 0 && i < cnt && j < cnt)
                        $display("Error: Duplicate PR %0d at indices %0d and %0d", list[i], i, j);
                end
            end
        end
    end
endmodule

// RAT Module
module RAT (
    input logic clk, rst,
    input logic [4:0] raddr1,
    input logic [4:0] raddr2,
    input logic [4:0] rdaddr,
    input logic [5:0] new_pr,
    input logic valid_rs1,
    input logic valid_rs2,
    input logic [5:0] tag_rs1,
    input logic [5:0] tag_rs2,
    input logic wb_en,
    input logic reorder,
    input logic [4:0] rd_id,
    input logic [5:0] tag_rd,
    input logic decode,
    input logic [5:0] rob_pr,
    output logic [5:0] praddr1,
    output logic [5:0] praddr2,
    output logic [5:0] prd,
    output logic [5:0] free_pr,
    output logic free_en,
    output logic [5:0] wb_pr,
    output logic we_pr
);
    logic [5:0] RAT[31:0];

    integer i;
    always_ff @(posedge clk) begin
        if (rst) begin
            for (i = 0; i < 32; i++) begin
                RAT[i] <= i;
            end
            praddr1 <= 0;
            praddr2 <= 0;
            prd <= 0;
            we_pr <= 0;
            free_en <= 0;
        end else begin
            if (decode && rdaddr != 0) begin
                praddr1 <= valid_rs1 ? RAT[raddr1] : tag_rs1;
                praddr2 <= valid_rs2 ? RAT[raddr2] : tag_rs2;
                prd <= new_pr;
//                RAT[rdaddr] <= new_pr;
                $display("RAT Update: t=%0t, rdaddr=%0d, new_pr=%0d, RAT[%0d]=%0d", $time, rdaddr, new_pr, rdaddr, new_pr);
            end
            if (reorder && rd_id != 0) begin
                RAT[rd_id] <= rob_pr;
                we_pr <= 1;
                $display("RAT Reorder: t=%0t, rd_id=%0d, rob_pr=%0d", $time, rd_id, rob_pr);
            end else begin
                we_pr <= 0;
            end
            if (wb_en && rd_id != 0) begin
                free_pr <= rob_pr;
                free_en <= 1;
                wb_pr <= RAT[rd_id];
                $display("RAT Writeback: t=%0t, rd_id=%0d, free_pr=%0d, wb_pr=%0d", $time, rd_id, free_pr, wb_pr);
            end else begin
                free_en <= 0;
            end
        end
    end
endmodule