---
key: layers-and-crates
name: Layers and crates
type: principle
level: rust-elemental
---

# Layers and crates

Each layer is made of crates, and no crate depends on one above it, enhancing [dependencies flow
downward only](../../../principles/downward-dependencies.md). A crate is the unit because Cargo and
`cargo deny` can refuse an edge between crates, and nothing refuses one between modules.

| Layer | What belongs | Never depends on |
|---|---|---|
| Foundations | Arithmetic and data, with no input or output | Anything above, any I/O |
| Platform services | The network, files, secrets, sound, and the lifecycle of a program | Domain, state, interface |
| Domain | The service's concepts and its language | State, interface |
| State | What the program holds and decides, and its commands | Any UI crate |
| Window contract | What a backend must provide, and on it focus, lists, and what an accessibility tool is told | Any backend, any app |
| Backends | Drawing and input, on a UI framework | Components, apps |
| Components | Reusable pieces of screen | Domain, state, backends, apps |
| Screens | One app's views, over its state | Backends, apps |
| Apps | Composition alone | |

- **The platform and each app are separate workspaces.** No platform crate names an app's, by a
  dependency or by a path.
- **The check refuses a crossing.** Each workspace's `deny.toml` names, for each crate, the crates that
  may depend on it. The list is the workspace's, and a crate itself still knows nothing of who uses it. For
  the app's graph the bans are run a second time without dev-dependencies, so an edge allowed for a test
  can't be used by the code.
  [`deps.sh`](https://github.com/JaimeStill/spike-rust-clients/blob/spike-end/scripts/check/deps.sh) is an example.
- **A foundation crate does no I/O.** Two things can hold it to that: a `clippy.toml` of its own that refuses
  the standard library's file, network, process, and environment calls, and a build for WebAssembly in the
  check. The build alone isn't enough: `std::fs` compiles there and fails only when it is called. In the
  client three of the five have the list, and four the build.
  [`native-tokens`' list](https://github.com/JaimeStill/spike-rust-clients/blob/spike-end/native/native-tokens/clippy.toml) is an example.
- **An app ships with no test feature on.** A feature that opens a crate for tests or puts in made-up parts
  is looked for in the graph of the app as it ships. The app is built by its own name, with `-p`, because
  a build of the whole workspace turns on the features that any member asks for.
- **Versions and lints are declared once,** in the workspace's manifest.

## The one root

An app has one [composition root](../../../principles/composition-root.md). It declares each part and what
that needs, and a coordinator starts them in layers and shuts them down in reverse. The async runtime is made
there and nowhere beneath, and each thread and task has an owner that ends it. The thread that draws
only starts work and is told the result, so it never waits.
[`root.rs`](https://github.com/JaimeStill/spike-rust-clients/blob/spike-end/mikoshi/mikoshi-app/src/root.rs)
is an example.

## How a crate moves down

A pattern starts where it is first needed, in an app or in the crate beside it. It moves to the lowest
layer at which it is generic once a second caller needs it, its interface has stopped changing, it has
tests of its own, and nothing that it depends on points up. Moving it earlier fixes an interface that
only one use has shaped.
