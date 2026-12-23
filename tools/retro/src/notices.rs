//! LICENCES.TXT: what the licences of the crates in a game ask to be passed on with it. It is made from the crates that
//! really end up in the program: `cargo tree` for the machine, without those that only help to compile.
use std::collections::{BTreeMap, BTreeSet};
use std::path::{Path, PathBuf};
use std::process::Command;

pub const NAME: &str = "LICENCES.TXT";

/// As its parts name them; the mathematics are those of `library/compiler-builtins/libm`.
const RUST: &str = "Copyright (c) The Rust Project Contributors
In the mathematics:
Copyright (c) 2018 Jorge Aparicio
Copyright (c) 2005-2020 Rich Felker, et al. (musl)
Copyright (c) 1993,2004 Sun Microsystems
Copyright (c) 2003-2011 David Schultz
Copyright (c) 2003-2009 Steven G. Kargl
Copyright (c) 2003-2009 Bruce D. Evans
Copyright (c) 2008 Stephen L. Moshier
Copyright (c) 2017-2018 Arm Limited";

const MIT: &str = "Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the \"Software\"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED \"AS IS\", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.";

/// Takes the place of the PC's back end when cargo lists the crates.
pub struct Machine {
    /// The folder of the package `retro-machine`.
    pub package: PathBuf,
    /// The description of the target.
    pub target: PathBuf,
    /// Where a lock file of our own may lie; the game's is not written to.
    pub lock: PathBuf,
}

#[derive(Debug, PartialEq, Eq, PartialOrd, Ord)]
struct Crate {
    name: String,
    version: String,
    /// For a crate that lies in a folder of its own and not in cargo's store.
    folder: Option<PathBuf>,
    licence: String,
    repository: String,
}

/// A line of `cargo tree --format "{p}|{l}|{r}"`.
fn read(line: &str) -> Option<Crate> {
    let mut parts = line.split('|');
    let (package, licence, repository) = (parts.next()?, parts.next()?, parts.next()?);
    let mut words = package.splitn(3, ' ');
    let (name, version) = (words.next()?, words.next()?.strip_prefix('v')?);
    let place = words.next().and_then(|p| p.strip_prefix('(')?.split(')').next()).filter(|p| !p.contains("://"));
    let folder = place.map(PathBuf::from).filter(|p| p.is_absolute());
    let (name, version, repository) = (name.into(), version.into(), repository.trim().trim_end_matches(" (*)").into());
    Some(Crate { name, version, folder, licence: licence.replace('/', " OR ").replace("  ", " "), repository })
}

/// The folders of the crates that have one of their own, and their names.
pub fn local(tree: &str) -> Vec<(PathBuf, String)> {
    let all: BTreeSet<_> = tree.lines().filter_map(read).filter_map(|c| Some((c.folder?, c.name))).collect();
    all.into_iter().collect()
}

/// Same words, same text, however the lines are broken.
fn words(text: &str) -> String {
    text.split_whitespace().collect::<Vec<_>>().join(" ").to_lowercase()
}

fn plain(text: &str) -> String {
    let text = text.trim_start_matches('\u{feff}').replace("\r\n", "\n").replace('©', "(c)").replace(['“', '”'], "\"").replace(['‘', '’'], "'");
    let lines: Vec<&str> = text.lines().map(str::trim_end).collect();
    lines.join("\n").trim_matches('\n').to_string()
}

fn is_mit(text: &str) -> bool {
    words(text).contains("permission is hereby granted, free of charge")
}

/// The files with a licence in a folder, or in a folder `LICENSES` of it.
fn texts(folder: &Path) -> Vec<(String, String)> {
    let mut all = Vec::new();
    for entry in std::fs::read_dir(folder).into_iter().flatten().flatten() {
        let name = entry.file_name().to_string_lossy().to_uppercase();
        if !["LICENSE", "LICENCE", "COPYING", "NOTICE", "UNLICENSE", "COPYRIGHT"].iter().any(|n| name.starts_with(n)) {
            continue;
        }
        let path = entry.path();
        if path.is_dir() {
            for file in std::fs::read_dir(&path).into_iter().flatten().flatten().filter(|f| f.path().is_file()) {
                all.extend(std::fs::read(file.path()).ok().map(|t| (name.clone(), plain(&String::from_utf8_lossy(&t)))));
            }
        } else {
            all.extend(std::fs::read(&path).ok().map(|t| (name, plain(&String::from_utf8_lossy(&t)))));
        }
    }
    all.retain(|(_, text)| !text.is_empty());
    all.sort();
    all
}

