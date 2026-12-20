import std;
import num_gcd from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    let vals: i64[5] = [-6, -4, 0, 3, 6];
    for ai in 5 {
        for bi in 5 {
            let a = vals[ai];
            let b = vals[bi];
            let want = !(a == 0 && b == 0);
            var g: i64 = -1;
            let rc = num_gcd::gcd(a, b, g);
            var ok = true;
            if want {
                var bz = num_gcd::Bezout { .. };
                if rc != 0 || g <= 0 || (a % g) != 0 || (b % g) != 0 { ok = false; }
                if num_gcd::extended_gcd(a, b, bz) != 0 || bz.g != g || a * bz.x + b * bz.y != g { ok = false; }
            } else {
                if rc == 0 || g != 0 { ok = false; }
            }
            law(k, want, rc == 0, ok);
            k += 1;
        }
    }
}
