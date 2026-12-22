//! Four voices of plain tones, all that an OPL2 or a Paula does without samples. The PC stays silent.
use bevy::prelude::*;
use retro_platform::VOICES;
pub use retro_platform::{Tone, Wave};

/// A tone that glides from one pitch to another while it fades.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Beep {
    pub wave: Wave,
    pub from_hz: f32,
    pub to_hz: f32,
    /// 0 to 1 at its beginning; it ends in silence.
    pub volume: f32,
    pub seconds: f32,
}

#[derive(Resource, Default)]
pub struct Sound {
    beeps: [Option<(Beep, f32)>; VOICES as usize],
    held: [Option<Tone>; VOICES as usize],
    sent: [Option<Tone>; VOICES as usize],
}

impl Sound {
    /// Instead of what the voice (0 to 3) plays now.
    pub fn play(&mut self, voice: u8, beep: Beep) {
        self.beeps[(voice % VOICES) as usize] = Some((beep, 0.0));
    }
    /// Sounds until the next call, whenever the voice has no beep to play: an engine, for example.
    pub fn hold(&mut self, voice: u8, tone: Option<Tone>) {
        self.held[(voice % VOICES) as usize] = tone;
    }
}

pub(crate) fn advance(time: Res<Time>, trial: Res<crate::Trial>, mut sound: ResMut<Sound>, mut screen: NonSendMut<crate::picture::Screen>) {
    let Sound { beeps, held, sent } = &mut *sound;
    for voice in 0..VOICES as usize {
        let mut now = held[voice];
        if let Some((beep, at)) = &mut beeps[voice] {
            let part = *at / beep.seconds.max(0.001);
            if part < 1.0 {
                // In 16 steps, so that a sound chip is not spoken to all the time.
                let step = (part * 16.0) as u8 as f32 / 16.0;
                let hz = beep.from_hz + (beep.to_hz - beep.from_hz) * step;
                let volume = beep.volume.clamp(0.0, 1.0) * (1.0 - step) * 63.0;
                now = Some(Tone { hz: hz.clamp(20.0, 12_000.0) as u16, volume: volume as u8, wave: beep.wave });
                *at += time.delta_secs();
            } else {
                beeps[voice] = None;
            }
        }
        // Trials are silent.
        if now != sent[voice] && trial.frames.is_none() {
            sent[voice] = now;
            screen.machine.tone(voice as u8, now);
        }
    }
}
