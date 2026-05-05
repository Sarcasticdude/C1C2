`timescale 1ns/1ps
`ifndef PD_BUILD

    `ifdef JTAG 
        `ifdef tracer 
            `undef tracer
        `endif
    `endif

    `ifdef tracer 
        `include "tb/pkg.sv"
        `include "tb/tracer_pkg.sv"
        `include "tb/tracer.sv"
    `endif 
    `ifdef JTAG
        `include "tb/SimJTAG.sv"
    `endif
   
    `ifndef VIVADO_SIM
        `define DUT_PATH DUT.soc_inst
    `else 
        `define DUT_PATH DUT
    `endif

    `ifdef POST_SYNTH
     `include "post_synth_route/post_syn.v"   
    `elsif POST_ROUTE
     `include "post_synth_route/post_route.v"   
    `endif

    `define DATA_PATH `DUT_PATH.rv64imac_core_inst.data_path_inst
    `define CTRL_UNIT `DUT_PATH.rv64imac_core_inst.controller_inst

    
    import cvw::*;

    `include "soc/core/shared/BranchPredictorType.vh"
    `include "soc/core/rv64gc/config.vh"
    `include "soc/core/shared/config-shared.vh"
    `include "soc/core/shared/parameter-defs.vh"

    module tb_top;

        logic CLK_PAD;             
        logic RESET_N_PAD;         
        logic O_UART_TX_PAD;        
        logic I_UART_RX_PAD;        
        wire  [63:0] IO_DATA_PAD;  
        logic I_TCK_PAD; 
        logic I_TMS_PAD; 
        logic I_TDI_PAD; 
        logic O_TDO_PAD;
	logic  VDD_LEFT;                // Power
   	logic  VDD_RIGHT;                // Ground
    	logic  VDD_TOP;                // Power
   	logic  VDD_BOTTOM;                // Ground
   	logic  VSS_LEFT;                // Power
    	logic  VSS_RIGHT;                // Ground
    	logic VSS_TOP;                // Power
    	logic  VSS_BOTTOM;                // Ground
    	logic VDDPST_LEFT;             // Power
    	logic VDDPST_RIGHT;            // Ground
    	logic VDDPST_TOP;              // Power
    	logic VDDPST_BOTTOM;           // Ground
    	logic VSSPST_LEFT;             // Ground
    	logic VSSPST_RIGHT;            // Power
    	logic VSSPST_TOP;              // Ground
    	logic VSSPST_BOTTOM;           // Power


        // assign o_flash_mosi = IO_DATA_PAD[8];
        // assign o_flash_sclk = IO_DATA_PAD[10];
        // assign o_flash_cs_n = IO_DATA_PAD[11];   // SHOULD BE DONE CONDITIONALLY
        // assign IO_DATA_PAD[9]    = i_flash_miso; // SHOULD BE DONE CONDITIONALLY


    // `define `DUT_PATH "DUT"
    `ifdef tracer
       parameter DMEM_DEPTH = 2*8*256;
       parameter IMEM_DEPTH = 2*32*256;
    `else // normal simulation
       parameter DMEM_DEPTH = 8*256;
       parameter IMEM_DEPTH = 32*256;
    `endif

        parameter NO_OF_GPIO_PINS = 32;

        // Unified memory: 256KB byte array matching axi_mem_slave_inst
        // Instructions at offset 0x00000 (addr 0x80000000 & 0x3FFFF)
        // Data       at offset 0x20000 (addr 0x80020000 & 0x3FFFF)
        localparam int UNIFIED_MEM_BYTES = 1 << 18;  // 256KB
        localparam int IMEM_OFFSET = 0;               // 0x80000000 & (256K-1)
        localparam int DMEM_OFFSET = 32'h20000;       // 0x80020000 & (256K-1)
        localparam int IMEM_BYTES_TB = 1 << 17;       // 128KB instruction hex
        localparam int DMEM_BYTES_TB = DMEM_DEPTH * 8; // data hex size
        byte unified_mem [0:UNIFIED_MEM_BYTES-1];
        byte initial_imem [0:IMEM_BYTES_TB-1];
        byte initial_dmem [0:DMEM_BYTES_TB-1];
        // GPIO - Leds and Switches
        wire [NO_OF_GPIO_PINS - 1:0] en_gpio;
        reg [NO_OF_GPIO_PINS - 1:0] i_gpio;
        wire [NO_OF_GPIO_PINS - 1:0] o_gpio;
    	logic VDD ;
    	logic VSS ;

    	assign VDD = 1;
    	assign VSS = 0;


        // ================================================//
        //                     DUT Instance                //
        // ================================================//

    `ifdef VIVADO_SIM
        soc_top #(
            .P(P),
            .DMEM_DEPTH(DMEM_DEPTH),
            .IMEM_DEPTH(IMEM_DEPTH)
        ) DUT (
            .clk(CLK_PAD),
            .reset_n(RESET_N_PAD),
            .i_gpio(i_gpio),
            .o_gpio(o_gpio),
            .en_gpio(en_gpio),
            .o_uart1_tx(O_UART_TX_PAD),
            .i_uart1_rx(I_UART_RX_PAD),
            .tck_i(I_TCK_PAD),
            .tdi_i(I_TDI_PAD),
            .tms_i(I_TMS_PAD),
            .tdo_o(O_TDO_PAD)
        );
    `else
        soc_pad_top #(
            .P(P),
            .DMEM_DEPTH(DMEM_DEPTH),
            .IMEM_DEPTH(IMEM_DEPTH)
        ) DUT(
            .*
        );
    `endif

        // `DUT_PATH.DMEM_DEPTH=DMEM_DEPTH;
        // `DUT_PATH.IMEM_DEPTH=IMEM_DEPTH;

        // ================================================//
        //                       JTAG DPI                  //
        // ================================================//
        
    `ifdef JTAG
        SimJTAG sim_jtag_inst (
            .clock    (CLK_PAD),
            .reset    (~RESET_N_PAD),      // active high in SimJTAG
            .enable   (1'b1),
            .init_done(1'b1),
            .jtag_TCK (I_TCK_PAD),
            .jtag_TMS (I_TMS_PAD),
            .jtag_TDI (I_TDI_PAD),
            .jtag_TRSTn(),             // leave unconnected if you don't use TRST
            .srstn    (),              // optional system reset (usually not needed)
            .jtag_TDO_data(O_TDO_PAD),
            .jtag_TDO_driven(1'b1),    // mark TDO always valid
            .exit     ()
        );
    `else 
        assign I_TCK_PAD = 1'b0;
    `endif
    

        // ================================================//
        //                  Tracer Instance                //
        // ================================================//

        `ifdef tracer 
            tracer tracer_inst (
            .clk_i(CLK_PAD),
            .rst_ni(RESET_N_PAD),
            .hart_id_i(1),
            .rvfi_insn_t(`DATA_PATH.rvfi_insn),
            .rvfi_rs1_addr_t(`DATA_PATH.rvfi_rs1_addr),
            .rvfi_rs2_addr_t(`DATA_PATH.rvfi_rs2_addr),
            .rvfi_rs3_addr_t(),
            .rvfi_rs3_rdata_t(),
            .rvfi_mem_rmask(),
            .rvfi_mem_wmask(),
            .rvfi_rs1_rdata_t(`DATA_PATH.rvfi_rs1_rdata),
            .rvfi_rs2_rdata_t(`DATA_PATH.rvfi_rs2_rdata),
            .rvfi_rd_addr_t  (`DATA_PATH.rvfi_rd_addr),
            .rvfi_rd_wdata_t (`DATA_PATH.rvfi_rd_wdata),
            .rvfi_pc_rdata_t (`DATA_PATH.rvfi_pc_rdata),
            .rvfi_pc_wdata_t (`DATA_PATH.rvfi_pc_wdata),
            .rvfi_mem_addr   (`DATA_PATH.rvfi_mem_addr),
            .rvfi_mem_wdata  (`DATA_PATH.rvfi_mem_wdata),
            .rvfi_mem_rdata  (`DATA_PATH.rvfi_mem_rdata),
            .rvfi_valid( (`DATA_PATH.rvfi_valid) && ~&`DATA_PATH.rvfi_pc_rdata[31:12])
            );
        `endif



        // Clock generator 
        initial CLK_PAD = 0;
        always #5 CLK_PAD = ~CLK_PAD;

        // signal geneartion here
        initial begin 
            RESET_N_PAD = 0;
            repeat(2) @(negedge CLK_PAD);
            RESET_N_PAD = 1; // dropping reset after two CLK_PAD cycles
        end



    initial begin
            `ifdef USE_SRAM
                $readmemh("tb/inst_formatted.hex", `DUT_PATH.rv64imac_core_inst.u_icache.u_mem.mem);
                $readmemh("tb/data_formatted.hex", `DUT_PATH.rv64imac_core_inst.data_path_inst.dcache_inst.u_mem.mem);
            `elsif VCS_SIM
                // Load hex files into temporary arrays
                $readmemh("tb/inst_formatted.hex", initial_imem);
                $readmemh("tb/data_formatted.hex", initial_dmem);
                // Zero-initialize unified memory
                foreach (unified_mem[i]) unified_mem[i] = 0;
                // Copy instructions at offset 0x00000
                for (int i = 0; i < IMEM_BYTES_TB; i++)
                    unified_mem[IMEM_OFFSET + i] = initial_imem[i];
                // Copy data at offset 0x20000
                for (int i = 0; i < DMEM_BYTES_TB; i++)
                    unified_mem[DMEM_OFFSET + i] = initial_dmem[i];
                // Force unified memory into the single axi_mem_slave
                force `DUT_PATH.axi_mem_slave_inst.mem = unified_mem;
                #1;
                release `DUT_PATH.axi_mem_slave_inst.mem;         
            `else 
                // Load hex files into temporary arrays
                $readmemh("tb/inst_formatted.hex", initial_imem);
                $readmemh("tb/data_formatted.hex", initial_dmem);
                // Zero-initialize unified memory
                foreach (unified_mem[i]) unified_mem[i] = 0;
                // Copy instructions at offset 0x00000
                for (int i = 0; i < IMEM_BYTES_TB; i++)
                    unified_mem[IMEM_OFFSET + i] = initial_imem[i];
                // Copy data at offset 0x20000
                for (int i = 0; i < DMEM_BYTES_TB; i++)
                    unified_mem[DMEM_OFFSET + i] = initial_dmem[i];
                // Copy unified memory into the axi_mem_slave (element-by-element for Verilator compatibility)
                for (int i = 0; i < UNIFIED_MEM_BYTES; i++)
                    `DUT_PATH.axi_mem_slave_inst.mem[i] = unified_mem[i];
                `ifdef SIM_DEBUG
                for (int a = 0; a < 55; a++)
                begin
                    $display("MEM[%d] = %h", a, unified_mem[a]);
                end
                `endif
            `endif
    end 


    initial begin 
        `ifdef tracer
            begin
                integer cycle_count;
                `ifdef SIM_DEBUG
                logic trap_prev;
                integer trap_countdown;
                integer stall_cycles;      // cycles since last commit
                integer stall_print_next;  // next cycle to print stall debug
                `endif
                cycle_count = 0;
                `ifdef SIM_DEBUG
                trap_prev = 0;
                trap_countdown = 0;
                stall_cycles = 0;
                stall_print_next = 0;
                `endif
                while (cycle_count < 3000000) begin
                    @(posedge CLK_PAD);
                    cycle_count = cycle_count + 1;
                    `ifdef SIM_DEBUG
                    // Debug: monitor exception/trap signals
                    if (`DATA_PATH.exception_mem)
                        $display("DBG @%0t cyc=%0d: exception_mem! code=%0d pc=%h rob_id=%0d | entry_pc=%h entry_valid=%b entry_exc=%b",
                            $time, cycle_count, `DATA_PATH.e_code_mem, `DATA_PATH.current_pc_mem, `DATA_PATH.rob_id_mem,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_id_mem].pc,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_id_mem].valid,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_id_mem].exception);
                    if (`DATA_PATH.commit_exception)
                        $display("DBG @%0t cyc=%0d: commit_exception! code=%0d pc=%h rob_head_pc=%h commit_mtval=%h", $time, cycle_count, `DATA_PATH.commit_exception_code, `DATA_PATH.commit_exception_pc, `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].pc, `DATA_PATH.commit_mtval);
                    if (`DATA_PATH.trap)
                        $display("DBG @%0t cyc=%0d: TRAP fired! trap_pc=%h tvec=%h cinst_pc=%h", $time, cycle_count, `DATA_PATH.trap_pc, `DATA_PATH.tvec, `DATA_PATH.commit_exception_pc);
                    // Print ROB state for 10 cycles after trap
                    if (`DATA_PATH.trap) trap_countdown = 10;
                    if (trap_countdown > 0) begin
                        $display("DBG @%0t cyc=%0d: POST-TRAP[%0d] mepc=%h fetch_pc=%h | rob h=%0d t=%0d n=%0d full=%b empty=%b | head_v=%b head_c=%b head_e=%b | trap=%b no_jump=%b",
                            $time, cycle_count, trap_countdown,
                            `DATA_PATH.csr_file_inst.mepc_reg, `DATA_PATH.current_pc_if,
                            `DATA_PATH.rob_inst.head, `DATA_PATH.rob_inst.tail, `DATA_PATH.rob_inst.num_entries,
                            `DATA_PATH.rob_stall, `DATA_PATH.rob_empty,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].valid,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].complete,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].exception,
                            `DATA_PATH.trap, `DATA_PATH.no_jump);
                        trap_countdown = trap_countdown - 1;
                    end
                    trap_prev = `DATA_PATH.trap;
                    // Track comp_q enqueue/dequeue
                    if (`DATA_PATH.lsu_inst.store_unit_inst.do_enq)
                        $display("ST_ENQ @cyc=%0d: comp_cnt=%0d->%0d rob_id=%0d pc_mem=%h rob_valid=%b rob_is_store=%b rob_head=%0d rob_n=%0d flush_stale=%b",
                            cycle_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count + 1,
                            `DATA_PATH.lsu_inst.store_unit_inst.st_rob_id_i,
                            `DATA_PATH.current_pc_mem,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.lsu_inst.store_unit_inst.st_rob_id_i].valid,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.lsu_inst.store_unit_inst.st_rob_id_i].is_store,
                            `DATA_PATH.rob_inst.head,
                            `DATA_PATH.rob_inst.num_entries,
                            `DATA_PATH.flush_stale_mem);
                    if (`DATA_PATH.lsu_inst.store_unit_inst.do_commit_move)
                        $display("ST_COMMIT @cyc=%0d: comp_cnt=%0d->%0d rob_id=%0d",
                            cycle_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count - 1,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_q_head_rob_id);
                    // Track flush events on comp_q
                    if (`DATA_PATH.lsu_inst.store_unit_inst.flush_i && `DATA_PATH.lsu_inst.store_unit_inst.comp_count > 0)
                        $display("COMP_FLUSH @cyc=%0d: flush_i=%b trap_i=%b comp_cnt=%0d flush_cnt=%0d flush_rob_id=%0d rob_head=%0d",
                            cycle_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.flush_i,
                            `DATA_PATH.lsu_inst.store_unit_inst.trap_i,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_flush_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.flush_rob_id_i,
                            `DATA_PATH.lsu_inst.store_unit_inst.rob_head_i);
                    // Track ROB flush events
                    if ((`DATA_PATH.rob_inst.flush_rst || `DATA_PATH.trap) && `DATA_PATH.rob_inst.num_entries > 0)
                        $display("ROB_FLUSH @cyc=%0d: flush_rst=%b trap=%b rob_n=%0d rob_head=%0d rob_tail=%0d rob_id_mem=%0d comp_cnt=%0d",
                            cycle_count,
                            `DATA_PATH.rob_inst.flush_rst,
                            `DATA_PATH.trap,
                            `DATA_PATH.rob_inst.num_entries,
                            `DATA_PATH.rob_inst.head,
                            `DATA_PATH.rob_inst.tail,
                            `DATA_PATH.rob_id_mem,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count);
                    // Track ROB commit events when comp_q is non-empty OR store is committed
                    if (`DATA_PATH.rob_inst.commit && (`DATA_PATH.lsu_inst.store_unit_inst.comp_count > 0 || `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].is_store || cycle_count > 36550))
                        $display("ROB_CMT @cyc=%0d: head=%0d is_store=%b commit_store=%b complete=%b exception=%b comp_cnt=%0d comp_head_rob=%0d rob_n=%0d",
                            cycle_count,
                            `DATA_PATH.rob_inst.head,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].is_store,
                            `DATA_PATH.rob_inst.commit_store,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].complete,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].exception,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_q[`DATA_PATH.lsu_inst.store_unit_inst.comp_head_ptr].rob_id,
                            `DATA_PATH.rob_inst.num_entries);
                    // Track exact cycle ROB goes empty while comp_q is non-empty
                    if (`DATA_PATH.rob_inst.num_entries == 0 && `DATA_PATH.lsu_inst.store_unit_inst.comp_count > 0)
                        $display("ROB_EMPTY_COMPQ @cyc=%0d: comp_cnt=%0d flush_rst=%b trap=%b commit=%b",
                            cycle_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            `DATA_PATH.rob_inst.flush_rst,
                            `DATA_PATH.trap,
                            `DATA_PATH.rob_inst.commit);
                    // Track ROB transitioning to empty (num_entries goes 1->0)
                    if (`DATA_PATH.rob_inst.num_entries == 1 && (`DATA_PATH.rob_inst.commit || `DATA_PATH.trap))
                        $display("ROB_GOING_EMPTY @cyc=%0d: head=%0d is_store=%b complete=%b exception=%b commit=%b commit_store=%b trap=%b flush_rst=%b lsu_comp=%b comp_cnt=%0d",
                            cycle_count,
                            `DATA_PATH.rob_inst.head,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].is_store,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].complete,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].exception,
                            `DATA_PATH.rob_inst.commit,
                            `DATA_PATH.rob_inst.commit_store,
                            `DATA_PATH.trap,
                            `DATA_PATH.rob_inst.flush_rst,
                            `DATA_PATH.lsu_inst.lsu_st_comp_valid_o,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count);
                    // Track flush_stale_mem transitions
                    if (`DATA_PATH.flush_stale_mem && `DATA_PATH.lsu_inst.mem_write_i == 0 && `DATA_PATH.mem_write_req_mem)
                        $display("FLUSH_STALE_BLOCKED @cyc=%0d: pc_mem=%h rob_id=%0d",
                            cycle_count, `DATA_PATH.current_pc_mem, `DATA_PATH.rob_id_mem);
                    // Track ROB becoming empty
                    if (`DATA_PATH.rob_inst.num_entries == 0 && stall_cycles == 0)
                        $display("ROB_EMPTY @cyc=%0d: comp_cnt=%0d flush_rst=%b trap=%b pc_sel_mem=%b exception_mem=%b pc_mem=%h",
                            cycle_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            `DATA_PATH.rob_inst.flush_rst,
                            `DATA_PATH.trap,
                            `DATA_PATH.rob_inst.pc_sel_mem,
                            `DATA_PATH.rob_inst.exception_mem,
                            `DATA_PATH.current_pc_mem);
                    // Detailed per-cycle debug around the critical time window
                    if (cycle_count >= 12390 && cycle_count <= 12550)
                        $display("CYC %0d: head=%0d tail=%0d n=%0d | pc_id=%h pc_mem=%h | flush_rst=%b pc_sel=%b exc=%b trap=%b trap_flush=%b sfence=%b fencei=%b | commit=%b rob_stall_id=%b rob_read_stall=%b | if_id_en=%b id_exe_en=%b exe_mem_en=%b",
                            cycle_count,
                            `DATA_PATH.rob_inst.head, `DATA_PATH.rob_inst.tail, `DATA_PATH.rob_inst.num_entries,
                            `DATA_PATH.current_pc_id, `DATA_PATH.current_pc_mem,
                            `DATA_PATH.flush_rst, `DATA_PATH.pc_sel_mem,
                            `DATA_PATH.exception_mem, `DATA_PATH.trap, `DATA_PATH.rob_inst.trap_flush,
                            `DATA_PATH.sfencevmaM, `DATA_PATH.fenceiM,
                            `DATA_PATH.rob_inst.commit,
                            `DATA_PATH.rob_stall_id, `DATA_PATH.rob_read_stall,
                            `DATA_PATH.if_id_reg_en, `DATA_PATH.id_exe_reg_en, `DATA_PATH.exe_mem_reg_en);
                    // LSU stall transition debug: print first cycle only
                    if (`DATA_PATH.lsu_stall && stall_cycles == 0)
                        $display("LSU_STALL_START @cyc=%0d: mem_write_i=%b st_ready=%b comp_cnt=%0d rob_n=%0d trap=%b pc_mem=%h",
                            cycle_count,
                            `DATA_PATH.lsu_inst.mem_write_i,
                            `DATA_PATH.lsu_inst.st_ready,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            `DATA_PATH.rob_inst.num_entries,
                            `DATA_PATH.trap,
                            `DATA_PATH.current_pc_mem);
                    // Track stall: count cycles since last ROB commit
                    if (`DATA_PATH.rob_inst.commit) begin
                        stall_cycles = 0;
                        stall_print_next = 0;
                    end else begin
                        stall_cycles = stall_cycles + 1;
                    end
                    // Print stall diagnosis when stalled >100 cycles without commit
                    if (stall_cycles > 100 && cycle_count >= stall_print_next) begin
                        $display("STALL @cyc=%0d stall_for=%0d: if_id=%b rob_empty=%b rob_n=%0d fetch_pc=%h | lsu=%b mul=%b div=%b icache=%b atomic=%b rob_stall_id=%b load_haz=%b exception_inflight=%b",
                            cycle_count, stall_cycles,
                            `DATA_PATH.if_id_reg_en,
                            `DATA_PATH.rob_empty,
                            `DATA_PATH.rob_inst.num_entries,
                            `DATA_PATH.current_pc_if,
                            `DATA_PATH.lsu_stall,
                            `CTRL_UNIT.mul_hazard,
                            `CTRL_UNIT.div_hazard,
                            `CTRL_UNIT.icache_stall,
                            `DATA_PATH.atomic_unit_stall,
                            `DATA_PATH.rob_stall_id,
                            `DATA_PATH.load_hazard,
                            `DATA_PATH.exception_inflight);
                        // Detailed LSU stall breakdown
                        if (`DATA_PATH.lsu_stall)
                            $display("  LSU_DETAIL: mem_read_i=%b ld_ready=%b mem_write_i=%b st_ready=%b amo_active=%b amo_at_head=%b ld_has_entry=%b | ld_in_prog=%b st_in_prog=%b comm_empty=%b amo_state=%0d | ld_full=%b txn_in_prog=%b mem_to_reg=%b st_comp_full=%b",
                                `DATA_PATH.lsu_inst.mem_read_i,
                                `DATA_PATH.lsu_inst.ld_ready,
                                `DATA_PATH.lsu_inst.mem_write_i,
                                `DATA_PATH.lsu_inst.st_ready,
                                `DATA_PATH.lsu_inst.amo_active,
                                `DATA_PATH.lsu_inst.ld_is_amo,
                                `DATA_PATH.lsu_inst.ld_has_entry,
                                `DATA_PATH.lsu_inst.load_in_progress,
                                `DATA_PATH.lsu_inst.store_in_progress,
                                `DATA_PATH.lsu_inst.lsu_controller_inst.comm_empty_i,
                                `DATA_PATH.lsu_inst.lsu_controller_inst.amo_state,
                                `DATA_PATH.lsu_inst.load_unit_inst.full_o,
                                `DATA_PATH.lsu_inst.lsu_controller_inst.transaction_in_progress,
                                `DATA_PATH.mem_to_reg_req_mem,
                                `DATA_PATH.lsu_inst.store_unit_inst.comp_full);
                        // Bypass/direct_valid debug moved to tb_mig_top.sv (actual simulation top)
                        // Show stuck ROB head entries when rob_stall_id && !rob_full
                        if (`DATA_PATH.rob_stall_id && !`DATA_PATH.rob_stall) begin
                            for (int ri = 0; ri < 3; ri++) begin
                                automatic int idx = (`DATA_PATH.rob_inst.head + ri) % 64;
                                $display("  ROB_STUCK[%0d] id=%0d: valid=%b complete=%b is_store=%b exception=%b pc=%h",
                                    ri, idx,
                                    `DATA_PATH.rob_inst.rob_entries[idx].valid,
                                    `DATA_PATH.rob_inst.rob_entries[idx].complete,
                                    `DATA_PATH.rob_inst.rob_entries[idx].is_store,
                                    `DATA_PATH.rob_inst.rob_entries[idx].exception,
                                    `DATA_PATH.rob_inst.rob_entries[idx].pc);
                            end
                            $display("  CSR_STALL: csr_inst_id=%b rob_empty=%b rob_read_stall=%b",
                                `DATA_PATH.csr_inst_id, `DATA_PATH.rob_empty, `DATA_PATH.rob_read_stall);
                            $display("  STORE_UNIT: comp_cnt=%0d comm_cnt=%0d lsu_rob_id=%0d lsu_st_comp_valid=%b commit_store=%b",
                                `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                                `DATA_PATH.lsu_inst.store_unit_inst.comm_count,
                                `DATA_PATH.lsu_inst.lsu_rob_id_o,
                                `DATA_PATH.lsu_inst.lsu_st_comp_valid_o,
                                `DATA_PATH.commit_store);
                        end
                        stall_print_next = cycle_count + 10000;
                    end
                    // Track ROB state around exception
                    if (`DATA_PATH.exception_mem || `DATA_PATH.commit_exception || `DATA_PATH.trap)
                        $display("DBG cyc=%0d: rob head=%0d tail=%0d entries=%0d rob_full=%b | head_valid=%b head_complete=%b head_exception=%b | dont_trap=%b no_jump=%b",
                            cycle_count,
                            `DATA_PATH.rob_inst.head, `DATA_PATH.rob_inst.tail, `DATA_PATH.rob_inst.num_entries,
                            `DATA_PATH.rob_stall,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].valid,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].complete,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].exception,
                            `DATA_PATH.dont_trap, `DATA_PATH.no_jump);

                    // Detect stale mul/div completions that are now blocked
                    if (`DATA_PATH.rob_inst.mul_complete &&
                        !((((`DATA_PATH.rob_inst.mul_rob_id - `DATA_PATH.rob_inst.head) < `DATA_PATH.rob_inst.num_entries) &&
                           `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.mul_rob_id].valid &&
                           !`DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.mul_rob_id].complete)))
                        $display("STALE_MUL_BLOCKED @cyc=%0d: mul_rob_id=%0d head=%0d tail=%0d entries=%0d valid=%b complete=%b",
                            cycle_count, `DATA_PATH.rob_inst.mul_rob_id,
                            `DATA_PATH.rob_inst.head, `DATA_PATH.rob_inst.tail, `DATA_PATH.rob_inst.num_entries,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.mul_rob_id].valid,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.mul_rob_id].complete);
                    if (`DATA_PATH.rob_inst.div_complete &&
                        !((((`DATA_PATH.rob_inst.div_rob_id - `DATA_PATH.rob_inst.head) < `DATA_PATH.rob_inst.num_entries) &&
                           `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.div_rob_id].valid &&
                           !`DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.div_rob_id].complete)))
                        $display("STALE_DIV_BLOCKED @cyc=%0d: div_rob_id=%0d head=%0d tail=%0d entries=%0d valid=%b complete=%b",
                            cycle_count, `DATA_PATH.rob_inst.div_rob_id,
                            `DATA_PATH.rob_inst.head, `DATA_PATH.rob_inst.tail, `DATA_PATH.rob_inst.num_entries,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.div_rob_id].valid,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.div_rob_id].complete);
                    `endif // SIM_DEBUG
                `ifdef POST_SYNTH
                    if (`DATA_PATH.exe_mem_bus_o_ecall_)
                        cycle_count = 3000000; // break
                `else
                    if (`DATA_PATH.commit_exception_code == 5'd11)
                        cycle_count = 3000000; // break
                `endif
                end
            end
        `elsif VIVADO_SIM
            repeat(100) @(posedge CLK_PAD);  
        `else 
            repeat(2500) @(posedge CLK_PAD);  
        `endif
        `ifdef SIM_DEBUG
        for(int i = 0; i < 100; i = i+1) begin
                `ifdef USE_SRAM
                    $display("dmem[%02d] => %8h <=> %8h <= imem[%02d] ", i, `DUT_PATH.data_mem_inst.tsmc_8k_inst.u0.mem_core_array[i], `DUT_PATH.inst_mem_inst.tsmc_32k_inst.u0.mem_core_array[i], i);
                `else
                    $display("dmem[%02d] => %8h <=> %8h <= imem[%02d] ", i, `DUT_PATH.axi_mem_slave_inst.mem[DMEM_OFFSET + i], `DUT_PATH.axi_mem_slave_inst.mem[i], i);
                `endif
        end
#10;
        for(int i = 0; i<32; i = i+1) begin
            $display("reg_file[%02d] = %03d", i, `DATA_PATH.reg_file_inst.reg_file[i]);
        end
        `endif // SIM_DEBUG
        `ifndef JTAG
            $finish;
        `endif
    end
    initial begin
        `ifdef VCS_SIM    
            $dumpfile("waveform.vcd");
            $dumpvars(0, DUT.soc_inst.rv64imac_core_inst);
        `endif 
    end

`ifdef JTAG_TEST
    initial begin 
     forever begin @(posedge CLK_PAD);
            force `DUT_PATH.rv32i_core_inst.u_core_dbg_fsm.debug_step = 1;
                if(`DUT_PATH.rv32i_core_inst.u_core_dbg_fsm.core_halted_o) begin 
                    force `DUT_PATH.rv32i_core_inst.u_core_dbg_fsm.dbg_resumereq_i = 1;   
                    @(posedge CLK_PAD);        
                    force `DUT_PATH.rv32i_core_inst.u_core_dbg_fsm.dbg_resumereq_i = 0; 
                end  
     end
    end
    initial begin 
        repeat(10) @(posedge CLK_PAD);
