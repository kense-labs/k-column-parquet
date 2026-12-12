import std;
import column_parquet from "..";
import os;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 64 { let n = i % 16 + 1; var s: u8[85] = [0; 85]; let start: u8[3] = [21, 0, 21]; for j in 3 { s[j] = start[j]; } var p = 3;
        for j in 2 { if j == 1 { s[p] = 21; p += 1; } s[p] = (8 * n) as u8; p += 1; if n == 16 { s[p] = 1; p += 1; } }
        let rest: u8[13] = [44, 21, (2 * n) as u8, 21, 0, 21, 6, 21, 6, 28, 0, 0, 0]; for j in 13 { s[p + j] = rest[j]; } p += 13;
        var c = column_parquet::Column { .. }; let ok = column_parquet::page(s[..p + 4 * n - i / 32], if i % 32 < 16 { 16 } else { n - 1 }, c);
        law(i, i < 16, ok, if ok { c.n == n && c.present[n - 1] } else { c.n == 0 }); }
}
