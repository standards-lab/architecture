---
key: focused-workspaces
name: Focused workspaces
type: principle
level: web-elemental
---

# Focused workspaces

A workspace focuses one interactive feature: a chat, a list of items, a document. Everything else
it offers is a tool the reader opens on demand.

## The rule

- **One feature fills the work area.** Every other offering, such as save, citations, answers,
  upload, or settings, is a dialog or a toggle opened from the workspace's toolbar, never stacked
  in the work area's column.
- **The workspace fills its pane.** Its fixed rows, a toolbar, a status bar, an input, sit around
  the one region that scrolls.
- **State waiting on the reader sits inline,** where it belongs: a pending approval sits at the
  end of its agent's thread.
- **Attention elsewhere is a quiet page-level notice:** one polite live region, and a header
  button with a count. Never a toast.

## Why

A work area that stacks every offering in one column pushes the feature the reader came for out
of view and makes the scroll region ambiguous. One scrolling region between fixed rows keeps the
toolbar and the input always in reach. State the reader must act on is found where its context
is, not in a corner. A toast interrupts, steals attention on a timer, and disappears before a
slow reader or a screen reader is done with it; a counted notice waits until the reader is ready.

## Where it is expressed

Mikoshi's chat client, merged in
[capstone-mikoshi#27](https://github.com/JaimeStill/capstone-mikoshi/pull/27), is an example at
`47edd2f`, in [`page.ts`](https://github.com/JaimeStill/capstone-mikoshi/blob/47edd2f9a836491622239af728e11b6433f08389/web/src/page.ts) and [`app.css`](https://github.com/JaimeStill/capstone-mikoshi/blob/47edd2f9a836491622239af728e11b6433f08389/web/src/app.css).
