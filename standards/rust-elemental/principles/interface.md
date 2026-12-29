---
key: interface
name: What a person meets
type: principle
level: rust-elemental
---

# What a person meets

Rules for what an interface shows, each from something that went wrong while a person used a client, and
each held there by a test. Nothing in them is particular to Rust. They stand here because a native client is
where they held, and they belong to the architecture once a web client has shown them too.

- **What sets a row apart follows its name directly.** A status at the far edge of a wide list is read with
  the wrong row.
- **The exception is marked, not the rule.** A mark that nearly every row carries tells nobody anything, so a
  finished item has no "completed" beside it.
- **An icon stands before a name only where it tells kinds apart.** A list of one kind of thing has none. A
  list of several kinds has one on every row.
- **Choosing a thing moves nothing.** What is chosen or focused is shown by what lies behind it or around it,
  and never by letters of another weight or size: bold can push a name to a second line, and every row beneath
  it moves. A color alone doesn't show it either, since in some palettes the two tints are nearly the same.
- **A menu of actions never holds just one.** An action goes into a menu when the row of actions has no room
  for it, and a menu that hides a single action costs a press and saves nothing.
- **A key that is shown is tested by pressing it.** The test sends the key through the window. A test that
  calls what the key does passes while the key is dead.

[The design principles of spike-rust-clients](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/docs/design-principles.md)
name what taught each rule and the tests that hold it, in rows D4, D6, D9, D16, D18, and D29. The page has
others that were only begun.
