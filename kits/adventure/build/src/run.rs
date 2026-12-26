//! Running the packers, which are programs of their own.

use crate::files::{Res, at};
use std::{
    ffi::OsString,
    path::Path,
    process::{Command, Stdio},
};

/// Runs a packer for the game that lies in `work`, and gives back what it says.
pub fn run_packer(packer: &Path, first: &[&str], work: &Path, more: &[(&str, &Path)]) -> Res<String> {
    let mut args: Vec<OsString> = first.iter().map(Into::into).collect();
    args.extend(["--story".into(), work.join("story").into(), "--assets".into(), work.join("assets").into()]);
    args.extend(more.iter().flat_map(|(k, v)| [k.into(), v.as_os_str().to_owned()]));
    run_program(packer, args)
}

/// The same with any program: when it fails, its error output is the fault, made readable.
pub fn run_program(program: &Path, args: impl IntoIterator<Item = OsString>) -> Res<String> {
    let mut command = Command::new(program);
    command.args(args).stdin(Stdio::null());
    #[cfg(windows)]
    std::os::windows::process::CommandExt::creation_flags(&mut command, 0x0800_0000); // No console window.
    let out = command.output().map_err(|e| at(program, e))?;
    if out.status.success() {
        return Ok(String::from_utf8_lossy(&out.stdout).into_owned());
    }
    let bad = plain(&String::from_utf8_lossy(&out.stderr));
    let name = program.file_name().unwrap_or_default().to_string_lossy();
    Err(if bad.is_empty() { format!("{name} stopped without a word") } else { bad })
}

/// Rust's way to print a fault, made readable.
fn plain(text: &str) -> String {
    text.trim().trim_start_matches("Error: ").trim_matches('"').replace("\\n", "\n").replace("\\\"", "\"")
}
