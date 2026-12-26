//! SOUND.BIN: the sounds and the music of the story as the Amiga has them (the finer ones of the A1200), see dos/shared/mixer.rs. Here
//! are also the tests of the mixer: the player runs the same one.

use adv_parts::{Machine, disk::Kind};

pub fn file(parts: &[amiga_pack::Made]) -> Vec<u8> {
    let kind = |p: &amiga_pack::Made| match p.kind {
        Kind::Sound => Some(0),
        Kind::Music => Some(1),
        _ => None,
    };
    let parts: Vec<(u8, u8, &[u8])> =
        parts.iter().filter(|p| p.only != Some(Machine::A500)).filter_map(|p| Some((kind(p)?, p.id, p.bytes.as_slice()))).collect();
    let mut out = (parts.len() as u32).to_le_bytes().to_vec();
    let mut at = 4 + parts.len() * 12;
    for (kind, nr, bytes) in &parts {
        out.extend([*kind, *nr, 0, 0]);
        out.extend((at as u32).to_le_bytes());
        out.extend((bytes.len() as u32).to_le_bytes());
        at += bytes.len();
    }
    parts.iter().for_each(|p| out.extend(p.2));
    out
}

#[cfg(test)]
mod tests {
    use crate::mixer::{Mixer, RATE, RING, Soft, Sounds, TICK};
    use amiga_bare_format::sound::{CLOCK, Sound};
    use amiga_bare_sound::player::{Chip, Player};
    use std::mem::MaybeUninit;

    /// A wave of 32 samples that says for ever.
    static WAVE: [u8; 32] = {
        let mut w = [0; 32];
        let mut i = 0;
        while i < 32 {
            w[i] = if i < 16 { 100 } else { 156 };
            i += 1;
        }
        w
    };

    /// A sound of `n` words after the silent one, 50 high.
    fn sound(n: usize) -> Sound<'static> {
        let mut b = vec![1, 0, ((n + 1) >> 8) as u8, (n + 1) as u8, 64, 0, 0, 0, 0, 0];
        b.extend(vec![50; n * 2]);
        Sound(b.leak())
    }

    #[test]
    fn the_chip_sounds_as_high_and_as_long_as_the_amigas() {
        let mut soft = Soft::new();
        soft.samples(0, &WAVE);
        soft.period(0, 300);
        soft.volume(0, 64);
        soft.on(1);
        let mut heard = vec![];
        for _ in 0..50 {
            let mut out = [0; TICK];
            soft.mix(&mut out);
            heard.extend(out);
        }
        assert_eq!(heard.len(), RATE as usize);
        let waves = heard.windows(2).filter(|w| w[0] < 128 && w[1] >= 128).count() as f64;
        let amiga = CLOCK as f64 / 300.0 / 32.0;
        assert!((waves - amiga).abs() < 1.5, "{waves} waves a second, the Amiga has {amiga}");
        assert_eq!((heard.iter().min(), heard.iter().max()), (Some(&78), Some(&178)));
        soft.off(1);
        let mut out = [0; TICK];
        soft.mix(&mut out);
        assert_eq!(out, [128; TICK]);
    }

    /// What the card hears when it asks every tick, and the mixer writes ahead and goes back for a sound, is what the player says when
    /// nothing is written ahead at all.
    #[test]
    fn a_sound_is_heard_at_once_although_the_ring_is_full() {
        let mut place = Box::new(MaybeUninit::<Mixer>::uninit());
        // SAFETY: the box is as large and aligned as it must be, and `begin` writes what is read.
        let mixer = unsafe {
            Mixer::begin(place.as_mut_ptr());
            &mut *place.as_mut_ptr()
        };
        let mut ring = vec![128u8; RING];
        let (mut player, mut soft) = (Player::new(), Soft::new());
        let (long, short) = (sound(4000), sound(200));
        for tick in 0..400u32 {
            let played = tick * TICK as u32;
            mixer.go_on(played, &mut ring);
            for (at, s) in [(30, long), (47, short), (333, long)] {
                if tick == at {
                    mixer.play(played, &mut ring, s);
                }
                // It is heard two ticks later.
                if tick == at + 2 {
                    player.play(s);
                }
            }
            let place = tick as usize % (RING / TICK) * TICK;
            if tick >= 2 {
                let mut want = [0; TICK];
                player.tick(&mut soft);
                soft.mix(&mut want);
                assert_eq!(ring[place..][..TICK], want, "tick {tick}");
            }
        }
        assert_eq!(mixer.late, 0);
        // The card alone for two seconds: it is late once, and then all is well again.
        mixer.go_on(500 * TICK as u32, &mut ring);
        mixer.go_on(501 * TICK as u32, &mut ring);
        assert_eq!(mixer.late, 1);
        assert!(mixer.written() > 560 * TICK as u32);
    }

    #[test]
    fn the_file_gives_back_what_it_got() {
        let part = |kind, id, only, bytes: &[u8]| amiga_pack::Made { kind, id, sub: 0, name: String::new(), bytes: bytes.to_vec(), only };
        use adv_parts::{Machine, disk::Kind};
        let file = super::file(&[
            part(Kind::Sound, 3, Some(Machine::A500), &[9; 12]),
            part(Kind::Sound, 3, Some(Machine::Aga), &[1; 12]),
            part(Kind::Letters, 3, None, &[7; 5]),
            part(Kind::Music, 3, Some(Machine::Aga), &[2; 20]),
        ]);
        let sounds = Sounds(&file);
        assert_eq!(sounds.sound(3).unwrap().0, [1; 12]);
        assert_eq!(sounds.music(3).unwrap().0, [2; 20]);
        assert!(sounds.sound(2).is_none() && Sounds(&[]).music(0).is_none());
    }
}
