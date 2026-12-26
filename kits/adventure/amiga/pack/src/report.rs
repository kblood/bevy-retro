//! Runs on the PC. What lies on which disk, for the editor (JSON, `version` 1) and for people. The override file says where a
//! room goes: one line `room NAME DISK`, DISK counted from 1; `#` starts a comment.
//!
//! When the whole story fits on disk 1 nothing is split: the plan says so, and the one-disk ADF is written as it always was.

use crate::{
    Made, adf,
    split::{self, Fault, Plan, Space},
};
use ami_contract::disk::{PROGRAM_AT, SAVES_AT, SECTOR};
use std::collections::{BTreeMap, BTreeSet};

pub const VERSION: u32 = 1;

/// What the disks have for parts: disk 1 has less, for the programs of both machines. The lists sit before the programs and
/// are not counted here; the saved games are at the end and are not counted either.
pub fn space(code_lens: &[usize]) -> Space {
    let programs: usize = code_lens.iter().map(|n| n.next_multiple_of(SECTOR)).sum();
    let rest = SAVES_AT * SECTOR - PROGRAM_AT * SECTOR;
    Space { first: rest.saturating_sub(programs), next: rest }
}

/// What the parts take on a disk as the ADF writes them: each distinct part once, sectors rounded up.
pub fn distinct_bytes(parts: &[Made]) -> usize {
    let mut seen = BTreeSet::new();
    parts.iter().filter(|p| seen.insert(&p.bytes)).map(|p| adf::pack(&p.bytes).1.len().next_multiple_of(SECTOR)).sum()
}

/// The plan for the parts of both machines. The whole story goes on disk 1 when it fits there and nothing asks otherwise.
pub fn plan(parts: &[Made], walk: &[u8], space: Space, disks: Option<usize>, place: &BTreeMap<u8, usize>) -> Plan {
    let groups = split::groups(parts);
    let total = distinct_bytes(parts);
    if disks.unwrap_or(1) == 1 && place.is_empty() && total <= space.first {
        let rooms = groups.iter().filter_map(|g| g.room).map(|room| (room, vec![0])).collect();
        return Plan { rooms, used: vec![total], changes: 0, changes_first: 0, faults: vec![] };
    }
    split::plan(&groups, walk, space, disks, place)
}

/// Where each part lies, from the plan: `lies[s][p]` for part `p` of side `s`, whose parts are `lens[s]` long and come one side
/// after the other in `parts`.
pub fn lies(parts: &[Made], lens: &[usize], plan: &Plan) -> Vec<Vec<Vec<usize>>> {
    let groups = split::groups(parts);
    let mut at = 0;
    lens.iter()
        .map(|n| {
            let out = groups[at..at + n].iter().map(|g| plan.disks_of(g)).collect();
            at += n;
            out
        })
        .collect()
}

/// The override: room name to disk (from 0). A line that does not read, a room that is not in the story, and a disk that is not
/// there (when the number of disks is fixed) are faults.
pub fn place(text: &str, rooms: &[String], disks: Option<usize>) -> (BTreeMap<u8, usize>, Vec<Fault>) {
    let (mut out, mut faults) = (BTreeMap::new(), vec![]);
    for line in text.lines() {
        let line = line.split('#').next().unwrap_or("").trim();
        if line.is_empty() {
            continue;
        }
        let words: Vec<&str> = line.split_whitespace().collect();
        let [keyword, name, disk] = words[..] else {
            faults.push(Fault { code: "override-bad-line", text: format!("`{line}` is not `room NAME DISK`") });
            continue;
        };
        let disk = disk.parse::<usize>().ok().filter(|d| *d >= 1);
        let Some(disk) = disk.filter(|_| keyword == "room") else {
            faults.push(Fault { code: "override-bad-line", text: format!("`{line}` is not `room NAME DISK`, DISK from 1") });
            continue;
        };
        let Some(nr) = rooms.iter().position(|r| r == name).and_then(|n| u8::try_from(n).ok()) else {
            faults.push(Fault { code: "override-no-room", text: format!("the story has no room called {name}") });
            continue;
        };
        if disks.is_some_and(|n| disk > n) {
            faults.push(Fault { code: "override-no-disk", text: format!("room {name} is put on disk {disk}, the story has {}", disks.unwrap_or(0)) });
            continue;
        }
        out.insert(nr, disk - 1);
    }
    (out, faults)
}

