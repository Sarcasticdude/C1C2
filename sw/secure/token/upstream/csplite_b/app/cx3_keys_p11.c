/* cx3_keys_p11.c - cx3_keys.h for Phase B: the CX-SC v3 key schedule as
 * PKCS#11 v3.2 calls to the token on the secure core. The application core
 * only ever holds public values (ek, ct, IVs, sid, signatures, the transcript
 * hash) and object handles; K, every handshake/traffic secret, the AES keys
 * and the ML-DSA device key stay in the token.
 *
 *   ML-KEM   C_GenerateKeyPair(CKM_ML_KEM_KEY_PAIR_GEN) / C_EncapsulateKey / C_DecapsulateKey
 *   HKDF     C_DeriveKey(CKM_HKDF_DERIVE, CK_HKDF_PARAMS) with the binary info of cxsc3.h;
 *            Extract with salt as data (public constants) or as a key handle
 *   IV, sid  C_DeriveKey(CKM_HKDF_DATA) -> CKO_DATA, C_GetAttributeValue (public values only)
 *   Finished C_Sign(CKM_SHA256_HMAC, finished key)
 *   CV       C_Sign / C_Verify(CKM_ML_DSA, CK_SIGN_ADDITIONAL_CONTEXT hedged, ctx "")
 *   records  C_EncryptMessage / C_DecryptMessage (CKM_AES_GCM, CK_GCM_MESSAGE_PARAMS,
 *            CKG_GENERATE_COUNTER_XOR: the token owns the send counter)
 * Wiping = C_CloseSession + C_OpenSession: the token destroys every session
 * object; the device identity (token objects) stays. */
#include <string.h>
#include "p11.h"
#include "p11_client.h"
#include "cx3_keys.h"
#include "cxsc3.h"
#include "sha256.h"
#include "rng.h"

#if defined(CX_HOST_TEST)
#include <stdio.h>
#include <stdlib.h>
#define BAD(x) (getenv("CX_TRACE") ? (fprintf(stderr, "[k%d] %s:%d fails\n", BOARD_ID, __func__, __LINE__), (x)) : (x))
#else
#define BAD(x) (x)
#endif
#define KEM_CT 1568
#define PK_LEN 1312

typedef struct {
    CK_OBJECT_HANDLE secret, key;
    uint8_t  iv[12];
    uint64_t seq;
    uint8_t  epoch, owner, on;
} dir_t;

static CK_SESSION_HANDLE hs;
static CK_OBJECT_HANDLE dev_priv, dev_pub;
static CK_OBJECT_HANDLE h_dk, h_ek, h_K, h_hs, h_chs, h_shs, h_cap, h_sap, h_exp;
static dir_t tx, rx;
static uint8_t role;
static uint8_t own_pk[PK_LEN], own_pk_ok;

static CK_BBOOL T = CK_TRUE;

static void session_up(void)
{
    CK_OBJECT_CLASS c;
    CK_KEY_TYPE kt = CKK_ML_DSA;
    CK_ULONG n;
    CK_ATTRIBUTE f[2] = { { CKA_CLASS, &c, sizeof c }, { CKA_KEY_TYPE, &kt, sizeof kt } };
    if (!hs) {
        if (C_OpenSession(0, CKF_SERIAL_SESSION, 0, 0, &hs)) { hs = 0; return; }
        c = CKO_PRIVATE_KEY;
        C_FindObjectsInit(hs, f, 2); C_FindObjects(hs, &dev_priv, 1, &n); C_FindObjectsFinal(hs);
        c = CKO_PUBLIC_KEY;
        C_FindObjectsInit(hs, f, 2); C_FindObjects(hs, &dev_pub, 1, &n); C_FindObjectsFinal(hs);
    }
}

void cx3k_wipe(void)
{
    if (hs) C_CloseSession(hs);                  /* the token destroys all session objects */
    hs = 0;
    h_dk = h_ek = h_K = h_hs = h_chs = h_shs = h_cap = h_sap = h_exp = 0;
    memset(&tx, 0, sizeof tx);
    memset(&rx, 0, sizeof rx);
    session_up();
}

void cx3k_reset(uint8_t r)
{
    static int inited;
    if (!inited) { C_Initialize(0); inited = 1; }
    role = r;
    cx3k_wipe();
}

