//! The walkthrough's orders as the mouse gives them: each `act` of a thing in the room, with no thing in hand, becomes the click the
//! player gets from INT 33h, so the mouse's handlers play the same steps as the orders do. The orders' `act` line ends with the
//! dots where a click finds the thing (`adv_pack::orders`); they are all in the
//! click, and the first where the hero is not in the way is used, as whoever plays would do it. The verb is chosen first with `verb`, as the
//! panel does. Before it the game runs on for a while ([`QUIET`]): somebody may be speaking to whoever has just come in, which `calm` does not
//! wait for, and a click then ends the line, as it should, and does nothing else. Look is the right button (`rclick`), as on the PC. Every other line stays as it is.

/// More ticks than any line stays, of which there are 50 in a second.
const QUIET: u32 = 600;

/// The orders of `ORDERS.TXT`, with each room click written as the mouse does it (`CLICKS.TXT`).
pub fn clicks(orders: &str) -> String {
    let mut out = String::new();
    for line in orders.lines() {
        match click_of(line) {
            Some(lines) => {
                for l in lines {
                    out.push_str(&l);
                    out.push('\n');
                }
            }
            None => {
                out.push_str(line);
                out.push('\n');
            }
        }
    }
    out
}

/// The lines that replace one `act` line, or None when the line is not a click: an act with a thing in hand, or with no
/// point to click, stays as it is.
fn click_of(line: &str) -> Option<Vec<String>> {
    let words: Vec<&str> = line.split_whitespace().collect();
    if words.len() < 6 || words[0] != "act" || words[3] != "0" {
        return None;
    }
    let verb: u32 = words[1].parse().ok()?;
    let dots = words[4..].join(" ");
    // Verb 1 is the story's first verb (look, 0 in the rules): the right button, as on the PC.
    let mut lines = vec![format!("run {QUIET}")];
    lines.extend(match verb {
        0 => vec![format!("click {dots}")],
        1 => vec![format!("rclick {dots}")],
        v => vec![format!("verb {}", v - 1), format!("click {dots}")],
    });
    Some(lines)
}

#[cfg(test)]
mod tests {
    use super::clicks;

    #[test]
    fn an_act_becomes_the_mouse_and_the_rest_stays() {
        let orders = "# look at the lamp\ncalm 6000\nis 1 0\nact 1 17 0 120 60 121 61\nact 0 9 0 40 150\nact 3 5 0 70 80\n\
                      act 3 5 2 70 80\ngo 12 34\nkey 40\nis 1\n";
        let want = "# look at the lamp\ncalm 6000\nis 1 0\nrun 600\nrclick 120 60 121 61\nrun 600\nclick 40 150\nrun 600\nverb 2\nclick 70 80\nact 3 5 2 70 80\ngo 12 34\n\
                    key 40\nis 1\n";
        assert_eq!(clicks(orders), want);
    }

    #[test]
    fn an_act_without_a_point_stays_an_act() {
        // an actor's act has no dots in the orders
        assert_eq!(clicks("act 2 4 0\n"), "act 2 4 0\n");
    }
}
