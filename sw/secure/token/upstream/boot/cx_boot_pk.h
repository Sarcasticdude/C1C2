/* cx_boot_pk.h - the pinned boot public key the secure core trusts for NS
 * images. Default: the public DEVELOPMENT key (tools/cx_bootsign keygen-dev).
 * Production: -DCX_BOOT_PK_FILE='"my_boot_pk.h"' from cx_bootsign keygen. */
#ifdef CX_BOOT_PK_FILE
#include CX_BOOT_PK_FILE
#else
#include "cx_boot_pk_dev.h"
#endif
