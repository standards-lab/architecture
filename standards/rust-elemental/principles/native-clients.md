---
key: native-clients
name: Native clients
type: principle
level: rust-elemental
---

# Native clients

A native client gets from its framework a window and a place to draw. What a browser gives a web page
beyond that, such as focus, keys, scrolling, and what an accessibility tool reads, the client has to
hold itself. These rules keep it out of the framework, where it can be tested and kept when the
framework is replaced.

## The framework stays beneath the backend

Only a backend crate depends on the UI framework. State is plain data in a crate with no UI crate beneath
it, and is tested there without a window. Components paint through the window contract.
[`native-contract`](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-contract/src/lib.rs)
holds the rules every backend has to pass, and a second backend without a window is what shows that the
contract isn't the first one's.

## Everything a person does is a command

A command is plain data. A click, a key, a menu, an accessibility tool, and a test all send the same one,
and one place runs it.

- **One router decides what a key means,** knowing where the focus is. A widget acts on keys by itself
  only to edit text.
- **Two functions say whether a control can be used now:** what it offers, or why not, and whether a
  dialog covers it. Drawing asks both, and so does what runs the command. When three places decided it,
  a click could pass a dialog that a key could not.
- **The client never repeats a change by itself.** What became of it is read, or said not to be known, and
  the person decides. Sending a rename twice sets the same name, and still undoes what somebody else did
  in between.
- **A command that needs confirming fails with an error that says what to confirm,** and is sent again
  with it.

## A press acts on what the person saw

Things move while a person reaches for them. A click ends on the control that it began on. A key presses
only a control that a frame has shown to have the focus. A press on something that can't be taken back,
such as an approval, counts only once that button has stood where it is for half a second, and the button
looks disabled until then.
[`native-interaction`](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-interaction/src/lib.rs)
holds these rules, with no drawing and no clock of its own, so they are tested with values.

## Every control has a name

Every control is reached by the keyboard, and has a name and a role in the accessibility tree. No two
things on a page have the same name. The contract walks every state of the app and fails on a control
that breaks either, so the rule doesn't rest on anyone remembering it. For that, every screen and state
opens directly in a development build.

## The host's own ways

A program ends, stores its files, trusts certificates, and opens links as its system expects, by an open
standard where there is one and by the host's published contract where there is none.
[A table of the hosts](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/docs/hosts.md)
is an example. The client goes by the certificates that the system trusts, and has no setting that turns
the check off.
