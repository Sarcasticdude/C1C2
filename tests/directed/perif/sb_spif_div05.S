#define SBP SB_SPIF
#define SBASE SPIF
#define SMODE 0
#define SCODE 5
#define SDIV 16           /* as built, datasheet /64: docs/PERIPHERAL_AS_BUILT.md F3 */
#define NB 2
#define KIND 0
#include "sb_spi.inc"
