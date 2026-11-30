---
key: tool-beside-library
name: A standalone tool beside the library
type: principle
level: architecture
---

# A standalone tool beside the library

A library that has an operator's use case ships a standalone command beside it. The command is
usable with no knowledge of the library's internals, and the library is usable without the
command. The command is the operator's interface; the library is the integrator's. Coupling
them forces one audience to carry the other's dependencies.

## How the command and the library are laid out

- The command is a thin consumer of the library's packages and never the packages' home. The
  logic the command runs lives in a package the integrator can call.
- Both ship from the same repository, and each is documented for its own audience: the
  command's usage for the operator, the package documentation for the integrator.
- The command may live in its own module when its dependencies exceed the library's, so an
  integrator who imports the library never compiles the command's dependencies, and
  [the repository's place follows its base module](repository-topology.md#a-repositorys-place-follows-its-base-module).

[sqlate's `sqlint`](https://github.com/standards-lab/sqlate/tree/sqlint/v0.4.0/sqlint)
is an example.

## A library that several hosts build from settings

When the command and other hosts each build the library from settings, the library exports the
settings and the code that builds it from them. Each host keeps only what differs between hosts:
its transport, its environment, and its reports. A host that copies the command's configuration
code instead has to change with every settings change, or it accepts different settings than the
command does.
[docinfer's `profile` package](https://github.com/standards-lab/docinfer/tree/v0.7.0/profile),
which builds a pipeline from a profile's settings and the clients its host passes in, is an
example.
