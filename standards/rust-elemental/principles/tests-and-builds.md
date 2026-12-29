---
key: tests-and-builds
name: Tests and builds
type: principle
level: rust-elemental
---

# Tests and builds

What is worth testing is
[economical tests](../../../principles/economical-tests.md). This page states how a Rust workspace writes
its tests and keeps their cost down. In Rust most of that cost is building and linking, and not running.

## Where tests live

- **Public behavior is tested from `tests/`,** in one binary for each crate, `tests/it/main.rs`, with a
  module for each concern. Each file directly under `tests/` is linked as a program of its own, so many
  files make many links. With one, the test build after a change went from between 44 and 140 seconds to
  between 3 and 8 ([the measurement](https://github.com/JaimeStill/spike-rust-clients/blob/spike-end/docs/evidence.md#c10)).
- **A test beside the source is for a private algorithm.**
- **Load, scale, endurance, and speed tests live in a module named `stress`.** nextest's default filter
  leaves them out, and a profile of its own runs them alone, one at a time, in release.
  [`nextest.toml`](https://github.com/JaimeStill/spike-rust-clients/blob/spike-end/.config/nextest.toml) is an example.
- **nextest ends a test that hangs,** so it fails by its name.

## How tests are built

- **A development build is optimized a little,** at `opt-level = 1`, where the tests spend their time in the
  code, and has line tables alone for its debug information.
- **Heavy work has a limit of memory as well as of time.** A changed loop once made a test send empty
  pieces without end. It had a time limit alone, and took all of the machine's memory.

## Build output is thrown away

Old output stays in a target folder until somebody deletes it, so a folder that is used for many branches
keeps the output of each. One had grown to
[340 GB in eight days](https://github.com/JaimeStill/spike-rust-clients/blob/spike-end/context/leading.md).
So a worktree has its own target folder, is made for one change, and is removed with its output once the
change is merged. Two worktrees never share a target folder: Cargo names a workspace's members by their path
within it, so each would be given the other's crates.
