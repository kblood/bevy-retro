//! What a machine has to bring. `PLATFORM.md` says it in words.
use retro_draw::gl::Gl;
use std::path::PathBuf;

/// What the game asks for.
#[derive(Clone, Debug)]
pub struct Wanted {
    pub title: String,
    pub width: u16,
    pub height: u16,
    /// Use a 3D card if there is one.
    pub card: bool,
    /// Run without screen, keyboard and sound: for tests.
    pub blind: bool,
}

/// What it got.
pub struct Opened {
    pub width: u16,
    pub height: u16,
    /// Pictures come from here instead of through `show`.
    pub card: Option<Box<dyn Gl>>,
    /// How wide the picture is on the monitor, over how high: 4/3 for 320x200 as for 320x240.
    pub aspect: f32,
    /// For the log: "VGA 320x200", "CyberGraphX 640x480".
    pub name: String,
}

pub struct Picture<'a> {
    /// `width * height` numbers of colours, the top row first.
    pub pixels: &'a [u8],
    /// Red, green and blue from 0 to 255.
    pub palette: &'a [[u8; 3]; 256],
    /// The palette is not the one of the last picture.
    pub new_palette: bool,
    /// Wait for the beam, if the machine can.
    pub wait: bool,
}

#[derive(Clone, Copy, PartialEq, Debug)]
pub enum Event {
    /// Not repeated while the key is held.
    Key { key: Key, down: bool },
    /// In the smallest steps of the mouse, right and down.
    Move { x: i32, y: i32 },
    Button { button: Button, down: bool },
    /// Joysticks and pads, numbered from 0. One that has never sent anything is not there for the game.
    Pad { pad: u8, button: PadButton, down: bool },
    /// The left stick of one that has a stick with steps: right and up, -127 to 127.
    Stick { pad: u8, x: i8, y: i8 },
    Quit,
}
/// With the names of Bevy's `GamepadButton`. The four directions are the cross or a stick without steps.
#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub enum PadButton {
    Up,
    Down,
    Left,
    Right,
    /// The first button.
    South,
    /// The second one.
    East,
    West,
    North,
    LeftTrigger,
    RightTrigger,
    Select,
    Start,
}
#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub enum Button {
    Left,
    Right,
    Middle,
}

#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub enum Wave {
    Square,
    /// Soft: a sine or a triangle.
    Soft,
    /// Rich: a sawtooth.
    Saw,
    /// `hz` is then how coarse it is.
    Noise,
}
#[derive(Clone, Copy, PartialEq, Debug)]
pub struct Tone {
    pub hz: u16,
    /// 0 to 63.
    pub volume: u8,
    pub wave: Wave,
}
pub const VOICES: u8 = 4;

pub trait Machine {
    fn open(&mut self, wanted: &Wanted) -> Result<Opened, String>;
    /// What happened since the last call, oldest first.
    fn events(&mut self, out: &mut Vec<Event>);
    fn show(&mut self, picture: &Picture);
    /// Where the system's own pointer is, in dots of the screen, if there is one: a window has it, a machine that belongs to the game does
    /// not. Asked after `events` has told of a `Move`.
    fn pointer(&self) -> Option<(i32, i32)> {
        None
    }
    /// Whether that one is to be seen over the picture; a game that draws a pointer of its own hides it.
    fn show_pointer(&mut self, _shown: bool) {}
    /// So many notches the mouse's wheel has turned since the last call, away from the user counted up. Asked after `events`. None of the old
    /// machines' mice has a wheel.
    fn wheel(&mut self) -> i32 {
        0
    }
    fn tone(&mut self, _voice: u8, _tone: Option<Tone>) {}
    fn assets(&self) -> PathBuf {
        PathBuf::from("assets")
    }
    fn close(&mut self) {}
}

macro_rules! keys {
    ($($name:ident)*) => {
        /// A key by its place on a US keyboard, with the names of the web and of Bevy's `KeyCode`.
        #[derive(Clone, Copy, PartialEq, Eq, Hash, Debug)]
        #[allow(missing_docs)]
        pub enum Key { $($name),* }
        /// Hands a macro all names, so that nobody has to write the list again.
        #[macro_export]
        macro_rules! all_keys { ($each:ident) => { $each! { $($name)* } }; }
    };
}
keys! {
    KeyA KeyB KeyC KeyD KeyE KeyF KeyG KeyH KeyI KeyJ KeyK KeyL KeyM KeyN KeyO KeyP KeyQ KeyR KeyS KeyT KeyU KeyV KeyW KeyX KeyY KeyZ
    Digit0 Digit1 Digit2 Digit3 Digit4 Digit5 Digit6 Digit7 Digit8 Digit9
    Minus Equal BracketLeft BracketRight Semicolon Quote Backquote Backslash Comma Period Slash
    Escape Backspace Tab Enter Space ControlLeft ControlRight ShiftLeft ShiftRight AltLeft AltRight SuperLeft SuperRight CapsLock
    F1 F2 F3 F4 F5 F6 F7 F8 F9 F10 F11 F12
    ArrowUp ArrowDown ArrowLeft ArrowRight Home End PageUp PageDown Insert Delete
    Numpad0 Numpad1 Numpad2 Numpad3 Numpad4 Numpad5 Numpad6 Numpad7 Numpad8 Numpad9
    NumpadEnter NumpadAdd NumpadSubtract NumpadMultiply NumpadDivide NumpadDecimal
}
