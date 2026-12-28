/* token.c - PKCS#11 v3.2 token on the CSP-lite secure core (Demo V5 Phase B).
 *
 * Mechanisms (all standard v3.2):
 *   CKM_ML_KEM_KEY_PAIR_GEN / CKM_ML_KEM (C_EncapsulateKey / C_DecapsulateKey), ML-KEM-1024
 *   CKM_ML_DSA (C_Sign / C_Verify, pure, CK_SIGN_ADDITIONAL_CONTEXT), ML-DSA-44
 *   CKM_HKDF_DERIVE / CKM_HKDF_DATA (SHA-256 PRF)
 *   CKM_SHA256_HMAC (C_Sign / C_Verify)
 *   CKM_AES_GCM message API (CKG_GENERATE_COUNTER_XOR for encryption)
 *   C_GenerateRandom (CTR_DRBG seeded from the Zkr TRNG)
 *
 * Policy (KMS store/usage rules, enforced here, not trusted to the app core):
 *   - secret and private objects are never readable (CKA_SENSITIVE,
 *     non-extractable); C_GetAttributeValue(CKA_VALUE) works on public keys only
 *   - C_CreateObject imports public keys only
 *   - CKM_HKDF_DATA may only produce public values: the fixed binary info of
 *     CX-SC v3 must name the IV or session-id purpose (cxsc3.h), max 16 bytes
 *   - every key carries usage bits from its template; each mechanism checks them
 *   - the GCM nonce counter belongs to the token: the fixed IV is locked on
 *     first use, so the app core cannot make a nonce repeat
 *   - ML-DSA device key: only the 32-byte seed xi is held; sk is expanded for
 *     each signature and wiped
 *   - every input is copied into secure memory before it is used (no
 *     time-of-check/time-of-use against the app core)
 *   - closing a session wipes its objects and operations */
#include <string.h>
#include "token.h"
#include "p11.h"
#include "aes_gcm.h"
#include "sha256.h"
#include "kem.h"
#include "mldsa44.h"
#include "rng.h"
#include "identity.h"
#include "cxsc3.h"
#include "cx_boot.h"
#include "cx_boot_pk.h"

#define N_SESS   2
#define N_SMALL  24
#define N_LARGE  3
#define SMALL_MAX 64
#define LARGE_MAX KYBER_SECRETKEYBYTES        /* 3168: slot 0 (ML-KEM private key) */
#define MEDIUM_MAX KYBER_PUBLICKEYBYTES       /* 1568: slots 1, 2 (ML-KEM / ML-DSA public keys) */
#define GCM_REC_LIMIT (1ull << 24)

typedef struct {
    uint32_t handle;        /* 0 = free */
    uint8_t  cls, ktype, pset, usage;
    uint8_t  session;       /* 0 = token object (device identity) */
    uint8_t  large;         /* 0xFF = value in v[], else large slot */
    uint16_t off, len;      /* value = pool + off (alias into a large slot) */
    uint32_t alias_of;      /* public ML-KEM key living inside its private key */
    uint8_t  v[SMALL_MAX];
} obj_t;

typedef struct {
    uint32_t handle;        /* 0 = closed */
    uint32_t enc_key, dec_key;
    cx_gcm_t enc, dec;
    uint8_t  enc_on, dec_on, iv_locked;
    uint8_t  iv_fixed[12];
    uint64_t enc_ctr;
} sess_t;

static obj_t    objs[N_SMALL];
static uint8_t  large0[LARGE_MAX], large1[MEDIUM_MAX], large2[MEDIUM_MAX];
static uint8_t *const large[N_LARGE] = { large0, large1, large2 };
static const uint16_t large_cap[N_LARGE] = { LARGE_MAX, MEDIUM_MAX, MEDIUM_MAX };
static uint8_t  large_used[N_LARGE];
static sess_t   sess[N_SESS];
static uint16_t epoch;
static uint32_t status;
static uint8_t  boot_class_open = 1;

static uint8_t  dev_pk[MLDSA44_PUBLICKEYBYTES];
static uint32_t h_dev_priv, h_dev_pub;

/* scratch in secure memory (inputs copied here) */
#ifdef CX_C1C2
#define REC_MAX 4096u                                    /* CX_C1C2: 4 KB records (p11_client.h) */
#define XIN_LEN (REC_MAX + 32u)                          /* record + tag + IV */
#else
#define REC_MAX (CX3_FRAG + 32)
#define XIN_LEN 3840u
#endif
static uint8_t  xin[XIN_LEN] __attribute__((aligned(4)));   /* CX_C1C2: word copies need it */                            /* message (+ signature, e.g. a CX-Cert:
                                                            1372 + 2420), ct, records */
