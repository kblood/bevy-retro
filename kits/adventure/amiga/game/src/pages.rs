//! The words of the program itself: its pages in the panel, and what it tells the player. All others are the story's.
//! A page has six rows at most, none wider than 288 dots: a test in `amiga-pack` looks after that.

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
#[repr(u8)]
pub enum Page {
    Start = 1,
    Menu,
    /// Really begin anew?
    Sure,
    Help,
    About,
    /// What the machine has and how fast it is.
    Numbers,
    End,
    /// The flags of the languages, before the game begins: the player picks the language of the lines.
    Language,
}

/// The rows of the languages: the first language is `LANGUAGE`, the next `LANGUAGE + 1`, and so on, up to four.
pub const LANGUAGE: u8 = 180;

/// What a row does, counted from the end: choices count from 0.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
#[repr(u8)]
pub enum Do {
    Begin = 200,
    /// Back to where this page was opened.
    Close,
    Save,
    Load,
    Sound,
    Ask,
    Help,
    About,
    Nothing = 255,
}

pub const CHOOSE: &[u8] = b"Choose a language.";
pub const LOADING: &[u8] = b"One moment. The disk is being read.";
/// "Insert disk N into the drive.", with the number of the disk between the two parts.
pub const INSERT: &[u8] = b"Insert disk ";
pub const INSERT_END: &[u8] = b" into the drive.";
pub const BAD_DISK: &[u8] = b"The disk can not be read. Another try follows.";
pub const GO_TO: &[u8] = b"Go to";
pub const SKIP: &[u8] = b"Esc skips the scene";
pub const THE_END: &[u8] = b"The End";
pub const SOUND: [&[u8]; 2] = [b"Sound off", b"Sound on"];
pub const SAVED: &[u8] = b"Saved.";
pub const LOADED: &[u8] = b"Loaded.";
pub const NOT_SAVED: &[u8] = b"Not saved: ";
pub const NOT_LOADED: &[u8] = b"Not loaded: ";
pub const OVER: &[u8] = b"the story is over.";
pub const NONE: &[u8] = b"there is no saved game.";
/// Why the disk did not do it: it is not there, protected, not ours, or does not work.
pub const WHY: [&[u8]; 4] =
    [b"there is no disk in the drive.", b"the disk is protected.", b"this is not the disk of the game.", b"the disk does not work."];

/// The rows of a page. `saved`: there is a saved game; `sound`: it is on.
pub fn page(page: Page, saved: bool, sound: bool, mut row: impl FnMut(&'static [u8], Do)) {
    match page {
        Page::Start => {
            row(b"The lighthouse has gone dark,", Do::Nothing);
            row(b"and the keeper says it is not broken.", Do::Nothing);
            if saved {
                row(b"Go on where you were", Do::Load);
            }
            row(if saved { b"Begin anew" } else { b"Begin" }, Do::Begin);
            row(b"How to play", Do::Help);
            row(b"About this game", Do::About);
        }
        Page::Menu => {
            row(b"Back to the game", Do::Close);
            row(b"Save", Do::Save);
            row(b"Load", Do::Load);
            row(SOUND[sound as usize], Do::Sound);
            row(b"How to play", Do::Help);
            row(b"Begin anew", Do::Ask);
        }
        Page::Sure => {
            row(b"Begin anew? What was not saved is lost.", Do::Nothing);
            row(b"No, go on", Do::Close);
            row(b"Yes, begin anew", Do::Begin);
        }
        Page::Help => {
            row(b"Left button: go there, or do what is likely", Do::Close);
            row(b"Right button: look, or put away what you hold", Do::Close);
            row(b"Space: next line. Esc: skip a scene, or the menu", Do::Close);
            row(b"1 to 9: a verb or an answer. H: names of things", Do::Close);
            row(b"F5: save. F9: load. M: sound on or off", Do::Close);
            row(b"Leave the disk in the drive. It keeps your game.", Do::Close);
        }
        Page::About => {
            row(b"Story, pictures, sounds and program were made", Do::Close);
            row(b"for this game. Pictures and story: CC0.", Do::Close);
            row(b"Program: MIT or Apache 2.0, with parts of", Do::Close);
            row(b"Rust's core library.", Do::Close);
        }
        Page::Numbers => {}
        Page::End => {
            row(b"Begin again", Do::Begin);
            row(b"About this game", Do::About);
        }
        // Its rows are the languages of the story: see `Play::languages`.
        Page::Language => {}
    }
}
