// Copyright FYP project contributors.
// SPDX-License-Identifier: LicenseRef-FYP-Unspecified
// SHA-256 assertion macros for Vivado simulation; no hardware drivers.
`ifndef SHA256_ASSERT_SVH_
`define SHA256_ASSERT_SVH_

// The installed simulator supports immediate assertions. These macros check
// sampled Boolean invariants; they do not claim temporal or formal coverage.
`ifdef SYNTHESIS
  `define SHA_ASSERT_KNOWN(name, value, clock, reset)
  `define SHA_ASSERT(name, condition, clock, reset)
  `define SHA_ASSERT_INIT(name, condition)
  `define SHA_ASSERT_I(name, condition)
`else
  `define SHA_ASSERT_KNOWN(name, value, clock, reset) \
    always @(posedge clock) begin : name \
      if ((reset) === 1'b0) begin \
        assert (!$isunknown(value)) else $fatal(32'd1, "%m: unknown assertion output"); \
      end \
    end
  `define SHA_ASSERT(name, condition, clock, reset) \
    always @(posedge clock) begin : name \
      if ((reset) === 1'b0) begin \
        assert (condition) else $fatal(32'd1, "%m: assertion failed"); \
      end \
    end
  `define SHA_ASSERT_INIT(name, condition) \
    initial begin : name \
      assert (condition) else $fatal(32'd1, "%m: invalid elaboration parameter"); \
    end
  `define SHA_ASSERT_I(name, condition) \
    name: assert (condition) else $fatal(32'd1, "%m: immediate assertion failed");
`endif
`endif
