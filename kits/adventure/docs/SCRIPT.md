# The story language

A story is a folder of `.adv` files. Their order and number do not matter. The reader is `crates/adv-script` in the adventure kit of bevy-retro: `parse`
gives the story or every fault in it, `warnings` lists what is allowed but probably not meant. `story/first` uses nearly
everything on this page, `story/space` shows a room in space.

- Words, `{ }`, and texts in straight quotes. In a text `\"` is a quote, `\n` a new line, `\\` a backslash. A text ends in
  its own line.
- `#` begins a comment. Indentation means nothing. Write one statement a line: a name must stand in the same line
  as the word it belongs to, and after a fault reading goes on in the next line.
- A name is letters, digits and `_`, and does not begin with a digit. Rooms, talks, scripts, vars and verbs each have their own names. Objects, actors and
  items share theirs, over all rooms: `use lamp` must mean one thing.
- Not allowed as names: `yes no not and or is in has state visited off nowait hold`, and for rooms the words that begin a
  part of a file.
- Places are `x,y`. In a `flat` room they are points of the picture, y down. In a `space` room they are metres on the
  floor: x to the right, y towards the viewer.

## Start and files

    AdventureBevy --story my/story              # plays it; without it: story/first
    AdventureBevy --edit my/story               # opens it in the editor, see EDITOR.md
    AdventureBevy --story my/story --shots my/story/shots.txt --out pictures    # plays a file of steps, see the end of this page

Also `--size 1600x900`, `--sharp`, `--silent`, `--look code`; they hold for this one start. With `--story` the warnings are
shown on a page before the game begins; faults always are. Both, and everything that is missing among the files below, go
to `log.txt` in the folder of the saved games: `%LOCALAPPDATA%\AdventureBevy`, or `~/.local/share/AdventureBevy`.

The folder `assets` is looked for beside the story folder and up to three folders above its files, then beside the program.
Nothing in it is needed to begin with: a room without pictures is drawn from its areas, a person is a stand-in.

    icons/<icon>.png                                 of an item, 16 to 20 dots
    sounds/<name>.ogg, music/<name>.ogg              or `.wav`; without a file some names have a sound made by the program
    actors/<look>/sheet.png, sheet.json              for flat rooms; actors/<look>/<any name>/... for a choice in the settings
    actors/<look>/model.glb                          for rooms in space, with its clips: stand, walk, talk, take ...
    rooms/<look>/room.json                           of a flat room, and the pictures it names
    rooms/<look>/room.glb                            of a room in space

`room.json` is `{"layers": [ ... ]}`, from the back to the front. A layer has a `file` and its place `at: [x, y]`, and
where they are wanted: `drift` (1 goes with the room, less is farther away), `baseline` (who stands above this y is behind
the layer; without it everybody is in front of it), `of` and `state` (shown only while this object is there and in this
state), `frames` side by side in the file and `fps`. `sheet.json` is type `Sheet` in `crates/adv-contract`, which has every
field explained. In `room.glb` a node belongs to an object when it has its name or its `look`; `door.open` is shown only in
the state `open`.

## Parts of a file

    story "The Lamp at Gannet Point" hero nell       # once: the title and who the player leads

    start {                                          # once: runs when a new game begins
      put barnaby in quay at 336,160 left            # first whoever is there already:
      put nell in quay at 30,168 right               # it must bring the hero to a room, and that room's `enter` runs at once
    }

    verb look "Look at"                              # in the order in which they are shown
    verb use "Use" joiner "with"                     # joiner: this verb can take a second thing

    var lantern_full = no                            # yes or no, a whole number, or a text
    var pane_at = 0                                  # a var keeps its kind

    script fill_lantern { ... }                      # for `call`, `start` and `stop`

    fallback use {                                   # the answers when a thing has none for this verb
      { nell: "That does nothing, and does it thoroughly." }
      { nell: "If I force it, I will have two things to mend." }
    }

