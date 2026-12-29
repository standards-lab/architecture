---
key: module-interfaces
name: Module interfaces
type: principle
level: rust-elemental
---

# Module interfaces

A crate keeps its procedures inside. What it offers is made of the architecture's
[Queries, Commands, Events, and Reactors](../../../architecture.md#the-elements), as plain data that
names no transport and no framework.

## What a crate says of itself

The top of a crate's `src/lib.rs` is its page. It says, in this order:

1. **Purpose:** what the crate is for, and its layer.
2. **Owns, derives, keeps:** the facts it is the source of, what it works out and from what, and what it
   keeps between calls.
3. **Queries, commands, events, reactors:** its interface by kind.
4. **Lets through:** the types of other crates that appear in that interface.
5. **Limits:** what it refuses, and what it doesn't do.

[`native-lifecycle`](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-lifecycle/src/lib.rs)
is an example. The second heading does the most work: a fact with two owners shows there before it
shows as a fault.

## Traits and constructors

- **A trait exists where two implementations do,** a test's among them. The crate that uses it declares
  it.
- **A constructor takes at most four required inputs,** then one options struct with `Default`. There are
  no builders. Each field's documentation gives its default's reason.
  [`Options` in `native-http`](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-http/src/client.rs)
  is an example.
- **An operation takes and returns plain data,** and lives in the lowest crate that can hold it. It
  doesn't know who called it, so a view, a key, a test, and a command line can use the same one.