//        force `DUT_PATH.rv32i_core_inst.data_path_inst.csr_file_inst.mip_reg[7] = 1'b1;
//        force `DUT_PATH.rv32i_core_inst.data_path_inst.csr_file_inst.mie_reg[7] = 1'b1;
//        force `DUT_PATH.rv32i_core_inst.data_path_inst.csr_file_inst.mstatus_reg[3]  = 1'b1;
    end
`endif


initial begin 
    i_gpio[9] = 'b1;
    // forever @(posedge CLK_PAD) begin 
    //    i_gpio[9]  = ~i_gpio[9];
    // end
end


logic [7:0] byte_received;
logic clk;

assign clk = CLK_PAD;

`ifdef UART_SIM
    // bit ready; // start with ready = 0
    // byte [1:0] length;
    // initial begin 
    //     repeat(10000) @(posedge clk);
    //     while(~ready) begin 
    //         uart_send_byte(8'h43);
    //         fork 
    //             begin uart_get_byte(byte_received); end
    //             begin repeat(50000) @(posedge clk); end // wait for 1ms if not recieved the byte try again
    //         join_any
    //         if (byte_received == 8'h43) ready = 1;
    //     end
    //     // 2 SEND THE UPLOAD COMMAND
    //     uart_send_byte(8'h55);
  assign i_gpio[31] = 1;
  logic [31:0] word_data[6];  // 4 bytes per entry
    initial begin 
        uart_rx = 1;
        repeat(10000) @(posedge clk)
        $readmemh("/home/it/RivRtos/src/tb/blinky/inst.hex", word_data);
        uart_upload("/home/it/RivRtos/src/tb/blinky/inst.hex", 32'h80000000);
    end
    // integer i;
    // initial  begin 
    //     force  `DUT_PATH.uart16550_0.regs.lsr0r = 1'b1; 
    //     @(posedge(~`DUT_PATH.uart16550_0.regs.dlab & (`DUT_PATH.uart16550_0.regs.wb_addr_i == 0) & `DUT_PATH.uart16550_0.regs.wb_re_i == 0 ));
    //     force `DUT_PATH.uart16550_0.regs.wb_dat_o = 8'h55;
    //     @(posedge(~`DUT_PATH.uart16550_0.regs.dlab & (`DUT_PATH.uart16550_0.regs.wb_addr_i == 0) & `DUT_PATH.uart16550_0.regs.wb_re_i == 0 ));
    //     force `DUT_PATH.uart16550_0.regs.wb_dat_o = 8'h10;
    //     @(posedge(~`DUT_PATH.uart16550_0.regs.dlab & (`DUT_PATH.uart16550_0.regs.wb_addr_i == 0) & `DUT_PATH.uart16550_0.regs.wb_re_i == 0 ));
    //     force `DUT_PATH.uart16550_0.regs.wb_dat_o = 8'h0;
    //     repeat(8'h10) begin 
    //         @(posedge(~`DUT_PATH.uart16550_0.regs.dlab & (`DUT_PATH.uart16550_0.regs.wb_addr_i == 0) & `DUT_PATH.uart16550_0.regs.wb_re_i == 0 ));
    //         force `DUT_PATH.uart16550_0.regs.wb_dat_o = i;
    //         i++;
    //     end
    // end
`endif

// logic to pack the signals of the synthesized design for easy readability in waveform 
`ifdef POST_SYNTH
   logic [0:31] current_pc_mem;
    assign current_pc_mem = {
        `DATA_PATH.exe_mem_bus_o_current_pc__0_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__1_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__2_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__3_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__4_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__5_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__6_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__7_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__8_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__9_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__10_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__11_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__12_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__13_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__14_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__15_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__16_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__17_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__18_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__19_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__20_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__21_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__22_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__23_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__24_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__25_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__26_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__27_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__28_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__29_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__30_ ,
        `DATA_PATH.exe_mem_bus_o_current_pc__31_
    };
`endif


    // ================================================//
    //             s25fl128s flash model               //
    // ================================================//
    `ifndef VIVADO_SIM
    // Instantiate the flash model
    s25fl128s u_flash (
        .SI      (SI),
        .SO      (SO),
        .SCK     (SCK),
        .CSNeg   (CSNeg),
        .RSTNeg  (RSTNeg),
        .WPNeg   (WPNeg),
        .HOLDNeg (HOLDNeg)
    );
    `endif


    core_logger core_logger_inst (
    .clk          (CLK_PAD),
    .rst_n        (RESET_N_PAD),
    .write_wb     (`DATA_PATH.reg_write_wb),
    .valid_wb     (`DATA_PATH.inst_valid_wb),
    .reg_wdata_wb (`DATA_PATH.reg_wdata_wb)
    );




