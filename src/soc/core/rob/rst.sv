// register status table 
module rst #(
    parameter ROB_DEPTH = 16
    )(
    input logic clk, 
    input logic reset_n,
    input logic [4:0] rs1_id,
    input logic [4:0] rs2_id,

    // input logic [4:0] rd_id, 
    // input logic valid_id,
    // input logic [$clog2(ROB_DEPTH)-1:0] rob_id_id,
    // input logic reg_write_id,

    input logic [4:0] rd_exe,
    input logic valid_exe,
    input logic [$clog2(ROB_DEPTH)-1:0] rob_id_exe,
    input logic reg_write_exe,

    input logic commit_reg,
    input logic [4:0] commit_rd, 
    input logic [$clog2(ROB_DEPTH)-1:0] commit_rob_id,

    input logic flush_rst,
    input logic [4:0] flush_reg_id,
    input logic [$clog2(ROB_DEPTH)-1:0] flush_rob_id,  // ROB ID of the flushing instruction
    input logic [$clog2(ROB_DEPTH)-1:0] rob_head,      // ROB head for circular age comparison
    input logic trap_flush,  // Full RST reset on trap/exception

    output logic [$clog2(ROB_DEPTH)-1:0] rs1_rob_id,
    output logic [$clog2(ROB_DEPTH)-1:0] rs2_rob_id,
    output logic rs1_valid,
    output logic rs2_valid

`ifdef FWD_GEN_FIX
    ,input  logic [2:0] gen_exe,      // gen of the EXE-stage inserting instruction (ROB query)
    output logic [2:0] rs1_gen,
    output logic [2:0] rs2_gen
`endif
    ); 


    typedef struct packed {
        logic valid;
        logic [$clog2(ROB_DEPTH)-1:0] rob_id;
`ifdef FWD_GEN_FIX
        logic [2:0] gen;              // producer's ROB generation at mapping time
`endif
    } rst_entry_t;

    rst_entry_t rst_entries [31:1]; // 32 integer registers
    integer i;

    logic insert_exe;
    localparam PTR_W = $clog2(ROB_DEPTH);

    assign insert_exe = reg_write_exe && valid_exe && rd_exe;

    // Pre-compute flush distance (explicit width to avoid promotion)
    wire [PTR_W-1:0] flush_dist = flush_rob_id - rob_head;
    
    // RST logic 
`ifdef TRAPRST_PROBE
    // TRAPRST_PROBE (2026-09-24): trap_flush unconditionally marks all 31 RST entries valid
    // ("available from the register file"). That is safe ONLY if no in-flight producer still
    // owes a register write. Count trap_flush events, and how many of them occur while at
    // least one entry is still pending (valid==0) -- i.e. where live producer state is LOST.
    // Standalone always_ff: must NOT sit inside the reset branch (first attempt did, and
    // reported a false 0).
    integer trp_flushes = 0, trp_lossy = 0;
    wire [31:0] trp_pending;
    genvar gk;
    generate for (gk = 1; gk < 32; gk++) begin : trp_pm
        assign trp_pending[gk] = ~rst_entries[gk].valid;
    end endgenerate
    assign trp_pending[0] = 1'b0;
    always_ff @(posedge clk) begin
        if (reset_n && trap_flush) begin
            trp_flushes <= trp_flushes + 1;
            if (|trp_pending) begin
                trp_lossy <= trp_lossy + 1;
                if (trp_lossy < 8)
                    $display("[TRAPRST] trap_flush with %0d PENDING producer(s) mask=%08x",
                             $countones(trp_pending), trp_pending);
            end
        end
    end
    final $display("[TRAPRST] trap_flush events=%0d  WITH-PENDING-PRODUCER=%0d", trp_flushes, trp_lossy);
`endif

    always_ff @(negedge reset_n or posedge clk) begin
        if (!reset_n) begin
            for (i = 1; i < 32; i = i + 1) begin
                rst_entries[i].valid <= 1'b1;
                rst_entries[i].rob_id <= '0;
            end
        end else if (trap_flush) begin
            // On trap/exception: reset ALL RST entries to valid.
            // The pipeline is fully flushed and the ROB is cleared,
            // so all registers are available from the register file.
            for (i = 1; i < 32; i = i + 1) begin
                rst_entries[i].valid <= 1'b1;
            end
        end else begin
            // on new instruction
            if (insert_exe) begin
                rst_entries[rd_exe].valid <= 1'b0;
                rst_entries[rd_exe].rob_id <= rob_id_exe;
`ifdef FWD_GEN_FIX
                rst_entries[rd_exe].gen <= gen_exe;
`endif
            end

            // on commit set valid bit
            if (commit_reg && commit_rd && (rst_entries[commit_rd].rob_id == commit_rob_id) && ~(insert_exe && (rd_exe == commit_rd))) begin
                rst_entries[commit_rd].valid <= 1'b1;
            end

            // On branch redirect: clear RST entries that point to flushed ROB entries.
            // An RST entry is "younger" (flushed) if its rob_id's circular distance from
            // head is greater than flush_rob_id's distance from head.
            if (flush_rst) begin
                for (i = 1; i < 32; i = i + 1) begin
`ifdef RST_FLUSH_INSERT_GUARD
                    // 2026-08-07 FIX (silicon-measured): this branch is LAST in the always_ff, so
                    // its `valid <= 1` OVERRIDES the insert's `valid <= 0` above — and it ranks the
                    // OLD rob_id (NBA: rob_id_exe not visible yet). A register whose producer is
                    // legitimately in flight then reads as "settled in the RF", and the next
                    // consumer gets the PREVIOUS COMMITTED value (an outer frame's s0).
                    // The commit branch above already carries exactly this guard; mirror it.
                    if (!rst_entries[i].valid && !(insert_exe && (i == rd_exe))) begin
`else
                    if (!rst_entries[i].valid) begin
`endif
                        if (PTR_W'(rst_entries[i].rob_id - rob_head) > flush_dist)
                            rst_entries[i].valid <= 1'b1;
                    end
                end
            end

        end
    end

    // read logic
    always_comb begin
        rs1_rob_id = rs1_id ? (insert_exe & (rs1_id == rd_exe) ? rob_id_exe : rst_entries[rs1_id].rob_id) : 'b0; 
        rs1_valid  = rs1_id ? (insert_exe & (rs1_id == rd_exe) ? 1'b0 : rst_entries[rs1_id].valid) : 'b1;
        rs2_rob_id = rs2_id ? (insert_exe & (rs2_id == rd_exe) ? rob_id_exe : rst_entries[rs2_id].rob_id) : 'b0;
        rs2_valid  = rs2_id ? (insert_exe & (rs2_id == rd_exe) ? 1'b0 : rst_entries[rs2_id].valid) : 'b1;
`ifdef FWD_GEN_FIX
        // mirror the same-cycle bypass: an EXE-stage producer's gen comes from the live query
        rs1_gen = (insert_exe & (rs1_id == rd_exe)) ? gen_exe : rst_entries[rs1_id].gen;
        rs2_gen = (insert_exe & (rs2_id == rd_exe)) ? gen_exe : rst_entries[rs2_id].gen;
`endif
    end


    // dump rst enteries 
    `ifdef tracer 
        genvar j;
        generate
          for (j = 1; j < 32; j++) begin : rst_dump
               wire valid_;
                wire [$clog2(ROB_DEPTH)-1:0] rob_id_;
                assign valid_  = rst_entries[j].valid;
                assign rob_id_ = rst_entries[j].rob_id;
            end
        endgenerate
    `endif

endmodule 