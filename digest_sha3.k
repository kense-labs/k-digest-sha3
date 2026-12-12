namespace digest_sha3;

import std;

struct State { lane: u64[25] = [0; 25], used: i64 = 0 }
fn permute(a: u64[:]) {
    let rc: u64[24] = [0x1, 0x8082, 0x800000000000808a, 0x8000000080008000, 0x808b, 0x80000001, 0x8000000080008081, 0x8000000000008009,
       0x8a, 0x88, 0x80008009, 0x8000000a, 0x8000808b, 0x800000000000008b, 0x8000000000008089, 0x8000000000008003,
       0x8000000000008002, 0x8000000000000080, 0x800a, 0x800000008000000a, 0x8000000080008081, 0x8000000000008080, 0x80000001, 0x8000000080008008];
    let rho = [0, 1, 62, 28, 27, 36, 44, 6, 55, 20, 3, 10, 43, 25, 39, 41, 45, 15, 21, 8, 18, 2, 61, 56, 14];
    for r in 24 {
        var c: u64[5] = [0; 5]; var b: u64[25] = [0; 25];
        for j in 25 { c[j % 5] ^= a[j]; }
        for j in 25 { let x = j % 5; let y = j / 5;
            let v = a[j] ^ c[(x + 4) % 5] ^ rotl(c[(x + 1) % 5], 1);
            b[y + 5 * ((2 * x + 3 * y) % 5)] = rotl(v, rho[j]); }
        for j in 25 { let x = j % 5; let base = j - x;
            a[j] = b[j] ^ ((~b[base + (x + 1) % 5]) & b[base + (x + 2) % 5]); }
        a[0] ^= rc[r]; }
}
fn update_hash(h: State&, s: const u8[:]) {
    for c in s { h.lane[h.used / 8] ^= (c as u64) << (8 * (h.used % 8)); h.used += 1;
        if h.used == 136 { permute(h.lane); h.used = 0; } }
}
fn finish(h: State&) -> u8[32] {
    var a = h.lane; a[h.used / 8] ^= (6 as u64) << (8 * (h.used % 8)); a[16] ^= 0x8000000000000000;
    permute(a); var out: u8[32] = [0; 32];
    for j in 32 { out[j] = (a[j / 8] >> (8 * (j % 8))) as! u8; } return out;
}
fn sponge_hash(s: const u8[:]) -> u8[32] { var h = State { .. }; update_hash(h, s); return finish(h); }
