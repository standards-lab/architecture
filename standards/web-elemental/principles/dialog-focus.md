---
key: dialog-focus
name: Where a dialog opens its focus
type: principle
level: web-elemental
---

# Where a dialog opens its focus

"Dialog" is the surface; "modal" is its behaviour, a modal dialog making the rest of the page
inert. Where focus lands as a dialog opens depends on what the dialog is for, and the platform
puts it there.

## The rule

- **A dialog that edits or chooses** opens on its first control that does: a field, a radio
  group's checked radio, a tree's current row.
- **An informational dialog,** one whose only controls are links, Close, or a destructive action,
  opens on its heading, which takes `tabindex="-1"` so it can hold focus without entering the Tab
  order.
- **Focus never lands on Close first.**

## The platform places it

The HTML dialog focusing steps focus the dialog's `autofocus` element, or else its first
sequentially focusable element. A dialog marks its target with `autofocus`, and no focus script
runs. A component that holds the first control inside its shadow root, where the dialog's
`autofocus` cannot reach, focuses that control as the dialog opens, unless the dialog marks
something `autofocus`.

## Why

The reader opened the dialog to do its one thing, so focus goes where that thing starts. A dialog
with nothing to do opens on its heading, so a screen reader announces what it is and Tab reaches
its controls next. Focus on Close first invites dismissing what was just opened, and a destructive
action first invites worse. This follows the WAI-ARIA Authoring Practices'
[modal dialog pattern](https://www.w3.org/WAI/ARIA/apg/patterns/dialog-modal/). Using the
platform's focusing steps leaves no script to drift from them.

## Where it is expressed

web-components v0.4.0 at `a9136e5` opens a modal `sl-drawer` on the child its `initial-focus`
names, else on its heading, in [`drawer.ts`](https://github.com/standards-lab/web-components/blob/a9136e554a874b4286da6b90b9fa1d56be65aefa/src/drawer.ts),
and its [dialog-focus test](https://github.com/standards-lab/web-components/blob/a9136e554a874b4286da6b90b9fa1d56be65aefa/test/browser/dialog-focus.test.ts)
opens every example dialog and checks where focus lands. web-components at `7abb4d8` opens
`sl-settings` on its checked radio unless its dialog marks something `autofocus`, in
[`settings.ts`](https://github.com/standards-lab/web-components/blob/7abb4d81a193a167e039aa0f7a19c9df9eb4e789/src/settings.ts). Mikoshi's chat client at `47edd2f` opens each of its
dialogs this way, as its [dialog tests](https://github.com/JaimeStill/capstone-mikoshi/blob/47edd2f9a836491622239af728e11b6433f08389/web/test/browser/dialogs.test.ts) check.
