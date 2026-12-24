use crate::{
    art,
    game::{Control, Game},
    png, ui,
};
use retro_draw::above::{Renderer, Zoom};
use std::{fs, hint::black_box, io, mem::size_of, path::Path, time::Instant};

pub fn pictures(dir: &Path) -> io::Result<()> {
    fs::create_dir_all(dir)?;
    let mut game = Game::new();
    let mut screen = Renderer::default();
    ui::title(screen.pixels_mut());
    png::save(&dir.join("above-title.png"), screen.pixels(), art::PALETTE)?;

    for (name, walls, lens) in [
        ("above-street.png", true, Zoom::Near),
        ("above-flat.png", false, Zoom::Near),
        ("above-wide.png", true, Zoom::Fast),
    ] {
        game.draw(&mut screen, walls, Some(lens));
        ui::hud(screen.pixels_mut(), &game);
        png::save(&dir.join(name), screen.pixels(), art::PALETTE)?;
    }

    game.near_park();
    game.tick(Control {
        enter_exit: true,
        ..Control::default()
    });
    for _ in 0..29 {
        game.tick(Control { y: 1, ..Control::default() });
    }
    game.draw(&mut screen, true, None);
    ui::hud(screen.pixels_mut(), &game);
    png::save(&dir.join("above-walk.png"), screen.pixels(), art::PALETTE)?;

    let mut game = Game::new();
    game.near_quay();
    for _ in 0..20 {
        game.tick(Control { y: -1, ..Control::default() });
    }
    game.draw(&mut screen, true, Some(Zoom::Fast));
    ui::hud(screen.pixels_mut(), &game);
    png::save(&dir.join("above-quay.png"), screen.pixels(), art::PALETTE)?;

    let mut game = Game::new();
    game.crossing_view();
    picture(&game, &mut screen);
    png::save(&dir.join("above-crossing.png"), screen.pixels(), art::PALETTE)
}

fn input(frame: u32) -> Control {
    let mut keys = Control::default();
    match frame {
        0..=48 => keys.y = -1,
        49..=55 => keys.brake = true,
        56 => keys.enter_exit = true,
        57..=75 => keys.y = 1,
        76..=88 => keys.x = 1,
        89..=103 => keys.y = -1,
        104..=120 => keys.x = -1,
        _ => {}
    }
    keys
}

fn checksum(bytes: &[u8]) -> u32 {
    bytes
        .iter()
        .fold(2_166_136_261_u32, |sum, &byte| (sum ^ u32::from(byte)).wrapping_mul(16_777_619))
}

pub fn run(frames: u32, benchmark: bool) {
    let (mut game, mut screen) = (Game::new(), Renderer::default());
    picture(&game, &mut screen);
    let start = Instant::now();
    let mut draw_ns = 0;
    for i in 0..frames {
        let frame = i % 144;
        if frame == 0 && i > 0 {
            game = Game::new();
            if (i / 144) % 2 == 1 {
                game.near_quay();
            }
        }
        game.tick(input(frame));
        if benchmark {
            let draw_start = Instant::now();
            picture(&game, &mut screen);
            draw_ns += draw_start.elapsed().as_nanos() as u64;
        } else {
            picture(&game, &mut screen);
        }
        black_box(screen.pixels());
    }
    let total_ns = start.elapsed().as_nanos() as u64;
    let sum = checksum(screen.pixels());
    if benchmark {
        let total_us = total_ns / u64::from(frames) / 1_000;
        let draw_us = draw_ns / u64::from(frames) / 1_000;
        let fps = if total_ns == 0 {
            0
        } else {
            u64::from(frames) * 1_000_000_000 / total_ns
        };
        let buffers = screen.buffer_bytes();
        let scene = size_of::<Game>() + size_of::<Renderer>();
        println!(
            "frames={frames} fps={fps} ms_frame={}.{:03} ms_draw={}.{:03} checksum={sum:08x}",
            total_us / 1000,
            total_us % 1000,
            draw_us / 1000,
            draw_us % 1000
        );
        println!(
            "framebuffer={} B buffers={buffers} B game_renderer={scene} B art={} B tracked={} B",
            screen.pixels().len(),
            art::BYTES,
            buffers + scene + art::BYTES
        );
    } else {
        println!("frames={frames} checksum={sum:08x}");
    }
}

fn picture(game: &Game, screen: &mut Renderer) {
    game.draw(screen, true, None);
    ui::hud(screen.pixels_mut(), game);
}
