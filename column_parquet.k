namespace column_parquet;

import std;

struct Column { data: i32[256] = [0; 256], present: bool[256] = [false; 256], n: i64 = 0 }
inline fn little(bytes: const u8[:], p: i64) -> i32 {
    let w = bytes[p..p + 4];
    let n: u32 = (w[0] as u32) | ((w[1] as u32) << 8) | ((w[2] as u32) << 16) | ((w[3] as u32) << 24);
    return n as! i32;
}

inline fn positive(s: const u8[:], pos: i64&) -> i64 {
    var x = 0; var p = pos;
    for j in 5 {
        if p >= s.len { pos = p; return -1; }
        let c = s[p]; p += 1;
        x |= ((c as i64) & 127) << (7 * j);
        if c < 128 { pos = p; if (x & 1) != 0 { return -1; } return x >> 1; } } pos = p; return -1;
}
inline fn page(s: const u8[:], limit: i64, out: Column&) -> bool {
    if s.len < 15 || s[0] != 21 || s[1] != 0 || s[2] != 21 { return false; }
    var p = 3; let size = positive(s, p);
    if size < 0 || p < 0 || p >= s.len || s[p] != 21 { return false; } p += 1;
    if positive(s, p) != size || p < 0 || p + 2 > s.len || s[p] != 44 || s[p + 1] != 21 { return false; } p += 2;
    let n = positive(s, p);
    if n < 0 || n > limit || n > 256 || size != 4 * n { return false; }
    let tail: u8[10] = [21, 0, 21, 6, 21, 6, 28, 0, 0, 0];
    if p < 0 || p + 10 > s.len || s[p..p + 10] != tail[..] || s.len - p - 10 < size { return false; }
    out = Column { .. }; out.n = n;
    let src = s[p + 10..p + 10 + 4 * n];
    for i in n {
        out.present[i] = true;
        let v: u32 = (src[4 * i] as u32) | ((src[4 * i + 1] as u32) << 8) | ((src[4 * i + 2] as u32) << 16) | ((src[4 * i + 3] as u32) << 24);
        out.data[i] = v as! i32;
    }
    return true;
}
inline fn read_columns(s: const u8[:], limit: i64, out: Column&) -> bool {
    if s.len < 12 || !starts_with(s, "PAR1") || !ends_with(s, "PAR1") { return false; }
    let footer = little(s, s.len - 8) as i64; if footer < 1 || footer > s.len - 12 { return false; }
    return page(s[4..s.len - 8 - footer], limit, out);
}
