//! Indexed PNG output for headless comparisons, using an uncompressed zlib block.
use retro_draw::above::{HEIGHT, WIDTH};
use std::{
    fs::File,
    io::{self, Write},
    path::Path,
};

pub fn save(path: &Path, pixels: &[u8], palette: &[[u8; 3]; 256]) -> io::Result<()> {
    assert_eq!(pixels.len(), WIDTH * HEIGHT);
    let mut file = File::create(path)?;
    file.write_all(b"\x89PNG\r\n\x1a\n")?;
    let mut header = [0; 13];
    header[..4].copy_from_slice(&(WIDTH as u32).to_be_bytes());
    header[4..8].copy_from_slice(&(HEIGHT as u32).to_be_bytes());
    header[8] = 8;
    header[9] = 3; // indexed colour
    chunk(&mut file, b"IHDR", &header)?;
    chunk(&mut file, b"PLTE", palette.as_flattened())?;

    const SIZE: u16 = ((WIDTH + 1) * HEIGHT) as u16;
    const { assert!((WIDTH + 1) * HEIGHT <= u16::MAX as usize) };
    let mut zlib = Vec::with_capacity(usize::from(SIZE) + 11);
    zlib.extend([0x78, 0x01, 0x01]);
    zlib.extend(SIZE.to_le_bytes());
    zlib.extend((!SIZE).to_le_bytes());
    let (mut a, mut b) = (1_u32, 0_u32);
    for row in pixels.chunks_exact(WIDTH) {
        zlib.push(0); // PNG row filter: none
        zlib.extend(row);
        b = (b + a) % 65_521;
        for &byte in row {
            a = (a + u32::from(byte)) % 65_521;
            b = (b + a) % 65_521;
        }
    }
    zlib.extend(((b << 16) | a).to_be_bytes());
    chunk(&mut file, b"IDAT", &zlib)?;
    chunk(&mut file, b"IEND", &[])
}

fn chunk(file: &mut File, kind: &[u8; 4], bytes: &[u8]) -> io::Result<()> {
    file.write_all(&(bytes.len() as u32).to_be_bytes())?;
    file.write_all(kind)?;
    file.write_all(bytes)?;
    let mut crc = !0_u32;
    for &byte in kind.iter().chain(bytes) {
        crc ^= u32::from(byte);
        for _ in 0..8 {
            crc = (crc >> 1) ^ (0xedb8_8320 & 0_u32.wrapping_sub(crc & 1));
        }
    }
    file.write_all(&(!crc).to_be_bytes())
}
