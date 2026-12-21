namespace num_gcd_core;
import std;

inline fn abs_i64(x: i64) -> i64 { return if x < 0 { -x } else { x }; }

inline fn euclid_gcd(a_in: i64, b_in: i64) -> i64 {
    var a = abs_i64(a_in);
    var b = abs_i64(b_in);
    if a == 0 || b == 0 { return a | b; }
    let shift = ctz((a | b) as u64);
    a >>= ctz(a as u64);
    while b != 0 {
        b >>= ctz(b as u64);
        if a > b { let t = a; a = b; b = t; }
        b -= a;
    }
    return a << shift;
}

inline fn ext_euclid(a: i64, b: i64, x_out: i64&, y_out: i64&) -> i64 {
    var old_r = a;
    var r = b;
    var old_s: i64 = 1;
    var s:     i64 = 0;
    var old_t: i64 = 0;
    var t:     i64 = 1;
    while r != 0 {
        let q = old_r / r;
        let nr = old_r - q * r; old_r = r; r = nr;
        let ns = old_s - q * s; old_s = s; s = ns;
        let nt = old_t - q * t; old_t = t; t = nt;
    }
    if old_r < 0 {
        old_r = -old_r;
        old_s = -old_s;
        old_t = -old_t;
    }
    x_out = old_s;
    y_out = old_t;
    return old_r;
}
