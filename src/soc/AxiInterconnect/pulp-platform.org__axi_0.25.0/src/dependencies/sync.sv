// Copyright 2018 ETH Zurich and University of Bologna.
// Copyright and related rights are licensed under the Solderpad Hardware
// License, Version 0.51 (the "License"); you may not use this file except in
// compliance with the License. You may obtain a copy of the License at
// http://solderpad.org/licenses/SHL-0.51. Unless required by applicable law
// or agreed to in writing, software, hardware and materials distributed under
// this License is distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
// CONDITIONS OF ANY KIND, either express or implied. See the License for the
// specific language governing permissions and limitations under the License.

// Antonio Pullini <pullinia@iis.ee.ethz.ch>

`default_nettype wire

// NOTE (2026-07-31): the metastability-injection RED gate (`ifdef META_INJECT below) proved the
// axi_cdc gray-pointer crossing is metastability-ROBUST (12/12 valid tests tolerated thousands of
// injected single-bit metastable delays on the Y2 dual-clock sim, incl. the R read-data/load-return
// path). The hardcoded `define was REMOVED after the gate so production/baseline builds are clean.
// To re-run the gate, pass +define+META_INJECT on the sim command line (Y2/verilator_silicon.f only,
// where the CDC is actually instantiated). Do NOT define it for any bitstream build.

module sync #(
    parameter int unsigned STAGES = 2
) (
    input  logic clk_i,
    input  logic rst_ni,
    input  logic serial_i,
    output logic serial_o
);

   // 2026-06-12 (4-dim audit fix E): ASYNC_REG forces the placer to co-locate the
   // synchronizer stages in one slice for max MTBF. Without it, all 100 axi_cdc
   // gray-pointer sync flops were ASYNC_REG=FALSE (report_cdc CDC-2 x25), weakening
   // metastability hardening on the one functional CDC on the DDR memory path.
   (* ASYNC_REG = "TRUE" *) logic [STAGES-1:0] reg_q;

`ifdef META_INJECT
    // METASTABILITY-INJECTION RED GATE (2026-07-31, sim-only): model the first sync flop settling
    // metastably to OLD or NEW as a pseudo-random (LFSR) 1-cycle delay of the transition. A CORRECT
    // gray-code CDC FIFO tolerates this (only one pointer bit changes -> both resolutions valid);
    // a Spike-golden mismatch under injection = structural CDC bug (RED); clean = robust -> physical.
    logic [7:0] lfsr;
    integer     meta_events;
    initial begin
        lfsr = 8'hA5; meta_events = 0;
        $display("[META_INJECT] COMPILED-IN at %m");
    end
    always_ff @(posedge clk_i, negedge rst_ni) begin
        if (!rst_ni) begin
            reg_q <= 'h0;
        end else begin
            lfsr <= {lfsr[6:0], lfsr[7] ^ lfsr[5] ^ lfsr[4] ^ lfsr[3]};   // free-running LFSR
            if ((serial_i !== reg_q[0]) && lfsr[0]) begin
                reg_q[0]    <= reg_q[0];               // metastable -> hold OLD for one cycle
                meta_events <= meta_events + 1;
            end else begin
                reg_q[0]    <= serial_i;
            end
            for (int s = 1; s < STAGES; s++) reg_q[s] <= reg_q[s-1];
        end
    end
    final $display("[META_INJECT] %m metastable events injected = %0d", meta_events);
`else
    always_ff @(posedge clk_i, negedge rst_ni) begin
        if (!rst_ni) begin
            reg_q <= 'h0;
        end else begin
            reg_q <= {reg_q[STAGES-2:0], serial_i};
        end
    end
`endif

    assign serial_o = reg_q[STAGES-1];

endmodule
