namespace num_gcd;
import std;
import .internal.num_gcd_core;

struct Bezout {
    g: i64 = 0,
    x: i64 = 0,
    y: i64 = 0,
}

inline fn gcd_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "gcd(0, 0) is undefined";
}

inline fn gcd(a: i64, b: i64, out: i64&) -> i64 {
    out = 0;
    if a == 0 && b == 0 {
        return 1;
    }
    out = num_gcd_core::euclid_gcd(a, b);
    return 0;
}

inline fn extended_gcd(a: i64, b: i64, out: Bezout&) -> i64 {
    out = Bezout { .. };
    if a == 0 {
        if b == 0 { return 1; }
    }
    var x: i64 = 0;
    var y: i64 = 0;
    let g = num_gcd_core::ext_euclid(a, b, x, y);
    out = Bezout { g: g, x: x, y: y };
    return 0;
}