void cx3k_random(uint8_t *p, size_t n) { C_GenerateRandom(hs, p, n); }

static void destroy(CK_OBJECT_HANDLE *h)
{
    if (*h) C_DestroyObject(hs, *h);
    *h = 0;
}

/* ------------------------------------------------------------ ML-KEM */
int cx3k_kem_keygen(uint8_t ek[1568])
{
    CK_MECHANISM m = { CKM_ML_KEM_KEY_PAIR_GEN, 0, 0 };
    CK_ULONG ps = CKP_ML_KEM_1024;
    CK_ATTRIBUTE pub[] = { { CKA_PARAMETER_SET, &ps, sizeof ps }, { CKA_ENCAPSULATE, &T, 1 } };
    CK_ATTRIBUTE priv[] = { { CKA_PARAMETER_SET, &ps, sizeof ps }, { CKA_DECAPSULATE, &T, 1 } };
    if (C_GenerateKeyPair(hs, &m, pub, 2, priv, 2, &h_ek, &h_dk)) return BAD(-1);
    CK_ATTRIBUTE v = { CKA_VALUE, ek, 1568 };
    return C_GetAttributeValue(hs, h_ek, &v, 1) ? BAD(-1) : 0;
}

static CK_ATTRIBUTE secret_tmpl[] = { { CKA_DERIVE, &T, 1 } };

int cx3k_kem_decaps(const uint8_t ct[1568])
{
    CK_MECHANISM m = { CKM_ML_KEM, 0, 0 };
    CK_RV rv = C_DecapsulateKey(hs, &m, h_dk, secret_tmpl, 1, (CK_BYTE_PTR)ct, KEM_CT, &h_K);
    destroy(&h_dk);                              /* single use; the public half goes with it */
    h_ek = 0;
    return (rv) ? BAD(-1) : 0;
}

int cx3k_kem_encaps(const uint8_t ek[1568], uint8_t ct[1568])
{
    CK_OBJECT_CLASS c = CKO_PUBLIC_KEY;
    CK_KEY_TYPE kt = CKK_ML_KEM;
    CK_ULONG ps = CKP_ML_KEM_1024;
    CK_ATTRIBUTE t[] = { { CKA_CLASS, &c, sizeof c }, { CKA_KEY_TYPE, &kt, sizeof kt },
                         { CKA_PARAMETER_SET, &ps, sizeof ps }, { CKA_VALUE, (void *)ek, 1568 } };
    if (C_CreateObject(hs, t, 4, &h_ek)) return BAD(-1);     /* FIPS 203 7.2 check in the token */
    CK_MECHANISM m = { CKM_ML_KEM, 0, 0 };
    CK_ULONG n = KEM_CT;
    CK_RV rv = C_EncapsulateKey(hs, &m, h_ek, secret_tmpl, 1, ct, &n, &h_K);
    destroy(&h_ek);
    return (rv || n != KEM_CT) ? BAD(-1) : 0;
}

/* ------------------------------------------------------------ HKDF */
static void make_info(uint8_t *info, CK_ULONG *ilen, uint32_t L, uint8_t purpose, uint8_t owner,
                      const uint8_t *ctx, uint8_t ctxlen)
{
    info[0] = (uint8_t)(L >> 8); info[1] = (uint8_t)L;
    info[2] = 0x01; info[3] = CX3_SUITE; info[4] = purpose; info[5] = owner; info[6] = CX3_VERSION;
    info[7] = ctxlen;
    if (ctxlen) memcpy(info + 8, ctx, ctxlen);
    *ilen = 8u + ctxlen;
}

/* HKDF-Expand-Label(base, purpose, owner, ctx, L) -> new secret object */
static CK_RV expand_key(CK_OBJECT_HANDLE base, uint8_t purpose, uint8_t owner, const uint8_t *ctx,
                        uint8_t ctxlen, CK_ULONG L, CK_KEY_TYPE kt, CK_ATTRIBUTE_TYPE use, CK_OBJECT_HANDLE *out)
{
    uint8_t info[8 + 32];
    CK_HKDF_PARAMS p = { CK_FALSE, CK_TRUE, CKM_SHA256, CKF_HKDF_SALT_NULL, 0, 0, 0, info, 0 };
    make_info(info, &p.ulInfoLen, (uint32_t)L, purpose, owner, ctx, ctxlen);
    CK_MECHANISM m = { CKM_HKDF_DERIVE, &p, sizeof p };
    CK_ATTRIBUTE t[] = { { CKA_KEY_TYPE, &kt, sizeof kt }, { CKA_VALUE_LEN, &L, sizeof L }, { use, &T, 1 } };
    return C_DeriveKey(hs, &m, base, t, 3, out);
}

