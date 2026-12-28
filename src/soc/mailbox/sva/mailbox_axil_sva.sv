// Properties of the two-port wrapper (mailbox_axil), bound into it below.
// Simulation checks the assertions and ignores nothing; in formal the
// "m_" properties are the assumptions on the two AXI4-Lite masters.
module mailbox_axil_sva (
  input logic        clk,
  input logic        rst_n,
  input logic [31:0] s_awaddr, s_wdata, s_araddr, s_rdata,
  input logic [3:0]  s_wstrb,
  input logic [1:0]  s_bresp, s_rresp,
  input logic        s_awvalid, s_awready, s_wvalid, s_wready, s_bvalid, s_bready,
  input logic        s_arvalid, s_arready, s_rvalid, s_rready,
  input logic [31:0] ns_awaddr, ns_wdata, ns_araddr, ns_rdata,
  input logic [3:0]  ns_wstrb,
  input logic [1:0]  ns_bresp, ns_rresp,
  input logic        ns_awvalid, ns_awready, ns_wvalid, ns_wready, ns_bvalid, ns_bready,
  input logic        ns_arvalid, ns_arready, ns_rvalid, ns_rready,
  input logic [1:0]       req, we, ack, bad,
  input logic [1:0][7:0]  addr,
  input logic [1:0][31:0] wdata,
  input logic [1:0][3:0]  wstrb,
  input logic        core_we, core_ns,
  input logic [7:0]  core_addr,
  input logic [31:0] core_wdata
);
  default clocking @(posedge clk); endclocking
  default disable iff (!rst_n);

  // ---- the masters: a request stays, unchanged, until it is taken
  m_s_aw:  assume property (s_awvalid  && !s_awready  |=> s_awvalid  && $stable(s_awaddr));
  m_s_w:   assume property (s_wvalid   && !s_wready   |=> s_wvalid   && $stable(s_wdata) && $stable(s_wstrb));
  m_s_ar:  assume property (s_arvalid  && !s_arready  |=> s_arvalid  && $stable(s_araddr));
  m_ns_aw: assume property (ns_awvalid && !ns_awready |=> ns_awvalid && $stable(ns_awaddr));
  m_ns_w:  assume property (ns_wvalid  && !ns_wready  |=> ns_wvalid  && $stable(ns_wdata) && $stable(ns_wstrb));
  m_ns_ar: assume property (ns_arvalid && !ns_arready |=> ns_arvalid && $stable(ns_araddr));

  // ---- who is who
  // One access per cycle, and a write reaches the core as secure exactly
  // when it is the secure port's, with that port's address and data.
  a_one_grant: assert property (!(ack[0] && ack[1]))
    else $error("SVA: both ports granted");
  a_tag: assert property (core_we |-> (core_ns ? (ack[1] && we[1]) : (ack[0] && we[0])))
    else $error("SVA: core write not from the tagged port");
  a_secure_write_is_secure_port: assert property (
      core_we && !core_ns |-> core_addr == addr[0] && core_wdata == wdata[0] && wstrb[0] == 4'hF)
    else $error("SVA: secure write does not carry the secure port's address and data");
  a_ns_write_is_ns_port: assert property (
      core_we && core_ns |-> core_addr == addr[1] && core_wdata == wdata[1] && wstrb[1] == 4'hF)
    else $error("SVA: application write does not carry that port's address and data");
  a_write_aligned: assert property (core_we |-> core_addr[1:0] == 2'b00)
    else $error("SVA: unaligned write reached the core");

  // What each port presents is what its own master sent: the latched write
  // address and data of a port change only on that port's handshakes.
  logic [7:0]  s_aw_ref, ns_aw_ref;
  logic [31:0] s_wd_ref, ns_wd_ref;
  logic [3:0]  s_ws_ref, ns_ws_ref;
  always_ff @(posedge clk) begin
    if (s_awvalid  && s_awready)  s_aw_ref  <= s_awaddr[7:0];
    if (s_wvalid   && s_wready)   begin s_wd_ref  <= s_wdata;  s_ws_ref  <= s_wstrb;  end
    if (ns_awvalid && ns_awready) ns_aw_ref <= ns_awaddr[7:0];
    if (ns_wvalid  && ns_wready)  begin ns_wd_ref <= ns_wdata; ns_ws_ref <= ns_wstrb; end
  end
  a_s_write_from_s_master: assert property (
      req[0] && we[0] |-> addr[0] == s_aw_ref && wdata[0] == s_wd_ref && wstrb[0] == s_ws_ref)
    else $error("SVA: secure port presents something its master did not send");
  a_ns_write_from_ns_master: assert property (
      req[1] && we[1] |-> addr[1] == ns_aw_ref && wdata[1] == ns_wd_ref && wstrb[1] == ns_ws_ref)
    else $error("SVA: application port presents something its master did not send");

  // ---- the application zone cannot hold up the secure core
  a_secure_never_waits: assert property (req[0] |-> ack[0])
    else $error("SVA: secure port had to wait");
  // and waits only while the secure port is being served
  a_ns_waits_only_for_secure: assert property (req[1] && !ack[1] |-> ack[0])
    else $error("SVA: application port waits with the secure port idle");

  // ---- responses: held until taken; error exactly for a malformed access
  a_s_b_held:  assert property (s_bvalid  && !s_bready  |=> s_bvalid  && $stable(s_bresp))
    else $error("SVA: secure B changed");
  a_s_r_held:  assert property (s_rvalid  && !s_rready  |=> s_rvalid  && $stable(s_rresp) && $stable(s_rdata))
    else $error("SVA: secure R changed");
  a_ns_b_held: assert property (ns_bvalid && !ns_bready |=> ns_bvalid && $stable(ns_bresp))
    else $error("SVA: application B changed");
  a_ns_r_held: assert property (ns_rvalid && !ns_rready |=> ns_rvalid && $stable(ns_rresp) && $stable(ns_rdata))
    else $error("SVA: application R changed");
  a_resp_codes: assert property (
      (s_bvalid |-> s_bresp inside {2'b00, 2'b10}) and (s_rvalid |-> s_rresp inside {2'b00, 2'b10}) and
      (ns_bvalid |-> ns_bresp inside {2'b00, 2'b10}) and (ns_rvalid |-> ns_rresp inside {2'b00, 2'b10}))
    else $error("SVA: response code");
  a_bad_write_blocked: assert property (ack[0] && we[0] && bad[0] || ack[1] && we[1] && bad[1] |-> !core_we)
    else $error("SVA: malformed write reached the core");
  a_s_err_iff_bad:  assert property (ack[0] && we[0] |=> s_bvalid && s_bresp[1] == $past(bad[0]))
    else $error("SVA: secure write response");
  a_ns_err_iff_bad: assert property (ack[1] && we[1] |=> ns_bvalid && ns_bresp[1] == $past(bad[1]))
    else $error("SVA: application write response");

  // ---- reachability
  c_both_waiting:  cover property (req[0] && req[1]);
  c_ns_after_s:    cover property (req[0] && req[1] ##1 ack[1]);
  c_s_write_ok:    cover property (core_we && !core_ns);
  c_ns_write_ok:   cover property (core_we && core_ns);
  c_ns_slverr:     cover property (ns_bvalid && ns_bresp == 2'b10);
endmodule

bind mailbox_axil mailbox_axil_sva u_axil_sva (
  .*,
  .core_we    (u_core.reg_we_i),
  .core_ns    (u_core.reg_nonsecure_i),
  .core_addr  (u_core.reg_addr_i),
  .core_wdata (u_core.reg_wdata_i));