static uint8_t  xout[MLDSA44_SIGBYTES + 12] __attribute__((aligned(4)));             /* signature / ciphertext / random out */
static uint8_t  sk_tmp[MLDSA44_SECRETKEYBYTES];
_Static_assert(sizeof xout >= KYBER_CIPHERTEXTBYTES && sizeof xout >= MLDSA44_PUBLICKEYBYTES, "scratch");
static union {
    mbx2_hdr_t     h;
    mbx2_random_t  rnd;
    mbx2_keypair_t kp;
    mbx2_getattr_t ga;
    mbx2_create_t  co;
    mbx2_handle_t  hd;
    mbx2_kem_t     kem;
    mbx2_derive_t  dv;
    mbx2_sign_t    sg;
    mbx2_gcm_t     gcm;
    mbx2_boot_t    bt;
    uint8_t        raw[MBX2_PARAM_MAX];
} P;

/* ------------------------------------------------------------ NS memory access */
static void copy_in(void *dst, const volatile uint8_t *src, uint32_t n)
{
    uint8_t *d = dst;
    if ((((uintptr_t)src | (uintptr_t)d) & 3) == 0) {
#ifdef CX_C1C2          /* four words a pass: a taken branch costs this core about as much as a store */
        for (; n >= 16; n -= 16, src += 16, d += 16) {
            const volatile uint32_t *s4 = (const volatile uint32_t *)src;
            uint32_t *d4 = (uint32_t *)d;
            uint32_t a = s4[0], b = s4[1], c = s4[2], e = s4[3];
            d4[0] = a; d4[1] = b; d4[2] = c; d4[3] = e;
        }
#endif
        for (; n >= 4; n -= 4, src += 4, d += 4) *(uint32_t *)d = *(const volatile uint32_t *)src;
    }
    while (n--) *d++ = *src++;
}

static void copy_out(volatile uint8_t *dst, const void *src, uint32_t n)
{
    const uint8_t *s = src;
    if ((((uintptr_t)s | (uintptr_t)dst) & 3) == 0) {
#ifdef CX_C1C2
        for (; n >= 16; n -= 16, s += 16, dst += 16) {
            const uint32_t *s4 = (const uint32_t *)s;
            volatile uint32_t *d4 = (volatile uint32_t *)dst;
            uint32_t a = s4[0], b = s4[1], c = s4[2], e = s4[3];
            d4[0] = a; d4[1] = b; d4[2] = c; d4[3] = e;
        }
#endif
        for (; n >= 4; n -= 4, s += 4, dst += 4) *(volatile uint32_t *)dst = *(const uint32_t *)s;
    }
    while (n--) *dst++ = *s++;
}

static int ct_differ(const uint8_t *a, const uint8_t *b, size_t n)
{
    uint8_t d = 0;
    while (n--) d |= *a++ ^ *b++;
    return d != 0;
}

/* ------------------------------------------------------------ objects */
static obj_t *obj_get(uint32_t h)
{
    if (!h || (h >> 16) != epoch) return 0;
    uint32_t i = (h & 0xFFFF) - 1;
    if (i >= N_SMALL || objs[i].handle != h) return 0;
    return &objs[i];
}

static uint8_t *obj_val(obj_t *o)
{
    return o->large == 0xFF ? o->v : large[o->large] + o->off;
}

static void obj_free(obj_t *o)
{
    if (o->large != 0xFF && !o->alias_of) {
        secure_zero(large[o->large], large_cap[o->large]);
        large_used[o->large] = 0;
        for (int i = 0; i < N_SMALL; i++)               /* aliases go with it */
            if (objs[i].handle && objs[i].alias_of == o->handle) secure_zero(&objs[i], sizeof objs[i]);
    }
    secure_zero(o, sizeof *o);
}

static obj_t *obj_new(uint8_t session, uint32_t len, int want_large)
{
    for (int i = 0; i < N_SMALL; i++) {
        if (objs[i].handle) continue;
        obj_t *o = &objs[i];
        o->large = 0xFF;
        if (want_large || len > SMALL_MAX) {
            int k;                                 /* smallest free slot that fits */
            for (k = N_LARGE - 1; k >= 0 && (large_used[k] || large_cap[k] < len); k--) { }
            if (k < 0) return 0;
            large_used[k] = 1;
            o->large = (uint8_t)k;
        }
        o->handle = ((uint32_t)epoch << 16) | (uint32_t)(i + 1);
        o->session = session;
        o->len = (uint16_t)len;
        return o;
    }
    return 0;
}

