import std;
import num_gcd from "..";

fn main() {
    var g: i64 = 0;
    // 01: positive, negative, single-zero inputs + Bezout identity
    assert(num_gcd::gcd(48, 18, g) == 0 && g == 6);
    assert(num_gcd::gcd(-12, 0, g) == 0 && g == 12);
    var bz = num_gcd::Bezout { .. };
    assert(num_gcd::extended_gcd(35, 15, bz) == 0 && bz.g == 5 && 35 * bz.x + 15 * bz.y == 5);

    // 02: gcd(0, 0) rejected explicitly
    let rc_z = num_gcd::gcd(0, 0, g);
    assert(rc_z == 1 && g == 0 && num_gcd::gcd_diagnostic(rc_z) == "gcd(0, 0) is undefined");

    // 03: coprime integers have gcd 1
    assert(num_gcd::gcd(17, -23, g) == 0 && g == 1);

    // 04: extended_gcd(0, 0) rejected & negative inputs normalize gcd > 0
    assert(num_gcd::extended_gcd(0, 0, bz) == 1);
    assert(num_gcd::extended_gcd(-35, -15, bz) == 0 && bz.g == 5 && (-35) * bz.x + (-15) * bz.y == 5);
    assert(num_gcd::gcd_diagnostic(0) == "ok");
    print("E2E OK");
}
