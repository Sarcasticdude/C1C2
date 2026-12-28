// c1v2_fetch: IF1/IF2 of the C1 v2 core.
//
// IF1 drives a word address to the instruction memories (synchronous BRAM,
// data the next cycle). IF2 holds up to 3 fetched words in a queue; the
// aligner takes one instruction (16 or 32 bit, any halfword alignment) per
// cycle from the queue head, or straight from the word arriving from memory
// when the queue is empty, expands compressed instructions and hands the
// result to ID.
//
// Requests are issued while queue + in-flight < 3, which never depends on
// whether ID takes an instruction this cycle, so no pipeline stall reaches
// the memory address. A redirect (registered by the core) drops the queue
// and the in-flight word and restarts at the new PC.
module c1v2_fetch (
    input  logic        clk,
    input  logic        rst_n,
    // redirect (registered in the core): branch, jump, trap, mret, flush
    input  logic        redir_i,
    input  logic [31:0] redir_pc_i,
    // instruction memory: word request now, data the next cycle
    output logic        mem_req_o,
    output logic [31:0] mem_addr_o,
    input  logic [31:0] mem_rdata_i,
    input  logic        mem_err_i,     // access fault for the word returned now
    // to ID
    output logic        valid_o,
    input  logic        ready_i,
    output logic [31:0] pc_o,
    output logic [31:0] instr_o,       // expanded 32-bit instruction
    output logic [31:0] raw_o,         // original bits (16-bit value zero-extended)
    output logic        compressed_o,
    output logic        illegal_c_o,   // reserved compressed encoding
    output logic        fault_o,       // instruction access fault
    output logic [31:0] fault_addr_o   // mtval for fault_o
);

  logic [31:0] q_data [3];
  logic        q_err  [3];
  logic [1:0]  cnt_q;
  logic        inflight_q;
  logic [31:0] nxt_q;       // next word address to request
  logic [31:0] pc_q;        // PC of the instruction at the queue head

  // ------------------------------------------------------------------ IF1
  logic issue;
  assign issue      = !redir_i && ({1'b0, cnt_q} + {2'b0, inflight_q} < 3'd3);
  assign mem_req_o  = redir_i || issue;
  assign mem_addr_o = redir_i ? {redir_pc_i[31:2], 2'b00} : nxt_q;

  // ------------------------------------------------------------------ IF2
  // Virtual queue: stored words, then the word arriving now.
  logic        resp_v;
  assign resp_v = inflight_q && !redir_i;

  function automatic logic [32:0] virt(input int j, input logic [1:0] cnt,
                                       input logic [31:0] d0, d1, d2, input logic e0, e1, e2,
                                       input logic [31:0] rd, input logic re);
    // {err, data} of virtual entry j (j < cnt: stored; j == cnt: response)
    if (j < cnt) begin
      unique case (j)
        0: return {e0, d0};
        1: return {e1, d1};
        default: return {e2, d2};
      endcase
    end
    return {re, rd};
  endfunction

  logic [2:0] total;
  assign total = {1'b0, cnt_q} + {2'b0, resp_v};

  logic [32:0] v0, v1;
  assign v0 = virt(0, cnt_q, q_data[0], q_data[1], q_data[2], q_err[0], q_err[1], q_err[2],
                   mem_rdata_i, mem_err_i);
  assign v1 = virt(1, cnt_q, q_data[0], q_data[1], q_data[2], q_err[0], q_err[1], q_err[2],
                   mem_rdata_i, mem_err_i);
  logic v0_ok, v1_ok;
  assign v0_ok = (total >= 3'd1);
  assign v1_ok = (total >= 3'd2);

  logic        off;
  logic [15:0] lo16;
  logic        is32;
  assign off  = pc_q[1];
  assign lo16 = off ? v0[31:16] : v0[15:0];
  assign is32 = (lo16[1:0] == 2'b11);

  logic [31:0] raw32;
  logic        need_v1, pop;
  assign need_v1 = off && is32 && !v0[32];       // 32-bit across a word boundary
  assign raw32   = off ? {v1[15:0], v0[31:16]} : v0[31:0];
  // A word is consumed when the instruction ends at or beyond its top half.
  assign pop     = off || is32 || v0[32];

  logic [31:0] exp32;
  logic        c_ill;
  c1v2_decomp u_decomp (.c_i(lo16), .i_o(exp32), .illegal_o(c_ill));

  assign valid_o      = v0_ok && (!need_v1 || v1_ok) && !redir_i;
  assign pc_o         = pc_q;
  assign fault_o      = v0[32] || (need_v1 && v1[32]);
  assign fault_addr_o = v0[32] ? pc_q : {pc_q[31:2] + 30'd1, 2'b00};
  assign compressed_o = !is32;
  assign instr_o      = is32 ? raw32 : exp32;
  assign raw_o        = is32 ? raw32 : {16'h0, lo16};
  assign illegal_c_o  = !is32 && c_ill;

  // ------------------------------------------------------------------ state
  logic take;
  assign take = valid_o && ready_i;

  logic [1:0] npop;
  assign npop = (take && pop) ? 2'd1 : 2'd0;

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      cnt_q      <= '0;
      inflight_q <= 1'b0;
      nxt_q      <= '0;
      pc_q       <= '0;
      for (int i = 0; i < 3; i++) begin
        q_data[i] <= '0;
        q_err[i]  <= 1'b0;
      end
    end else begin
      inflight_q <= mem_req_o;
      if (mem_req_o) nxt_q <= mem_addr_o + 32'd4;
      if (redir_i) begin
        cnt_q <= '0;
        pc_q  <= redir_pc_i;
      end else begin
        // shift out popped word, append the response
        for (int i = 0; i < 3; i++) begin
          logic [32:0] e;
          e = virt(i + int'(npop), cnt_q, q_data[0], q_data[1], q_data[2],
                   q_err[0], q_err[1], q_err[2], mem_rdata_i, mem_err_i);
          q_data[i] <= e[31:0];
          q_err[i]  <= e[32];
        end
        cnt_q <= 2'(total - {1'b0, npop});
        if (take) pc_q <= pc_q + (is32 ? 32'd4 : 32'd2);
      end
    end
  end

`ifndef SYNTHESIS
  always_ff @(posedge clk)
    if (rst_n && !redir_i) assert (total - {1'b0, npop} <= 3'd3)
      else $error("c1v2_fetch: queue overflow");
`endif
endmodule