/// Of a choice that has MIT in it the MIT text, which is the shortest; otherwise everything there is.
fn needed(licence: &str, all: Vec<(String, String)>) -> Vec<String> {
    let choice = licence.split(" OR ").any(|l| l.trim_matches(['(', ')', ' ']) == "MIT") && !licence.contains(" AND ");
    let mit = choice && all.iter().any(|(_, text)| is_mit(text));
    all.into_iter().filter(|(name, text)| !mit || is_mit(text) || name.starts_with("NOTICE")).map(|(_, text)| text).collect()
}

/// cargo's store of unpacked crates.
fn stores() -> Vec<PathBuf> {
    let home = std::env::var_os("CARGO_HOME").map(PathBuf::from).or_else(|| Some(std::env::home_dir()?.join(".cargo")));
    let src = home.unwrap_or_default().join("registry/src");
    std::fs::read_dir(src).into_iter().flatten().flatten().map(|e| e.path()).collect()
}

fn find(one: &Crate, stores: &[PathBuf]) -> Vec<(String, String)> {
    match &one.folder {
        // The licence of a workspace often lies at its top.
        Some(folder) => folder.ancestors().take(3).map(texts).find(|t| !t.is_empty()).unwrap_or_default(),
        None => stores.iter().map(|s| texts(&s.join(format!("{}-{}", one.name, one.version)))).find(|t| !t.is_empty()).unwrap_or_default(),
    }
}

fn write_up(game: &str, crates: &BTreeSet<Crate>, find: impl Fn(&Crate) -> Vec<(String, String)>) -> String {
    let mut out = format!(
        "{game} contains software of others. This file names it and holds the notices\nits licences ask for. Pass it on with the program.\n\n\
         Rust's standard library: MIT OR Apache-2.0, https://github.com/rust-lang/rust\n"
    );
    // text without its spacing -> (text, whose it is)
    let mut texts: BTreeMap<String, (String, Vec<String>)> = BTreeMap::new();
    let mut add = |text: String, whose: String| texts.entry(words(&text)).or_insert_with(|| (text, Vec::new())).1.push(whose);
    add(format!("{RUST}\n\n{MIT}"), "Rust's standard library".into());
    for one in crates {
        let whose = format!("{} {}", one.name, one.version);
        let licence = if one.licence.is_empty() { "no licence named" } else { &one.licence };
        out += format!("{whose}: {licence}, {}", one.repository).trim_end_matches([' ', ',']);
        let found = needed(&one.licence, find(one));
        if found.is_empty() {
            out += " (its package holds no text of the licence)";
            if one.licence.split(" OR ").any(|l| l == "MIT") {
                add(format!("Copyright (c) the authors of {}\n\n{MIT}", one.name), whose);
            }
        } else {
            found.into_iter().for_each(|text| add(text, whose.clone()));
        }
        out.push('\n');
    }
    let mut texts: Vec<_> = texts.into_values().collect();
    texts.sort_by(|a, b| a.1.cmp(&b.1));
    for (text, whose) in texts {
        out += &format!("\n{}\n", "=".repeat(78));
        let mut line = String::new();
        for (i, name) in whose.iter().enumerate() {
            let name = if i + 1 < whose.len() { format!("{name}, ") } else { name.clone() };
            if line.len() + name.len() > 78 {
                out += line.trim_end();
                out.push('\n');
                line.clear();
            }
            line += &name;
        }
        out += &format!("{line}\n\n{text}\n");
    }
    out
}