/* HKDF-Expand-Label to public data (IV, sid): CKM_HKDF_DATA */
static CK_RV expand_data(CK_OBJECT_HANDLE base, uint8_t purpose, uint8_t owner, const uint8_t *ctx,
                         uint8_t ctxlen, CK_ULONG L, uint8_t *out)
{
    uint8_t info[8 + 32];
    CK_HKDF_PARAMS p = { CK_FALSE, CK_TRUE, CKM_SHA256, CKF_HKDF_SALT_NULL, 0, 0, 0, info, 0 };
    make_info(info, &p.ulInfoLen, (uint32_t)L, purpose, owner, ctx, ctxlen);
    CK_MECHANISM m = { CKM_HKDF_DATA, &p, sizeof p };
    CK_ATTRIBUTE t[] = { { CKA_VALUE_LEN, &L, sizeof L } };
    CK_OBJECT_HANDLE d;
    CK_RV rv = C_DeriveKey(hs, &m, base, t, 1, &d);
    if (rv) return rv;
    CK_ATTRIBUTE v = { CKA_VALUE, out, L };
    rv = C_GetAttributeValue(hs, d, &v, 1);
    C_DestroyObject(hs, d);
    return rv;
}

static void empty_hash(uint8_t h[32]) { sha256(h, "", 0); }

/* traffic secret -> AES key object + IV, and (re)start the token's message op */
static int set_dir(dir_t *d, CK_OBJECT_HANDLE secret, uint8_t owner, int send)
{
    CK_OBJECT_HANDLE k;
    if (expand_key(secret, CX3_P_KEY, owner, 0, 0, 32, CKK_AES, send ? CKA_ENCRYPT : CKA_DECRYPT, &k)) return BAD(-1);
    if (expand_data(secret, CX3_P_IV, owner, 0, 0, 12, d->iv)) return BAD(-1);
    CK_MECHANISM m = { CKM_AES_GCM, 0, 0 };
    if ((send ? C_MessageEncryptInit : C_MessageDecryptInit)(hs, &m, k)) return BAD(-1);
    destroy(&d->key);
    if (d->secret && d->secret != secret) destroy(&d->secret);
    d->key = k;
    d->secret = secret;
    d->owner = owner;
    d->seq = 0;
    d->on = 1;
    return 0;
}

/* the RFC 8446 all-zero IKM as a key object (the one secret the token imports) */
static CK_RV zero_key(CK_OBJECT_HANDLE *h)
{
    uint8_t zero[32] = { 0 };
    CK_OBJECT_CLASS c = CKO_SECRET_KEY;
    CK_KEY_TYPE kt = CKK_GENERIC_SECRET;
    CK_ATTRIBUTE zt[] = { { CKA_CLASS, &c, sizeof c }, { CKA_KEY_TYPE, &kt, sizeof kt },
                          { CKA_DERIVE, &T, 1 }, { CKA_VALUE, zero, 32 } };
    return C_CreateObject(hs, zt, 4, h);
}

/* HKDF-Extract(salt = key handle or none, IKM = base) -> new secret object */
static CK_RV extract(CK_OBJECT_HANDLE ikm, CK_OBJECT_HANDLE salt_key, CK_OBJECT_HANDLE *out)
{
    CK_HKDF_PARAMS p = { CK_TRUE, CK_FALSE, CKM_SHA256, salt_key ? CKF_HKDF_SALT_KEY : CKF_HKDF_SALT_NULL,
                         0, 0, salt_key, 0, 0 };
    CK_MECHANISM m = { CKM_HKDF_DERIVE, &p, sizeof p };
    CK_ULONG L = 32;
    CK_KEY_TYPE kt = CKK_GENERIC_SECRET;
    CK_ATTRIBUTE t[] = { { CKA_KEY_TYPE, &kt, sizeof kt }, { CKA_VALUE_LEN, &L, sizeof L }, { CKA_DERIVE, &T, 1 } };
    return C_DeriveKey(hs, &m, ikm, t, 3, out);
}

