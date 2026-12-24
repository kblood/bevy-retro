use crate::{
    art,
    game::{Control, Game},
    ui,
};
use retro_draw::above::{HEIGHT, Renderer, WIDTH};
use retro_platform::{Event, Key, Picture, Wanted};
use std::time::{Duration, Instant};

const TICK: Duration = Duration::from_nanos(1_000_000_000 / 30);

pub fn run() -> Result<(), String> {
    let mut machine = retro_machine::machine();
    let opened = machine.open(&Wanted {
        title: "From Above".into(),
        width: WIDTH as u16,
        height: HEIGHT as u16,
        card: false,
        blind: false,
    })?;
    if (opened.width, opened.height) != (WIDTH as u16, HEIGHT as u16) {
        machine.close();
        return Err(format!(
            "From Above needs 320x200. The machine opened {}x{}.",
            opened.width, opened.height
        ));
    }
    let mut events = Vec::new();
    let (mut game, mut screen) = (Game::new(), Renderer::default());
    let (mut title, mut new_palette, mut held) = (true, true, [false; 9]);
    let (mut enter_exit, mut repaint) = (false, false);
    let mut last = Instant::now();
    let mut pending = TICK;
    'play: loop {
        events.clear();
        machine.events(&mut events);
        for event in events.drain(..) {
            match event {
                Event::Quit
                | Event::Key {
                    key: Key::Escape,
                    down: true,
                } => break 'play,
                Event::Key {
                    key: Key::Enter | Key::NumpadEnter,
                    down: true,
                } => title = false,
                Event::Key { key: Key::KeyE, down: true } if !title => enter_exit = true,
                Event::Key { key: Key::KeyP, down: true } if !title => repaint = true,
                Event::Key { key, down } => {
                    if let Some(i) = held_index(key) {
                        held[i] = down;
                    }
                }
                _ => {}
            }
        }
        let now = Instant::now();
        pending = (pending + now.duration_since(last)).min(TICK * 5);
        last = now;
        if pending < TICK {
            std::thread::sleep(Duration::from_millis(1));
            continue;
        }
        if title {
            pending = Duration::ZERO;
            ui::title(screen.pixels_mut());
        } else {
            while pending >= TICK {
                let direction = |a, b, c, d| i32::from(held[a] || held[b]) - i32::from(held[c] || held[d]);
                game.tick(Control {
                    x: direction(3, 7, 2, 6),
                    y: direction(1, 5, 0, 4),
                    brake: held[8],
                    enter_exit,
                    repaint,
                });
                (enter_exit, repaint) = (false, false);
                pending -= TICK;
            }
            game.draw(&mut screen, true, None);
            ui::hud(screen.pixels_mut(), &game);
        }
        machine.show(&Picture {
            pixels: screen.pixels(),
            palette: art::PALETTE,
            new_palette,
            wait: true,
        });
        new_palette = false;
    }
    machine.close();
    Ok(())
}

fn held_index(key: Key) -> Option<usize> {
    use Key::*;
    [ArrowUp, ArrowDown, ArrowLeft, ArrowRight, KeyW, KeyS, KeyA, KeyD, Space]
        .iter()
        .position(|&held| held == key)
}
