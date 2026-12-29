---
key: dependencies
name: Dependencies
type: principle
level: rust-elemental
---

# Dependencies

How a Rust Elemental crate applies the [dependency line](../README.md#the-dependency-line). A crate
brings its own dependencies with it, so what is counted is the whole graph, on each system that the
client runs on, and not the lines in one manifest. The count is weighed and doesn't decide alone:
[the choice of an HTTP library](https://github.com/JaimeStill/spike-rust-clients/blob/spike-end/docs/decisions/0005-transport.md)
turned down the one with the fewest crates, because it couldn't cancel a request that was waiting.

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

## A library stays in its layer

A library that does the work of a layer, such as sending, drawing, or decoding, is a dependency of the
crates that the check names for it, and of one alone where that can be. HTTP, the PDF renderer, and layout
have one crate each, while TLS has a second for the test service. The workspace's
[`deny.toml`](https://github.com/JaimeStill/spike-rust-clients/blob/spike-end/native/deny.toml)
holds the names, so a use elsewhere fails the check. A crate that
re-exports a listed one is listed too, so nobody reaches it that way. Libraries of plain data and small
helpers, such as `serde`, aren't listed.

Within the crate the library is named in as few modules as its shape allows. For HTTP and TLS that is one,
[`transport.rs`](https://github.com/JaimeStill/spike-rust-clients/blob/spike-end/native/native-http/src/transport.rs).
A framework that is window, drawing, text, and focus at once can't be held to one.

Tokio is the one async runtime. `deny.toml` refuses the others, and names by the crate that brings it any
executor that a dependency needs for itself.

## A library that a system may lack

The program never links a library that a system may lack, because a program whose linked library is missing
doesn't start. A small helper program links it, and the client starts the helper when the feature is first
used. The client then tells apart a library that is missing or too old, with the package that has it where
that is known, from a file that can't be played.
[`Trouble` in `native-video`](https://github.com/JaimeStill/spike-rust-clients/blob/spike-end/native/native-video/src/trouble.rs)
is an example, and the only library so far that needed this.

## A patched crate

A crate that has to be changed is kept in the repository with a file that says what was changed, why,
and what would let the patch go. The check looks for its advisories by itself, since a tool that reads the
registry's crates passes over one kept in the repository.
