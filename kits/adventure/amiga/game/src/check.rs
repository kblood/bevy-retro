//! Whether the code made for this processor counts right: the compiler of the PC did the same sums when it built the program.
use core::ptr::read_volatile;

const NUMBERS: [u32; 14] = [0, 1, 3, 7, 10, 255, 32_768, 65_535, 65_536, 1_000_003, 0x7fff_ffff, 0x8000_0000, 0xffff_fff6, 0xffff_ffff];

const fn sum(a: u32, b: u32) -> u32 {
    let (i, j) = (a as i32, b as i32);
    let mut s = a.wrapping_mul(b) ^ i.wrapping_mul(j) as u32;
    if b != 0 {
        s = s.wrapping_mul(31).wrapping_add(a / b).wrapping_mul(31).wrapping_add(a % b);
        s = s.wrapping_mul(31).wrapping_add(i.wrapping_div(j) as u32).wrapping_mul(31).wrapping_add(i.wrapping_rem(j) as u32);
        s ^= (a as u16 / (b as u16 | 1)) as u32 + ((a as i16).wrapping_rem(b as i16 | 1)) as u32;
    }
    let wide = (a as u64) << 20 | b as u64;
    let product = wide.wrapping_mul(b as u64 | 0x1_0000_0001);
    s ^= (product >> (a & 63)) as u32 ^ (product / (a as u64 + 5)) as u32 ^ (product % (b as u64 + 9)) as u32;
    s ^= ((i as i64 * j as i64) >> (b & 31)) as u32 ^ a.leading_zeros() << 8 ^ b.trailing_zeros() ^ a.count_ones() << 16;
    s.rotate_left(b & 31) ^ a.checked_shl(b & 40).is_some() as u32
}

const fn table() -> [u32; 196] {
    let mut t = [0; 196];
    let mut i = 0;
    while i < t.len() {
        t[i] = sum(NUMBERS[i / 14], NUMBERS[i % 14]);
        i += 1;
    }
    t
}
static RIGHT: [u32; 196] = table();
static ASKED: [u32; 14] = NUMBERS;

/// How many sums came out wrong.
pub fn sums() -> usize {
    let number = |i: usize| unsafe { read_volatile(&ASKED[i]) };
    (0..196).filter(|&i| sum(number(i / 14), number(i % 14)) != unsafe { read_volatile(&RIGHT[i]) }).count()
}

/// How many moves of memory went wrong: every length to 70, even and odd places, also over themselves.
pub fn moves() -> usize {
    let mut wrong = 0;
    for length in 0..70 {
        for (from, to) in [(0, 80), (1, 80), (0, 81), (1, 81), (3, 82), (80, 3), (8, 9), (9, 8), (8, 11), (11, 8), (8, 28)] {
            let mut place = [0u8; 160];
            for (i, b) in place.iter_mut().enumerate() {
                *b = i as u8 ^ 0x5a;
            }
            place.copy_within(from..from + length, to);
            let right = |i: usize| (if (to..to + length).contains(&i) { i - to + from } else { i }) as u8 ^ 0x5a;
            wrong += (0..160).any(|i| unsafe { read_volatile(&place[i]) } != right(i)) as usize;
            place[to..to + length].fill(length as u8);
            wrong += place[to..to + length].iter().any(|b| unsafe { read_volatile(b) } != length as u8) as usize;
        }
    }
    wrong
}
