// =============================================================================
// q8_uc_mon.sv -- TB-only monitor for Q8 (docs/apb4_native/Q8_SPECULATIVE_MMIO.md).
// Bound into data_path under +define+Q8_MON (src/tb/q8/q8_bind.sv). Changes no RTL.
// Logs every uncached READ the core puts on the AXI bus, and every flush_rst / trap
// that happens between that read's AR handshake and the retirement of its ROB entry.
//   [Q8MON] FIRE   t addr rob head
//   [Q8MON] ACK    t addr rob head            (data delivered to the LSU)
//   [Q8MON] HIT    t kind addr rob state      (flush_rst or trap while the read is live)
// A HIT means the read already reached (or will reach) the peripheral, but the load can
// still be squashed -> its side effect is wasted and the load may be re-executed.
// =============================================================================
module q8_uc_mon #(parameter int RB = 6) (
    input logic          clk, reset_n,
    input logic [2:0]    uc_state_q,
    input logic          uc_is_write_q,
    input logic [31:0]   uc_addr_q,
    input logic          uc_ack_q,
    input logic          arvalid, arready,
    input logic          flush_rst, trap,
    input logic [RB-1:0] rob_id_mem, rob_head,
    input logic          rob_head_commit,
    input logic          uncached_rd_req, int_boundary_ok, take_int, lsu_mem_read
);
    // Per-cycle trace (+q8_cyc): every cycle with a UC read request, a non-idle FSM, a trap,
    // or a commit at the boundary.
    longint cyc;
    bit q8_cyc;
    initial q8_cyc = $test$plusargs("q8_cyc");
    always_ff @(posedge clk) begin
        cyc <= cyc + 1;
        if (q8_cyc && reset_n && (uncached_rd_req || uc_state_q != 0 || trap || uc_ack_q))
            $display("[Q8CYC] c=%0d rdreq=%0d st=%0d ar=%0d/%0d ack=%0d trap=%0d tint=%0d bnd=%0d commit=%0d head=%0d robmem=%0d memrd=%0d addr=%08h",
                     cyc, uncached_rd_req, uc_state_q, arvalid, arready, uc_ack_q, trap, take_int,
                     int_boundary_ok, rob_head_commit, rob_head, rob_id_mem, lsu_mem_read, uc_addr_q);
    end
    logic          live;          // a UC read has issued AR and its load has not retired
    logic [RB-1:0] live_rob;
    logic [31:0]   live_addr;
    int nfire, nhit_flush, nhit_trap;
    always_ff @(posedge clk) begin
        if (!reset_n) begin
            live <= 0; nfire <= 0; nhit_flush <= 0; nhit_trap <= 0;
        end else begin
            if (arvalid & arready) begin
                live <= 1; live_rob <= rob_id_mem; live_addr <= uc_addr_q; nfire <= nfire + 1;
                $display("[Q8MON] FIRE t=%0t addr=%08h rob=%0d head=%0d", $time, uc_addr_q, rob_id_mem, rob_head);
            end
            if (uc_ack_q & ~uc_is_write_q)
                $display("[Q8MON] ACK  t=%0t addr=%08h rob=%0d head=%0d", $time, live_addr, live_rob, rob_head);
            if (live & (flush_rst | trap)) begin
                if (flush_rst) nhit_flush <= nhit_flush + 1;
                if (trap)      nhit_trap  <= nhit_trap + 1;
                $display("[Q8MON] HIT  t=%0t kind=%s addr=%08h rob=%0d head=%0d uc_state=%0d",
                         $time, trap ? "trap" : "flush", live_addr, live_rob, rob_head, uc_state_q);
                live <= 0;
            end else if (live & rob_head_commit & (rob_head == live_rob)) begin
                live <= 0;   // retired normally
            end
        end
    end
    final $display("[Q8MON] SUMMARY uc_reads=%0d hit_by_flush=%0d hit_by_trap=%0d", nfire, nhit_flush, nhit_trap);
endmodule
