//! The four voices of [`Tone`] on the PC, as an OPL2 or a Paula give them. No thread: `pump` tops up the system's queue once a
//! picture and never waits. A machine without sound, or without the library for it, stays silent.
//!
//! Linux speaks to ALSA, which is loaded as the game runs, so nothing has to be installed to build. Windows speaks to `winmm`.
use retro_platform::{Tone, VOICES, Wave};

const RATE: u32 = 44_100;

struct Voice {
    tone: Option<Tone>,
    /// Where in the wave, 0 to 1.
    phase: f32,
    /// The loudness now, on its way to the tone's: a step would click.
    level: f32,
    /// What the noise holds until its next step.
    held: f32,
}

pub struct Synth {
    voices: [Voice; VOICES as usize],
    noise: u16,
}

impl Default for Synth {
    fn default() -> Synth {
        Synth { voices: std::array::from_fn(|_| Voice { tone: None, phase: 0.0, level: 0.0, held: 0.0 }), noise: 0xace1 }
    }
}

impl Synth {
    pub fn set(&mut self, voice: u8, tone: Option<Tone>) {
        self.voices[(voice % VOICES) as usize].tone = tone;
    }

    /// The next samples, 44100 a second.
    pub fn fill(&mut self, out: &mut [i16]) {
        for sample in out {
            let mut sum = 0.0;
            for v in &mut self.voices {
                let goal = v.tone.map_or(0.0, |t| t.volume.min(63) as f32 / 63.0);
                v.level += (goal - v.level).clamp(-0.01, 0.01);
                if v.level <= 0.0 {
                    continue;
                }
                // A voice that has just been stopped fades out in the shape it had.
                let (hz, wave) = v.tone.map_or((220, Wave::Soft), |t| (t.hz, t.wave));
                v.phase += hz as f32 / RATE as f32;
                let turned = v.phase >= 1.0;
                v.phase -= v.phase.floor();
                let p = v.phase;
                let value = match wave {
                    Wave::Square => {
                        if p < 0.5 {
                            0.6
                        } else {
                            -0.6
                        }
                    }
                    Wave::Soft => 4.0 * (p - 0.5).abs() - 1.0,
                    Wave::Saw => 2.0 * p - 1.0,
                    Wave::Noise => {
                        if turned {
                            let bit = (self.noise ^ (self.noise >> 2) ^ (self.noise >> 3) ^ (self.noise >> 5)) & 1;
                            self.noise = (self.noise >> 1) | (bit << 15);
                            v.held = self.noise as f32 / 32_768.0 - 1.0;
                        }
                        v.held
                    }
                };
                sum += value * v.level;
            }
            // Room for all four at once.
            *sample = (sum * 0.22 * 32_767.0).clamp(-32_767.0, 32_767.0) as i16;
        }
    }
}

pub struct Audio {
    synth: Synth,
    out: system::Out,
}

impl Audio {
    pub fn open() -> Option<Audio> {
        Some(Audio { synth: Synth::default(), out: system::Out::open()? })
    }
    pub fn tone(&mut self, voice: u8, tone: Option<Tone>) {
        self.synth.set(voice, tone);
    }
    pub fn pump(&mut self) {
        self.out.pump(&mut self.synth);
    }
}

#[cfg(target_os = "linux")]
mod system {
    use super::{RATE, Synth};
    use std::ffi::{CStr, c_char, c_int, c_long, c_uint, c_ulong, c_void};

    #[link(name = "dl")]
    unsafe extern "C" {
        fn dlopen(file: *const c_char, mode: c_int) -> *mut c_void;
        fn dlsym(library: *mut c_void, name: *const c_char) -> *mut c_void;
    }

    type Open = unsafe extern "C" fn(*mut *mut c_void, *const c_char, c_int, c_int) -> c_int;
    type SetParams = unsafe extern "C" fn(*mut c_void, c_int, c_int, c_uint, c_uint, c_int, c_uint) -> c_int;
    type Avail = unsafe extern "C" fn(*mut c_void) -> c_long;
    type Write = unsafe extern "C" fn(*mut c_void, *const c_void, c_ulong) -> c_long;
    type Recover = unsafe extern "C" fn(*mut c_void, c_int, c_int) -> c_int;
    type Close = unsafe extern "C" fn(*mut c_void) -> c_int;

    pub struct Out {
        pcm: *mut c_void,
        avail: Avail,
        write: Write,
        recover: Recover,
        close: Close,
        samples: [i16; 1024],
    }

    impl Out {
        pub fn open() -> Option<Out> {
            // Safe: the names and signatures are those of ALSA's `pcm.h`, and nothing is used that did not load.
            unsafe {
                let library = dlopen(c"libasound.so.2".as_ptr(), 2);
                if library.is_null() {
                    return None;
                }
                let find = |name: &CStr| {
                    let at = dlsym(library, name.as_ptr());
                    (!at.is_null()).then_some(at)
                };
                let open: Open = std::mem::transmute(find(c"snd_pcm_open")?);
                let set: SetParams = std::mem::transmute(find(c"snd_pcm_set_params")?);
                let avail: Avail = std::mem::transmute(find(c"snd_pcm_avail_update")?);
                let write: Write = std::mem::transmute(find(c"snd_pcm_writei")?);
                let recover: Recover = std::mem::transmute(find(c"snd_pcm_recover")?);
                let close: Close = std::mem::transmute(find(c"snd_pcm_close")?);
                let mut pcm = std::ptr::null_mut();
                // Playback, without waiting.
                if open(&mut pcm, c"default".as_ptr(), 0, 1) < 0 {
                    return None;
                }
                // 16 bit little-endian, interleaved, one channel, 60 ms in the queue.
                if set(pcm, 2, 3, 1, RATE, 1, 60_000) < 0 {
                    close(pcm);
                    return None;
                }
                Some(Out { pcm, avail, write, recover, close, samples: [0; 1024] })
            }
        }