int cx3k_handshake_keys(const uint8_t th[32])
{
    /* Early-Secret = Extract(0, 0^32); derived = Expand-Label(Early, "derived", H("")):
     * public constants (no PSK), but computed in the token so the app core
     * carries no HKDF/HMAC code at all */
    uint8_t eh[32];
    CK_OBJECT_HANDLE z = 0, early = 0, d0 = 0;
    empty_hash(eh);
    CK_RV rv = zero_key(&z);
    if (!rv) rv = extract(z, 0, &early);
    if (!rv) rv = expand_key(early, CX3_P_DERIVED, 0, eh, 32, 32, CKK_GENERIC_SECRET, CKA_DERIVE, &d0);
    destroy(&early);
    destroy(&z);
    /* Handshake-Secret = Extract(salt = derived, IKM = K) */
    if (!rv) rv = extract(h_K, d0, &h_hs);
    destroy(&d0);
    destroy(&h_K);
    if (rv) return BAD(-1);
    if (expand_key(h_hs, CX3_P_C_HS, CX3_INITIATOR, th, 32, 32, CKK_GENERIC_SECRET, CKA_DERIVE, &h_chs)) return BAD(-1);
    if (expand_key(h_hs, CX3_P_S_HS, CX3_RESPONDER, th, 32, 32, CKK_GENERIC_SECRET, CKA_DERIVE, &h_shs)) return BAD(-1);
    tx.epoch = rx.epoch = 0;
    int ini = role == CX3_INITIATOR;
    if (set_dir(&tx, ini ? h_chs : h_shs, ini ? CX3_INITIATOR : CX3_RESPONDER, 1)) return BAD(-1);
    if (set_dir(&rx, ini ? h_shs : h_chs, ini ? CX3_RESPONDER : CX3_INITIATOR, 0)) return BAD(-1);
    return 0;
}

int cx3k_finished(uint8_t owner, const uint8_t th[32], uint8_t out[32])
{
    CK_OBJECT_HANDLE fk;
    if (expand_key(owner == CX3_INITIATOR ? h_chs : h_shs, CX3_P_FINISHED, owner, 0, 0, 32,
                   CKK_GENERIC_SECRET, CKA_SIGN, &fk))
        return BAD(-1);
    CK_MECHANISM m = { CKM_SHA256_HMAC, 0, 0 };
    CK_ULONG n = 32;
    CK_RV rv = C_SignInit(hs, &m, fk);
    if (!rv) rv = C_Sign(hs, (CK_BYTE_PTR)th, 32, out, &n);
    C_DestroyObject(hs, fk);
    return (rv || n != 32) ? BAD(-1) : 0;
}

int cx3k_app_secrets(const uint8_t th[32])
{
    uint8_t eh[32];
    CK_OBJECT_HANDLE d2 = 0, z = 0, ms = 0;
    empty_hash(eh);
    if (expand_key(h_hs, CX3_P_DERIVED, 0, eh, 32, 32, CKK_GENERIC_SECRET, CKA_DERIVE, &d2)) return BAD(-1);
    /* Master-Secret = HKDF-Extract(salt = d2 (a key), IKM = 0^32) */
    CK_RV rv = zero_key(&z);
    if (!rv) rv = extract(z, d2, &ms);
    destroy(&z);
    destroy(&d2);
    destroy(&h_hs);
    if (rv) return BAD(-1);
    rv = expand_key(ms, CX3_P_C_AP, CX3_INITIATOR, th, 32, 32, CKK_GENERIC_SECRET, CKA_DERIVE, &h_cap);
    if (!rv) rv = expand_key(ms, CX3_P_S_AP, CX3_RESPONDER, th, 32, 32, CKK_GENERIC_SECRET, CKA_DERIVE, &h_sap);
    if (!rv) rv = expand_key(ms, CX3_P_EXP, 0, th, 32, 32, CKK_GENERIC_SECRET, CKA_DERIVE, &h_exp);
    destroy(&ms);
    return (rv) ? BAD(-1) : 0;
}

int cx3k_sid(const uint8_t th[32], uint8_t sid[8])
{
    CK_RV rv = expand_data(h_exp, CX3_P_SID, 0, th, 32, 8, sid);
    destroy(&h_exp);
    return (rv) ? BAD(-1) : 0;
}

