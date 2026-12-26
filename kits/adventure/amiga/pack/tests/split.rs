//! The splitter of the disks: what lies where, and that the walk changes disks seldom. Runs on the PC.

use ami_pack::split::{Group, Space, changes, plan};
use std::collections::BTreeMap;

const BIG: Space = Space { first: 1000, next: 1000 };

fn room(room: u8, bytes: usize) -> Group {
    Group { room: Some(room), bytes }
}

/// Every room lies on some disk, and the disks hold what the plan says, to the byte.
fn adds_up(groups: &[Group], p: &ami_pack::split::Plan) {
    let mut sum = vec![0; p.disks()];
    for g in groups {
        for d in p.disks_of(g) {
            sum[d] += g.bytes;
        }
    }
    assert_eq!(sum, p.used);
}

#[test]
fn every_room_lies_on_a_disk_and_the_commons_on_the_first() {
    let groups = [Group { room: None, bytes: 300 }, room(0, 400), room(1, 400), room(2, 400), room(3, 400), room(4, 400)];
    let walk = [0, 1, 0, 2, 3, 2, 0, 4];
    let p = plan(&groups, &walk, BIG, None, &BTreeMap::new());
    assert!(p.faults.is_empty(), "{:?}", p.faults);
    for r in 0..5 {
        assert!(p.rooms.contains_key(&r), "room {r}");
    }
    assert_eq!(p.disks_of(&groups[0]), vec![0], "what no room needs lies on disk 1");
    assert!(p.disks() >= 3, "{:?}", p.used);
    adds_up(&groups, &p);
    assert!(p.changes <= p.changes_first);
}

#[test]
fn a_copy_of_a_room_saves_the_changes_it_takes_room_for() {
    // 200 bytes of commons, A 300 and B 700: A stays on disk 1 with the commons, B goes to disk 2, and a copy of A fits beside B.
    // The walk A B A B takes three changes, and one with the copy.
    let groups = [Group { room: None, bytes: 200 }, room(0, 300), room(1, 700)];
    let walk = [0, 1, 0, 1];
    let p = plan(&groups, &walk, BIG, None, &BTreeMap::new());
    assert_eq!(p.changes_first, 3);
    assert_eq!(p.changes, 1);
    assert_eq!(p.rooms[&0], vec![0, 1]);
    assert_eq!(p.rooms[&1], vec![1]);
    adds_up(&groups, &p);
}

#[test]
fn copies_are_not_made_where_they_do_not_fit() {
    let groups = [room(0, 100), room(1, 950)];
    let walk = [0, 1, 0, 1];
    let p = plan(&groups, &walk, BIG, None, &BTreeMap::new());
    assert_eq!(p.rooms[&0], vec![0], "100 more bytes do not fit beside 950");
    assert_eq!(p.changes, p.changes_first);
}

#[test]
fn a_fixed_number_of_disks_is_made_as_equal_as_the_rooms_allow() {
    let groups: Vec<Group> = (0..6).map(|r| room(r, 300)).collect();
    let walk: Vec<u8> = (0..6).collect();
    let p = plan(&groups, &walk, BIG, Some(3), &BTreeMap::new());
    assert!(p.faults.is_empty(), "{:?}", p.faults);
    assert_eq!(p.disks(), 3);
    assert_eq!(p.used, vec![600, 600, 600]);
    adds_up(&groups, &p);
}

#[test]
fn a_room_too_big_for_a_disk_is_reported() {
    let groups = [room(0, 2000), room(1, 10)];
    let p = plan(&groups, &[0, 1], BIG, None, &BTreeMap::new());
    assert!(p.faults.iter().any(|f| f.text.contains("room 0")), "{:?}", p.faults);
}

#[test]
fn too_many_disks_asked_for_is_reported() {
    let groups: Vec<Group> = (0..4).map(|r| room(r, 900)).collect();
    let p = plan(&groups, &[0, 1, 2, 3], BIG, Some(2), &BTreeMap::new());
    assert!(p.faults.iter().any(|f| f.text.contains("does not fit on 2 disks")), "{:?}", p.faults);
}

#[test]
fn the_override_puts_a_room_where_it_asks() {
    let groups = [room(0, 100), room(1, 100)];
    let place = BTreeMap::from([(0u8, 2usize)]);
    let p = plan(&groups, &[0, 1], BIG, None, &place);
    assert_eq!(p.rooms[&0], vec![2]);
    assert_eq!(p.disks(), 3);
    assert!(p.faults.is_empty(), "{:?}", p.faults);
}

#[test]
fn the_changes_count_the_walk_from_disk_one() {
    let rooms = BTreeMap::from([(0u8, vec![0usize]), (1, vec![1]), (2, vec![0, 1])]);
    assert_eq!(changes(&[0, 0, 1, 2, 1], &rooms), 1, "room 2 is on both disks, so only the walk to room 1 changes");
    assert_eq!(changes(&[1], &rooms), 1);
}

/// The whole story with its walkthrough: what the packer makes is split, and each disk holds what its rooms need.
#[test]
fn the_story_is_split_and_played_with_few_changes() {
    use ami_pack::{make, orders, packed};
    let home = std::env::var_os("ADVENTURE_HOME").map_or_else(|| std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../.."), std::path::PathBuf::from);
    let story_dir = home.join("story/first");
    let assets = home.join("assets");
    let (story, packed) = packed(&story_dir, &assets).expect("the story packs");
    let steps = std::fs::read_to_string(story_dir.join("walkthrough.txt")).expect("the walkthrough");
    let walk = orders::visits(&story, &packed.names, &steps).expect("the walkthrough is played");
    let (parts, _) = make(&story, &assets).expect("the parts are made");
    let groups = ami_pack::split::groups(&parts);
    let space = Space { first: 600_000, next: 880_000 };
    let auto = plan(&groups, &walk, space, None, &BTreeMap::new());
    assert!(auto.faults.is_empty(), "{:?}", auto.faults);
    assert!(auto.changes <= auto.changes_first);
    adds_up(&groups, &auto);
    eprintln!("walk {} steps; auto: {} disks {:?} bytes, changes {} (first {})", walk.len(), auto.disks(), auto.used, auto.changes, auto.changes_first);
    let three = plan(&groups, &walk, space, Some(3), &BTreeMap::new());
    eprintln!("three: {:?} bytes, changes {} (first {})", three.used, three.changes, three.changes_first);
    assert!(three.faults.is_empty(), "{:?}", three.faults);
    assert_eq!(three.disks(), 3);
    adds_up(&groups, &three);
}
