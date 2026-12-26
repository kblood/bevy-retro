//! Runs on the PC. Says on which floppy each part lies, so that the game changes disks seldom.
//!
//! What no room needs (story, words, letters, panel, sounds, tunes, the hero) lies on disk 1 with the programs, and is read
//! once at the start. A room's grounds, room and figures lie together on one disk, or on two or more where a copy saves a change:
//! the walkthrough is the way the story is played. The rooms are put on the disks in the order the walkthrough first visits them,
//! filling a disk up to its room; then a copy of a room goes to another disk wherever it saves more changes than it takes space.
//! Nothing here reads a disk: it is the arithmetic that `adf` and the report use.

use crate::{Made, adf};
use ami_contract::disk::{Kind, SECTOR};
use std::collections::{BTreeMap, BTreeSet};

/// What a part costs on a disk: its bytes as the disk takes them, sectors rounded up.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Group {
    /// The room that needs it. None: no room does, so it lies on disk 1.
    pub room: Option<u8>,
    pub bytes: usize,
}

/// The bytes for parts on each disk: disk 1 has less, for its programs and the lists.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Space {
    pub first: usize,
    pub next: usize,
}

/// Something that does not fit, for the report: `code` is for the editor, `text` for people.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Fault {
    pub code: &'static str,
    pub text: String,
}

/// Where the rooms lie.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Plan {
    /// Disks of each room, from 0 (disk 1). The first one is where the room is put, the others hold copies.
    pub rooms: BTreeMap<u8, Vec<usize>>,
    /// Bytes of parts on each disk.
    pub used: Vec<usize>,
    /// Disk changes on the walkthrough, starting with disk 1 in the drive.
    pub changes: usize,
    /// The changes before any copy was made.
    pub changes_first: usize,
    /// Things that do not fit, or that the override asks for in vain.
    pub faults: Vec<Fault>,
}

impl Plan {
    pub fn disks(&self) -> usize {
        self.used.len().max(1)
    }
    /// The disks where a part lies: a group without a room is on disk 1.
    pub fn disks_of(&self, group: &Group) -> Vec<usize> {
        match group.room {
            None => vec![0],
            Some(room) => self.rooms.get(&room).cloned().unwrap_or_default(),
        }
    }
}

/// The group of each part: the room it is needed in, and its size as the disk takes it. The same bytes twice in one room (the
/// two machines have them alike) lie on the disk once, so the second one takes no room. Across rooms it is counted twice, which
/// is more than the disk takes, never less.
pub fn groups(parts: &[Made]) -> Vec<Group> {
    let mut seen = std::collections::BTreeSet::new();
    parts
        .iter()
        .map(|p| {
            let room = match p.kind {
                Kind::Ground | Kind::Room | Kind::FinerGround | Kind::FinerRoom => Some(p.id),
                // A figure is of an actor, in a room; or 255: the hero, who is in every room.
                Kind::Figure | Kind::FinerFigure => (p.sub != 255).then_some(p.sub),
                _ => None,
            };
            let fresh = seen.insert((room, p.bytes.clone()));
            let bytes = if fresh { adf::pack(&p.bytes).1.len().next_multiple_of(SECTOR) } else { 0 };
            Group { room, bytes }
        })
        .collect()
}

/// Disk changes on the walk, from disk 1: a room with copies on several disks is taken from the first one.
pub fn changes(walk: &[u8], rooms: &BTreeMap<u8, Vec<usize>>) -> usize {
    let (mut at, mut n) = (0, 0);
    for room in walk {
        let Some(disks) = rooms.get(room) else { continue };
        if !disks.contains(&at) {
            at = disks[0];
            n += 1;
        }
    }
    n
}