int cx3k_go_application(void)
{
    int ini = role == CX3_INITIATOR;
    /* set_dir replaces (and destroys) each direction's handshake secret; the
     * handles are not touched again afterwards: the token reuses slots */
    if (set_dir(&tx, ini ? h_cap : h_sap, ini ? CX3_INITIATOR : CX3_RESPONDER, 1)) return BAD(-1);
    if (set_dir(&rx, ini ? h_sap : h_cap, ini ? CX3_RESPONDER : CX3_INITIATOR, 0)) return BAD(-1);
    tx.epoch = rx.epoch = 1;                     /* epoch 0 = handshake keys */
    h_cap = h_sap = h_chs = h_shs = 0;           /* now owned by tx/rx, or destroyed */
    return 0;
}

/* ------------------------------------------------------------ ML-DSA */
int cx3k_own_pk(uint8_t pk[1312])
{
    if (!own_pk_ok) {
        CK_ATTRIBUTE v = { CKA_VALUE, own_pk, PK_LEN };
        if (C_GetAttributeValue(hs, dev_pub, &v, 1) || v.ulValueLen != PK_LEN) return BAD(-1);
        own_pk_ok = 1;
    }
    memcpy(pk, own_pk, PK_LEN);
    return 0;
}

int cx3k_sign(const uint8_t *msg, size_t mlen, uint8_t sig[2420])
{
    CK_SIGN_ADDITIONAL_CONTEXT ctx = { CKH_HEDGE_PREFERRED, 0, 0 };     /* hedged, ctx "" */
    CK_MECHANISM m = { CKM_ML_DSA, &ctx, sizeof ctx };
    CK_ULONG n = 2420;
    CK_RV rv = C_SignInit(hs, &m, dev_priv);
    if (!rv) rv = C_Sign(hs, (CK_BYTE_PTR)msg, mlen, sig, &n);
    return (rv || n != 2420) ? BAD(-1) : 0;
}

int cx3k_verify(const uint8_t pk[1312], const uint8_t *msg, size_t mlen, const uint8_t sig[2420],
                const uint8_t *cx, size_t cxlen)
{
    CK_OBJECT_CLASS c = CKO_PUBLIC_KEY;
    CK_KEY_TYPE kt = CKK_ML_DSA;
    CK_ULONG ps = CKP_ML_DSA_44;
    CK_ATTRIBUTE t[] = { { CKA_CLASS, &c, sizeof c }, { CKA_KEY_TYPE, &kt, sizeof kt },
                         { CKA_PARAMETER_SET, &ps, sizeof ps }, { CKA_VALUE, (void *)pk, PK_LEN } };
    CK_OBJECT_HANDLE h;
    if (C_CreateObject(hs, t, 4, &h)) return BAD(-1);
    CK_SIGN_ADDITIONAL_CONTEXT ctx = { CKH_HEDGE_PREFERRED, (CK_BYTE_PTR)cx, cxlen };
    CK_MECHANISM m = { CKM_ML_DSA, &ctx, sizeof ctx };
    CK_RV rv = C_VerifyInit(hs, &m, h);
    if (!rv) rv = C_Verify(hs, (CK_BYTE_PTR)msg, mlen, (CK_BYTE_PTR)sig, 2420);
    C_DestroyObject(hs, h);
    return (rv) ? BAD(-1) : 0;
}

/* ------------------------------------------------------------ records */
static void aad14(uint8_t a[14], uint8_t type, uint8_t flags, uint8_t epoch, uint64_t seq, uint16_t len)
{
    a[0] = CX3_VERSION; a[1] = type; a[2] = flags; a[3] = epoch;
    for (int i = 0; i < 8; i++) a[4 + i] = (uint8_t)(seq >> (56 - 8 * i));
    a[12] = (uint8_t)(len >> 8); a[13] = (uint8_t)len;
}