static int usage_of(const mbx2_tmpl_t *t)
{
    return (int)(t->usage & 0x7F);
}

/* ------------------------------------------------------------ sessions */
static sess_t *sess_get(uint32_t h)
{
    for (int i = 0; i < N_SESS; i++)
        if (sess[i].handle && sess[i].handle == h) return &sess[i];
    return 0;
}

static uint8_t sess_index(const sess_t *s) { return (uint8_t)(s - sess + 1); }

static void sess_close(sess_t *s)
{
    uint8_t id = sess_index(s);
    for (int i = 0; i < N_SMALL; i++)
        if (objs[i].handle && objs[i].session == id && !objs[i].alias_of) obj_free(&objs[i]);
    for (int i = 0; i < N_SMALL; i++)
        if (objs[i].handle && objs[i].session == id) obj_free(&objs[i]);
    secure_zero(s, sizeof *s);
}

/* ------------------------------------------------------------ init */
void token_init(void)
{
    uint8_t e[2];
    rng_init();                                         /* fails closed on a dead TRNG */
    status = MBX2_ST_READY;
#ifndef CX_INSECURE_LAB_RNG
    status |= MBX2_ST_TRNG_OK;
#endif
    /* handle = epoch(15 bits) << 16 | slot: bit 31 stays clear, so token
     * handles never fall into the client's own ranges (0xD... data objects) */
    do { randombytes(e, 2); epoch = (uint16_t)((e[0] | e[1] << 8) & 0x7FFF); } while (!epoch);

    /* device identity: xi from the provisioned image, public key derived once */
    crypto_sign_keypair_seed(dev_pk, sk_tmp, cx3_my_identity.xi);
    secure_zero(sk_tmp, sizeof sk_tmp);
    obj_t *o = obj_new(0, 32, 0);
    o->cls = CKO_PRIVATE_KEY; o->ktype = CKK_ML_DSA; o->pset = CKP_ML_DSA_44; o->usage = MBX2_U_SIGN;
    memcpy(o->v, cx3_my_identity.xi, 32);
    h_dev_priv = o->handle;
    o = obj_new(0, 0, 0);
    o->cls = CKO_PUBLIC_KEY; o->ktype = CKK_ML_DSA; o->pset = CKP_ML_DSA_44; o->usage = MBX2_U_VERIFY;
    o->len = MLDSA44_PUBLICKEYBYTES;
    h_dev_pub = o->handle;
}

uint32_t token_status(void) { return status; }

/* ------------------------------------------------------------ commands */
static uint32_t do_open(token_resp_t *r)
{
    for (int i = 0; i < N_SESS; i++) {
        if (sess[i].handle) continue;
        secure_zero(&sess[i], sizeof sess[i]);
        sess[i].handle = ((uint32_t)epoch << 16) | 0x8000u | (uint32_t)(i + 1);
        r->arg[0] = sess[i].handle;
        r->arg[1] = h_dev_priv;            /* the token objects (C_FindObjects in the client) */
        r->arg[2] = h_dev_pub;
        boot_class_open = 0;
        return CKR_OK;
    }
    return CKR_SESSION_COUNT;
}

static uint32_t do_random(const token_req_t *q, token_resp_t *r)
{
    uint32_t n = P.rnd.len;
    if (n > q->rx_len || n > sizeof xout) return CKR_ARGUMENTS_BAD;
    randombytes(xout, n);
    copy_out(q->rx, xout, n);
    secure_zero(xout, n);
    r->out_len = n;
    return CKR_OK;
}

static uint32_t do_keypair(sess_t *s, token_resp_t *r)
{
    if (P.h.mech != CKM_ML_KEM_KEY_PAIR_GEN) return CKR_MECHANISM_INVALID;
    if (P.kp.pub.param_set != CKP_ML_KEM_1024 || P.kp.priv.param_set != CKP_ML_KEM_1024)
        return CKR_TEMPLATE_INCONSISTENT;
    obj_t *pv = obj_new(sess_index(s), KYBER_SECRETKEYBYTES, 1);
    if (!pv) return CKR_DEVICE_MEMORY;
    obj_t *pb = obj_new(sess_index(s), 0, 0);
    if (!pb) { obj_free(pv); return CKR_DEVICE_MEMORY; }
    uint8_t *dk = obj_val(pv);
    crypto_kem_keypair(dk + KYBER_INDCPA_SECRETKEYBYTES, dk);       /* ek is the tail of dk */
    pv->cls = CKO_PRIVATE_KEY; pv->ktype = CKK_ML_KEM; pv->pset = CKP_ML_KEM_1024;
    pv->usage = MBX2_U_DECAPSULATE;
    pb->cls = CKO_PUBLIC_KEY; pb->ktype = CKK_ML_KEM; pb->pset = CKP_ML_KEM_1024;
    pb->usage = MBX2_U_ENCAPSULATE;
    pb->large = pv->large; pb->off = KYBER_INDCPA_SECRETKEYBYTES; pb->len = KYBER_PUBLICKEYBYTES;
    pb->alias_of = pv->handle;
    r->arg[0] = pb->handle;
    r->arg[1] = pv->handle;
    return CKR_OK;
}

