//! The disks of a story, two of them: every list names every entry of every disk, and each entry's part is where it says, on the
//! disk it says, and is the part. Runs on the PC.

use adv_parts::disk::{HEAD, Kind, List, PART, PARTS, PROGRAM_AT, SECTOR, SECTORS, list_at};
use adv_parts::{Machine, lz4};
use amiga_pack::adf::{self, Side};
use amiga_pack::elf::Program;
use amiga_pack::Made;

fn noise(n: usize, seed: u32) -> Vec<u8> {
    let mut x = seed;
    (0..n)
        .map(|_| {
            x = x.wrapping_mul(1_103_515_245).wrapping_add(12345);
            (x >> 16) as u8
        })
        .collect()
}

fn made(kind: Kind, id: u8, sub: u8, bytes: Vec<u8>) -> Made {
    Made { kind, id, sub, name: format!("{kind:?} {id} {sub}"), bytes, only: None }
}

fn side(machine: Machine, parts: Vec<Made>) -> Side<Kind> {
    Side { machine, program: Program { image: vec![0x4e, 0x75, 0, 0], bss: 0, addresses: vec![] }, parts }
}

fn parts() -> Vec<Made> {
    vec![
        made(Kind::Story, 0, 0, noise(3000, 1)),
        made(Kind::Ground, 0, 0, noise(4000, 2)),
        made(Kind::Ground, 1, 0, noise(4000, 3)),
        // Zeros pack well, so this one is stored packed.
        made(Kind::Figure, 0, 0, vec![0; 5000]),
    ]
}

/// Disk 1 has the commons and room 0, with a copy of room 0 on disk 2; room 1 lies on disk 2.
fn lies() -> Vec<Vec<usize>> {
    vec![vec![0], vec![0, 1], vec![1], vec![0]]
}

/// `part_lies`: the disks of each part, the same for both machines.
fn two_disks(machines: &[Side<Kind>], part_lies: Vec<Vec<usize>>) -> Vec<Vec<u8>> {
    let boot = vec![0xAB; 2 * SECTOR];
    adf::disks(&boot, machines, &vec![part_lies; machines.len()], 2).expect("two disks")
}

#[test]
fn every_list_names_every_entry_and_each_entry_is_where_it_says() {
    let sides = [side(Machine::A500, parts()), side(Machine::Aga, parts())];
    let disks = two_disks(&sides, lies());
    assert_eq!(disks.len(), 2);
    for disk in &disks {
        assert_eq!(disk.len(), SECTORS * SECTOR);
    }
    // Disk 1 boots; disk 2 has no boot block.
    // Bytes 992.. hold the program info, see `adf`.
    assert!(disks[0][8..992].iter().all(|b| *b == 0xAB));
    assert!(disks[1][..2 * SECTOR].iter().all(|b| *b == 0));

    // The entries as the lists name them: the commons on disk 1, room 0 on both, room 1 on disk 2.
    let expect = [(Kind::Story, 0, 0, 0), (Kind::Ground, 0, 0, 0), (Kind::Ground, 0, 0, 1), (Kind::Ground, 1, 0, 1), (Kind::Figure, 0, 0, 0)];
    for machine in [Machine::A500, Machine::Aga] {
        let at = list_at(machine) * SECTOR;
        let mut lists = vec![];
        for (d, disk) in disks.iter().enumerate() {
            let list = List::read::<Kind>(&disk[at..]).expect("a list of ours");
            let head = list.head();
            assert_eq!((head.machine, head.disk as usize, head.disks as usize), (machine as u8, d, 2));
            assert_eq!(list.len(), expect.len(), "every disk's list names every entry");
            assert!(list.len() <= PARTS);
            for (i, (kind, id, sub, on)) in expect.iter().enumerate() {
                let part = list.part(i);
                assert_eq!((part.kind, part.id, part.sub, part.disk), (*kind as u8, *id, *sub, *on as u8), "entry {i} of disk {}", d + 1);
                // The part is there, at the sector it names on the disk it names, and is what it was.
                let original = sides[0].parts.iter().find(|p| p.kind == *kind && p.id == *id && p.sub == *sub).expect("a part");
                let body = &disks[part.disk as usize][part.sector as usize * SECTOR..];
                let stored = &body[..part.stored as usize];
                let bytes = if part.packed {
                    let mut out = vec![0; part.size as usize];
                    assert!(lz4::unpack(stored, &mut out), "entry {i}");
                    out
                } else {
                    stored.to_vec()
                };
                assert_eq!(bytes, original.bytes, "entry {i} of {:?}", machine);
            }
            // The list bytes, apart from the disk number in the head, are the same on every disk.
            lists.push(disk[at + HEAD..at + HEAD + expect.len() * PART].to_vec());
        }
        assert_eq!(lists[0], lists[1], "the entries are the same on both disks");
    }
    // The programs lie on disk 1 only, behind the lists.
    assert_eq!(&disks[0][PROGRAM_AT * SECTOR..PROGRAM_AT * SECTOR + 4], &[0x4e, 0x75, 0, 0]);
}

#[test]
fn a_list_too_long_for_its_machine_is_refused() {
    let many: Vec<Made> = (0..(PARTS as u8 + 1)).map(|i| made(Kind::Sound, i, 0, vec![i; 64])).collect();
    let lies = vec![vec![0]; many.len()];
    let boot = vec![0; 2 * SECTOR];
    let sides = [side(Machine::A500, many)];
    assert!(adf::disks(&boot, &sides, &[lies], 1).is_err());
}
