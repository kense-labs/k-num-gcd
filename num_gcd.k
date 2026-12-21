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

inline fn lcm(a: i64, b: i64, out: i64&) -> i64 {
    out = 0;
    if a == 0 && b == 0 { return 1; }
    if a == 0 || b == 0 { return 0; }
    let g = num_gcd_core::euclid_gcd(a, b);
    let aa = num_gcd_core::abs_i64(a);
    let bb = num_gcd_core::abs_i64(b);
    out = (aa / g) * bb;
    return 0;
}

inline fn is_coprime(a: i64, b: i64) -> bool {
    if a == 0 && b == 0 { return false; }
    return num_gcd_core::euclid_gcd(a, b) == 1;
}

inline fn is_divisible(a: i64, b: i64) -> bool {
    if b == 0 { return false; }
    return (a % b) == 0;
}

inline fn divisor_count(n_in: i64) -> i64 {
    let n = num_gcd_core::abs_i64(n_in);
    if n == 0 { return 0; }
    var cnt: i64 = 0;
    var d: i64 = 1;
    while d * d <= n {
        if n % d == 0 {
            cnt += if d * d == n { 1 } else { 2 };
        }
        d += 1;
    }
    return cnt;
}

inline fn divisor_sum(n_in: i64) -> i64 {
    let n = num_gcd_core::abs_i64(n_in);
    if n == 0 { return 0; }
    var sum: i64 = 0;
    var d: i64 = 1;
    while d * d <= n {
        if n % d == 0 {
            let q = n / d;
            sum += if d == q { d } else { d + q };
        }
        d += 1;
    }
    return sum;
}
