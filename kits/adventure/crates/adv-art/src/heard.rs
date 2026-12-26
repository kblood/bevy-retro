//! Reads recordings, `.wav` and `.ogg`, for whoever has to know what is in them: the editor before it takes one, the makers of the
//! versions for old machines. The game itself leaves that to Bevy, which reads the same kinds.

/// One channel, from -1 to 1.
#[derive(Clone, Debug, PartialEq)]
pub struct Heard {
    pub samples: Vec<f32>,
    /// Samples a second.
    pub rate: u32,
}

impl Heard {
    pub fn seconds(&self) -> f32 {
        self.samples.len() as f32 / self.rate as f32
    }

    /// The loudest place.
    pub fn peak(&self) -> f32 {
        self.samples.iter().fold(0.0, |m, s| m.max(s.abs()))
    }
}

pub fn read(bytes: &[u8]) -> Result<Heard, String> {
    let (samples, channels, rate) = if bytes.starts_with(b"OggS") { ogg(bytes)? } else { wav(bytes)? };
    if channels == 0 || rate < 1000 || samples.len() < channels {
        return Err("there is no sound in it".into());
    }
    let samples = samples.chunks(channels).map(|c| c.iter().sum::<f32>() / channels as f32).collect();
    Ok(Heard { samples, rate })
}

type Read = Result<(Vec<f32>, usize, u32), String>;

fn ogg(bytes: &[u8]) -> Read {
    let bad = |e: lewton::VorbisError| format!("this OGG file can not be read ({e}); it has to be Vorbis");
    let mut reader = lewton::inside_ogg::OggStreamReader::new(std::io::Cursor::new(bytes)).map_err(bad)?;
    let mut out = Vec::new();
    while let Some(part) = reader.read_dec_packet_itl().map_err(bad)? {
        out.extend(part.iter().map(|s| *s as f32 / 32_768.0));
    }
    Ok((out, reader.ident_hdr.audio_channels as usize, reader.ident_hdr.audio_sample_rate))
}

fn wav(b: &[u8]) -> Read {
    let early = "the file ends too early";
    let word = |at: usize| b.get(at..at + 2).map(|x| u16::from_le_bytes([x[0], x[1]])).ok_or(early);
    let long = |at: usize| b.get(at..at + 4).map(|x| u32::from_le_bytes([x[0], x[1], x[2], x[3]])).ok_or(early);
    if !b.starts_with(b"RIFF") || b.get(8..12) != Some(b"WAVE") {
        return Err("it is neither WAV nor OGG".into());
    }
    let (mut at, mut form) = (12, None);
    while at + 8 <= b.len() {
        let (name, size, from) = (&b[at..at + 4], long(at + 4)? as usize, at + 8);
        if name == b"fmt " {
            // 0xfffe: the kind stands further on.
            let kind = word(from)?;
            let kind = if kind == 0xfffe { word(from + 24)? } else { kind };
            form = Some((kind, word(from + 2)? as usize, long(from + 4)?, word(from + 14)?));
        } else if name == b"data" {
            let (kind, channels, rate, bits) = form.ok_or(early)?;
            let data = &b[from..from.saturating_add(size).min(b.len())];
            let out = match (kind, bits) {
                (1, 8) => data.iter().map(|s| (*s as f32 - 128.0) / 128.0).collect(),
                (1, 16 | 24 | 32) => data
                    .chunks_exact(bits as usize / 8)
                    .map(|s| s.iter().fold(0u32, |n, x| n >> 8 | (*x as u32) << 24) as i32 as f32 / 2_147_483_648.0)
                    .collect(),
                (3, 32) => data.as_chunks().0.iter().map(|s| f32::from_le_bytes(*s)).collect(),
                _ => return Err(format!("this kind of WAV is not known here ({kind}, {bits} bits): save it as 16 bit PCM")),
            };
            return Ok((out, channels, rate));
        }
        at = from.saturating_add(size).saturating_add(size & 1);
    }
    Err("there is no sound in it".into())
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::tone;

    #[test]
    fn what_was_written_is_read() {
        let bell = tone::sound("bell").unwrap();
        let heard = read(&tone::wav(&bell)).unwrap();
        assert_eq!((heard.rate, heard.samples.len()), (tone::RATE, bell.len()));
        assert!(heard.samples.iter().zip(&bell).all(|(a, b)| (a - b).abs() < 1e-3));
        // Two channels with 24 bits each: the middle of both.
        let mut b = tone::wav(&[]);
        b.truncate(36);
        (b[22], b[34]) = (2, 24);
        b.extend(b"data\x06\0\0\0\0\0\x40\0\0\0");
        assert_eq!(read(&b).unwrap().samples, [0.25]);
        for bad in [&b"RIFF"[..], b"OggS and nothing", b"\x89PNG", &b[..30]] {
            assert!(read(bad).is_err());
        }
    }
}