static uint32_t do_getattr(const token_req_t *q, token_resp_t *r)
{
    obj_t *o = obj_get(P.ga.handle);
    if (!o) return CKR_OBJECT_HANDLE_INVALID;
    if (P.ga.attr != CKA_VALUE) return CKR_ATTRIBUTE_TYPE_INVALID;
    if (o->cls != CKO_PUBLIC_KEY) return CKR_ATTRIBUTE_SENSITIVE;
    const uint8_t *v = o->handle == h_dev_pub ? dev_pk : obj_val(o);
    r->out_len = o->len;
    if (q->rx_len < o->len) return q->rx_len ? CKR_BUFFER_TOO_SMALL : CKR_OK;   /* length query */
    copy_out(q->rx, v, o->len);
    return CKR_OK;
}

static obj_t *new_secret(sess_t *s, const mbx2_tmpl_t *t, uint32_t len);
static uint32_t do_create(sess_t *s, const token_req_t *q, token_resp_t *r)
{
    const mbx2_tmpl_t *t = &P.co.t;
    uint32_t need;
    if (t->cls == CKO_SECRET_KEY) {
        /* No secret import, with one exception: the public all-zero 32-byte
         * value RFC 8446 uses as IKM of the Master-Secret extract. */
        static const uint8_t zero[32];
        if (t->key_type != CKK_GENERIC_SECRET || q->tx_len != 32) return CKR_TEMPLATE_INCONSISTENT;
        copy_in(xin, q->tx, 32);
        if (ct_differ(xin, zero, 32)) return CKR_TEMPLATE_INCONSISTENT;
        obj_t *o = new_secret(s, t, 32);
        if (!o) return CKR_DEVICE_MEMORY;
        o->usage = MBX2_U_DERIVE;
        r->arg[0] = o->handle;
        return CKR_OK;
    }
    if (t->cls != CKO_PUBLIC_KEY) return CKR_TEMPLATE_INCONSISTENT;
    if (t->key_type == CKK_ML_KEM && t->param_set == CKP_ML_KEM_1024) need = KYBER_PUBLICKEYBYTES;
    else if (t->key_type == CKK_ML_DSA && t->param_set == CKP_ML_DSA_44) need = MLDSA44_PUBLICKEYBYTES;
    else return CKR_TEMPLATE_INCONSISTENT;
    if (q->tx_len != need) return CKR_TEMPLATE_INCONSISTENT;
    obj_t *o = obj_new(sess_index(s), need, 1);
    if (!o) return CKR_DEVICE_MEMORY;
    copy_in(obj_val(o), q->tx, need);
    o->cls = CKO_PUBLIC_KEY; o->ktype = (uint8_t)t->key_type; o->pset = (uint8_t)t->param_set;
    o->usage = (uint8_t)(t->key_type == CKK_ML_KEM ? MBX2_U_ENCAPSULATE : MBX2_U_VERIFY);
    r->arg[0] = o->handle;
    return CKR_OK;
}

static uint32_t do_destroy(sess_t *s)
{
    obj_t *o = obj_get(P.hd.handle);
    if (!o || o->session != sess_index(s)) return CKR_OBJECT_HANDLE_INVALID;   /* token objects stay */
    obj_free(o);
    return CKR_OK;
}

static obj_t *new_secret(sess_t *s, const mbx2_tmpl_t *t, uint32_t len)
{
    if (len == 0 || len > SMALL_MAX) return 0;
    obj_t *o = obj_new(sess_index(s), len, 0);
    if (!o) return 0;
    o->cls = CKO_SECRET_KEY;
    o->ktype = (uint8_t)(t->key_type ? t->key_type : CKK_GENERIC_SECRET);
    o->usage = (uint8_t)usage_of(t);
    return o;
}

