# SD Card

## I/O block diagram

```
                              AXI crossbar
                     (slave 8, 0x20003000-0x20003FFF)
                         |                    ^
          AW, W, AR      |                    |   B, R
          (64-bit)       v                    |   (R: 64-bit)
 +-----------------------------------------------------------------+
 | sdcard_wrap                                                     |
 |                                                                 |
 |              +-------------------------------------+            |
 |              | front end (route by offset)         |            |
 |              +-------------------------------------+            |
 |       +0x000-0xBFF |      ^          | AR      ^ R               |
 |                    v      | B, R     | +0xC00  | 64-bit         |
 |   +------------------+    |          v         |                |
 |   | dma_lite_bridge  |----+   +----------------------------+    |
 |   | 64-bit -> 32-bit |        | RX block                   |    |
 |   +------------------+        |                            |    |
 |        |        ^             |  RX_DATA (64-bit) ---------+    |
 |  AW,W, | AXI-   | B, R        |      ^                     |    |
 |  AR    | Lite   | (32-bit)    |      | pop (any read)      |    |
 |        v        |             |  RX FIFO 128 x 64-bit      |    |
 |   +------------------+        |      ^                     |    |
 |   | litesdcard_core  |        |      | push                |    |
 |   |                  | bytes  |  packer 8 -> 64 bit        |    |
 |   |   read stream ---+------->|                            |    |
 |   |                  |        |  RX_LEVEL, STATUS, IRQ_EN, |    |
 |   +------------------+        |  RX_THRESH, RX_FLUSH       |    |
 |      |  |  |   |             +----------------------------+    |
 |      |  |  |   |                          |                     |
 +------+--+--+---+--------------------------+---------------------+
        |  |  |   |                          |
        |  |  |   |                          +--> irq
        |  |  |   |
        |  |  |   +-- sd_cd
        |  |  +------ sd_dat_i/o/oe[3:0]   (read data in on sd_dat_i)
        |  +--------- sd_cmd_i/o/oe
        +------------ sd_clk
                  |
                  |  (IOBUFs, board top)
                  v
 +-----------------------------------------------------------------+
 | micro-SD slot, bank 84, LVCMOS33                                |
 |                                                                 |
 |   SD_CLK  Y13     SD_D0  W13     SD_D2  AF15    SD_CD  AD14     |
 |   SD_CMD  AA13    SD_D1  W12     SD_D3  AF14                    |
 +-----------------------------------------------------------------+
```
