---
key: layout
name: Layout
type: principle
level: web-elemental
---

# Layout

Where a Web Elemental repository keeps its tests, its build, and its agent work. This page builds
on [what people read stays apart from what agents use](../../../principles/agent-separation.md),
which defines the agent area and the agent's tasks, and states what the standard adds to it.

## Tests

A package's tests stay in `test/`.

## The build

The build writes to `dist/`, which
[lives only in a release's tree](packages-and-releases.md#releases).

## The agent area

The repository's tools check the
[agent area](../../../principles/agent-separation.md#the-agent-area) as they check the rest of the
repository: the test type-check's `tsconfig.test.json` includes `.agent/`, and ESLint and
Prettier keep checking it.