static uint32_t do_kem(sess_t *s, const token_req_t *q, token_resp_t *r, int encaps)
{
    if (P.h.mech != CKM_ML_KEM) return CKR_MECHANISM_INVALID;
    obj_t *k = obj_get(P.kem.key);
    if (!k || k->ktype != CKK_ML_KEM) return CKR_KEY_HANDLE_INVALID;
    if (!(k->usage & (encaps ? MBX2_U_ENCAPSULATE : MBX2_U_DECAPSULATE))) return CKR_KEY_FUNCTION_NOT_PERMITTED;
    if (P.kem.t.value_len && P.kem.t.value_len != KYBER_SSBYTES) return CKR_TEMPLATE_INCONSISTENT;
    uint8_t ss[KYBER_SSBYTES];
    int rc;
    if (encaps) {
        if (q->rx_len < KYBER_CIPHERTEXTBYTES) { r->out_len = KYBER_CIPHERTEXTBYTES; return CKR_BUFFER_TOO_SMALL; }
        rc = crypto_kem_enc(xout, ss, obj_val(k));              /* FIPS 203 7.2 check inside */
        if (rc) return CKR_KEY_TYPE_INCONSISTENT;
    } else {
        if (q->tx_len != KYBER_CIPHERTEXTBYTES) return CKR_ENCRYPTED_DATA_LEN_RANGE;
        copy_in(xin, q->tx, KYBER_CIPHERTEXTBYTES);             /* read once */
        rc = crypto_kem_dec(ss, xin, obj_val(k));               /* FIPS 203 7.3 check inside */
        if (rc) return CKR_KEY_TYPE_INCONSISTENT;
    }
    obj_t *o = new_secret(s, &P.kem.t, KYBER_SSBYTES);
    if (!o) { secure_zero(ss, sizeof ss); return CKR_DEVICE_MEMORY; }
    memcpy(o->v, ss, sizeof ss);
    secure_zero(ss, sizeof ss);
    if (encaps) {
        copy_out(q->rx, xout, KYBER_CIPHERTEXTBYTES);
        r->out_len = KYBER_CIPHERTEXTBYTES;
    }
    r->arg[0] = o->handle;
    return CKR_OK;
}

/* HKDF info of CX-SC v3: L(2) | 1 | suite | purpose | owner | ver | ctxlen | ctx */
static int info_is_public(const uint8_t *info, uint32_t n)
{
    return n >= 8 && info[2] == 0x01 && (info[4] == CX3_P_IV || info[4] == CX3_P_SID);
}

static uint32_t do_derive(sess_t *s, const token_req_t *q, token_resp_t *r)
{
    const mbx2_derive_t *d = &P.dv;
    int data = P.h.mech == CKM_HKDF_DATA;
    if (P.h.mech != CKM_HKDF_DERIVE && !data) return CKR_MECHANISM_INVALID;
    if (!d->extract && !d->expand) return CKR_MECHANISM_PARAM_INVALID;
    if (d->info_len > sizeof d->info || d->salt_len > sizeof d->salt || d->out_len == 0 ||
        d->out_len > (data ? 16u : (uint32_t)SMALL_MAX))
        return CKR_MECHANISM_PARAM_INVALID;
    obj_t *b = obj_get(d->base);
    if (!b || b->cls != CKO_SECRET_KEY) return CKR_KEY_HANDLE_INVALID;
    if (!(b->usage & MBX2_U_DERIVE)) return CKR_KEY_FUNCTION_NOT_PERMITTED;
    if (data && !info_is_public(d->info, d->info_len)) return CKR_KEY_FUNCTION_NOT_PERMITTED;

    uint8_t prk[SHA256_LEN], out[SMALL_MAX];
    const uint8_t *ikm = obj_val(b);
    uint32_t ikm_len = b->len;
    if (d->extract) {
        const uint8_t *salt = 0;
        uint32_t slen = 0;
        if (d->salt_type == CKF_HKDF_SALT_DATA) { salt = d->salt; slen = d->salt_len; }
        else if (d->salt_type == CKF_HKDF_SALT_KEY) {
            obj_t *sk = obj_get(d->salt_key);
            if (!sk || sk->cls != CKO_SECRET_KEY) return CKR_KEY_HANDLE_INVALID;
            salt = obj_val(sk);
            slen = sk->len;
        } else if (d->salt_type != CKF_HKDF_SALT_NULL) return CKR_MECHANISM_PARAM_INVALID;
        hkdf256_extract(prk, salt, slen, ikm, ikm_len);
    } else {
        if (ikm_len != SHA256_LEN) return CKR_KEY_SIZE_RANGE;
        memcpy(prk, ikm, SHA256_LEN);
    }
    if (d->expand) hkdf256_expand(out, d->out_len, prk, d->info, d->info_len);
    else if (d->out_len == SHA256_LEN) memcpy(out, prk, SHA256_LEN);
    else { secure_zero(prk, sizeof prk); return CKR_MECHANISM_PARAM_INVALID; }
    secure_zero(prk, sizeof prk);

    uint32_t rv = CKR_OK;
    if (data) {
        if (q->rx_len < d->out_len) rv = CKR_BUFFER_TOO_SMALL;
        else copy_out(q->rx, out, d->out_len);
        r->out_len = d->out_len;
    } else {
        obj_t *o = new_secret(s, &d->t, d->out_len);
        if (!o) rv = CKR_DEVICE_MEMORY;
        else { memcpy(o->v, out, d->out_len); r->arg[0] = o->handle; }
    }
    secure_zero(out, sizeof out);
    return rv;
}

