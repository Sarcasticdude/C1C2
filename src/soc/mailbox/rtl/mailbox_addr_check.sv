// -----------------------------------------------------------------------------
// mailbox_addr_check.sv
//
// Combinational range checker for a single (addr, len) pair coming from the
// (untrusted) non-secure request. A buffer is accepted only if:
//   - it is empty (len == 0), which is legal for unused optional fields
//     (e.g. PARAM block on commands that don't need one), OR
//   - addr + len does not overflow the 32-bit address space, AND
//   - the whole [addr, addr+len-1] range lies within [NS_MEM_BASE, NS_MEM_LIMIT],
//     AND
//   - the range does not overlap the secure region [S_MEM_BASE, S_MEM_LIMIT]
//     at all (defense in depth: checked independently of the NS-range check
//     above, so a bad NS_MEM_LIMIT parameterization can't silently open a
//     hole into secure memory).
// -----------------------------------------------------------------------------
module mailbox_addr_check #(
  parameter logic [31:0] NS_MEM_BASE  = 32'h8000_0000,
  parameter logic [31:0] NS_MEM_LIMIT = 32'h8FFF_FFFF,
  parameter logic [31:0] S_MEM_BASE   = 32'h9000_0000,
  parameter logic [31:0] S_MEM_LIMIT  = 32'h9FFF_FFFF
) (
  input  logic [31:0] addr,
  input  logic [31:0] len,
  output logic         ok
);

  logic [32:0] sum;       // addr + len; extra MSB catches 32-bit wraparound
  logic [31:0] last_byte; // last inclusive byte of the buffer (valid only if len!=0)
  logic        overflow;
  logic        empty;
  logic        within_ns;
  logic        hits_secure;

  assign sum       = {1'b0, addr} + {1'b0, len};
  assign overflow  = sum[32];
  assign last_byte = sum[31:0] - 32'd1;
  assign empty     = (len == 32'd0);

  assign within_ns  = empty ||
                       (!overflow &&
                        (addr      >= NS_MEM_BASE) &&
                        (last_byte <= NS_MEM_LIMIT));

  assign hits_secure = !empty &&
                        !((last_byte < S_MEM_BASE) || (addr > S_MEM_LIMIT));

  assign ok = within_ns && !hits_secure;

endmodule : mailbox_addr_check
