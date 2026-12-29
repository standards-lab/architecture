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

[`native-lifecycle`](https://github.com/JaimeStill/spike-rust-clients/blob/spike-end/native/native-lifecycle/src/lib.rs)
is an example. Review alone holds this, and 14 of the client's 23 platform crates have the form.

## Traits and constructors

- **A trait exists where two implementations do,** a test's among them. The crate that uses it declares
  it.
- **A constructor takes at most four required inputs,** then one options struct with `Default`. There are
  no builders. The documentation of `default` gives the reason for each value.
  [`Options` in `native-http`](https://github.com/JaimeStill/spike-rust-clients/blob/spike-end/native/native-http/src/client.rs)
  is an example.
- **Rules are given facts and give back what is to be done.** What holds them does no I/O and reads no clock:
  the time is told to it with the event. They can then be tested with values alone.
  [`native-interaction`](https://github.com/JaimeStill/spike-rust-clients/blob/spike-end/native/native-interaction/src/lib.rs)
  is an example, and a check refuses the names of a backend and a clock in it.
