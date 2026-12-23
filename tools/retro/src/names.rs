//! A program holds the names of source files, for the messages of a panic. Left alone they begin with the folders of the
//! PC that built it, often with a person's name in them. Here they get short names, and the finished program is searched.
//! For the other machines their own tools do the same.
use std::path::{Path, PathBuf};
use std::process::Command;

/// A folder and what stands in its place.
type Folder = (PathBuf, String);

fn said(c: &mut Command) -> Result<String, String> {
    let o = c.output().map_err(|e| format!("{:?}: {e}", c.get_program()))?;
    if o.status.success() { Ok(String::from_utf8_lossy(&o.stdout).trim().into()) } else { Err(String::from_utf8_lossy(&o.stderr).trim().into()) }
}

/// The folders whose names may get into a program. `plain` gives a cargo or rustc without the settings of ours.
/// They are the same for all games of a workspace; otherwise building one would compile Bevy again for the next.
pub fn folders(plain: impl Fn(&str) -> Command, game: &Path) -> Result<Vec<Folder>, String> {
    let ask = |program: &str, words: &[&str]| said(plain(program).current_dir(game).args(words));
    let workspace = PathBuf::from(ask("cargo", &["locate-project", "--workspace", "--message-format", "plain"])?).with_file_name("");
    let rust = PathBuf::from(ask("rustc", &["--print", "sysroot"])?).join("lib/rustlib/src/rust");
    let kit = Path::new(env!("CARGO_MANIFEST_DIR")).ancestors().nth(2).unwrap().to_path_buf();
    let home = std::env::home_dir();
    let cargo = std::env::var_os("CARGO_HOME").map(PathBuf::from).or_else(|| Some(home.as_ref()?.join(".cargo")));
    let mut all = vec![(workspace, "game".to_string()), (kit, "bevy-retro".into()), (rust, "rust".into())];
    all.extend(home.map(|h| (h, "~".into())));
    all.extend(cargo.map(|c| (c, "cargo".into())));
    all.extend(std::env::var_os("CARGO_TARGET_DIR").map(|t| (game.join(t), "target".into())));
    // Crates that lie somewhere else.
    let tree = ask("cargo", &["tree", "--quiet", "--edges", "normal", "--prefix", "none", "--format", "{p}|{l}|{r}"])?;
    for one in crate::notices::local(&tree) {
        if !all.iter().any(|(folder, _)| one.0.starts_with(folder)) {
            all.push(one);
        }
    }
    all.iter_mut().for_each(|(folder, _)| *folder = std::path::absolute(&*folder).unwrap_or(folder.clone()));
    // "/" or "C:\" would fit anything.
    all.retain(|(folder, _)| folder.parent().is_some());
    Ok(all)
}

/// rustc takes the last one that fits, so the innermost come last.
fn flags(folders: &[Folder]) -> Vec<String> {
    let mut folders: Vec<&Folder> = folders.iter().collect();
    folders.sort_by_key(|(folder, _)| folder.components().count());
    folders.iter().map(|(folder, name)| format!("--remap-path-prefix={}={name}", folder.display())).collect()
}

/// Gives cargo the short names, beside the flags someone has set. To be called before anything else is added.
pub fn shorten(cargo: &mut Command, folders: &[Folder]) {
    let ours = flags(folders);
    // cargo takes flags from one place only, and the environment comes first.
    let theirs = std::env::var("CARGO_ENCODED_RUSTFLAGS").or_else(|_| {
        std::env::var("RUSTFLAGS").map(|f| f.split_whitespace().collect::<Vec<_>>().join("\x1f"))
    });
    match theirs {
        Ok(theirs) if !theirs.is_empty() => _ = cargo.env("CARGO_ENCODED_RUSTFLAGS", format!("{}\x1f{theirs}", ours.join("\x1f"))),
        _ => _ = cargo.env_remove("CARGO_ENCODED_RUSTFLAGS").env_remove("RUSTFLAGS").arg("--config").arg(format!("build.rustflags={ours:?}")),
    }
}

/// How often the name of each folder is in a program, for those that are.
fn left(program: &[u8], folders: &[Folder]) -> Vec<(String, usize)> {
    let plain = |b: &[u8]| b.iter().map(|b| if *b == b'\\' { b'/' } else { b.to_ascii_lowercase() }).collect::<Vec<u8>>();
    let program = plain(program);
    let count = |(folder, _): &Folder| {
        let name = folder.display().to_string();
        let wanted = plain(name.trim_end_matches(['/', '\\']).as_bytes());
        let first = *wanted.first()?;
        let places = program.iter().enumerate().filter(|(i, b)| **b == first && program[*i..].starts_with(&wanted)).count();
        (places > 0).then_some((name, places))
    };
    folders.iter().filter_map(count).collect()
}

/// Tells of folders of this PC in a finished program. Not a fault: a game may hold one on purpose, as with `env!`.
pub fn check(program: &Path, folders: &[Folder]) -> Result<(), String> {
    let bytes = std::fs::read(program).map_err(|e| format!("{}: {e}", program.display()))?;
    for (name, places) in left(&bytes, folders) {
        println!("NOTE: {} holds the name of a folder of this PC in {places} places: {name}", program.display());
    }
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_innermost_folder_comes_last() {
        let all = [("/a/b/c".into(), "c".into()), ("/a".into(), "a".into()), ("/a/b".into(), "b".into())];
        assert_eq!(flags(&all), ["--remap-path-prefix=/a=a", "--remap-path-prefix=/a/b=b", "--remap-path-prefix=/a/b/c=c"]);
    }

    #[test]
    fn a_folder_is_found_however_it_is_written() {
        let folders = [("C:/Users/Some One/".into(), "~".into()), ("C:/other/place".into(), "x".into())];
        let found = left(b"..c:\\users\\some one\\.cargo\\a.rs C:/Users/Some One/b.rs..", &folders);
        assert_eq!(found, [("C:/Users/Some One/".to_string(), 2)]);
    }
}