static uint32_t do_sign(const token_req_t *q, token_resp_t *r, int verify)
{
    const mbx2_sign_t *g = &P.sg;
    obj_t *k = obj_get(g->key);
    if (!k) return CKR_KEY_HANDLE_INVALID;
    if (!(k->usage & (verify ? MBX2_U_VERIFY : MBX2_U_SIGN))) return CKR_KEY_FUNCTION_NOT_PERMITTED;
    if (g->ctx_len > sizeof g->ctx) return CKR_MECHANISM_PARAM_INVALID;
    uint32_t mlen = q->tx_len;
    if (verify) {
        if (g->sig_len > mlen) return CKR_ARGUMENTS_BAD;
        mlen -= g->sig_len;
    }
    if (q->tx_len > sizeof xin) return CKR_DATA_LEN_RANGE;
    copy_in(xin, q->tx, q->tx_len);                            /* message (+ signature), read once */

    if (P.h.mech == CKM_ML_DSA) {
        if (k->ktype != CKK_ML_DSA) return CKR_KEY_TYPE_INCONSISTENT;
        if (verify) {
            if (g->sig_len != MLDSA44_SIGBYTES) return CKR_SIGNATURE_LEN_RANGE;
            const uint8_t *pk = k->handle == h_dev_pub ? dev_pk : obj_val(k);
            return crypto_sign_verify_ctx(xin + mlen, MLDSA44_SIGBYTES, xin, mlen, g->ctx, g->ctx_len, pk)
                   ? CKR_SIGNATURE_INVALID : CKR_OK;
        }
        if (q->rx_len < MLDSA44_SIGBYTES) { r->out_len = MLDSA44_SIGBYTES; return CKR_BUFFER_TOO_SMALL; }
        static const uint8_t zero_rnd[MLDSA44_RNDBYTES];
        size_t siglen;
        crypto_sign_keypair_seed(xout, sk_tmp, obj_val(k));    /* sk from xi, pk is scratch */
        int rc = crypto_sign_signature_ctx_rnd(xout, &siglen, xin, mlen, g->ctx, g->ctx_len,
                                               g->hedge == CKH_DETERMINISTIC_REQUIRED ? zero_rnd : 0, sk_tmp);
        secure_zero(sk_tmp, sizeof sk_tmp);
        if (rc || siglen != MLDSA44_SIGBYTES) return CKR_FUNCTION_FAILED;
        copy_out(q->rx, xout, MLDSA44_SIGBYTES);
        r->out_len = MLDSA44_SIGBYTES;
        return CKR_OK;
    }
    if (P.h.mech == CKM_SHA256_HMAC) {
        if (k->cls != CKO_SECRET_KEY) return CKR_KEY_TYPE_INCONSISTENT;
        uint8_t mac[SHA256_LEN];
        hmac256(mac, obj_val(k), k->len, xin, mlen);
        uint32_t rv = CKR_OK;
        if (verify) {
            rv = (g->sig_len != SHA256_LEN || ct_differ(mac, xin + mlen, SHA256_LEN)) ? CKR_SIGNATURE_INVALID : CKR_OK;
        } else if (q->rx_len < SHA256_LEN) {
            r->out_len = SHA256_LEN;
            rv = CKR_BUFFER_TOO_SMALL;
        } else {
            copy_out(q->rx, mac, SHA256_LEN);
            r->out_len = SHA256_LEN;
        }
        secure_zero(mac, sizeof mac);
        return rv;
    }
    return CKR_MECHANISM_INVALID;
}

