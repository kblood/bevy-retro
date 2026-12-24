//! Fixed-point numbers: metres in 16.16, directions and stretches in 12.20.

/// 16.16.
pub type Fx = i32;
/// 12.20.
pub type Dir = i32;
pub const ONE: Fx = 1 << 16;
pub const UNIT: Dir = 1 << 20;

/// The whole number `f * 2^shift` nearest to an IEEE single, the largest there is if it does not fit.
pub fn fixed(f: f32, shift: i32) -> i32 {
    let bits = f.to_bits();
    let exponent = (bits >> 23 & 255) as i32;
    if exponent == 0 {
        return 0;
    }
    let size = (bits & 0x7F_FFFF | 0x80_0000) as i64;
    let up = exponent - 150 + shift;
    let v = match up {
        0..=8 => size << up,
        9.. => i32::MAX as i64,
        -31..0 => (size + (1 << (-up - 1))) >> -up,
        _ => 0,
    };
    let v = v.min(i32::MAX as i64) as i32;
    if bits >> 31 != 0 { -v } else { v }
}

pub fn metres(p: [f32; 3]) -> [Fx; 3] {
    p.map(|v| fixed(v, 16))
}

/// The IEEE single nearest to `value / 2^shift`, made without a floating-point instruction.
pub fn float(value: i32, shift: i32) -> f32 {
    if value == 0 {
        return 0.0;
    }
    let sign = value as u32 & 0x8000_0000;
    let size = value.unsigned_abs();
    let zeros = size.leading_zeros() as i32;
    let whole = size << zeros; // the leading one at bit 31
    let mantissa = (whole >> 8) + (whole >> 7 & 1); // rounding may carry into the exponent, which is right
    let exponent = 127 + 31 - zeros - shift;
    f32::from_bits(sign | (((exponent - 1) as u32) << 23).wrapping_add(mantissa))
}

/// The same for a long number.
pub fn float_long(value: i64, shift: i32) -> f32 {
    let spare = 33 - value.unsigned_abs().leading_zeros() as i32;
    if spare > 0 { float((value >> spare) as i32, shift - spare) } else { float(value as i32, shift) }
}

/// `a * b / 65536`.
#[inline]
pub fn mul(a: i32, b: i32) -> i32 {
    (a as i64 * b as i64 >> 16) as i32
}
/// Something times a direction.
#[inline]
pub fn mul_dir(a: i32, d: Dir) -> i32 {
    (a as i64 * d as i64 >> 20) as i32
}
#[inline]
pub fn dot(a: [Dir; 3], b: [i32; 3]) -> i32 {
    (a[0] as i64 * b[0] as i64 + a[1] as i64 * b[1] as i64 + a[2] as i64 * b[2] as i64 >> 20) as i32
}

/// `a / b`, where the result has to fit; b is not 0. An x86 does this in one instruction, but the compiler calls a function.
/// If it does not fit, the largest there is.
#[cfg(target_arch = "x86")]
#[inline]
pub fn over(a: u64, b: u32) -> u32 {
    let (mut low, high) = (a as u32, (a >> 32) as u32);
    if high >= b {
        return u32::MAX;
    }
    // SAFETY: the upper half is smaller than the divisor, so the result fits and b is not 0.
    unsafe { core::arch::asm!("div {b:e}", b = in(reg) b, inout("eax") low, inout("edx") high => _, options(pure, nomem, nostack)) };
    low
}
#[cfg(not(target_arch = "x86"))]
#[inline]
pub fn over(a: u64, b: u32) -> u32 {
    if (a >> 32) as u32 >= b { u32::MAX } else { (a / b as u64) as u32 }
}

/// The angle from `ahead` to the left, 65536 for a whole turn, right to a quarter of a degree.
pub fn angle(left: i32, ahead: i32) -> u16 {
    let (a, b) = (left.unsigned_abs(), ahead.unsigned_abs());
    let (low, high) = (a.min(b), a.max(b));
    if high == 0 {
        return 0;
    }
    let r = over((low as u64) << 16, high).min(1 << 16);
    // The arc tangent up to an eighth of a turn.
    let eighth = (r >> 3) + ((r as u64 * (65536 - r as u64) >> 16) * 2848 >> 16) as u32;
    let quarter = if a > b { 16384 - eighth } else { eighth };
    let half = if ahead < 0 { 32768 - quarter } else { quarter };
    (if left < 0 { half.wrapping_neg() } else { half }) as u16
}

#[test]
fn angles() {
    for i in 0..720 {
        let a = i as f64 / 720.0 * core::f64::consts::TAU;
        let got = angle((a.sin() * 1e6) as i32, (a.cos() * 1e6) as i32);
        let wrong = got.wrapping_sub((i as f64 / 720.0 * 65536.0) as u16) as i16;
        assert!(wrong.abs() < 48, "{i} {wrong}");
    }
}

/// The whole part of the third root.
pub fn cube_root(v: u64) -> u32 {
    let mut root = 0u64;
    for bit in (0..21).rev() {
        let next = root | 1 << bit;
        if next * next * next <= v {
            root = next;
        }
    }
    root as u32
}

pub fn length(v: [i32; 3]) -> i32 {
    v.iter().map(|&c| (c as i64 * c as i64) as u64).sum::<u64>().isqrt() as i32
}

/// The length of the longest of three directions. Most things are not stretched, and then no root has to be worked out.
pub fn longest(axes: [[Dir; 3]; 3]) -> Dir {
    let square = axes.iter().map(|a| a.iter().map(|&c| (c as i64 * c as i64) as u64).sum::<u64>()).max().unwrap_or(0);
    const ONE: u64 = 1 << 40;
    // The next whole number begins at (2^20 + 1)^2, the one before at (2^20 - 1)^2.
    match square {
        ONE..=0x100_0020_0000 => UNIT,
        0xFF_FFE0_0001..ONE => UNIT - 1,
        _ => square.isqrt() as Dir,
    }
}

#[test]
fn the_longest_of_three() {
    for x in (UNIT - 3..=UNIT + 3).chain([1, 5 << 20]) {
        for y in [0, 1, 1023, 1448, 1449, 2048] {
            assert_eq!(longest([[x, 0, 0], [x, y, 0], [0, 0, x - 1]]), length([x, y, 0]), "{x} {y}");
        }
    }
}

#[test]
fn numbers_go_in_and_out() {
    for v in [0.0f32, 1.0, -1.0, 0.1, 639.75, -0.000_01, 1.428_571, 32767.0] {
        assert!((fixed(v, 16) as f32 / 65536.0 - v).abs() < 1.0 / 65536.0, "{v}");
        assert_eq!(float_long((v as f64 * (1u64 << 40) as f64) as i64, 40), v);
    }
    for v in [1, -1, ONE, 12345678, i32::MAX, i32::MIN, 0x01FF_FFFF] {
        assert_eq!(float(v, 16), (v as f64 / 65536.0) as f32);
    }
    assert_eq!((fixed(1e9, 16), length([3 << 16, -4 << 16, 0]), over(1 << 40, 1 << 10)), (i32::MAX, 5 << 16, 1 << 30));
}
