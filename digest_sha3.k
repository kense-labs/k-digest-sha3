namespace digest_sha3;

import std;

let RC: u64[24] = [
    0x0000000000000001, 0x0000000000008082, 0x800000000000808a, 0x8000000080008000,
    0x000000000000808b, 0x0000000080000001, 0x8000000080008081, 0x8000000000008009,
    0x000000000000008a, 0x0000000000000088, 0x0000000080008009, 0x000000008000000a,
    0x000000008000808b, 0x800000000000008b, 0x8000000000008089, 0x8000000000008003,
    0x8000000000008002, 0x8000000000000080, 0x000000000000800a, 0x800000008000000a,
    0x8000000080008081, 0x8000000000008080, 0x0000000080000001, 0x8000000080008008,
];

struct State { lane: u64[25] = [0; 25], used: i64 = 0 }

inline fn load_u64_le(b: const u8[:], o: i64) -> u64 {
    return (b[o] as u64) | ((b[o + 1] as u64) << 8) | ((b[o + 2] as u64) << 16) | ((b[o + 3] as u64) << 24)
         | ((b[o + 4] as u64) << 32) | ((b[o + 5] as u64) << 40) | ((b[o + 6] as u64) << 48) | ((b[o + 7] as u64) << 56);
}

inline fn permute_arr(a: u64[25]&) {
    let rc = RC;
    var a0 = a[0]; var a1 = a[1]; var a2 = a[2]; var a3 = a[3]; var a4 = a[4];
    var a5 = a[5]; var a6 = a[6]; var a7 = a[7]; var a8 = a[8]; var a9 = a[9];
    var a10 = a[10]; var a11 = a[11]; var a12 = a[12]; var a13 = a[13]; var a14 = a[14];
    var a15 = a[15]; var a16 = a[16]; var a17 = a[17]; var a18 = a[18]; var a19 = a[19];
    var a20 = a[20]; var a21 = a[21]; var a22 = a[22]; var a23 = a[23]; var a24 = a[24];
    for r in 24 {
        let c0 = a0 ^ a5 ^ a10 ^ a15 ^ a20;
        let c1 = a1 ^ a6 ^ a11 ^ a16 ^ a21;
        let c2 = a2 ^ a7 ^ a12 ^ a17 ^ a22;
        let c3 = a3 ^ a8 ^ a13 ^ a18 ^ a23;
        let c4 = a4 ^ a9 ^ a14 ^ a19 ^ a24;
        let d0 = c4 ^ rotl(c1, 1);
        let d1 = c0 ^ rotl(c2, 1);
        let d2 = c1 ^ rotl(c3, 1);
        let d3 = c2 ^ rotl(c4, 1);
        let d4 = c3 ^ rotl(c0, 1);
        let b0 = a0 ^ d0;
        let b1 = rotl(a6 ^ d1, 44);
        let b2 = rotl(a12 ^ d2, 43);
        let b3 = rotl(a18 ^ d3, 21);
        let b4 = rotl(a24 ^ d4, 14);
        let b5 = rotl(a3 ^ d3, 28);
        let b6 = rotl(a9 ^ d4, 20);
        let b7 = rotl(a10 ^ d0, 3);
        let b8 = rotl(a16 ^ d1, 45);
        let b9 = rotl(a22 ^ d2, 61);
        let b10 = rotl(a1 ^ d1, 1);
        let b11 = rotl(a7 ^ d2, 6);
        let b12 = rotl(a13 ^ d3, 25);
        let b13 = rotl(a19 ^ d4, 8);
        let b14 = rotl(a20 ^ d0, 18);
        let b15 = rotl(a4 ^ d4, 27);
        let b16 = rotl(a5 ^ d0, 36);
        let b17 = rotl(a11 ^ d1, 10);
        let b18 = rotl(a17 ^ d2, 15);
        let b19 = rotl(a23 ^ d3, 56);
        let b20 = rotl(a2 ^ d2, 62);
        let b21 = rotl(a8 ^ d3, 55);
        let b22 = rotl(a14 ^ d4, 39);
        let b23 = rotl(a15 ^ d0, 41);
        let b24 = rotl(a21 ^ d1, 2);
        a0 = b0 ^ ((~b1) & b2);
        a1 = b1 ^ ((~b2) & b3);
        a2 = b2 ^ ((~b3) & b4);
        a3 = b3 ^ ((~b4) & b0);
        a4 = b4 ^ ((~b0) & b1);
        a5 = b5 ^ ((~b6) & b7);
        a6 = b6 ^ ((~b7) & b8);
        a7 = b7 ^ ((~b8) & b9);
        a8 = b8 ^ ((~b9) & b5);
        a9 = b9 ^ ((~b5) & b6);
        a10 = b10 ^ ((~b11) & b12);
        a11 = b11 ^ ((~b12) & b13);
        a12 = b12 ^ ((~b13) & b14);
        a13 = b13 ^ ((~b14) & b10);
        a14 = b14 ^ ((~b10) & b11);
        a15 = b15 ^ ((~b16) & b17);
        a16 = b16 ^ ((~b17) & b18);
        a17 = b17 ^ ((~b18) & b19);
        a18 = b18 ^ ((~b19) & b15);
        a19 = b19 ^ ((~b15) & b16);
        a20 = b20 ^ ((~b21) & b22);
        a21 = b21 ^ ((~b22) & b23);
        a22 = b22 ^ ((~b23) & b24);
        a23 = b23 ^ ((~b24) & b20);
        a24 = b24 ^ ((~b20) & b21);
        a0 ^= rc[r];
    }
    a[0] = a0; a[1] = a1; a[2] = a2; a[3] = a3; a[4] = a4;
    a[5] = a5; a[6] = a6; a[7] = a7; a[8] = a8; a[9] = a9;
    a[10] = a10; a[11] = a11; a[12] = a12; a[13] = a13; a[14] = a14;
    a[15] = a15; a[16] = a16; a[17] = a17; a[18] = a18; a[19] = a19;
    a[20] = a20; a[21] = a21; a[22] = a22; a[23] = a23; a[24] = a24;
}