static uint32_t do_msg_init(sess_t *s, int enc)
{
    if (P.h.mech != CKM_AES_GCM) return CKR_MECHANISM_INVALID;
    obj_t *k = obj_get(P.hd.handle);
    if (!k || k->cls != CKO_SECRET_KEY || k->len != 32) return CKR_KEY_HANDLE_INVALID;
    if (!(k->usage & (enc ? MBX2_U_ENCRYPT : MBX2_U_DECRYPT))) return CKR_KEY_FUNCTION_NOT_PERMITTED;
    if (enc) {
        cx_gcm_init(&s->enc, obj_val(k));
        s->enc_on = 1; s->enc_key = k->handle; s->enc_ctr = 0; s->iv_locked = 0;
    } else {
        cx_gcm_init(&s->dec, obj_val(k));
        s->dec_on = 1; s->dec_key = k->handle;
    }
    return CKR_OK;
}

static uint32_t do_message(sess_t *s, const token_req_t *q, token_resp_t *r, int enc)
{
    const mbx2_gcm_t *g = &P.gcm;
    if (g->aad_len > sizeof g->aad) return CKR_MECHANISM_PARAM_INVALID;
    if (q->tx_len > REC_MAX) return CKR_DATA_LEN_RANGE;
    uint32_t n = q->tx_len;
    if (enc) {
        if (!s->enc_on || !obj_get(s->enc_key)) return CKR_OPERATION_NOT_INITIALIZED;
        if (g->ivgen != CKG_GENERATE_COUNTER_XOR) return CKR_MECHANISM_PARAM_INVALID;
        if (!s->iv_locked) { memcpy(s->iv_fixed, g->iv, 12); s->iv_locked = 1; }
        else if (ct_differ(s->iv_fixed, g->iv, 12)) return CKR_MECHANISM_PARAM_INVALID;   /* no nonce games */
        if (s->enc_ctr >= GCM_REC_LIMIT) return CKR_DATA_LEN_RANGE;
        if (q->rx_len < n + 28) { r->out_len = n + 28; return CKR_BUFFER_TOO_SMALL; }
        uint8_t iv[12];
        memcpy(iv, s->iv_fixed, 12);
        for (int i = 0; i < 8; i++) iv[4 + i] ^= (uint8_t)(s->enc_ctr >> (56 - 8 * i));
        s->enc_ctr++;
        copy_in(xin, q->tx, n);
        cx_gcm_seal(&s->enc, iv, g->aad, g->aad_len, xin, n, xin + n);
        memcpy(xin + n + 16, iv, 12);
        copy_out(q->rx, xin, n + 28);
        r->out_len = n + 28;
        secure_zero(xin, n + 28);
        return CKR_OK;
    }
    if (!s->dec_on || !obj_get(s->dec_key)) return CKR_OPERATION_NOT_INITIALIZED;
    if (q->rx_len < n) { r->out_len = n; return CKR_BUFFER_TOO_SMALL; }
    copy_in(xin, q->tx, n);                                     /* read once, then check the tag */
    if (cx_gcm_open(&s->dec, g->iv, g->aad, g->aad_len, xin, n, g->tag)) {
        secure_zero(xin, n);
        return CKR_AEAD_DECRYPT_FAILED;                         /* nothing released */
    }
    copy_out(q->rx, xin, n);
    secure_zero(xin, n);
    r->out_len = n;
    return CKR_OK;
}

static uint32_t do_msg_final(sess_t *s)
{
    secure_zero(&s->enc, sizeof s->enc);
    secure_zero(&s->dec, sizeof s->dec);
    s->enc_on = s->dec_on = s->iv_locked = 0;
    return CKR_OK;
}

/* BOOT_VERIFY_NS: header + signature in TX (copied), payload read in place
 * from the NS IMEM window the header names (the NS core is still in its ROM) */
static uint32_t do_boot_verify(const token_req_t *q, token_resp_t *r)
{
#ifdef CX_C1C2
    /* C1C2: the secure core verifies the application zone's images itself, before it
     * releases that core (and after the lock it cannot read outside the shared window,
     * where this command would look). Not a service here. */
    (void)q; (void)r;
    return CKR_FUNCTION_NOT_SUPPORTED;
#else
    if (!boot_class_open) return CKR_FUNCTION_NOT_SUPPORTED;
    if (q->tx_len != CXB_HDR_LEN + CXB_SIG_LEN) return CKR_ARGUMENTS_BAD;
    copy_in(xin, q->tx, CXB_HDR_LEN + CXB_SIG_LEN);
    cxb_header_t h;
    memcpy(&h, xin, sizeof h);
    if (h.load_addr < MBX_NS_WINDOW_LO || h.load_addr >= 0x80010000u ||
        h.payload_len > 0x80010000u - h.load_addr || h.entry < h.load_addr ||
        h.entry >= h.load_addr + h.payload_len)
        return CKR_DATA_INVALID;
    int rc = cx_boot_verify(xin, (const uint8_t *)(uintptr_t)h.load_addr, 0x10000u, CXB_TYPE_NS_APP,
                            P.bt.min_security_version, cx_boot_pk);
    if (rc) { r->arg[1] = (uint32_t)-rc; return CKR_SIGNATURE_INVALID; }
    status |= MBX2_ST_BOOT_DONE;
    r->arg[0] = h.entry;
    return CKR_OK;
#endif
}

