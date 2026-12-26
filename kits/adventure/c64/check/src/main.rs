//! Writes a story and a game of it for `test/sim.c` into the folder that is asked for.
use std::path::PathBuf;

fn main() -> Result<(), Box<dyn std::error::Error>> {
    let to = PathBuf::from(std::env::args().nth(1).ok_or("Where to?")?);
    std::fs::create_dir_all(&to)?;
    let b = c64_check::shipped();
    std::fs::write(to.join("story.bin"), &b.packed.story)?;
    std::fs::write(to.join("ticks.bin"), c64_check::ticks(&b))?;
    std::fs::write(to.join("tape.bin"), c64_check::tape(&b))?;
    Ok(())
}
