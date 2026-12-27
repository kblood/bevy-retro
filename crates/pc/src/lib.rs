//! A window on the PC: to work in, and to see what the old machines will show. It has no 3D card.
mod audio;
mod maths;
use minifb::{MouseButton, MouseMode, Scale, ScaleMode, Window, WindowOptions};
use retro_platform::{Button, Event, Key, Machine, Opened, Picture, Tone, Wanted};

pub fn machine() -> Box<dyn Machine> {
    Box::new(Pc::default())
}

#[derive(Default)]
struct Pc {
    window: Option<Window>,
    size: (usize, usize),
    /// Dots of the window for one of the picture, across and down.
    pixels: Vec<u32>,
    held: Vec<minifb::Key>,
    buttons: [bool; 3],
    mouse: Option<(f32, f32)>,
    /// Notches of the wheel that nobody has asked for yet; a turn may come in pieces.
    wheel: f32,
    audio: Option<audio::Audio>,
}
/// The window's height for a picture 4 wide and 3 high.
const HIGH: usize = 720;
const WIDE: usize = 960;

impl Machine for Pc {
    fn open(&mut self, wanted: &Wanted) -> Result<Opened, String> {
        let (width, height) = (wanted.width.clamp(160, 1024), wanted.height.clamp(100, 768));
        self.size = (width as usize, height as usize);
        if !wanted.blind {
            let options = WindowOptions { scale: Scale::X1, scale_mode: ScaleMode::Stretch, resize: true, ..WindowOptions::default() };
            let mut window = Window::new(&wanted.title, WIDE, HIGH, options).map_err(|e| e.to_string())?;
            // As a monitor of the time.
            window.set_target_fps(70);
            self.window = Some(window);
            self.audio = audio::Audio::open();
        }
        let name = format!("{} {width}x{height}", if wanted.blind { "none" } else { "window" });
        Ok(Opened { width, height, card: None, aspect: 4.0 / 3.0, name })
    }

    fn events(&mut self, out: &mut Vec<Event>) {
        let Some(window) = &mut self.window else { return };
        if !window.is_open() {
            out.push(Event::Quit);
            return;
        }
        let now = window.get_keys();
        out.extend(self.held.iter().filter(|k| !now.contains(k)).filter_map(|k| key(*k)).map(|key| Event::Key { key, down: false }));
        out.extend(now.iter().filter(|k| !self.held.contains(k)).filter_map(|k| key(*k)).map(|key| Event::Key { key, down: true }));
        self.held = now;
        let new = window.get_mouse_pos(MouseMode::Pass);
        if let (Some(old), Some(new)) = (self.mouse, new) {
            let (w, h) = window.get_size();
            let way = |a: f32, b: f32, size: usize, dots: usize| ((b * dots as f32 / size.max(1) as f32) as i32) - ((a * dots as f32 / size.max(1) as f32) as i32);
            let (x, y) = (way(old.0, new.0, w, self.size.0), way(old.1, new.1, h, self.size.1));
            if (x, y) != (0, 0) {
                out.push(Event::Move { x, y });
            }
        }
        self.mouse = new;
        self.wheel += window.get_scroll_wheel().map_or(0.0, |(_, y)| y / notch());
        for (i, (from, button)) in
            [(MouseButton::Left, Button::Left), (MouseButton::Right, Button::Right), (MouseButton::Middle, Button::Middle)].into_iter().enumerate()
        {
            let down = window.get_mouse_down(from);
            if down != self.buttons[i] {
                self.buttons[i] = down;
                out.push(Event::Button { button, down });
            }
        }
    }

    fn pointer(&self) -> Option<(i32, i32)> {
        let ((x, y), (w, h)) = (self.mouse?, self.window.as_ref()?.get_size());
        let dot = |a: f32, size: usize, dots: usize| ((a * dots as f32 / size.max(1) as f32) as i32).clamp(0, dots as i32 - 1);
        Some((dot(x, w, self.size.0), dot(y, h, self.size.1)))
    }

    fn wheel(&mut self) -> i32 {
        whole(&mut self.wheel)
    }

    fn show_pointer(&mut self, shown: bool) {
        if let Some(window) = &mut self.window {
            window.set_cursor_visibility(shown);
        }
    }

    fn show(&mut self, picture: &Picture) {
        let Some(window) = &mut self.window else { return };
        let colours = picture.palette.map(|[r, g, b]| u32::from_be_bytes([0, r, g, b]));
        self.pixels.clear();
        self.pixels.extend(picture.pixels.iter().map(|&p| colours[p as usize]));
        _ = window.update_with_buffer(&self.pixels, self.size.0, self.size.1);
        if let Some(audio) = &mut self.audio {
            audio.pump();
        }
    }