/* ------------------------------------------------------------ dispatch */
#ifdef CX_DDR_BENCH
/* CX_C1C2 diagnostic build: the parts of one 4 KB ENCRYPT_MESSAGE as this core runs them
 * (record in from the shared window, seal, record out, wipe), in cycles */
static inline uint32_t bench_cyc(void) { uint32_t v; __asm__ volatile("csrr %0, mcycle" : "=r"(v)); return v; }
void token_bench(uint32_t t[4])
{
    static cx_gcm_t g;
    uint8_t key[32] = { 1 }, iv[12] = { 2 };
    volatile uint8_t *w = (volatile uint8_t *)0x85001000u;
    cx_gcm_init(&g, key);
    uint32_t c = bench_cyc();
    copy_in(xin, w, 4096);                              t[0] = bench_cyc() - c; c = bench_cyc();
    cx_gcm_seal(&g, iv, iv, 12, xin, 4096, xin + 4096); t[1] = bench_cyc() - c; c = bench_cyc();
    copy_out(w + 0x2000, xin, 4096 + 28);               t[2] = bench_cyc() - c; c = bench_cyc();
    secure_zero(xin, 4096 + 28);                        t[3] = bench_cyc() - c;
}
#endif

void token_dispatch(const token_req_t *q, token_resp_t *r)
{
    memset(r, 0, sizeof *r);
    if (q->param_len < sizeof(mbx2_hdr_t) || q->param_len > MBX2_PARAM_MAX) { r->rv = CKR_ARGUMENTS_BAD; return; }
    memset(&P, 0, sizeof P);
    copy_in(P.raw, q->param, q->param_len);                     /* the only read of PARAM */
    if (P.h.abi != MBX2_ABI || P.h.cmd != q->cmd) { r->rv = CKR_ARGUMENTS_BAD; return; }

    if (q->cmd == MBX2_HELLO) {
        r->arg[0] = status;
        r->arg[1] = MBX2_TOKEN_VERSION;
        r->rv = CKR_OK;
        return;
    }
    if (q->cmd == MBX2_BOOT_VERIFY_NS) { r->rv = do_boot_verify(q, r); return; }
    if (q->cmd == MBX2_OPEN_SESSION) { r->rv = do_open(r); return; }

    sess_t *s = sess_get(P.h.session);
    if (!s) { r->rv = CKR_SESSION_HANDLE_INVALID; return; }
    switch (q->cmd) {
    case MBX2_CLOSE_SESSION:     sess_close(s); r->rv = CKR_OK; break;
    case MBX2_GENERATE_RANDOM:   r->rv = do_random(q, r); break;
    case MBX2_GENERATE_KEY_PAIR: r->rv = do_keypair(s, r); break;
    case MBX2_GET_ATTRIBUTE:     r->rv = do_getattr(q, r); break;
    case MBX2_CREATE_OBJECT:     r->rv = do_create(s, q, r); break;
    case MBX2_DESTROY_OBJECT:    r->rv = do_destroy(s); break;
    case MBX2_ENCAPSULATE:       r->rv = do_kem(s, q, r, 1); break;
    case MBX2_DECAPSULATE:       r->rv = do_kem(s, q, r, 0); break;
    case MBX2_DERIVE_KEY:        r->rv = do_derive(s, q, r); break;
    case MBX2_SIGN:              r->rv = do_sign(q, r, 0); break;
    case MBX2_VERIFY:            r->rv = do_sign(q, r, 1); break;
    case MBX2_MSG_ENCRYPT_INIT:  r->rv = do_msg_init(s, 1); break;
    case MBX2_ENCRYPT_MESSAGE:   r->rv = do_message(s, q, r, 1); break;
    case MBX2_MSG_DECRYPT_INIT:  r->rv = do_msg_init(s, 0); break;
    case MBX2_DECRYPT_MESSAGE:   r->rv = do_message(s, q, r, 0); break;
    case MBX2_MSG_FINAL:         r->rv = do_msg_final(s); break;
    default:                     r->rv = CKR_FUNCTION_NOT_SUPPORTED; break;
    }
    secure_zero(&P, sizeof P);
}