`fallback` must have one block for each turn; they come one after another, over and over. A second `fallback use` adds to
the first. They answer for things, items, people and pairs alike, so write several for the verb that has a `joiner`.

### Actors and items

    actor barnaby "Barnaby Tull" {
      look "barnaby"            # folder under assets/actors; without it: the name
      color "8fc7e8"            # of the spoken words; without it: white
      speed 50                  # floor units a second at size 1; in space metres a second are speed / 32; without it: 60
      default talk              # the verb of a plain click
      on look { nell: "A big man, folded up small." }
      on use with lantern { barnaby: "I know it's empty." }
    }

    item lantern "ferry lantern" {
      icon "lantern"            # without it: the name
      on look { nell: "As dry as a sermon." }
      on use with oil { call fill_lantern }
    }

### Answers

    on take { ... }                     # one verb
    on take, use { ... }                # the same for several verbs
    on use with rope, hook { ... }      # the item used ON this thing; several items share the block

`on use with oil` in `lantern` answers "use oil with lantern". For two items it is enough to write it on one of them. The
verb needs a `joiner`. A thing can have only one answer for the same verb and item. Blocks that are shared also share
their `turns`.

The player can always do the next thing, and that cuts the answer off, at a line, a walk, a `wait` or a clip. What belongs
together must stand together, without anything to wait for in between, or in a `cutscene`:

    on take { hide coin  ida: "Mine now. It was nobody's before."  get rope }     # wrong: one click, and there is no rope
    on take { hide coin  get rope  ida: "Mine now. It was nobody's before." }     # right

The hero has answers too. They are reached with a verb or an item in hand; a plain click on the hero goes to the floor.

Without an answer for just this pair, on either of two items, comes a `fallback use`, never the plain `on use` of one of
them: a herring does not open the trapdoor because a hand does.

### Rooms

    room shed "Boat Shed" flat {                             # or `space`
      look "shed"                                            # folder under assets/rooms; without it: the name
      width 480                                              # without it: 320 for flat rooms, 0 in space
      walk (14,150) (306,150) (314,178) (6,178)              # an outline of the floor; several `walk` add up
      hole (90,160) (110,160) (110,166) (90,166)             # an outline that is taken out of the floor
      scale 150:0.8 178:1.0                                  # y:size, smallest y first; without it: always 1
      camera from 0,3.2,8.5 to 0,1.35,0 fov 35               # only and always in space: x right, y up, z to the viewer
      object stove "stove" { ... }
      exit door "door to the quay" { ... }
      enter { music harbour }                                # each time the hero comes in
      leave { sound door }                                   # each time the hero goes
    }

### Objects and exits

    object trapdoor "trapdoor" {
      area 134,129,57,13               # x,y,width,height; needed. In space its footprint on the floor
      tall 1.1                         # its height in space, for clicking
      stand 162,153 back               # needed: where one stands to use it, and the way one looks (without it: back)
      look "trapdoor"                  # the layer or model node that belongs to it. If the layer drifts (`drift` in
                                       # room.json), the area goes with it: give it as it is seen at the left end of the room
      state closed                     # its state at the start: any word
      hidden                           # not there until `show`
      default use                      # the verb of a plain click
      on use { state trapdoor to open }
    }

    exit door "door to the quay" {     # an object with a way out; a plain click walks there and changes room
      area 22,38,45,91  stand 46,153 back
      to quay 112,154 front            # the room, the place in it, and the way one looks (without it: front)
      on look { nell: "The quay is out there, with all its weather." }
    }

An exit has no lock: a plain click always leads out. Its `on use` is only what is said when the player picks that verb by
hand. With a `default` verb that has an answer of its own, the plain click runs that answer instead of leaving, and the
answer must bring the hero out. For a door that is sometimes shut, better use an object:
`on use { if ... { put nell in quay at 5,160 } }`. What `leave` of a room does is always done to its end.

