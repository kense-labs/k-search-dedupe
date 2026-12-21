namespace search_dedupe_core;

import std;

inline fn hamming16(a: i64, b: i64) -> i64 {
    let x = a ^ b;
    var c: i64 = 0;
    for bit in 0..16 {
        if (x & (1 << bit)) != 0 { c += 1; }
    }
    return c;
}
