use retro_c64_sound::{Kind, Way, convert, heard::RATE};
use std::f32::consts::TAU;

#[test]
fn a_tone_is_found_again() {
    let tone: Vec<f32> = (0..RATE / 2).map(|i| (i as f32 * 440.0 * TAU / RATE as f32).sin() * 0.5).collect();
    let made = convert(Kind::Sound, tone, None);
    assert_eq!(made.way, Way::Analysed);
    assert!(made.bytes() > 0);
    let heard = made.listen();
    assert!(heard.iter().any(|s| s.abs() > 0.05), "silent");
}