`ifdef UART_SIM

    logic uart_rx, uart_tx;

    bit reading_rx;

    task automatic uart_send_byte(input byte tx_data);
    time bit_time = 4320ns;    // Safer bit time than 8680ns
    time stop_bit_time = 4320ns; // Slightly longer stop bit for margin
    int i;

    // Ensure line is idle high before sending
    #(bit_time * 2);  // Wait 2 bit times before sending
    // Start bit (0)
    uart_rx = 0;
    #(bit_time);

    // Data bits (LSB first)
    for (i = 0; i < 8; i++) begin
        uart_rx = tx_data[i];
        #(bit_time);
    end

    // Stop bit (1) - make it slightly longer than 1 bit time
    uart_rx = 1;
    fork 
        #(stop_bit_time);
    join_none
    endtask

    task automatic uart_get_byte(output byte rx_data);
    time bit_time = 4320ns;
    int i;
    reading_rx = 1; #1ns; reading_rx = 0;
    // Wait for start bit (falling edge)
    @(negedge uart_tx);

    // Wait half-bit to center on first data bit
    #(bit_time / 2);
    reading_rx = 1; #1ns; reading_rx = 0;

    rx_data = 0;

    // Sample 8 data bits (LSB first)
    for (i = 0; i < 8; i++) begin
        #(bit_time);            // Wait full bit time
        rx_data[i] = uart_tx;   // Sample bit
        reading_rx = 1; #1ns; reading_rx = 0;
    end

    // Wait for stop bit
    #(bit_time);
    reading_rx = 1; #1ns; reading_rx = 0;
    endtask



task automatic uart_upload(input string hex_file, input logic [31:0] base_addr);
  byte flat_data[$];           // Flattened to 1 byte per entry
  byte status;
  int i;
  int payload_len;
  int unsigned s1 = 1, s2 = 0;
  int unsigned checksum;

  // Step 1: Load and flatten
  for (i = 0; i < 24; i++) begin
    flat_data.push_back(word_data[i][7:0]);
    flat_data.push_back(word_data[i][15:8]);
    flat_data.push_back(word_data[i][23:16]);
    flat_data.push_back(word_data[i][31:24]);
  end

  payload_len = 24;

  // Step 2: Handshake
  uart_send_byte(8'h43);  // 'C'
  uart_get_byte(status);
  if (status !== 8'h43) $display("Handshake failed! %h", status);

  // Step 3: CMD_START + CMD_UPLOAD
  uart_send_byte(8'h53);  // 'S'
  uart_send_byte(8'h55);  // CMD_UPLOAD

  // Step 4: Address
  uart_send_byte(base_addr[31:24]);
  uart_send_byte(base_addr[23:16]);
  uart_send_byte(base_addr[15:8]);
  uart_send_byte(base_addr[7:0]);

  // Step 5: Length (2 bytes, big endian)
  uart_send_byte(payload_len[7:0]);
  uart_send_byte(payload_len[15:8]);

  // Step 6: Payload
  for (i = 0; i < payload_len; i++)
    uart_send_byte(flat_data[i]);

  // Step 7: Adler32 Checksum
  foreach (flat_data[i]) begin
    s1 = (s1 + flat_data[i]) % 65521;
    s2 = (s2 + s1) % 65521;
  end
  checksum = (s2 << 16) | s1;
  uart_send_byte(checksum[7:0]);
  uart_send_byte(checksum[15:8]);
  uart_send_byte(checksum[23:16]);
  uart_send_byte(checksum[31:24]);

  // Step 8: Response
  uart_get_byte(status);
  if (status == 8'h4F)
    $display("UPLOAD to %08x successful", base_addr);
  else if (status == 8'h4E)
    $display("UPLOAD to %08x failed - checksum mismatch", base_addr);
  else
    $fatal("Unexpected response: %02x", status);
endtask


    assign I_UART_RX_PAD = uart_rx;
    assign uart_tx       = O_UART_TX_PAD; 

`endif

    endmodule



`endif