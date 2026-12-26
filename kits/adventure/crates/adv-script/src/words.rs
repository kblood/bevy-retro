//! The words of the program itself: the menus, the messages, the help page. They are not in a story, so they are here, in
//! English and in Danish, and a story may give its own in its translation as `ui.<key>` (docs/SCRIPT.md, Languages).
//!
//! A language without a column here has the English words, and the reader says which of them its translation must give.
use adv_contract::Story;

pub struct Word {
    pub key: &'static str,
    pub english: &'static str,
    pub danish: &'static str,
}

/// The words, in the order the program shows them.
pub const WORDS: &[Word] = &[
    Word { key: "go_to", english: "Go to", danish: "Gå til" },
    Word { key: "saved", english: "Saved.", danish: "Gemt." },
    Word { key: "loaded", english: "Loaded.", danish: "Indlæst." },
    Word { key: "not_now", english: "Nothing can be loaded here.", danish: "Der kan ikke indlæses noget her." },
    Word { key: "not_saved", english: "Not saved:", danish: "Ikke gemt:" },
    Word { key: "no_folder", english: "there is no folder for it.", danish: "der er ingen mappe til det." },
    Word { key: "over", english: "the story is over.", danish: "historien er slut." },
    Word { key: "warning", english: "warning", danish: "advarsel" },
    Word { key: "warnings", english: "warnings", danish: "advarsler" },
    Word { key: "go_on", english: "Click to play all the same", danish: "Klik for at spille alligevel" },
    Word { key: "the_end", english: "The End", danish: "Slut" },
    Word { key: "choose_language", english: "Choose your language", danish: "Vælg sprog" },
    Word { key: "again", english: "Click to begin again", danish: "Klik for at begynde forfra" },
    Word { key: "skip", english: "Esc skips the scene", danish: "Esc springer scenen over" },
    Word { key: "dots_large", english: "Large dots", danish: "Store prikker" },
    Word { key: "dots_full", english: "Full resolution", danish: "Fuld opløsning" },
    Word { key: "sound_off", english: "Sound off", danish: "Lyd fra" },
    Word { key: "sound_on", english: "Sound on", danish: "Lyd til" },
    Word { key: "settings", english: "Settings", danish: "Indstillinger" },
    Word { key: "look", english: "Look", danish: "Udseende" },
    Word { key: "picture", english: "Picture", danish: "Billede" },
    Word { key: "back", english: "Back to the game", danish: "Tilbage til spillet" },
    Word { key: "sound_row", english: "Sound", danish: "Lyd" },
    Word { key: "names_off", english: "Names off", danish: "Navne fra" },
    Word { key: "names_on", english: "Names on", danish: "Navne til" },
    Word { key: "names_row", english: "Names", danish: "Navne" },
    Word { key: "text_row", english: "Text", danish: "Tekst" },
    Word { key: "text_slow", english: "Slow", danish: "Langsom" },
    Word { key: "text_normal", english: "Normal", danish: "Normal" },
    Word { key: "text_fast", english: "Fast", danish: "Hurtig" },
    Word { key: "text_instant", english: "Instant", danish: "Straks" },
    Word { key: "log", english: "Dialogue log", danish: "Samtalelog" },
    Word { key: "save_row", english: "Save game", danish: "Gem spillet" },
    Word { key: "load_row", english: "Load game", danish: "Hent spillet" },
    Word { key: "help_row", english: "Help", danish: "Hjælp" },
    Word { key: "language_row", english: "Language", danish: "Sprog" },
    Word { key: "look_painted", english: "Painted", danish: "Malet" },
    Word { key: "look_code", english: "Drawn by code", danish: "Tegnet af kode" },
    Word { key: "look_forge", english: "Built in 3D", danish: "Bygget i 3D" },
    Word { key: "help_left", english: "Left click", danish: "Venstreklik" },
    Word { key: "help_left_text", english: "go, or do the likely thing", danish: "gå, eller gør det sandsynlige" },
    Word { key: "help_right", english: "Right click", danish: "Højreklik" },
    Word { key: "help_right_text", english: "look, or put away", danish: "se på, eller læg væk" },
    Word { key: "help_top", english: "Top edge", danish: "Øverste kant" },
    Word { key: "help_top_text", english: "verbs and satchel", danish: "verber og tasken" },
    Word { key: "help_digits", english: "1 2 3 4", danish: "1 2 3 4" },
    Word { key: "help_digits_text", english: "verbs", danish: "verber" },
    Word { key: "help_space", english: "Space", danish: "Mellemrum" },
    Word { key: "help_space_text", english: "next line", danish: "næste linje" },
    Word { key: "help_esc", english: "Esc", danish: "Esc" },
    Word { key: "help_esc_text", english: "skip a scene, or settings", danish: "spring en scene over, eller indstillinger" },
    Word { key: "help_h", english: "H", danish: "H" },
    Word { key: "help_h_text", english: "show what can be clicked", danish: "vis det, der kan klikkes på" },
    Word { key: "help_l", english: "L", danish: "L" },
    Word { key: "help_l_text", english: "what has been said", danish: "det, der er blevet sagt" },
    Word { key: "help_saving", english: "F5  F9", danish: "F5  F9" },
    Word { key: "help_saving_text", english: "save, load", danish: "gem, hent" },
    Word { key: "help_f3", english: "F3", danish: "F3" },
    Word { key: "help_f3_text", english: "large dots or full resolution", danish: "store prikker eller fuld opløsning" },
    Word { key: "help_f11", english: "F11", danish: "F11" },
    Word { key: "help_f11_text", english: "whole screen", danish: "hele skærmen" },
    Word { key: "help_m", english: "M", danish: "M" },
    Word { key: "help_m_text", english: "sound on or off", danish: "lyd til eller fra" },
];

