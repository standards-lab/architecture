---
key: types-errors-unsafe
name: Types, errors, and unsafe code
type: principle
level: rust-elemental
---

# Types, errors, and unsafe code

Clippy and the compiler hold the parts on errors, `unsafe`, and lints. Review and tests hold the first.

## Outside data becomes a type once

Data from outside is parsed once, at the edge, into types that can't hold an invalid state: an id type
for each kind of id, an enum for a state, and private fields where two fields limit each other. Nothing
wrong gets past the edge, and what can't be read there costs as little as possible:

- An entry of a list that can't be read costs its own row, which is shown with its id. A single read
  fails whole.
- An optional part that can't be read is marked unreadable, and what it belongs to is still read.
- A word that this version doesn't know is kept as it came, since a newer service may send it.

[`entry.rs`](https://github.com/JaimeStill/spike-rust-clients/blob/spike-end/mikoshi/mikoshi-domain/src/entry.rs)
is an example. Before it, one bad entry failed its page and every page after it.

## Errors

- **A library's errors are typed,** one enum for each boundary, with no variant that catches everything
  else. A caller can then decide by the kind, and a new kind is a change that the compiler shows.
- **A fault becomes words for a person in one place,** in the app and not in the library.
- **No `unwrap` and no `expect` outside tests.** Clippy denies both, and allows them in tests alone.

## Unsafe code

`unsafe` is denied for the whole workspace. A function that calls the platform may allow it for itself, by
`#[expect(unsafe_code, reason = "…")]`, with a `// SAFETY:` comment on each block. `expect` is used and
not `allow`, because it warns once it is no longer needed.
[`leave` in `talk.rs`](https://github.com/JaimeStill/spike-rust-clients/blob/spike-end/native/native-video-helper/src/talk.rs)
is an example.

## The lints

A workspace denies `missing_docs`, `unsafe_code`, `unwrap_used`, `expect_used`,
`undocumented_unsafe_blocks`, and `allow_attributes_without_reason`, and the check fails on any warning
of Clippy's. A release build keeps `overflow-checks`, so arithmetic that overflows stops the program
and doesn't carry on with a wrong number.
