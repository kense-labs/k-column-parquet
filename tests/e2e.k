import std;
import column_parquet from "..";
import os;

fn main() {
    var b: u8[>..] = []; assert(read_file("tests/plain.parquet", b)); var c = column_parquet::Column { .. };
    assert(column_parquet::read_columns(b, 4, c) && c.n == 4 && c.data[0] == -3 && c.data[3] == 9);
    assert(!column_parquet::read_columns(b, 3, c) && !column_parquet::read_columns(b[..b.len - 1], 4, c) && c.n == 4);
    print("E2E OK");
}
