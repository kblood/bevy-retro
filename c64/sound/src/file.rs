//! Reads `.wav` and `.ogg` as one channel at `heard::RATE`.

use crate::heard::RATE;
use std::path::Path;

type Res<T> = Result<T, Box<dyn std::error::Error>>;

pub fn read(path: &Path) -> Res<Vec<f32>> {
    let bytes = std::fs::read(path)?;
    let (samples, channels, rate) = if bytes.starts_with(b"OggS") { ogg(bytes)? } else { wav(&bytes)? };
    if channels == 0 || rate < 1000 {
        return Err("no sound in this file".into());
    }
    let one: Vec<f32> = samples.chunks(channels).map(|c| c.iter().sum::<f32>() / channels as f32).collect();
    Ok(resample(&one, rate as f64, RATE as f64))
}

/// Between two samples a straight line; from a higher rate first the middle of so many as become one.
pub fn resample(from: &[f32], rate: f64, to: f64) -> Vec<f32> {
    let step = rate / to;
    let count = (from.len() as f64 / step) as usize;
    if step <= 1.0 {
        return (0..count)
            .map(|i| {
                let at = i as f64 * step;
                let (k, part) = (at as usize, at.fract() as f32);
                from[k] + (from.get(k + 1).unwrap_or(&from[k]) - from[k]) * part
            })
            .collect();
    }
    let mut sums = Vec::with_capacity(from.len() + 1);
    sums.push(0f64);
    from.iter().for_each(|s| sums.push(sums[sums.len() - 1] + *s as f64));
    let until = |at: f64| {
        let k = (at as usize).min(from.len());
        sums[k] + from.get(k).map_or(0.0, |s| *s as f64 * at.fract())
    };
    (0..count).map(|i| ((until((i + 1) as f64 * step) - until(i as f64 * step)) / step) as f32).collect()
}

fn ogg(bytes: Vec<u8>) -> Res<(Vec<f32>, usize, u32)> {
    let mut reader = lewton::inside_ogg::OggStreamReader::new(std::io::Cursor::new(bytes))?;
    let mut out = vec![];
    while let Some(part) = reader.read_dec_packet_itl()? {
        out.extend(part.iter().map(|s| *s as f32 / 32_768.0));
    }
    Ok((out, reader.ident_hdr.audio_channels as usize, reader.ident_hdr.audio_sample_rate))
}

fn wav(b: &[u8]) -> Res<(Vec<f32>, usize, u32)> {
    let word = |at: usize| b.get(at..at + 2).map(|x| u16::from_le_bytes([x[0], x[1]])).ok_or("the file ends too early");
    let long = |at: usize| b.get(at..at + 4).map(|x| u32::from_le_bytes([x[0], x[1], x[2], x[3]])).ok_or("the file ends too early");
    if !b.starts_with(b"RIFF") || b.get(8..12) != Some(b"WAVE") {
        return Err("neither .wav nor .ogg".into());
    }
    let (mut at, mut form) = (12, None);
    while at + 8 <= b.len() {
        let (name, size, from) = (&b[at..at + 4], long(at + 4)? as usize, at + 8);
        if name == b"fmt " {
            let mut kind = word(from)?;
            if kind == 0xfffe {
                kind = word(from + 24)?;
            }
            form = Some((kind, word(from + 2)? as usize, long(from + 4)?, word(from + 14)?));
        } else if name == b"data" {
            let (kind, channels, rate, bits) = form.ok_or("no form before the sound")?;
            let data = &b[from..(from + size).min(b.len())];
            let out = match (kind, bits) {
                (1, 8) => data.iter().map(|s| (*s as f32 - 128.0) / 128.0).collect(),
                (1, 16 | 24 | 32) => data
                    .chunks_exact(bits as usize / 8)
                    .map(|s| s.iter().fold(0u32, |n, x| n >> 8 | (*x as u32) << 24) as i32 as f32 / 2_147_483_648.0)
                    .collect(),
                (3, 32) => data.chunks_exact(4).map(|s| f32::from_le_bytes([s[0], s[1], s[2], s[3]])).collect(),
                _ => return Err(format!("a .wav of kind {kind} with {bits} bits is not known here").into()),
            };
            return Ok((out, channels, rate));
        }
        at = from + size + (size & 1);
    }
    Err("no sound in this file".into())
}