        pub fn pump(&mut self, synth: &mut Synth) {
            // Safe: the handle is open, and no more is read than `samples` holds.
            unsafe {
                let mut room = (self.avail)(self.pcm);
                if room < 0 {
                    // The queue ran dry, after a long picture for example.
                    if (self.recover)(self.pcm, room as c_int, 1) < 0 {
                        return;
                    }
                    room = (self.avail)(self.pcm);
                }
                let mut room = room.clamp(0, 8192) as usize;
                while room > 0 {
                    let n = room.min(self.samples.len());
                    synth.fill(&mut self.samples[..n]);
                    let written = (self.write)(self.pcm, self.samples.as_ptr().cast(), n as c_ulong);
                    if written <= 0 {
                        if written < 0 {
                            (self.recover)(self.pcm, written as c_int, 1);
                        }
                        return;
                    }
                    room -= n;
                }
            }
        }
    }

    impl Drop for Out {
        fn drop(&mut self) {
            // Safe: opened above and closed once.
            unsafe { (self.close)(self.pcm) };
        }
    }
}

#[cfg(windows)]
mod system {
    use super::{RATE, Synth};
    use std::ffi::c_void;

    #[repr(C)]
    struct Format {
        tag: u16,
        channels: u16,
        rate: u32,
        bytes: u32,
        align: u16,
        bits: u16,
        extra: u16,
    }
    #[repr(C)]
    struct Header {
        data: *mut i16,
        length: u32,
        recorded: u32,
        user: usize,
        flags: u32,
        loops: u32,
        next: *mut c_void,
        reserved: usize,
    }
    const DONE: u32 = 1;

    #[link(name = "winmm")]
    unsafe extern "system" {
        fn waveOutOpen(out: *mut *mut c_void, device: u32, format: *const Format, callback: usize, data: usize, flags: u32) -> u32;
        fn waveOutPrepareHeader(out: *mut c_void, header: *mut Header, size: u32) -> u32;
        fn waveOutUnprepareHeader(out: *mut c_void, header: *mut Header, size: u32) -> u32;
        fn waveOutWrite(out: *mut c_void, header: *mut Header, size: u32) -> u32;
        fn waveOutReset(out: *mut c_void) -> u32;
        fn waveOutClose(out: *mut c_void) -> u32;
    }

    const BLOCKS: usize = 5;
    /// A sixtieth of a second.
    const BLOCK: usize = 735;
    const SIZE: u32 = size_of::<Header>() as u32;

    pub struct Out {
        out: *mut c_void,
        /// On the heap and never moved: the system holds on to them.
        headers: Box<[Header; BLOCKS]>,
        samples: Box<[[i16; BLOCK]; BLOCKS]>,
    }

    impl Out {
        pub fn open() -> Option<Out> {
            let format = Format { tag: 1, channels: 1, rate: RATE, bytes: RATE * 2, align: 2, bits: 16, extra: 0 };
            let mut out = std::ptr::null_mut();
            // Safe: the structures are those of `mmeapi.h`.
            unsafe {
                // The system's own choice of device, no callback.
                if waveOutOpen(&mut out, u32::MAX, &format, 0, 0, 0) != 0 {
                    return None;
                }
                let mut samples = Box::new([[0i16; BLOCK]; BLOCKS]);
                let mut headers = Box::new(std::array::from_fn::<Header, BLOCKS, _>(|i| Header {
                    data: samples[i].as_mut_ptr(),
                    length: (BLOCK * 2) as u32,
                    recorded: 0,
                    user: 0,
                    flags: 0,
                    loops: 0,
                    next: std::ptr::null_mut(),
                    reserved: 0,
                }));
                for header in headers.iter_mut() {
                    waveOutPrepareHeader(out, header, SIZE);
                    header.flags |= DONE;
                }
                Some(Out { out, headers, samples })
            }
        }

        pub fn pump(&mut self, synth: &mut Synth) {
            for (header, samples) in self.headers.iter_mut().zip(self.samples.iter_mut()) {
                // Safe: a block the system says it is done with is ours again.
                unsafe {
                    if std::ptr::read_volatile(&header.flags) & DONE != 0 {
                        synth.fill(samples);
                        header.flags &= !DONE;
                        waveOutWrite(self.out, header, SIZE);
                    }
                }
            }
        }
    }

    impl Drop for Out {
        fn drop(&mut self) {
            // Safe: after the reset the system holds no block.
            unsafe {
                waveOutReset(self.out);
                for header in self.headers.iter_mut() {
                    waveOutUnprepareHeader(self.out, header, SIZE);
                }
                waveOutClose(self.out);
            }
        }
    }
}

#[cfg(not(any(windows, target_os = "linux")))]
mod system {
    pub struct Out;
    impl Out {
        pub fn open() -> Option<Out> {
            None
        }
        pub fn pump(&mut self, _: &mut super::Synth) {}
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn loudest(synth: &mut Synth) -> i16 {
        let mut out = [0; 2000];
        synth.fill(&mut out);
        out[1000..].iter().map(|s| s.abs()).max().unwrap()
    }

    #[test]
    fn every_wave_sounds_and_stops() {
        for wave in [Wave::Square, Wave::Soft, Wave::Saw, Wave::Noise] {
            let mut synth = Synth::default();
            assert_eq!(loudest(&mut synth), 0);
            synth.set(2, Some(Tone { hz: 440, volume: 63, wave }));
            assert!(loudest(&mut synth) > 3000, "{wave:?}");
            synth.set(2, None);
            assert_eq!(loudest(&mut synth), 0, "{wave:?}");
        }
    }
}