/// The report as JSON. `files` names the ADF of each disk when it is written, else empty. `faults` are all there is to say
/// about what does not fit: the plan's own and those of the override.
pub fn json(parts: &[Made], plan: &Plan, space: Space, names: &[String], machines: &[&str], files: &[String], faults: &[Fault]) -> String {
    let groups = split::groups(parts);
    let mut disks = vec![];
    for d in 0..plan.disks() {
        let mut listed: Vec<String> = vec![];
        for (part, group) in parts.iter().zip(&groups) {
            if plan.disks_of(group).contains(&d) {
                let entry = format!("{{\"kind\": {}, \"id\": {}, \"sub\": {}, \"name\": {}}}", q(&format!("{:?}", part.kind)), part.id, part.sub, q(&part.name));
                if !listed.contains(&entry) {
                    listed.push(entry);
                }
            }
        }
        let file = files.get(d).map_or("null".to_string(), |f| q(f));
        let capacity = if d == 0 { space.first } else { space.next };
        disks.push(format!(
            "{{\"n\": {}, \"file\": {}, \"used\": {}, \"capacity\": {}, \"parts\": [{}]}}",
            d + 1,
            file,
            plan.used.get(d).copied().unwrap_or(0),
            capacity,
            listed.join(", ")
        ));
    }
    let rooms: Vec<String> = plan
        .rooms
        .iter()
        .map(|(room, on)| {
            let name = names.get(*room as usize).cloned().unwrap_or_else(|| room.to_string());
            let on: Vec<String> = on.iter().map(|d| (d + 1).to_string()).collect();
            format!("{}: [{}]", q(&name), on.join(", "))
        })
        .collect();
    let faults: Vec<String> = faults.iter().map(|f| format!("{{\"code\": {}, \"text\": {}}}", q(f.code), q(&f.text))).collect();
    let machines: Vec<String> = machines.iter().map(|m| q(m)).collect();
    format!(
        "{{\n  \"version\": {VERSION},\n  \"machines\": [{}],\n  \"space\": {{\"first\": {}, \"next\": {}}},\n  \"disks\": [\n    {}\n  ],\n  \"rooms\": {{{}}},\n  \"changes\": {},\n  \"changes_first\": {},\n  \"faults\": [{}]\n}}\n",
        machines.join(", "),
        space.first,
        space.next,
        disks.join(",\n    "),
        rooms.join(", "),
        plan.changes,
        plan.changes_first,
        faults.join(", ")
    )
}

/// A JSON string.
fn q(s: &str) -> String {
    let mut out = String::from("\"");
    for c in s.chars() {
        match c {
            '"' => out.push_str("\\\""),
            '\\' => out.push_str("\\\\"),
            '\n' => out.push_str("\\n"),
            c if (c as u32) < 0x20 => out.push_str(&format!("\\u{:04x}", c as u32)),
            c => out.push(c),
        }
    }
    out.push('"');
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn strings_are_escaped() {
        assert_eq!(q("a\"b\\c\nd"), "\"a\\\"b\\\\c\\nd\"");
    }

    #[test]
    fn the_override_reads_rooms_and_faults() {
        let rooms = vec!["hall".to_string(), "cellar".to_string()];
        let (p, f) = place("# comment\nroom cellar 2\n\nroom hall 1 # ok\nroom attic 1\nroom hall 9\nput hall 1\n", &rooms, Some(3));
        assert_eq!(p, BTreeMap::from([(1u8, 1usize), (0u8, 0usize)]));
        let codes: Vec<&str> = f.iter().map(|f| f.code).collect();
        assert_eq!(codes, ["override-no-room", "override-no-disk", "override-bad-line"]);
    }
}
