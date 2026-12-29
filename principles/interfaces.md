---
key: interfaces
name: Interfaces people work in
type: principle
level: architecture
---

# Interfaces people work in

An app's screens are built one at a time, and a person uses them together. Most of what felt wrong in the
client these rules come from was right on each screen by itself: the same action stood in three places, the
same fact was shown three times, and three lists had three kinds of row. The rules hold for a browser and for
a native client alike. A standard says how its platform keeps them.

## A design is tried before it is built

A question about how something looks or behaves is settled on a drawing that works: a small page on which the
person who decides can press the buttons, at the widths that matter, in light and dark, with a long name, an
empty list, and a failure among the examples. It puts about four answers side by side and recommends one.
Several of the drawings behind this page changed what was going to be built, before there was code to throw away.

## The same thing is the same everywhere

- **One component draws the actions on a thing.** They stand beside its name, in the same order for every kind
  of thing, with the one that destroys last and by itself.
- **One component draws a row.** What sets a row apart, such as a status, follows its name directly. At the
  far edge of a wide list it is read with the wrong row.
- **Keys belong to the kind of control.** Every list takes the same keys, wherever it stands, and so does
  every tree and every slider.
- **A thing has one name.** It is the heading over its content, and the same words stand in the row that led
  there. What the thing is in stands beneath, in smaller letters.

## What is shown tells a person something

- **A fact is shown once.** Where one part of the window shows it, another doesn't repeat it.
- **The exception is marked, not the rule.** A mark that nearly every row carries tells nobody anything, so a
  finished item has no "completed" beside it.
- **An icon stands before a name only where it tells kinds apart.** A list of one kind of thing has none. A
  list of several kinds has one on every row.
- **An action that can't be used now stays in its place and says why.**

## Content has the room, and nothing moves under a person

- **A viewer's controls stand on one strip beneath the content,** the same for every kind of file, and cover
  none of it. What a person does with the file itself, such as downloading it, stands beside its name.
- **What there is room for is shown, and a menu comes last.** The room that the actions have decides, not the
  device. As it shrinks, the hints of keys go first, then the words of all but the main action, then the least
  important actions into a menu. A menu never holds just one.
- **Choosing a thing moves nothing.** What is chosen or focused is shown by what lies behind it or around it,
  never by letters of another weight or size: bold can push a name to a second line, and every row beneath it
  moves. A color alone doesn't show it either, since in some palettes the two tints are nearly the same.
- **A press acts on what the person saw.** Things move while a person reaches for them. A click ends on the
  control that it began on. A press that can't be taken back, such as an approval, counts only once its button
  has stood where it is for a moment, and the button looks disabled until then.

## What is told is true, and stands where it happened

- **A thing is told of where it happened.** A failure stands with what failed, and a decision that waits stands
  where it arose. No message floats over a person's work, and none leaves by a timer.
- **A result outranks the story of how it came about.** Once a record says that something finished, nothing
  beside it says that it is still going on, even when the events that would show the end are missing.
- **What is no longer known is said to be unknown.** The part that is left is never shown as if it were all.
- **A key that is shown is tested by pressing it.** The test sends the key through the window. A test that
  calls what the key does passes while the key is dead.

## Where it is expressed

Each rule was learned while a person used
[spike-rust-clients](https://github.com/JaimeStill/spike-rust-clients/tree/1c754aee), a native client for
Mikoshi, and was followed there in more than one place. Its
[design principles](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/docs/design-principles.md)
name what taught each one and the test that holds it, where there is one, and mark those that were only begun.
On the web, [focused workspaces](../standards/web-elemental/principles/focused-workspaces.md) had already come
to the rule on messages, and [stable layout](../standards/web-elemental/principles/stable-layout.md) keeps
things from moving as data arrives.
