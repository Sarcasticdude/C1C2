q     = 3329
R_mod = 2**16 % q        # = 2285
inv_R = pow(R_mod, -1, q)  # = 169

# Montgomery‐reduce t in [0 .. q·R−1] to [0 .. q)
uint16_t montgomery_reduce(uint32_t t) {
    uint32_t m = (uint32_t)(t * q_inv) & 0xFFFF;  // low 16 bits
    uint32_t u = (t + m * q) >> 16;
    return (u < q) ? u : u - q;
}

# fqmul_k(a,b) = montgomery_reduce(a * b)
uint16_t fqmul_k(uint16_t a, uint16_t b) {
    return montgomery_reduce((uint32_t)a * b);
}

print(fqmul(100,200))   # → 1065
print(fqmul(123,321))   # → 1311
