// changed widths for pc in inputs, outputs
module div_unit #(parameter XLEN = 32,
                  parameter ROB_DEPTH = 32)(
    input  logic             clk,
    input  logic             reset_n,
    input  logic             start_i,
    input  logic             flush_i,
    input  logic             is_word_i, 
    input  logic [2:0]       funct3_i,
    input  logic [XLEN-1:0]  rs1_i,
    input  logic [XLEN-1:0]  rs2_i,
    input  logic [4:0]       rd_i,
`ifdef tracer
    input  logic [63:0]      pc_i,
    output logic [63:0]      pc_o,
    input  logic [31:0]      inst_i,
    output logic [31:0]      inst_o,
`endif

    input  logic [$clog2(ROB_DEPTH)-1:0] rob_id_i,
    output logic [$clog2(ROB_DEPTH)-1:0] rob_id_o,
    output logic             ready_o,
    output logic             busy_o,
    output logic [4:0]       rd_o,
    output logic [XLEN-1:0]  result_o
);

  //=======================
  // For word instructions
  //=======================

  logic is_word_q, a_neg_w, b_neg_w, res_neg_w;

  //=======================
  // Internal State
  //=======================
  logic [2:0]       funct3_q;
  logic [4:0]       rd_q;
  logic [XLEN-1:0]  pc_q;
  logic [31:0]      inst_q;
  logic [$clog2(ROB_DEPTH)-1:0] rob_id_q;
  logic [XLEN-1:0]  rs1_q, rs2_q;
  logic             is_signed, is_rem;
  logic             a_neg, b_neg, res_neg;
  logic [XLEN-1:0]  a_abs, b_abs;
  logic [XLEN  :0]  a_abs_tmp, b_abs_tmp;
  logic [XLEN-1:0]  quotient, remainder;

  //=======================
  // Divider instantiation (unsigned)s
  //=======================
  logic            div_start, div_busy, div_done, div_dbz;
  logic [XLEN-1:0] div_quotient, div_remainder;
  logic [XLEN:0]   quotient_tmp, reminder_tmp;

  //=======================
  // Latch Inputs (only when idle)
  //=======================
  logic start_ff;
  always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n) begin
      funct3_q  <= 3'b000;
      rd_q      <= 5'b0;
`ifdef tracer 
      pc_q      <= 'b0;
      inst_q    <= '0;
`endif
      rs1_q     <= 0;
      rs2_q     <= 0;
      is_word_q <= 0;
      rob_id_q  <= '0;
    end else if (~div_busy & ~start_ff & start_i) begin
      funct3_q  <= funct3_i;
      rd_q      <= rd_i;
`ifdef tracer   
      pc_q      <= pc_i;
      inst_q    <= inst_i;
`endif
      rs1_q     <= rs1_i;
      rs2_q     <= rs2_i;
      is_word_q <= is_word_i;
      rob_id_q  <= rob_id_i;
   end
  end

  always @(posedge clk, negedge reset_n) begin
    if(~reset_n) start_ff <= 0;
    else start_ff <= start_i & ~busy_o;
  end
  
  assign rd_o = rd_q;