fn update_hash(h: State&, s: const u8[:]) {
    var pos: i64 = 0;
    let n = s.len;
    if h.used > 0 {
        let need = 136 - h.used;
        let take = if n < need { n } else { need };
        for i in take {
            let u = h.used;
            let li = u >> 3;
            if li >= 0 && li < 17 { h.lane[li] ^= (s[i] as u64) << ((u & 7) << 3); }
            h.used = u + 1;
        }
        pos = take;
        if h.used == 136 { permute_arr(h.lane); h.used = 0; }
    }
    while pos >= 0 && pos + 136 <= n {
        let b = s[pos..pos + 136];
        for i in 17 { h.lane[i] ^= load_u64_le(b, i * 8); }
        permute_arr(h.lane);
        pos += 136;
    }
    if pos >= 0 && pos < n {
        let rem = s[pos..n];
        for c in rem {
            let u = h.used;
            let li = u >> 3;
            if li >= 0 && li < 17 { h.lane[li] ^= (c as u64) << ((u & 7) << 3); }
            h.used = u + 1;
        }
    }
}

fn finish(h: State&) -> u8[32] {
    var a = h.lane; a[h.used / 8] ^= (6 as u64) << (8 * (h.used % 8)); a[16] ^= 0x8000000000000000;
    permute_arr(a);
    var out: u8[32] = [0; 32];
    for j in 4 {
        let w = a[j];
        out[j * 8] = (w & 255) as! u8;
        out[j * 8 + 1] = ((w >> 8) & 255) as! u8;
        out[j * 8 + 2] = ((w >> 16) & 255) as! u8;
        out[j * 8 + 3] = ((w >> 24) & 255) as! u8;
        out[j * 8 + 4] = ((w >> 32) & 255) as! u8;
        out[j * 8 + 5] = ((w >> 40) & 255) as! u8;
        out[j * 8 + 6] = ((w >> 48) & 255) as! u8;
        out[j * 8 + 7] = (w >> 56) as! u8;
    }
    return out;
}

inline fn sponge_hash(s: const u8[:]) -> u8[32] { var h = State { .. }; update_hash(h, s); return finish(h); }
