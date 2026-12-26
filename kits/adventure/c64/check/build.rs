fn main() {
    for f in ["../player/rules.c", "../player/rules.h", "../test/dump.c"] {
        println!("cargo::rerun-if-changed={f}");
    }
    cc::Build::new().files(["../player/rules.c", "../test/dump.c"]).include("../player").warnings(true).opt_level(2).compile("c64rules");
}