    fn tone(&mut self, voice: u8, tone: Option<Tone>) {
        if let Some(audio) = &mut self.audio {
            audio.tone(voice, tone);
        }
    }

    fn close(&mut self) {
        self.audio = None;
        self.window = None;
    }
}

/// What the window system says for one notch of the wheel away from the user, as `minifb` passes it on. It tries Wayland first.
fn notch() -> f32 {
    if cfg!(any(windows, target_os = "macos")) {
        12.0
    } else if std::env::var_os("WAYLAND_DISPLAY").is_some() {
        -15.0
    } else {
        // One when it turns, and one more as it is let go.
        2.0
    }
}
/// Takes the whole notches out of a turn and leaves the rest.
fn whole(turn: &mut f32) -> i32 {
    let some = (*turn * 1.001).trunc();
    *turn -= some;
    some as i32
}

fn key(k: minifb::Key) -> Option<Key> {
    use Key::*;
    use minifb::Key as M;
    Some(match k {
        M::A => KeyA, M::B => KeyB, M::C => KeyC, M::D => KeyD, M::E => KeyE, M::F => KeyF, M::G => KeyG, M::H => KeyH, M::I => KeyI,
        M::J => KeyJ, M::K => KeyK, M::L => KeyL, M::M => KeyM, M::N => KeyN, M::O => KeyO, M::P => KeyP, M::Q => KeyQ, M::R => KeyR,
        M::S => KeyS, M::T => KeyT, M::U => KeyU, M::V => KeyV, M::W => KeyW, M::X => KeyX, M::Y => KeyY, M::Z => KeyZ,
        M::Key0 => Digit0, M::Key1 => Digit1, M::Key2 => Digit2, M::Key3 => Digit3, M::Key4 => Digit4, M::Key5 => Digit5, M::Key6 => Digit6,
        M::Key7 => Digit7, M::Key8 => Digit8, M::Key9 => Digit9, M::F1 => F1, M::F2 => F2, M::F3 => F3, M::F4 => F4, M::F5 => F5, M::F6 => F6,
        M::F7 => F7, M::F8 => F8, M::F9 => F9, M::F10 => F10, M::F11 => F11, M::F12 => F12, M::Down => ArrowDown, M::Left => ArrowLeft,
        M::Right => ArrowRight, M::Up => ArrowUp, M::Apostrophe => Quote, M::Backquote => Backquote, M::Backslash => Backslash,
        M::Comma => Comma, M::Equal => Equal, M::LeftBracket => BracketLeft, M::Minus => Minus, M::Period => Period,
        M::RightBracket => BracketRight, M::Semicolon => Semicolon, M::Slash => Slash, M::Backspace => Backspace, M::Delete => Delete,
        M::End => End, M::Enter => Enter, M::Escape => Escape, M::Home => Home, M::Insert => Insert, M::PageDown => PageDown, M::PageUp => PageUp,
        M::Space => Space, M::Tab => Tab, M::CapsLock => CapsLock, M::LeftShift => ShiftLeft, M::RightShift => ShiftRight,
        M::LeftCtrl => ControlLeft, M::RightCtrl => ControlRight, M::NumPad0 => Numpad0, M::NumPad1 => Numpad1, M::NumPad2 => Numpad2,
        M::NumPad3 => Numpad3, M::NumPad4 => Numpad4, M::NumPad5 => Numpad5, M::NumPad6 => Numpad6, M::NumPad7 => Numpad7,
        M::NumPad8 => Numpad8, M::NumPad9 => Numpad9, M::NumPadDot => NumpadDecimal, M::NumPadSlash => NumpadDivide,
        M::NumPadAsterisk => NumpadMultiply, M::NumPadMinus => NumpadSubtract, M::NumPadPlus => NumpadAdd, M::NumPadEnter => NumpadEnter,
        M::LeftAlt => AltLeft, M::RightAlt => AltRight, M::LeftSuper => SuperLeft, M::RightSuper => SuperRight,
        _ => return None,
    })
}

#[test]
fn a_notch_may_come_in_pieces() {
    let mut turn = 0.0;
    let mut told = |more: f32| {
        turn += more;
        whole(&mut turn)
    };
    assert_eq!([0.5, 0.5, -2.0, 0.0, -0.4, -0.6, 3.0].map(&mut told), [0, 1, -2, 0, 0, -1, 3]);
}
