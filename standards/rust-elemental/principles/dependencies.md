---
key: dependencies
name: Dependencies
type: principle
level: rust-elemental
---

# Dependencies

How a Rust Elemental crate applies the [dependency line](../README.md#the-dependency-line). A crate
brings its own dependencies with it, so the count that matters is of the whole graph, on each system
that the client runs on, and not of the lines in one manifest.
[The choice of an HTTP library](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/docs/decisions/0005-transport.md)
is an example: four candidates counted on four systems before one was taken.

## Licenses

| License | Rule |
|---|---|
| MIT, Apache-2.0, BSD, and others as permissive | Allowed |
| MPL-2.0 | Allowed for any crate: its terms stay with its own files |
| OFL-1.1 | Allowed for a bundled font, by an exception for the crate that bundles it |
| LGPL | Allowed only apart from the program: the system's own library, or a file beside the program that a person can replace |
| GPL, AGPL | Never shipped, and never loaded by the program itself. A helper program may use a system's own copy |
| Commercial, or with royalties | Refused |

Rust links statically by default, which is why an LGPL crate built into the program is refused.
`cargo deny` holds the table for crates. It can't see a C library that a crate binds or builds, so
whoever reviews a new `-sys` crate says which library it binds, by what license, and whether that is
kept apart.

## One crate names a library

An outside library is a dependency of one crate, and is named in one of its modules. No type of it
appears in that crate's interface, except where a backend hands its framework what the framework asks
for. The workspace's `deny.toml` lists, for each library that matters, the crates that may depend on it,
so a second use fails the check.
[`transport.rs`](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-http/src/transport.rs)
is an example: it alone names the HTTP and TLS libraries.

Tokio is the one async runtime. `deny.toml` refuses every other executor, and names by the crate that
brings it any that a dependency needs for itself.

## A library that a system may lack

The program never links a library that a system may lack, because a program whose linked library is
missing doesn't start. A small helper program links it, and the client starts the helper when the
feature is first used. One module owns the question of whether the library is there and good enough,
and answers *ready*, *missing*, *too old*, or *failed, and why*. Where it isn't ready, the client says
what to install, installs nothing itself, and still lets a person save the file or open it in another
program.
[`native-video`](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-video/src/lib.rs)
is an example.

## A patched crate

A crate that has to be changed is kept in the repository with a file that says what was changed, why,
and what would let the patch go. `cargo deny` looks up advisories only for crates that come from a
registry, so the check looks for a patched crate's advisories by itself.
