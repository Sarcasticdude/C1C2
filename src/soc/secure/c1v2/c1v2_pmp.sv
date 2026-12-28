// c1v2_pmp: PMP + Smepmp permission check (combinational, one access).
//
// N entries, OFF/TOR/NA4/NAPOT, 4-byte granularity (pmpaddr holds addr[33:2];
// physical addresses here are 32-bit). The lowest-numbered matching entry
// decides. With mseccfg.MML = 0 this is classic PMP (M-mode ignores
// unlocked entries); with MML = 1 the Smepmp truth table applies, and
// MMWP makes unmatched M-mode accesses fail.
//
// Accesses are naturally aligned (misaligned ones trap before this check),
// so checking the word address covers every byte of the access.
module c1v2_pmp #(
    parameter int N = 16
)(
    input  logic [31:0] addr_i,
    input  logic [1:0]  priv_i,     // 2'b11 M, 2'b00 U
    input  logic        rd_i,       // load / AMO read
    input  logic        wr_i,       // store / AMO write
    input  logic        ex_i,       // instruction fetch
    input  logic [7:0]  cfg_i  [N],
    input  logic [31:0] addr_q_i [N],
    input  logic        mml_i,
    input  logic        mmwp_i,
    output logic        ok_o
);
  logic [31:0] wa;                  // word address (addr[33:2], addr < 2^32)
  assign wa = {2'b00, addr_i[31:2]};

  logic [N-1:0] match;
  always_comb begin
    for (int i = 0; i < N; i++) begin
      logic [31:0] lo, napot_mask;
      lo = (i == 0) ? 32'h0 : addr_q_i[(i == 0) ? 0 : i - 1];
      napot_mask = ~(addr_q_i[i] ^ (addr_q_i[i] + 32'd1));   // 0s on the size bits
      unique case (cfg_i[i][4:3])
        2'b01:   match[i] = (wa >= lo) && (wa < addr_q_i[i]);              // TOR
        2'b10:   match[i] = (wa == addr_q_i[i]);                           // NA4
        2'b11:   match[i] = ((wa ^ addr_q_i[i]) & napot_mask) == 32'h0;    // NAPOT
        default: match[i] = 1'b0;                                          // OFF
      endcase
    end
  end

  // Per-entry decision, from configuration, privilege and access type
  // only (registers): off the address path.
  logic       m;
  logic [N-1:0] allow;
  assign m = (priv_i == 2'b11);
  always_comb begin
    for (int i = 0; i < N; i++) begin
      logic l, r, w, x, mok, cok;
      {l, x, w, r} = {cfg_i[i][7], cfg_i[i][2], cfg_i[i][1], cfg_i[i][0]};
      // Smepmp truth table (MML = 1)
      unique case ({l, r, w, x})
        4'b0000: mok = 1'b0;
        4'b0001: mok = !m && ex_i;                                  // U: X
        4'b0010: mok = m ? (rd_i || wr_i) : (rd_i && !wr_i);        // shared data: M RW, U R
        4'b0011: mok = !ex_i;                                       // shared data: RW both
        4'b0100: mok = !m && rd_i && !wr_i;
        4'b0101: mok = !m && !wr_i;
        4'b0110: mok = !m && !ex_i;
        4'b0111: mok = !m;
        4'b1000: mok = 1'b0;
        4'b1001: mok = m && ex_i;
        4'b1010: mok = ex_i;                                        // shared code: X both
        4'b1011: mok = m ? !wr_i : ex_i;                            // shared code: M RX, U X
        4'b1100: mok = m && rd_i && !wr_i;
        4'b1101: mok = m && !wr_i;
        4'b1110: mok = m && !ex_i;
        default: mok = rd_i && !wr_i;                               // 1111: shared RO both
      endcase
      // classic PMP: M-mode ignores unlocked entries
      cok = (m && !l) ? 1'b1 : ((!rd_i || r) && (!wr_i || w) && (!ex_i || x));
      allow[i] = mml_i ? mok : cok;
    end
  end

  // Lowest-numbered matching entry decides: a tree of (match, allow) pairs,
  // combine(lo, hi) = (m_lo | m_hi, m_lo ? a_lo : a_hi). Depth log2(N)
  // instead of an N-long priority chain.
  logic [N-1:0] tm [0:$clog2(N)];
  logic [N-1:0] ta [0:$clog2(N)];
  always_comb begin
    tm[0] = match;
    ta[0] = allow;
    for (int lv = 1; lv <= $clog2(N); lv++) begin
      tm[lv] = '0;
      ta[lv] = '0;
      for (int k = 0; k < (N >> lv); k++) begin
        tm[lv][k] = tm[lv-1][2*k] | tm[lv-1][2*k+1];
        ta[lv][k] = tm[lv-1][2*k] ? ta[lv-1][2*k] : ta[lv-1][2*k+1];
      end
    end
  end

  logic hit, hit_ok;
  assign hit    = tm[$clog2(N)][0];
  assign hit_ok = ta[$clog2(N)][0];

  // no matching entry: M-mode allowed unless MMWP (and, with MML, never
  // execute); S/U-mode denied (entries are implemented)
  always_comb begin
    if (hit)      ok_o = hit_ok;
    else if (m)   ok_o = !mmwp_i && !(mml_i && ex_i);
    else          ok_o = 1'b0;
  end
endmodule