### Talks

    talk barnaby_first {
      open { barnaby: "Hm?" }                                      # runs once each time the talk is opened
      option "Will you take me across?" once {                     # gone after it was chosen
        barnaby: "In this dark? No."
      }
      option "Where is the lantern?" if asked_crossing once {      # only offered while this is so
        get lantern
      }
      option "Never mind." silent {                                # the hero does not say these words aloud
        end talk
      }
    }

Put new options below the old ones once people have saved games: what was chosen is remembered by the number of the option.

`once`, `silent` and `if` can stand in any order. After an option the same talk goes on, unless its block ends the talk or
begins another one. Give every talk an option that is always there and ends it.

## Statements

    nell: "It isn't broken."            # an actor speaks. More than three lines of the picture are shown in parts

    walk nell to 200,165                # to a place, and waits until the actor is there
    walk nell to bell                   # to where one stands to use an object, or to an actor
    walk cat to 90,160 nowait           # goes on at once; so does a script started with `start`: its lines wait for each other
    face nell left                      # left, right, front, back
    play nell take                      # a clip once, and waits for its end: take, low, use, shrug, or one of your own
    play nell use hold                  # stays in the last picture until the next clip
    play nell shrug nowait              # goes on at once; `hold nowait` for both

    get lantern                         # the hero gets or loses an item
    lose lantern

    set lantern_full to yes
    set pane_at to pane_at + 1

    if has oil { ... }
    if state trapdoor is open { ... } else if lantern_full { ... } else { ... }
    while pane_at < 3 { ... }

    turns { { barnaby: "We're closed." } { barnaby: "Still closed." } }      # the first, then the next; the last one stays
    any { { nell: "Hm." } { nell: "Well." } }                                # by chance, never the same twice in a row

    put nell in shed at 52,160 front    # into a room; for the hero the picture goes along. Without a word: front
    remove barnaby                      # out of every room
    hero barnaby                        # the player leads another actor

    state trapdoor to open              # changes the state of an object, in any room
    show pane                           # makes an object visible and usable, or takes it away
    hide pane

    wait 1.5                            # seconds
    cutscene { ... }                    # the player only watches, and can skip the block
    call fill_lantern                   # runs a script and waits for its end
    start tide                          # runs a script beside this one
    stop tide

    talk barnaby_first                  # begins a talk; inside an option: goes over to another one
    end talk

    sound bell                          # names of files
    music harbour
    music off
    look at 240                         # moves the view to this x; only in flat rooms, the camera in space stands still
    look at hero                        # the view follows the hero again
    fade out 1                          # to black, in seconds
    fade in 1

    return                              # ends this script or answer
    end story                           # nothing after `end story`, `return`, `end talk` or a `talk` in an option is done

## Conditions

    lantern_full                        a var that is yes or no
    has oil                             the hero has this item
    state trapdoor is open              also `is not`. The word must be a state the object is given somewhere
    nell in quay                        an actor is in a room
    visited lamproom                    the hero has been in this room; not yet yes in its first `enter`
    pane_at is 3                        also `is not`, `<`, `>`, and `+` `-` between numbers
    name is "Nell"
    not a      a and b      a or b      ( ... )

`not` binds before `and`, `and` before `or`. A condition must be yes or no: write `n > 0`, not `n`.

## Languages

A story is written in one language, that of its `.adv` files. The story line names it, `story "Title" hero ida language da`;
without `language` it is `en`. Each other language is a file beside them, `lang/<code>.txt`, one a language:

    story/xmas/lang/en.txt

Every line is a key, then its text in quotes; `#` begins a comment. One entry to a line:

    # Stjernen på Enebærtorvet, in English
    title "The Star on Juniper Square"
    verb.look "Look at"
    actor.ida "Ida Brandt"

