#define SBP SB_SPIF
#define SBASE SPIF
#define SMODE 0
#define SCODE 4
#define SDIV 64           /* as built, datasheet /8: docs/PERIPHERAL_AS_BUILT.md F3 */
#define NB 2
#define KIND 0
#include "sb_spi.inc"
