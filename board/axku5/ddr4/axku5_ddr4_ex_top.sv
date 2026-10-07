// AXKU5 DDR4 bring-up (stage 2): the ddr4_v2_2 AXI example design + board I/O.
//   KEY1      reset (active low on the board, the example's sys_rst is active high)
//   LED1      init_calib_complete
//   LED2      traffic-generator data error (sticky)
//   LED3      boot-mode pass done (TG wrote+read the boot pattern)
//   LED4      ui_clk heartbeat
//   UART 115200: "DDR4 cal=X boot=X prbs=X err=X n=XXXX\r\n" once per second
//   (clocked by the DDR4 ui_clk, 200 MHz at DDR4-1600, so silence = MMCM not running)
module axku5_ddr4_ex_top (
    input  wire        c0_sys_clk_p,
    input  wire        c0_sys_clk_n,
    input  wire        key1_n,
    output wire [3:0]  led,
    output reg         uart_tx,

    output wire        c0_ddr4_act_n,
    output wire [16:0] c0_ddr4_adr,
    output wire [1:0]  c0_ddr4_ba,
    output wire [0:0]  c0_ddr4_bg,
    output wire [0:0]  c0_ddr4_cke,
    output wire [0:0]  c0_ddr4_odt,
    output wire [0:0]  c0_ddr4_cs_n,
    output wire [0:0]  c0_ddr4_ck_t,
    output wire [0:0]  c0_ddr4_ck_c,
    output wire        c0_ddr4_reset_n,
    inout  wire [3:0]  c0_ddr4_dm_dbi_n,
    inout  wire [31:0] c0_ddr4_dq,
    inout  wire [3:0]  c0_ddr4_dqs_t,
    inout  wire [3:0]  c0_ddr4_dqs_c
);
    wire calib, cmp_err, ui_clk, ui_rst, boot_done, prbs_done, mismatch;

    example_top u_ex (
        .sys_rst                (~key1_n),
        .c0_init_calib_complete (calib),
        .c0_data_compare_error  (cmp_err),
        .c0_ui_clk_o            (ui_clk),
        .c0_ui_rst_o            (ui_rst),
        .c0_tg_boot_done_o      (boot_done),
        .c0_tg_prbs_done_o      (prbs_done),
        .c0_tg_mismatch_o       (mismatch),
        .c0_sys_clk_p           (c0_sys_clk_p),
        .c0_sys_clk_n           (c0_sys_clk_n),
        .c0_ddr4_act_n          (c0_ddr4_act_n),
        .c0_ddr4_adr            (c0_ddr4_adr),
        .c0_ddr4_ba             (c0_ddr4_ba),
        .c0_ddr4_bg             (c0_ddr4_bg),
        .c0_ddr4_cke            (c0_ddr4_cke),
        .c0_ddr4_odt            (c0_ddr4_odt),
        .c0_ddr4_cs_n           (c0_ddr4_cs_n),
        .c0_ddr4_ck_t           (c0_ddr4_ck_t),
        .c0_ddr4_ck_c           (c0_ddr4_ck_c),
        .c0_ddr4_reset_n        (c0_ddr4_reset_n),
        .c0_ddr4_dm_dbi_n       (c0_ddr4_dm_dbi_n),
        .c0_ddr4_dq             (c0_ddr4_dq),
        .c0_ddr4_dqs_t          (c0_ddr4_dqs_t),
        .c0_ddr4_dqs_c          (c0_ddr4_dqs_c)
    );

    // ---------------- status (ui_clk domain) ----------------
    reg [1:0] cal_s;
    reg       err_sticky, boot_sticky, prbs_sticky;
    reg [26:0] hb;
    always @(posedge ui_clk) begin
        cal_s <= {cal_s[0], calib};
        hb    <= hb + 27'd1;
        if (ui_rst) begin
            err_sticky  <= 1'b0;
            boot_sticky <= 1'b0;
            prbs_sticky <= 1'b0;
        end else begin
            if (cal_s[1] && (cmp_err || mismatch)) err_sticky <= 1'b1;
            if (boot_done) boot_sticky <= 1'b1;
            if (prbs_done) prbs_sticky <= 1'b1;
        end
    end
    assign led = {hb[26], boot_sticky, err_sticky, cal_s[1]};

    // ---------------- UART TX, 115200 @ 200 MHz ----------------
    localparam integer DIV = 200_000_000 / 115_200;
    localparam integer SEC = 200_000_000;
    reg [10:0] tx_cnt;
    reg [3:0]  tx_bit;
    reg [8:0]  tx_sh;
    reg        tx_busy;
    reg [7:0]  tx_byte;
    reg [27:0] sec_cnt;
    reg [15:0] n, n_snap;
    reg [3:0]  st_snap;                           // {cal, boot, prbs, err}
    reg [5:0]  bidx;                              // 0 = idle, 1..37 chars

    function [7:0] hex(input [3:0] v);
        hex = (v < 4'd10) ? (8'h30 + {4'd0, v}) : (8'h37 + {4'd0, v});
    endfunction
    function [7:0] bit01(input b);
        bit01 = b ? "1" : "0";
    endfunction

    always @(*) begin
        case (bidx)
            6'd1:  tx_byte = "D";   6'd2:  tx_byte = "D";   6'd3:  tx_byte = "R";
            6'd4:  tx_byte = "4";   6'd5:  tx_byte = " ";
            6'd6:  tx_byte = "c";   6'd7:  tx_byte = "a";   6'd8:  tx_byte = "l";
            6'd9:  tx_byte = "=";   6'd10: tx_byte = bit01(st_snap[3]);
            6'd11: tx_byte = " ";
            6'd12: tx_byte = "b";   6'd13: tx_byte = "o";   6'd14: tx_byte = "o";
            6'd15: tx_byte = "t";   6'd16: tx_byte = "=";   6'd17: tx_byte = bit01(st_snap[2]);
            6'd18: tx_byte = " ";
            6'd19: tx_byte = "p";   6'd20: tx_byte = "r";   6'd21: tx_byte = "b";
            6'd22: tx_byte = "s";   6'd23: tx_byte = "=";   6'd24: tx_byte = bit01(st_snap[1]);
            6'd25: tx_byte = " ";
            6'd26: tx_byte = "e";   6'd27: tx_byte = "r";   6'd28: tx_byte = "r";
            6'd29: tx_byte = "=";   6'd30: tx_byte = bit01(st_snap[0]);
            6'd31: tx_byte = " ";
            6'd32: tx_byte = "n";   6'd33: tx_byte = "=";
            6'd34: tx_byte = hex(n_snap[15:12]);
            6'd35: tx_byte = hex(n_snap[11:8]);
            6'd36: tx_byte = hex(n_snap[7:4]);
            6'd37: tx_byte = hex(n_snap[3:0]);
            6'd38: tx_byte = 8'h0D;
            default: tx_byte = 8'h0A;             // 39
        endcase
    end

    always @(posedge ui_clk) begin
        if (sec_cnt == SEC - 1) begin
            sec_cnt <= 28'd0;
            n       <= n + 16'd1;
            if (bidx == 6'd0) begin
                bidx    <= 6'd1;
                n_snap  <= n;
                st_snap <= {cal_s[1], boot_sticky, prbs_sticky, err_sticky};
            end
        end else begin
            sec_cnt <= sec_cnt + 28'd1;
        end

        if (!tx_busy) begin
            uart_tx <= 1'b1;
            if (bidx != 6'd0) begin
                tx_busy <= 1'b1;
                tx_sh   <= {1'b1, tx_byte};
                uart_tx <= 1'b0;
                tx_cnt  <= DIV - 1;
                tx_bit  <= 4'd0;
                bidx    <= (bidx == 6'd39) ? 6'd0 : bidx + 6'd1;
            end
        end else if (tx_cnt != 0) begin
            tx_cnt <= tx_cnt - 11'd1;
        end else begin
            tx_cnt <= DIV - 1;
            if (tx_bit == 4'd9) begin
                tx_busy <= 1'b0;
                uart_tx <= 1'b1;
            end else begin
                uart_tx <= tx_sh[0];
                tx_sh   <= {1'b1, tx_sh[8:1]};
                tx_bit  <= tx_bit + 4'd1;
            end
        end
    end

    initial begin
        uart_tx = 1'b1; tx_busy = 1'b0; bidx = 6'd0; sec_cnt = 28'd0; n = 16'd0;
        err_sticky = 1'b0; boot_sticky = 1'b0; prbs_sticky = 1'b0; hb = 27'd0;
    end
endmodule
