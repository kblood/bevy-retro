# The front page of /bevy/

[`index.php`](index.php) lists every folder beside it that holds a `project.md` (or `project.txt`). Nothing else has to be edited: to add a
project, make a folder on the server and put the file in it. A folder without the file is not listed.

```markdown
# The project's name

One or more lines saying what it is. Plain text.

- [Docs](./)
- [GitHub](https://github.com/you/project)

group: Games and engines
order: 30
```

- The first line that is not a link or a setting is the name.
- A line with only a link becomes a button. `./` and other relative addresses are meant from the project's own folder; `/...` and
  `https://...` are used as they are.
- `group` is the heading the card stands under (`Projects` if left out). `order` sorts the cards, lowest first (100 if left out); the groups
  follow their first card.

A project with pages of its own keeps them in its folder, with `project.md` beside its `index.html`. A project whose pages lie elsewhere needs
only the file.

The folders here are the ones without pages of their own. Publishing copies them and `index.php` to the server and takes nothing away, so
folders that other projects have put there stay.
