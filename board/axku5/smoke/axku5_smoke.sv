// AXKU5 board smoke test (stage 1 of the Concordia-2 port).
// Proves: JTAG programming, the 200 MHz DDR4-bank clock (K22/K23), the
// bank-87 LED/KEY IOSTANDARD, and the CP2102 UART pin directions.
//   LED1     heartbeat (~1.5 Hz)
//   LED2..4  lit while KEY2..4 are held (keys are active low)
//   UART     115200 8N1: "AXKU5 n=XXXX k=X\r\n" once per second,
//            and every received byte is echoed back upper-cased.
//   KEY1     resets the banner counter.
module axku5_smoke (
    input  wire       c0_sys_clk_p,
    input  wire       c0_sys_clk_n,
    input  wire [3:0] key_n,
    output wire [3:0] led,
    input  wire       uart_rx,
    output reg        uart_tx
);
    localparam integer CLK_HZ = 200_000_000;
    localparam integer BAUD   = 115_200;
    localparam integer DIV    = CLK_HZ / BAUD;    // 1736
    localparam integer SEC    = CLK_HZ;

    wire clk_ibuf, clk;
    IBUFDS u_ibufds (.I(c0_sys_clk_p), .IB(c0_sys_clk_n), .O(clk_ibuf));
    BUFG   u_bufg   (.I(clk_ibuf), .O(clk));

    // ---------------- power-on reset ----------------
    reg [7:0] por = 8'd0;
    wire rst = ~por[7];
    always @(posedge clk) if (!por[7]) por <= por + 8'd1;

    // ---------------- input synchronisers ----------------
    reg [3:0] key_s1, key_s2;
    reg       rx_s1, rx_s2;
    always @(posedge clk) begin
        key_s1 <= ~key_n;  key_s2 <= key_s1;      // 1 = pressed
        rx_s1  <= uart_rx; rx_s2  <= rx_s1;
    end

    // ---------------- LEDs ----------------
    reg [26:0] hb;
    always @(posedge clk) hb <= hb + 27'd1;
    assign led = {key_s2[3:1], hb[26]};

    // ---------------- UART RX (mid-bit sampling) ----------------
    reg [10:0] rx_cnt;
    reg [3:0]  rx_bit;
    reg [7:0]  rx_sh;
    reg        rx_busy, rx_valid;
    reg [7:0]  rx_data;
    always @(posedge clk) begin
        rx_valid <= 1'b0;
        if (rst) begin
            rx_busy <= 1'b0;
        end else if (!rx_busy) begin
            if (!rx_s2) begin                     // start bit edge
                rx_busy <= 1'b1;
                rx_cnt  <= DIV/2;
                rx_bit  <= 4'd0;
            end
        end else if (rx_cnt != 0) begin
            rx_cnt <= rx_cnt - 11'd1;
        end else begin
            rx_cnt <= DIV - 1;
            rx_bit <= rx_bit + 4'd1;
            if (rx_bit == 4'd0) begin
                if (rx_s2) rx_busy <= 1'b0;       // false start
            end else if (rx_bit <= 4'd8) begin
                rx_sh <= {rx_s2, rx_sh[7:1]};
            end else begin                        // stop bit
                rx_busy <= 1'b0;
                if (rx_s2) begin
                    rx_valid <= 1'b1;
                    rx_data  <= rx_sh;
                end
            end
        end
    end

    // ---------------- UART TX ----------------
    reg [10:0] tx_cnt;
    reg [3:0]  tx_bit;
    reg [8:0]  tx_sh;
    reg        tx_busy;
    reg        tx_go;
    reg [7:0]  tx_byte;
    always @(posedge clk) begin
        if (rst) begin
            uart_tx <= 1'b1;
            tx_busy <= 1'b0;
        end else if (!tx_busy) begin
            uart_tx <= 1'b1;
            if (tx_go) begin
                tx_busy <= 1'b1;
                tx_sh   <= {1'b1, tx_byte};
                uart_tx <= 1'b0;                  // start bit
                tx_cnt  <= DIV - 1;
                tx_bit  <= 4'd0;
            end
        end else if (tx_cnt != 0) begin
            tx_cnt <= tx_cnt - 11'd1;
        end else begin
            tx_cnt <= DIV - 1;
            if (tx_bit == 4'd9) begin
                tx_busy <= 1'b0;                  // stop bit done
                uart_tx <= 1'b1;
            end else begin
                uart_tx <= tx_sh[0];
                tx_sh   <= {1'b1, tx_sh[8:1]};
                tx_bit  <= tx_bit + 4'd1;
            end
        end
    end

    // ---------------- banner + echo arbiter ----------------
    function [7:0] hex(input [3:0] v);
        hex = (v < 4'd10) ? (8'h30 + v) : (8'h41 + v - 4'd10);
    endfunction

    reg [27:0] sec_cnt;
    reg [15:0] n;
    reg        echo_pend;
    reg [7:0]  echo_byte;
    reg [4:0]  bidx;                              // 0 = idle, 1..18 banner chars
    reg [15:0] n_snap;
    reg [3:0]  k_snap;

    always @(*) begin
        case (bidx)
            5'd1:  tx_byte = "A";
            5'd2:  tx_byte = "X";
            5'd3:  tx_byte = "K";
            5'd4:  tx_byte = "U";
            5'd5:  tx_byte = "5";
            5'd6:  tx_byte = " ";
            5'd7:  tx_byte = "n";
            5'd8:  tx_byte = "=";
            5'd9:  tx_byte = hex(n_snap[15:12]);
            5'd10: tx_byte = hex(n_snap[11:8]);
            5'd11: tx_byte = hex(n_snap[7:4]);
            5'd12: tx_byte = hex(n_snap[3:0]);
            5'd13: tx_byte = " ";
            5'd14: tx_byte = "k";
            5'd15: tx_byte = "=";
            5'd16: tx_byte = hex(k_snap);
            5'd17: tx_byte = 8'h0D;
            5'd18: tx_byte = 8'h0A;
            default: tx_byte = echo_byte;
        endcase
    end

    // Echo has priority only between banners, so a banner is never split.
    always @(*) tx_go = !tx_busy && (bidx != 5'd0 || echo_pend);

    always @(posedge clk) begin
        if (rst || key_s2[0]) begin
            sec_cnt   <= 28'd0;
            n         <= 16'd0;
            echo_pend <= 1'b0;
            bidx      <= 5'd0;
        end else begin
            if (sec_cnt == SEC - 1) begin
                sec_cnt <= 28'd0;
                n       <= n + 16'd1;
                if (bidx == 5'd0) begin
                    bidx   <= 5'd1;
                    n_snap <= n;
                    k_snap <= key_s2;
                end
            end else begin
                sec_cnt <= sec_cnt + 28'd1;
            end
            if (tx_go && !tx_busy) begin
                if (bidx != 5'd0)
                    bidx <= (bidx == 5'd18) ? 5'd0 : bidx + 5'd1;
                else
                    echo_pend <= 1'b0;
            end
            if (rx_valid) begin                   // after the clear: a new byte wins
                echo_pend <= 1'b1;
                echo_byte <= (rx_data >= "a" && rx_data <= "z") ? rx_data - 8'h20 : rx_data;
            end
        end
    end
endmodule