/// Writes the file into `out`. `cargo` is one without the settings of ours.
pub fn write(mut cargo: Command, folder: &Path, out: &Path, machine: Option<Machine>) -> Result<(), String> {
    let slashes = |p: &Path| p.display().to_string().replace('\\', "/");
    let err = |p: &Path, e: std::io::Error| format!("{}: {e}", p.display());
    cargo.current_dir(folder).args(["tree", "--quiet", "--edges", "normal,no-proc-macro", "--prefix", "none", "--no-dedupe", "--format", "{p}|{l}|{r}"]);
    if let Some(m) = &machine {
        std::fs::create_dir_all(m.lock.parent().unwrap()).map_err(|e| err(&m.lock, e))?;
        cargo.env("RUSTC_BOOTSTRAP", "1").args(["-Zjson-target-spec", "--target", &slashes(&m.target)]);
        cargo.args(["--config", &format!("patch.crates-io.retro-machine.path=\"{}\"", slashes(&m.package))]);
        cargo.args(["--config", &format!("resolver.lockfile-path=\"{}\"", slashes(&m.lock))]);
    }
    let o = cargo.output().map_err(|e| format!("cargo: {e}"))?;
    if !o.status.success() {
        return Err(format!("the list of crates for {NAME}: {}", String::from_utf8_lossy(&o.stderr).trim()));
    }
    let list = String::from_utf8_lossy(&o.stdout);
    let mut lines = list.lines().filter_map(read);
    let game = lines.next().ok_or("cargo tree named no crates")?;
    let crates: BTreeSet<Crate> = lines.filter(|c| *c != game).collect();
    let stores = stores();
    let text = write_up(&game.name, &crates, |one| find(one, &stores));
    let text = if out.ends_with("amiga") { text } else { text.replace('\n', "\r\n") };
    std::fs::create_dir_all(out).map_err(|e| err(out, e))?;
    let file = out.join(NAME);
    std::fs::write(&file, text).map_err(|e| err(&file, e))?;
    println!("{}: {} crates", file.display(), crates.len());
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    fn one(line: &str) -> Crate {
        read(line).unwrap()
    }

    #[test]
    fn a_line_of_the_tree() {
        let c = one("glam v0.32.1|MIT OR Apache-2.0|https://example.org/glam");
        assert_eq!((c.name.as_str(), c.version.as_str(), c.folder, c.repository.as_str()), ("glam", "0.32.1", None, "https://example.org/glam"));
        assert_eq!(one("a v1.0.0 (https://example.org/a#1234)|MIT/Apache-2.0|").licence, "MIT OR Apache-2.0");
        assert!(read("").is_none());
        let here = env!("CARGO_MANIFEST_DIR");
        assert_eq!(one(&format!("a v1.0.0 ({here})|MIT|")).folder, Some(here.into()));
    }

    #[test]
    fn a_choice_with_mit_needs_only_that() {
        let all = || vec![("LICENSE-APACHE".into(), "Apache".into()), ("LICENSE-MIT".into(), format!("(c) A\n{MIT}")), ("NOTICE".into(), "Note".into())];
        assert_eq!(needed("MIT OR Apache-2.0", all()), [format!("(c) A\n{MIT}"), "Note".into()]);
        assert_eq!(needed("Apache-2.0", all()).len(), 3);
        assert_eq!(needed("(MIT OR Apache-2.0) AND Unicode-3.0", all()).len(), 3);
    }

    #[test]
    fn same_texts_stand_once_and_none_is_forgotten() {
        let crates = ["a v1.0.0|MIT|x", "b v1.0.0|MIT|y", "c v1.0.0|MIT|z", "d v1.0.0|Zlib|"].map(one).into_iter().collect();
        let text = write_up("game", &crates, |c| match c.name.as_str() {
            "a" => vec![("LICENSE".into(), format!("(c) A\n{MIT}"))],
            "b" => vec![("LICENSE".into(), format!("(c)   A\n\n{MIT}"))],
            _ => Vec::new(),
        });
        assert_eq!(text.matches("(c) A\n").count(), 1);
        assert!(text.contains("\na 1.0.0, b 1.0.0\n\n(c) A"));
        assert!(text.contains("Copyright (c) the authors of c\n"));
        assert!(text.contains("\nd 1.0.0: Zlib (its package holds no text of the licence)\n"));
    }
}
