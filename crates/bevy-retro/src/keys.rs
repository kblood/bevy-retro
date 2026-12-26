//! What the machine reports, as Bevy's own messages.
use crate::{canvas::Fit, picture::Screen};
use bevy::{
    input::{
        ButtonState,
        gamepad::{GamepadConnection, GamepadConnectionEvent, RawGamepadAxisChangedEvent, RawGamepadButtonChangedEvent, RawGamepadEvent},
        keyboard::{Key as Logical, KeyboardInput},
        mouse::{MouseButtonInput, MouseMotion, MouseScrollUnit, MouseWheel},
        touch::TouchPhase,
    },
    prelude::*,
    window::{CursorOptions, PrimaryWindow},
};
use retro_platform::{Button, Event, Key, PadButton};

macro_rules! code_of {
    ($($name:ident)*) => {
        fn code_of(key: Key) -> KeyCode {
            match key { $(Key::$name => KeyCode::$name),* }
        }
    };
}
retro_platform::all_keys!(code_of);

/// What a key means on a US keyboard.
fn logical(key: Key) -> Logical {
    use Key::*;
    macro_rules! same {
        ($($name:ident)*) => { match key { $($name => return Logical::$name,)* _ => {} } };
    }
    same!(Escape Backspace Tab Enter Space CapsLock F1 F2 F3 F4 F5 F6 F7 F8 F9 F10 F11 F12 ArrowUp ArrowDown ArrowLeft ArrowRight Home End PageUp
        PageDown Insert Delete);
    let name = format!("{key:?}");
    let text = match key {
        ControlLeft | ControlRight => return Logical::Control,
        ShiftLeft | ShiftRight => return Logical::Shift,
        AltLeft | AltRight => return Logical::Alt,
        SuperLeft | SuperRight => return Logical::Super,
        NumpadEnter => return Logical::Enter,
        NumpadAdd => "+",
        NumpadSubtract | Minus => "-",
        NumpadMultiply => "*",
        NumpadDivide | Slash => "/",
        NumpadDecimal | Period => ".",
        Equal => "=",
        BracketLeft => "[",
        BracketRight => "]",
        Semicolon => ";",
        Quote => "'",
        Backquote => "`",
        Backslash => "\\",
        Comma => ",",
        // KeyA, Digit1, Numpad1.
        _ => return Logical::Character(name[name.len() - 1..].to_lowercase().as_str().into()),
    };
    Logical::Character(text.into())
}

fn pad_button(button: PadButton) -> GamepadButton {
    use PadButton::*;
    match button {
        Up => GamepadButton::DPadUp,
        Down => GamepadButton::DPadDown,
        Left => GamepadButton::DPadLeft,
        Right => GamepadButton::DPadRight,
        South => GamepadButton::South,
        East => GamepadButton::East,
        West => GamepadButton::West,
        North => GamepadButton::North,
        LeftTrigger => GamepadButton::LeftTrigger,
        RightTrigger => GamepadButton::RightTrigger,
        Select => GamepadButton::Select,
        Start => GamepadButton::Start,
    }
}

#[derive(Default)]
pub(crate) struct Kept {
    events: Vec<Event>,
    pads: Vec<(u8, Entity)>,
    /// Control and Alt.
    held: [bool; 2],
}

