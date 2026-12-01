---
key: app-keys
name: Keys belong to the app
type: principle
level: web-elemental
---

# Keys belong to the app

A Web Elemental app's keyboard shortcuts belong to the app. The foundation offers the means to
bind a key, and components bind none, so one place decides what every key does and no two layers
claim the same one.

## The layers

- **The foundation** offers the binding means: a keys module that binds a key to an element or a
  handler and fires each key once.
- **Components** bind no keys. A component handles the keys its own control needs, such as arrows
  in a list, and never a page shortcut.
- **The app** binds its shortcuts, in one place.

## The app's keys

- **Single keys, no chords,** for the operations people repeat: `t` the tree, `/` search, `?`
  help, `s` settings, `n` notices. A single key is ignored while focus is in a text field, where
  it is text.
- **Escape** closes the topmost dialog, or, when no dialog is open, cancels the running operation.
- **In a composer,** Enter sends and Shift+Enter adds a newline. Nothing acts while an input
  method is composing, so Enter that commits a composition never sends.
- **Help lists every key** the app binds.

## Why

A shortcut a component binds collides with the app's, and the reader cannot learn a key whose
meaning depends on which component holds it. A single key is quick to learn and press; a chord is
not, and a single key in a text field would eat the reader's typing. Escape as the one way out
matches what the platform's dialog already does. A key nobody can discover is a key nobody uses,
so Help lists them all.

## Where it is expressed

web-foundation at `cd71e03` offers the binding means, in [`keys.ts`](https://github.com/standards-lab/web-foundation/blob/cd71e03bcca61bc166dcc19b03dd74d5b6b84e1f/src/keys.ts).
web-components at `7abb4d8` binds no page shortcut. webappgen's starter at `v0.3.0` binds its
header's keys in the app, by `data-keys` with the foundation's keys module, in [`main.ts`](https://github.com/standards-lab/webappgen/blob/v0.3.0/internal/starter/files/src/main.ts). Mikoshi's chat client at
`47edd2f` binds `t`, `n`, `?`, and `s` in its page, in [`page.ts`](https://github.com/JaimeStill/capstone-mikoshi/blob/47edd2f9a836491622239af728e11b6433f08389/web/src/page.ts).
