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

A test that runs in a browser starts the browser in a network namespace of its own, with only
loopback up, so a change to the machine's network never aborts a page's requests. web-tooling
v0.2.0's `launch()` starts the browser this way. Creating the namespace takes an unprivileged user
namespace, so a repository's CI allows them before it runs the check.

## The build

The build writes to `dist/`, which
[lives only in a release's tree](packages-and-releases.md#releases).

## The check

A person's `check` runs the repository's step scripts in a fixed order and stops at the first
failure. Each step is also a `check:<step>`
[agent task](../../../principles/agent-separation.md#tasks-and-the-agent-profile), and an agent
task whose step reads the build depends on the `build` task. Each step script and the `build` task
run the preflight script themselves, so no task is a hidden `preflight` task.

## The agent area

The repository's tools check the
[agent area](../../../principles/agent-separation.md#the-agent-area) as they check the rest of the
repository: the test type-check's `tsconfig.test.json` includes `.agent/`, and ESLint and
Prettier keep checking it.
