/* m1_mailbox against the first board firmware of the secure core
 * (verif/secure/fw/tests/c1c2boot, named in m2_boot.fw), which writes no
 * test pattern into the DDR before it releases this core. */
#define NO_BOOT_PATTERN
#include "m1_mailbox.c"
