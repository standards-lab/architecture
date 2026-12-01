---
key: stable-layout
name: Stable layout
type: principle
level: web-elemental
---

# Stable layout

Nothing on a Web Elemental page shifts its layout as data arrives. Where a value lands, and how
much room it takes, is settled before the value is known, so a reader's eye and pointer stay where
they were while the page fills in.

## Space is reserved before the data arrives

- **A slot that fills later is reserved.** The page lays out the slot at its final size while it
  is empty, such as a one-line status bar whose two ends hold the session's state and its usage.
- **A control whose text changes keeps a fixed width.** A select whose options differ in length
  is sized in `ch` to a fixed width, whatever option is chosen.
- **A count takes no space.** A count on a button or a tab is positioned over its host, so its
  arrival or change never moves the host's neighbours.

## Values break between themselves, never inside

A value never breaks inside itself: a size such as `12 MB`, a clock, a date, or a name stays on
one line. A value made of segments breaks only between them: a path offers a break after each
`/` with `<wbr>`, and a media type after each separator. When a line runs out of room it breaks
between values.

## Why

A shift as data arrives moves what the reader was about to read or click, and the page reads as
unfinished. Reserving the room up front costs a little width; a late value that reflows its line
costs the reader their place. A value broken inside itself reads as two values.

## Where it is expressed

web-foundation at `cd71e03` offers the no-wrap utilities a value takes, in
[`utilities.css`](https://github.com/standards-lab/web-foundation/blob/cd71e03bcca61bc166dcc19b03dd74d5b6b84e1f/src/utilities.css). web-components at `7abb4d8` breaks a media type only
at its separators, in [`entry.ts`](https://github.com/standards-lab/web-components/blob/7abb4d81a193a167e039aa0f7a19c9df9eb4e789/src/entry.ts). Mikoshi's chat client at `47edd2f`
reserves its status bar and sizes its select in `ch`, in [`app.css`](https://github.com/JaimeStill/capstone-mikoshi/blob/47edd2f9a836491622239af728e11b6433f08389/web/src/app.css), and
breaks a path after each `/`, in [`context-path.ts`](https://github.com/JaimeStill/capstone-mikoshi/blob/47edd2f9a836491622239af728e11b6433f08389/web/src/components/context-path.ts).
