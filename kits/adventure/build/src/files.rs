//! Files and folders.

use std::path::{Component, Path, PathBuf};

pub type Res<T> = Result<T, String>;

pub(crate) const EXE: &str = std::env::consts::EXE_SUFFIX;
/// In every folder that is built: what was put there, one name a line.
pub const LIST: &str = "built-by-the-editor.txt";

pub fn at(path: &Path, e: impl std::fmt::Display) -> String {
    format!("{}: {e}", path.display())
}

/// Writes a file, and makes the folders it lies in.
pub fn write(path: &Path, bytes: &[u8]) -> Res<()> {
    let folder = path.parent().unwrap_or(path);
    std::fs::create_dir_all(folder).map_err(|e| at(folder, e))?;
    std::fs::write(path, bytes).map_err(|e| at(path, e))
}

/// Every file below a folder, by its name relative to it with `/`.
pub fn files_in(folder: &Path) -> Res<Vec<String>> {
    let mut out = Vec::new();
    let mut open = vec![String::new()];
    while let Some(inner) = open.pop() {
        let here = folder.join(&inner);
        for entry in std::fs::read_dir(&here).map_err(|e| at(&here, e))?.flatten() {
            let name = format!("{inner}{}", entry.file_name().to_string_lossy());
            if entry.path().is_dir() { open.push(name + "/") } else { out.push(name) }
        }
    }
    out.sort();
    Ok(out)
}

/// A folder for one piece of work, that no other has at the same time.
pub fn work_folder(name: &str) -> PathBuf {
    static NEXT: std::sync::atomic::AtomicU32 = std::sync::atomic::AtomicU32::new(0);
    let nr = NEXT.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
    std::env::temp_dir().join(format!("adventure-{name}-{}-{nr}", std::process::id()))
}

/// Makes room for a new build: only what an earlier one has put there goes away.
pub fn clear(place: &Path) -> Res<()> {
    let Ok(mut there) = std::fs::read_dir(place) else { return Ok(()) };
    let list = place.join(LIST);
    let Ok(names) = std::fs::read_to_string(&list) else {
        let empty = there.next().is_none();
        return if empty {
            Ok(())
        } else {
            Err(format!("{} is there already and was not made by the editor: choose another place", place.display()))
        };
    };
    for name in names.lines().filter(|n| !n.is_empty() && Path::new(n).components().all(|c| matches!(c, Component::Normal(_)))) {
        let path = place.join(name);
        if path.is_file() {
            std::fs::remove_file(&path).map_err(|e| format!("{} (does the game still run?)", at(&path, e)))?;
        }
    }
    Ok(())
}