`ifdef tracer
  assign inst_o = inst_q;
  assign pc_o = pc_q;
`endif
    assign rob_id_o = rob_id_q;

  //=======================
  // Sign + ABS conversion
  //=======================
  assign is_signed = (funct3_q == 3'b100 || funct3_q == 3'b110); // DIV, REM
  assign is_rem    = (funct3_q == 3'b110 || funct3_q == 3'b111); // REM, REMU
  assign a_neg     = is_signed && rs1_q[XLEN-1];
  assign a_neg_w   = is_signed && rs1_q[31];
  assign b_neg     = is_signed && rs2_q[XLEN-1];
  assign b_neg_w   = is_signed && rs2_q[31];
  assign res_neg_w = is_rem ? a_neg_w : (a_neg_w ^ b_neg_w);
  assign res_neg   = is_rem ? a_neg : (a_neg ^ b_neg);

  assign a_abs_tmp = (a_neg && ~is_word_q) || (a_neg_w && is_word_q) ? -rs1_q : {1'b0,rs1_q};
  assign b_abs_tmp = (b_neg && ~is_word_q) || (b_neg_w && is_word_q) ? -rs2_q : {1'b0,rs2_q};

  assign a_abs = is_word_q ? a_abs_tmp[31:0] : a_abs_tmp[XLEN-1:0];
  assign b_abs = is_word_q ? b_abs_tmp[31:0] : b_abs_tmp[XLEN-1:0];

`ifdef DIV_PIPE
  // DIV_PIPE (2026-10-16, +1 cycle per DIV/REM): -rs1_q (64-bit carry chain) -> leading-zero count ->
  // shift / done compare drove the divider's quo/rem_/val/acc enables in one cycle (m150_d10 signoff:
  // div_unit rs1_q -> u_divu -0.56, ~270 endpoints). |a| and |b| are registered in the cycle the
  // divider used to start, and the divider starts one cycle later from the registers.
  logic             stg_v_q;
  logic [XLEN-1:0]  a_abs_q, b_abs_q;
  wire  div_stage = !div_busy & start_ff & ~stg_v_q;
  always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n) begin
      stg_v_q <= 1'b0; a_abs_q <= '0; b_abs_q <= '0;
    end else begin
      stg_v_q <= div_stage & ~flush_i;
      if (div_stage) begin a_abs_q <= a_abs; b_abs_q <= b_abs; end
    end
  end
  assign div_start = stg_v_q & ~flush_i;
`else
  assign div_start = (!div_busy & start_ff);
`endif

  divu_int #(.WIDTH(XLEN)) u_divu (
    .clk    (clk),
    .rst    (~reset_n), // logic on the reset? is fine? 
    .clear  (flush_i),
    .start  (div_start),
    .is_word(is_word_q),
    .busy   (div_busy),
    .done   (div_done),
    .dbz    (div_dbz),
`ifdef DIV_PIPE
    .a      (a_abs_q),
    .b      (b_abs_q),
`else
    .a      (a_abs),
    .b      (b_abs),
`endif
    .val    (div_quotient),
    .rem_    (div_remainder)
  );

  //=======================
  // Sign Fix on Output
  //=======================

  assign quotient_tmp  = ((res_neg && ~is_word_q) || (is_word_q && res_neg_w)) ? -div_quotient :  {1'b0,div_quotient };
  assign reminder_tmp  = ((a_neg && ~is_word_q) || (a_neg_w && is_word_q)) ? -div_remainder : {1'b0,div_remainder};
  assign quotient      = is_word_q ? {{33{quotient_tmp[31]}}, quotient_tmp[30:0]} : quotient_tmp[XLEN-1:0];
  assign remainder     = is_word_q ? {{33{reminder_tmp[31]}}, reminder_tmp[30:0]} : reminder_tmp[XLEN-1:0];

  assign result_o  = div_dbz ? (is_rem ? (is_word_q ? {{33{rs1_q[31]}}, rs1_q[30:0]} : rs1_q) : 64'hFFFFFFFF_FFFFFFFF) :
                     (is_rem ? remainder : quotient);

  assign ready_o   = div_done;
`ifdef DIV_PIPE
  assign busy_o    = div_busy | div_stage | stg_v_q;
`else
  assign busy_o    = div_busy | div_start;
`endif

endmodule

// Reference: https://projectf.io/posts/division-in-verilog/#long-division
// Check link for explanation

module divu_int #(parameter WIDTH=32) ( // width of numbers in bits
    input wire logic clk,              // clock
    input wire logic rst,              // reset
    input wire logic clear,
    input wire logic start,            // start calculation
    input wire logic is_word,       //
    output     logic busy,             // calculation in progress
    output     logic done,             // calculation is complete (high for one tick)
    output     logic dbz,              // divide by zero
    input wire logic [WIDTH-1:0] a,    // dividend (numerator)
    input wire logic [WIDTH-1:0] b,    // divisor (denominator)
    output     logic [WIDTH-1:0] val,  // result value: quotient
    output     logic [WIDTH-1:0] rem_   // result: remainder
    );

    logic [WIDTH-1:0] b1;             // copy of divisor
    logic [WIDTH-1:0] quo, quo_next;  // intermediate quotient
    logic [WIDTH:0] acc, acc_next;    // accumulator (1 bit wider)
    logic [$clog2(WIDTH)-1:0] i;      // iteration counter

    logic [$clog2(WIDTH):0] lzc_a;    // leading zero count
`ifdef DIV_PIPE
    // DIV_PIPE: the done compare uses the count latched at start (a is a register, constant while busy)
    logic [$clog2(WIDTH):0] lzc_q;
    always_ff @(posedge clk, posedge rst)
        if (rst)        lzc_q <= '0;
        else if (start) lzc_q <= lzc_a;
`ifndef SYNTHESIS
    a_div_lzc_q: assert property (@(posedge clk) disable iff (rst) busy |-> (lzc_q == lzc_a));
`endif
    `define DIV_LZC lzc_q
`else
    `define DIV_LZC lzc_a
`endif

    always_comb begin
        lzc_a = 0;
        for(int bit_no = WIDTH - 1; bit_no >= 0; bit_no = bit_no - 1) begin
            if(a[bit_no] == 1) break;
            lzc_a = lzc_a + 1;
        end
    end

    // division algorithm iteration
    always_comb begin
        if (acc >= {1'b0, b1}) begin
            acc_next = acc - b1;
            {acc_next, quo_next} = {acc_next[WIDTH-1:0], quo, 1'b1};
        end else begin
            {acc_next, quo_next} = {acc[WIDTH-1:0], quo} << 1;
        end
    end

    // calculation control
    always_ff @(posedge clk, posedge rst) begin    
        if (rst) begin
            busy <= 0;
            done <= 0;
            dbz <= 0;
            val <= 0;
            rem_ <= 0;
            i   <= 0;
            acc <= 0;
            quo <= 0;
            b1  <= 0;
        end else if(clear) begin 
            busy <= 0;
            done <= 0;
            dbz <= 0;
            val <= 0;
            rem_ <= 0;
            i   <= 0;
            acc <= 0;
            quo <= 0;
            b1  <= 0;
        end else if (start) begin
            i <= 0;
            if (b == 0) begin  // catch divide by zero
                busy <= 0;
                done <= 1;
                dbz <= 1;
            end
            else if (lzc_a[6]) begin // if a is zero // no need to start division
                busy <= 0;
                done <= 1;
                dbz <= 0;
                val <= 0; // result 0
                rem_ <= 0; // remainder 0
            end 
            else begin
                done <= 0;
                busy <= 1;
                dbz <= 0;
                b1 <= b;
                // {acc, quo} <= is_word ? {{32{1'b0}}, a, 33'b0} : {{WIDTH{1'b0}}, a, 1'b0};  // initialize calculation
                // if input is a word, then skip first 32 cycles
                {acc, quo} <= a << (lzc_a + 1);  // initialize calculation // semantically should assign msb's zero?
            end
        end else if (busy) begin
            if (i == (63 - `DIV_LZC)) begin  // we're done
            // if (i == (is_word ? 6'd32 : WIDTH) - 1) begin  // we're done
                busy <= 0;
                done <= 1;
                val <= quo_next;
                rem_ <= acc_next[WIDTH:1];  // undo final shift
            end else begin  // next iteration
                i <= i + 1;
                acc <= acc_next;
                quo <= quo_next;
            end
        end else begin 
                done <= 0;
        end
    end
endmodule
