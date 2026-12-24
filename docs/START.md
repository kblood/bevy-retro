# From a new project to an .EXE on a DOS disk

## 1. What you need

- [Rust](https://rustup.rs) 1.99 or newer. On Windows it asks for the Visual C++ build tools; say yes.
- These two repositories, side by side, and your game beside them:

```
git clone https://github.com/kblood/bevy-retro
git clone https://github.com/kblood/rust-dos
```

```
bevy-retro/
rust-dos/
my-game/
```

- About 6 GB of disk, and an internet connection for the first build. It fetches its own Rust, a DOS extender and an emulator, checks their
  checksums and puts them into `rust-dos/.tools`. Your own Rust stays as it is. No C compiler for DOS is needed.

The command `retro` is optional but handy:

```
cargo install --path bevy-retro/tools/retro
```

(Inside `bevy-retro` the same thing is called `cargo retro`.)

## 2. The project

```
cargo new my-game
```

`my-game/Cargo.toml`:

```toml
[package]
name = "my-game"
version = "0.1.0"
edition = "2024"

[dependencies]
bevy = { package = "bevy-retro", path = "../bevy-retro/crates/bevy-retro" }

# The window of the PC. `retro build dos` puts DOS in its place.
[patch.crates-io]
retro-machine = { path = "../bevy-retro/crates/pc" }
async-io = { path = "../bevy-retro/crates/async-io" }

[profile.release]
panic = "abort"
codegen-units = 1 # slower to build, but a smaller .EXE
```

`my-game/src/main.rs` is an ordinary Bevy program:

```rust
use bevy::prelude::*;

fn main() {
    App::new().add_plugins(DefaultPlugins).add_systems(Startup, setup).add_systems(Update, (turn, leave)).run();
}

#[derive(Component)]
struct Turns;

fn setup(mut commands: Commands, mut meshes: ResMut<Assets<Mesh>>, mut materials: ResMut<Assets<StandardMaterial>>) {
    commands.spawn((Mesh3d(meshes.add(Cuboid::new(1.0, 1.0, 1.0))), MeshMaterial3d(materials.add(Color::srgb(0.9, 0.4, 0.1))), Turns));
    commands.spawn((DirectionalLight::default(), Transform::from_xyz(2.0, 4.0, 3.0).looking_at(Vec3::ZERO, Vec3::Y)));
    commands.spawn((Camera3d::default(), Transform::from_xyz(0.0, 1.5, 3.0).looking_at(Vec3::ZERO, Vec3::Y)));
    commands.spawn(Text::new("Hello, Bevy!"));
}

fn turn(time: Res<Time>, mut all: Query<&mut Transform, With<Turns>>) {
    for mut t in &mut all {
        t.rotate_y(time.delta_secs());
    }
}

fn leave(keys: Res<ButtonInput<KeyCode>>, mut exit: MessageWriter<AppExit>) {
    if keys.just_pressed(KeyCode::Escape) {
        exit.write(AppExit::Success);
    }
}
```

DOS has no other way out of a program, so give your game a key that ends it. If you forget, Ctrl+C and Alt+F4 always work.

## 3. On the PC first

```
cd my-game
retro run pc
```

## 4. For DOS

```
retro build dos          # my-game/retro/dos/MYGAME.EXE
retro test dos           # and thirty pictures in the emulator, without window or sound
```

The first build takes long, because all of Bevy is compiled: count on half an hour on an ordinary PC. After that only your game is.

What lies in `retro/dos` belongs together:

| | |
|---|---|
| `MYGAME.EXE` | the whole program. Its name is the package's, without signs, cut to eight letters; or `[package.metadata.retro]` with `exe = "NAME"` in `Cargo.toml` |
| `ASSETS.DAT` | your folder `assets`, if there is one |
| `LICENCES.TXT` | the notices of all crates in the program, which have to go with it: see [LICENCES.md](LICENCES.md) |
| `CWSDPMI.TXT` | a note that has to go with the program: it contains the DOS extender CWSDPMI by Charles W Sandmann |

The program does not tell where you built it: the folders in Rust's error messages are cut to short names such as `cargo\registry\…`, so your
own name does not go along. `retro build` searches the finished program and says `NOTE:` if one of your folders is still in it, for example
because a crate uses `env!("CARGO_MANIFEST_DIR")`. A plain `cargo build` does not do this.

`--cpu` picks the processor:

| | |
|---|---|
| `--cpu i586` | the default; also right for a 486 with FPU |
| `--cpu i486dx` | ordered for a 486 with FPU |
| `--cpu i486sx` | for machines without FPU |
| `--cpu i386` | the same for a 386 |

## 5. Onto a DOS disk

- **A real machine**: copy the files of `retro/dos` to its disk, by CF card, floppies or network, and start `MYGAME`. A 386 or later,
  VGA, MS-DOS 5 or later or FreeDOS. A mouse needs its driver; the disk that `--disk` makes has one.
- **DOSBox**: `mount c my-game/retro/dos`, `c:`, `MYGAME`.
- **A disk that starts by itself**: `retro build dos --disk` also writes `MYGAME.VHD`, a raw hard disk image with FreeDOS and the game on it,
  for a PC core of the MiSTer or for QEMU (`qemu-system-i386 -drive format=raw,file=MYGAME.VHD`). FreeDOS and the mouse driver on it are under
  the GPL: whoever passes that image on has to offer their source too. Read `FREEDOS.TXT` on the disk first. The `.EXE` alone has nothing to do with it.

Every game knows these words, after its name:

| | |
|---|---|
| `--size 640x480` | another size of screen |
| `--soft` | draw without the 3D card, even if there is one |
| `--coarse 2x1` | for a weak machine without a 3D card: each pixel 2 dots wide; `2x2` also 2 high. Texts stay fine |
| `--bench 200` | end after 200 pictures, silently, and say how fast they were |
| `--frames 30 --check` | end after 30, without screen, keyboard and sound; prints a checksum, which stays the same from run to run on one machine; between machines single pixels can differ |
| `--picture FILE.BMP` | with one of the last two: keep the last picture |
| `--tape FILE` | with `--check`: keep everything that was drawn, to play it to a renderer without the game (`retro_draw::tape`) |
| `--log FILE.TXT` | add a line to this file at each step, with the time: started, screen, first picture drawn and shown, results, ended. If the machine hangs, its last line tells where |

A **3D card** is used if it speaks Glide 2.x and its driver `GLIDE2X.OVL`, which comes with the card, lies beside the program or on the
`PATH`. Without one the processor draws.

## For the Amiga

The same project, the repository [rust-amiga](https://github.com/kblood/rust-amiga) beside the others, and `retro build amiga`. What that needs and which Amigas are enough
is told there.