/// The languages the program has words for. Others have the English words, until the story gives its own.
pub const BUILT_IN: [&str; 2] = ["en", "da"];

/// What a word says in a language: the story's own `ui.<key>` when its translation has one, else the program's words for that
/// language, else English.
pub fn word(story: &Story, lang: &str, key: &str) -> String {
    if let Some(text) = story.texts.get(lang).and_then(|t| t.get(&format!("ui.{key}"))) {
        return text.clone();
    }
    let Some(word) = WORDS.iter().find(|w| w.key == key) else { return key.to_owned() };
    match lang {
        "da" => word.danish,
        _ => word.english,
    }
    .to_owned()
}

/// The name of a language as its own speakers write it. A code the program does not know is written as it is.
pub fn language_name(code: &str) -> String {
    match code {
        "da" => "Dansk".into(),
        "en" => "English".into(),
        other => other.to_owned(),
    }
}

/// The words that a language's translation must give, because the program has none for that language: those that the story
/// does not give as `ui.<key>`. Empty for a language the program has words for.
pub fn missing(story: &Story, lang: &str) -> Vec<&'static str> {
    if BUILT_IN.contains(&lang) {
        return Vec::new();
    }
    let given = story.texts.get(lang);
    WORDS.iter().filter(|w| !given.is_some_and(|t| t.contains_key(&format!("ui.{}", w.key)))).map(|w| w.key).collect()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn every_key_is_known_once() {
        let mut keys: Vec<&str> = WORDS.iter().map(|w| w.key).collect();
        keys.sort_unstable();
        let before = keys.len();
        keys.dedup();
        assert_eq!(before, keys.len(), "a key of the words is written twice");
        assert!(WORDS.iter().all(|w| !w.english.is_empty() && !w.danish.is_empty()), "every word has both languages");
    }

    #[test]
    fn a_story_can_give_its_own_word() {
        let mut story = Story::default();
        assert_eq!(word(&story, "en", "go_to"), "Go to");
        assert_eq!(word(&story, "da", "go_to"), "Gå til");
        assert_eq!(word(&story, "de", "go_to"), "Go to", "without words of its own, English");
        story.texts.insert("de".into(), [("ui.go_to".to_owned(), "Gehe zu".to_owned())].into());
        assert_eq!(word(&story, "de", "go_to"), "Gehe zu");
        assert_eq!(missing(&story, "de").len(), WORDS.len() - 1);
        assert!(missing(&story, "da").is_empty());
    }
}