/// Puts the rooms on the disks. `disks`: None finds as many as are needed; Some(n) makes exactly n of them, as full as they can be
/// made equal. `place`: rooms the override puts on a disk (from 0) at first.
pub fn plan(groups: &[Group], walk: &[u8], space: Space, disks: Option<usize>, place: &BTreeMap<u8, usize>) -> Plan {
    let mut plan = Plan::default();
    let common: usize = groups.iter().filter(|g| g.room.is_none()).map(|g| g.bytes).sum();
    let mut bytes: BTreeMap<u8, usize> = BTreeMap::new();
    for g in groups {
        if let Some(room) = g.room {
            *bytes.entry(room).or_default() += g.bytes;
        }
    }
    if common > space.first {
        plan.faults.push(Fault { code: "common-too-big", text: format!("the parts that no room needs take {common} bytes, disk 1 has room for {}", space.first) });
    }
    let cap = |d: usize| if d == 0 { space.first } else { space.next };
    // Rooms in the order of the walk, then those it does not visit.
    let mut order: Vec<u8> = vec![];
    for room in walk {
        if bytes.contains_key(room) && !order.contains(room) {
            order.push(*room);
        }
    }
    let rest: Vec<u8> = bytes.keys().filter(|r| !order.contains(r)).copied().collect();
    order.extend(rest);

    // For a fixed number of disks, the rooms are shared out in equal parts; disk 1 has its commons beside its part.
    let rooms_total: usize = bytes.values().sum();
    let target = disks.map(|n| rooms_total.div_ceil(n.max(1)));
    let limit = |d: usize| target.map_or(cap(d), |t| cap(d).min(t + if d == 0 { common } else { 0 }));

    plan.used = vec![common];
    let mut at = 0;
    for room in order {
        let size = bytes[&room];
        if let Some(&disk) = place.get(&room) {
            while plan.used.len() <= disk {
                plan.used.push(0);
            }
            plan.used[disk] += size;
            plan.rooms.insert(room, vec![disk]);
            if plan.used[disk] > cap(disk) {
                let text = format!("room {room} is put on disk {} by the override, which has room for {}", disk + 1, cap(disk));
                plan.faults.push(Fault { code: "override-too-big", text });
            }
            continue;
        }
        // On to the next disk when this one has its share; an empty disk takes the room even if it is too big, and is reported.
        loop {
            let full = plan.used[at] + size > limit(at);
            if !full || plan.used[at] == 0 || disks.is_some_and(|n| at + 1 >= n) {
                break;
            }
            at += 1;
            if plan.used.len() <= at {
                plan.used.push(0);
            }
        }
        if plan.used[at] + size > cap(at) {
            if size > cap(at) {
                let text = format!("room {room} takes {size} bytes, a disk has room for {}", cap(at));
                plan.faults.push(Fault { code: "room-too-big", text });
            } else {
                let n = disks.unwrap_or(at + 1);
                let text = format!("the story does not fit on {n} disks: room {room} has no disk left");
                plan.faults.push(Fault { code: "no-disk-left", text });
            }
        }
        plan.used[at] += size;
        plan.rooms.insert(room, vec![at]);
    }
    if let Some(n) = disks
        && plan.used.len() > n
    {
        let text = format!("the story does not fit on {n} disks, it takes {}", plan.used.len());
        plan.faults.push(Fault { code: "too-many-disks", text });
    }
    while disks.is_some_and(|n| plan.used.len() < n) {
        plan.used.push(0);
    }
    plan.changes_first = changes(walk, &plan.rooms);
    plan.changes = plan.changes_first;
    // What the override put somewhere stays there: no copy of it is made.
    let pinned: BTreeSet<u8> = place.keys().copied().collect();
    improve(&mut plan, walk, &bytes, &cap, &pinned);
    plan
}

/// Adds copies of rooms, one at a time, while that saves a change and fits on the disk.
fn improve(plan: &mut Plan, walk: &[u8], bytes: &BTreeMap<u8, usize>, cap: &dyn Fn(usize) -> usize, pinned: &BTreeSet<u8>) {
    loop {
        let mut best: Option<(usize, u8, usize)> = None;
        for (&room, disks) in &plan.rooms {
            if pinned.contains(&room) {
                continue;
            }
            let size = bytes[&room];
            for disk in 0..plan.used.len() {
                if disks.contains(&disk) || plan.used[disk] + size > cap(disk) {
                    continue;
                }
                let mut trial = plan.rooms.clone();
                trial.get_mut(&room).expect("a room of the plan").push(disk);
                let n = changes(walk, &trial);
                if n < plan.changes && best.is_none_or(|(b, _, _)| n < b) {
                    best = Some((n, room, disk));
                }
            }
        }
        let Some((n, room, disk)) = best else { break };
        plan.rooms.get_mut(&room).expect("a room of the plan").push(disk);
        plan.used[disk] += bytes[&room];
        plan.changes = n;
    }
}
