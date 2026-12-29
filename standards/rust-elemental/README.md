---
key: rust-elemental
name: Rust Elemental
type: standard
architecture: elemental-architecture
status: draft
---

# Rust Elemental

The Rust implementation of the [Elemental Architecture](../../architecture.md), a draft beside
[Go Elemental](../go-elemental/README.md) and [Web Elemental](../web-elemental/README.md). Rust
Elemental implements the architecture for native clients: programs that run on a person's own
machine, over the services that the other standards build. Its goal is a set of crates from which
a client is composed, with the UI framework held behind one of them.

The draft comes from one client,
[spike-rust-clients](https://github.com/JaimeStill/spike-rust-clients). Each page says what holds a rule there:
a check that refuses what breaks it, tests, or review alone. A second client on the same crates is what
would make the standard active.

## The dependency line

Every Rust Elemental crate follows one dependency line, enhancing the [minimal, deliberate
dependency footprint](../../principles/minimal-footprint.md):

- **The standard library first.** A crate takes from outside only what the standard library lacks
  and what would be unwise to write, such as TLS, a font shaper, or a media decoder.
- **A library that does the work of a layer belongs to one crate.** What sends, draws, decodes, or lays
  out is a dependency of one crate, so replacing it changes that crate alone.
- **Tokio, the one async runtime,** and only in the layers that do input and output.
- **One UI framework, beneath the backend alone.** Components and screens never name it.

[Dependencies](principles/dependencies.md) states the licenses a crate may carry, how a system's own
library is used, and what enforces the line.

## Principles

The conventions every Rust Elemental crate shares, enhancing the
[architecture principles](../../principles/README.md).

- [Dependencies](principles/dependencies.md) states what a crate may depend on, by license and by
  layer, and how a library that a system may lack is used.
- [Layers and crates](principles/layers-and-crates.md) states that a layer is a crate, that the
  platform and each app are separate workspaces, what the one root does, and how a crate moves down.
- [Module interfaces](principles/module-interfaces.md) states how a crate describes itself, when
  a trait exists, and how a constructor takes its inputs.
- [Types, errors, and unsafe code](principles/types-errors-unsafe.md) states how outside data becomes
  a type, how a library fails, and where `unsafe` may stand.
- [Limits on what is read](principles/limits.md) states that everything read from outside the process
  has a limit in bytes and in time, and which files are read in a process of their own.
- [Native clients](principles/native-clients.md) states how a client's state, commands, keys, focus,
  and accessibility are held apart from the framework that draws it.
- [What a person meets](principles/interface.md) states six rules for what an interface shows, which wait for a
  web client to show them too.
- [Tests and builds](principles/tests-and-builds.md) states where tests live, how they are linked and
  run, and how build output is kept small.

## Member crates

The crates of the platform, from the ground up. The top of each crate's root file says what it is for.
They live in one repository until a second client uses them.

| Layer | Crate | Purpose |
|-------|-------|---------|
| Foundations | [native-core](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-core/src/lib.rs) | A client's requests and answers as plain data, with no transport. |
| Foundations | [native-interface](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-interface/src/lib.rs) | What a window has for a person to use, as plain data: controls, their order, and what a key means. |
| Foundations | [native-tokens](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-tokens/src/lib.rs) | Design tokens read from TOML, and the arithmetic that resolves and checks a palette. |
| Foundations | [native-markdown](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-markdown/src/lib.rs) | Markdown parsed while it arrives, with selection and copying. |
| Foundations | [native-picture](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-picture/src/lib.rs) | Pictures decoded within a stated memory. |
| Platform services | [native-http](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-http/src/lib.rs) | Sends requests over HTTP and TLS, runs them, and keeps the client's files. |
| Platform services | [native-catalog](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-catalog/src/lib.rs) | The token sets and fonts a program offers, from what ships, the system, and the person. |
| Platform services | [native-lifecycle](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-lifecycle/src/lib.rs) | Starts a program's parts in layers, stops them in reverse, and runs it as one copy. |
| Platform services | [native-open](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-open/src/lib.rs) | Hands a file to the program a person's system has for it. |
| Platform services | [native-pdf](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-pdf/src/lib.rs) | A PDF's pages as pictures, drawn in a process of their own. |
| Platform services | [native-sound](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-sound/src/lib.rs) | Decodes and plays a sound file. |
| Platform services | [native-video](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-video/src/lib.rs) | Plays a video on Linux, in time with its sound. |
| Platform services | [native-video-helper](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-video-helper/src/main.rs) | The confined program that decodes a video for `native-video`. |
| Platform services | [native-fixture](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-fixture/src/lib.rs) | A service on loopback that tests script. |
| Window contract | [native-surface](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-surface/src/lib.rs) | What a backend provides: places, text, paths, pictures, and what a person did. |
| Window contract | [native-interaction](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-interaction/src/lib.rs) | The rules of where a person is and what an event means, by values alone. |
| Window contract | [native-view](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-view/src/lib.rs) | What a component shows itself with: a frame to place and paint in, and lists of any length. |
| Window contract | [native-frame](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-frame/src/lib.rs) | The order of the work within one window's frame. |
| Window contract | [native-design](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-design/src/lib.rs) | The theme, the glyphs, and where each part of a layout goes. |
| Window contract | [native-contract](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-contract/src/lib.rs) | The rules every page and backend must pass, as tests. |
| Backends | [native-egui](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-egui/src/lib.rs) | The window, text, painting, and text fields, on egui. |
| Backends | [native-headless](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-headless/src/lib.rs) | A backend without a window, for tests. |
| Components | [native-components](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-components/src/lib.rs) | The components a client's screens are built from. |