#[allow(clippy::too_many_arguments)]
pub(crate) fn read(
    mut commands: Commands,
    mut screen: NonSendMut<Screen>,
    mut kept: Local<Kept>,
    mut window: Query<(Entity, &mut Window), With<PrimaryWindow>>,
    options: Query<&CursorOptions, (With<PrimaryWindow>, Changed<CursorOptions>)>,
    mut keys: MessageWriter<KeyboardInput>,
    mut buttons: MessageWriter<MouseButtonInput>,
    (mut moved, mut turned): (MessageWriter<MouseMotion>, MessageWriter<MouseWheel>),
    mut cursor: MessageWriter<CursorMoved>,
    mut pads: MessageWriter<RawGamepadEvent>,
    mut exit: MessageWriter<AppExit>,
) {
    let Kept { events, pads: known, held } = &mut *kept;
    events.clear();
    if let Ok(options) = options.single() {
        screen.machine.show_pointer(options.visible);
    }
    screen.machine.events(events);
    let state = |down: bool| if down { ButtonState::Pressed } else { ButtonState::Released };
    let id = window.single().map_or(Entity::PLACEHOLDER, |w| w.0);
    let mut connected = |pads: &mut MessageWriter<RawGamepadEvent>, pad: u8| -> Entity {
        if let Some(&(_, e)) = known.iter().find(|(n, _)| *n == pad) {
            return e;
        }
        let gamepad = commands.spawn_empty().id();
        known.push((pad, gamepad));
        let connection = GamepadConnection::Connected { name: format!("Joystick {}", pad + 1), vendor_id: None, product_id: None };
        pads.write(RawGamepadEvent::Connection(GamepadConnectionEvent { gamepad, connection }));
        gamepad
    };
    let mut way = IVec2::ZERO;
    for event in events.drain(..) {
        match event {
            Event::Key { key, down } => {
                match key {
                    Key::ControlLeft | Key::ControlRight => held[0] = down,
                    Key::AltLeft | Key::AltRight => held[1] = down,
                    // There is no frame with a cross to click on, so every game can be left with these.
                    Key::KeyC if held[0] && down => _ = exit.write(AppExit::Success),
                    Key::F4 if held[1] && down => _ = exit.write(AppExit::Success),
                    _ => {}
                }
                keys.write(KeyboardInput { key_code: code_of(key), logical_key: logical(key), state: state(down), text: None, repeat: false, window: id });
            }
            Event::Move { x, y } => way += IVec2::new(x, y),
            Event::Button { button, down } => {
                let button = match button {
                    Button::Left => MouseButton::Left,
                    Button::Right => MouseButton::Right,
                    Button::Middle => MouseButton::Middle,
                };
                buttons.write(MouseButtonInput { button, state: state(down), window: id });
            }
            Event::Pad { pad, button, down } => {
                let gamepad = connected(&mut pads, pad);
                let value = down as u8 as f32;
                pads.write(RawGamepadEvent::Button(RawGamepadButtonChangedEvent { gamepad, button: pad_button(button), value }));
            }
            Event::Stick { pad, x, y } => {
                let gamepad = connected(&mut pads, pad);
                for (axis, value) in [(GamepadAxis::LeftStickX, x), (GamepadAxis::LeftStickY, y)] {
                    pads.write(RawGamepadEvent::Axis(RawGamepadAxisChangedEvent { gamepad, axis, value: value as f32 / 127.0 }));
                }
            }
            Event::Quit => _ = exit.write(AppExit::Success),
        }
    }
    let notches = screen.machine.wheel();
    if notches != 0 {
        turned.write(MouseWheel { unit: MouseScrollUnit::Line, x: 0.0, y: notches as f32, window: id, phase: TouchPhase::Moved });
    }
    if way != IVec2::ZERO {
        moved.write(MouseMotion { delta: way.as_vec2() });
        if let Ok((_, mut w)) = window.single_mut() {
            let size = w.physical_size().as_vec2();
            let at = w.physical_cursor_position().unwrap_or(size / 2.0);
            // The system's own pointer, where there is one, has its own way of moving, and ours must stay under it.
            let new = screen.machine.pointer().map(|(x, y)| screen.canvas.unwrap_or(Fit::SAME).back(IVec2::new(x, y)).as_vec2());
            let new = new.unwrap_or(at + way.as_vec2()).clamp(Vec2::ZERO, size - 1.0);
            w.set_physical_cursor_position(Some(new.as_dvec2()));
            let position = w.cursor_position().unwrap_or_default();
            cursor.write(CursorMoved { window: id, position, delta: Some(way.as_vec2() / w.scale_factor()) });
        }
    }
}

#[test]
fn keys_have_a_meaning() {
    assert_eq!(logical(Key::KeyA), Logical::Character("a".into()));
    assert_eq!(logical(Key::Numpad7), Logical::Character("7".into()));
    assert_eq!((logical(Key::ArrowUp), code_of(Key::ArrowUp)), (Logical::ArrowUp, KeyCode::ArrowUp));
}
