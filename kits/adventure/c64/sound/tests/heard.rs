use adv_view::tone;
use c64_sound::{Kind, Way, convert, curve, file, heard::RATE};
use std::f32::consts::TAU;

/// Whatever the program has itself can be recognised, and stays small.
#[test]
fn own_sounds() {
    for (kind, name) in ["bell", "cat", "door", "splash", "wind"].map(|n| (Kind::Sound, n)).into_iter().chain([(Kind::Music, "harbour")]) {
        let sound = if kind == Kind::Music { tone::music(name) } else { tone::sound(name) }.unwrap();
        let c = convert(kind, name, sound, true);
        let best = c.measured.iter().map(|m| m.1).fold(99.0, f32::min);
        assert!(best < 13.0, "{name}: {best}");
        assert!(c.voices.len() <= if kind == Kind::Music { 3 } else { 2 } && c.bytes() < 2000, "{name}: {}", c.bytes());
        // Heard as long as the original, give or take a picture.
        let long = c.voices.iter().map(|v| curve::read(&v.concat()).len()).max().unwrap() as f32 / 50.12;
        assert!((long - c.original.len() as f32 / RATE as f32).abs() < 0.06, "{name}: {long}");
    }
}

/// A recording from a file: four notes come out as these notes.
#[test]
fn a_recording() {
    let notes = [440.0f32, 660.0, 550.0, 880.0];
    let sound: Vec<f32> = (0..44_100)
        .map(|i| {
            let (t, nr) = (i as f32 / 44_100.0, i * 4 / 44_100);
            (TAU * notes[nr] * t).sin() * 0.5 * (-(t * 4.0).fract() * 2.0).exp()
        })
        .collect();
    let mut wav = tone::wav(&sound);
    wav[24..28].copy_from_slice(&44_100u32.to_le_bytes());
    let path = std::env::temp_dir().join(format!("c64-sound-{}.wav", std::process::id()));
    std::fs::write(&path, wav).unwrap();
    let read = file::read(&path).unwrap();
    std::fs::remove_file(&path).unwrap();
    let c = convert(Kind::Sound, "somebody's", read, false);
    assert_eq!(c.way, Way::Analysed);
    let voices: Vec<_> = c.voices.iter().map(|v| curve::read(&v.concat())).collect();
    for (i, hz) in notes.iter().enumerate() {
        let heard: Vec<f32> = voices.iter().map(|v| v[i * 50 / 4 + 5].freq as f32 * 0.058_725).collect();
        assert!(heard.iter().any(|h| (h / hz - 1.0).abs() < 0.02), "{hz}: {heard:?}");
    }
}
