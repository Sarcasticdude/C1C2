// Copyright FYP project contributors.
// SPDX-License-Identifier: LicenseRef-FYP-Unspecified
// Local simulation assertions. Not an approved Appendix D assertion library.
`ifndef FYP_LOCAL_ASSERTIONS_SVH
`define FYP_LOCAL_ASSERTIONS_SVH
`ifndef SYNTHESIS
`undef ASSERT_KNOWN
`undef ASSERT_INIT
`define ASSERT_KNOWN(Name, Signal, Clock, ResetN) \
  always @(posedge Clock) begin : Name \
    if ((ResetN) === 1'b1) begin \
      assert (!$isunknown(Signal)) else $fatal(1, "Unknown output: %m"); \
    end \
  end
`define ASSERT_INIT(Name, Condition) \
  initial begin : Name \
    assert (Condition) else $fatal(1, "Invalid parameter: %m"); \
  end
`else
`define ASSERT_KNOWN(Name, Signal, Clock, ResetN)
`define ASSERT_INIT(Name, Condition)
`endif
`endif