uint16_t cx3k_seal(uint8_t type, uint8_t flags, const uint8_t *pt, uint16_t len,
                   uint8_t *out, uint8_t *wire_flags, uint16_t *wire_seq)
{
    uint8_t a[14], iv[12], want[12], tag[16];
    if (!tx.on) return BAD(0);
    flags &= 0x3F;
    aad14(a, type, flags, tx.epoch, tx.seq, len);
    memcpy(iv, tx.iv, 12);
    memcpy(want, tx.iv, 12);
    for (int i = 0; i < 8; i++) want[4 + i] ^= (uint8_t)(tx.seq >> (56 - 8 * i));
    CK_GCM_MESSAGE_PARAMS p = { iv, 12, 0, CKG_GENERATE_COUNTER_XOR, tag, 128 };
    CK_ULONG n = len;
    if (C_EncryptMessage(hs, &p, sizeof p, a, 14, (CK_BYTE_PTR)pt, len, out, &n)) return 0;
    if (memcmp(iv, want, 12)) return BAD(0);     /* the token's counter must match our record number */
    memcpy(out + len, tag, 16);
    *wire_flags = (uint8_t)(flags | ((tx.epoch & 3) << CX3_EPOCH_SHIFT));
    *wire_seq = (uint16_t)tx.seq;
    tx.seq++;
    return (uint16_t)(len + 16);
}

#ifdef CX_C1C2
/* CX_C1C2: as cx3k_open, with the plaintext written to out and the record left as it is (the
 * relay's input buffer may be reused while the token works) */
static int open_to(uint8_t type, uint8_t wire_flags, uint16_t wire_seq, const uint8_t *rec, uint16_t len, uint8_t *out);
int cx3k_open(uint8_t type, uint8_t wire_flags, uint16_t wire_seq, uint8_t *rec, uint16_t len)
{ return open_to(type, wire_flags, wire_seq, rec, len, rec); }
int cx3k_open_to(uint8_t type, uint8_t wire_flags, uint16_t wire_seq, const uint8_t *rec, uint16_t len, uint8_t *out)
{ return open_to(type, wire_flags, wire_seq, rec, len, out); }
static int open_to(uint8_t type, uint8_t wire_flags, uint16_t wire_seq, const uint8_t *rec, uint16_t len, uint8_t *out)
#else
int cx3k_open(uint8_t type, uint8_t wire_flags, uint16_t wire_seq, uint8_t *rec, uint16_t len)
#endif
{
    uint8_t a[14], iv[12], tag[16];
    if (!rx.on || len < 16) return BAD(-1);
    if ((wire_flags >> CX3_EPOCH_SHIFT) != (rx.epoch & 3)) return BAD(-1);
    uint16_t ahead = (uint16_t)(wire_seq - (uint16_t)rx.seq);
    if (ahead >= CX3_RX_WINDOW) return BAD(-1);
    uint64_t seq = rx.seq + ahead;
    uint16_t ptlen = (uint16_t)(len - 16);
    aad14(a, type, wire_flags & 0x3F, rx.epoch, seq, ptlen);
    memcpy(iv, rx.iv, 12);
    for (int i = 0; i < 8; i++) iv[4 + i] ^= (uint8_t)(seq >> (56 - 8 * i));
    memcpy(tag, rec + ptlen, 16);
    CK_GCM_MESSAGE_PARAMS p = { iv, 12, 0, CKG_NO_GENERATE, tag, 128 };
    CK_ULONG n = ptlen;
#ifdef CX_C1C2
    if (C_DecryptMessage(hs, &p, sizeof p, a, 14, (CK_BYTE_PTR)rec, ptlen, out, &n)) return BAD(-1);
#else
    if (C_DecryptMessage(hs, &p, sizeof p, a, 14, rec, ptlen, rec, &n)) return BAD(-1);
#endif
    rx.seq = seq + 1;
    return 0;
}

int cx3k_tx_ready(void) { return tx.on; }
uint64_t cx3k_tx_seq(void) { return tx.seq; }
uint64_t cx3k_rx_seq(void) { return rx.seq; }

static int ratchet(dir_t *d, int send)
{
    CK_OBJECT_HANDLE n;
    if (expand_key(d->secret, CX3_P_UPDATE, d->owner, 0, 0, 32, CKK_GENERIC_SECRET, CKA_DERIVE, &n)) return BAD(-1);
    uint8_t ep = d->epoch;
    if (set_dir(d, n, d->owner, send)) return BAD(-1);    /* destroys the old secret and key */
    d->epoch = (uint8_t)(ep + 1);
    return 0;
}

int cx3k_key_update_tx(void) { return ratchet(&tx, 1); }
int cx3k_key_update_rx(void) { return ratchet(&rx, 0); }