The keys are those of the lines and options in "Keys and saved games" (`quay.bell.use.2`, `talk.barnaby_first.3.1`), and
`title`, `verb.<id>`, `verb.<id>.joiner`, `actor.<id>`, `item.<id>` and `object.<id>` for the names. The words of the program
(such as "Go to") are in `adv-script/src/words.rs`; a translation gives its own as `ui.<key>`, `ui.go_to "Gehe zu"`.
In a text `\"`, `\n` and `\\` stand for a quote, a new line and a backslash. A key that is given twice, an empty text or a key that is
not of a text is a fault.

A line without its translation is said in the language of the files. The warnings name the lines that have no translation,
the keys that no line has any more, and the program's words that the translation does not give. Keys are counted from the
place of a line, so a line added before others moves their keys: the translation of the moved line then stands on the
wrong line, and no warning shows it. Check the translation when the lines before it change.

A story in one language shows no flags. A story with a translation starts on a page with two flags, Denmark and the UK, drawn
by the program: the mouse or a tap chooses one, and so do Left and Right with Enter or Space, a digit, or Escape for the
language of the files. The choice is kept in `settings.txt` (`language en`) and the page is not shown again while it is kept.
In the settings there is a Language row, when there is more than one language. A saved game keeps no language: it reads in
the language that is chosen when it is loaded.

`walkthrough.txt` and `shots.txt` can list their steps in a language: `set language en` (or the code of the files) chooses
it, and the `choose` steps after it are written in that language. `story/xmas` has `walkthrough.en.txt` and `shots.en.txt`
beside the Danish lists, with the same steps.

## Keys and saved games

Every spoken line and every option has a key made of its place and its number there: `quay.bell.use.2` is the second line of
`on use` of the bell in the quay, `quay.crates.use.with.boathook.1` one in `on use with boathook`,
`talk.barnaby_first.3` the third option and `talk.barnaby_first.3.1` the first line in it. Others begin with `actor.`,
`item.`, `script.`, `fallback.` or `start`. Changes elsewhere leave a key as it is; a new line in the same answer, also inside
its inner blocks, moves the ones after it, and so does a new option in the same talk. `turns` and `any` remember where they are by such a place too.

## Faults and warnings

A fault looks like `quay.adv:15: there is no room `hal`, did you mean `hall`?`. All faults come at once. One mistake is told once. When a `}` is
missing, the reader sees it at the next word that cannot stand inside a block and goes on as if it were there. If the end
of the file comes first, it names the `{` that was still open; the forgotten `}` is then somewhere after it.

Warnings: rooms, actors, talks and scripts that no way leads to, items nobody can get or that fit nothing, vars that are
never asked for or never change, answers that a click can cut in two, statements that are never reached, exits whose plain
click leads nowhere, talks without an option that is always there and ends them, `look at` in space, hidden objects that are never shown, places to stand that are not on the floor, things
without an answer to `look`, verbs without a `fallback`, a story that cannot end. They look at whether a way is written
down, not at whether its conditions can come true: play the story for that.

## Playing without a player

`walkthrough.txt` and `shots.txt` have one step a line. `parse_steps` reads them, `check_steps` compares the names with a
story.

    go 200 165                          walk there
    click bell                          a plain click
    look bell                           any verb with a thing in the room or an item
    use lens with red_glass
    choose Will you take me across      the option with these words, or the first that begins with them; a comment after it
                                        needs two spaces before its `#`, so that `choose Cabin #2` works
    next                                ends the line that is being said, or the part of it that is shown
    skip                                to the end of the cutscene
    wait 1.5
    expect has oil and not cat_moved    any condition
    shot 03-quay-bell                   a picture
    settings                            opens the page of settings, until the next input or `expect`
    set look code                       chooses this on that page: `look` and a folder, `dots` and `large` or `full`

Before an input and before `expect` the story comes to rest: nobody speaks or walks and no cutscene runs, or an option must
be chosen. `next`, `skip`, `wait`, `shot`, `settings` and `set` act at once, so that a picture can show the middle of a sentence.
