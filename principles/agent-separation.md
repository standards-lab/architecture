---
key: agent-separation
name: What people read stays apart from what agents use
type: principle
level: architecture
---

# What people read stays apart from what agents use

A repository serves two kinds of reader. A person reads its source, its tests, its examples, and
its README, and runs the tasks it offers. An agent working in it also uses harnesses, scratch
work, state, and tasks of its own. The two stay apart. What a person reads is never interleaved
with the agent's material, and what the agent uses lives where a person browsing the repository
doesn't meet it and the person's tools don't build it.

## The agent area

`.agent/` at a repository's root is the project's agent area, in every repository. `.claude/`
stays Claude Code's own directory, and the project's agent work never goes there.

Only new agent work goes in `.agent/`: the scratch tests, probes, ad-hoc harnesses, measurement
scripts, and generated artifacts an agent makes for itself. The source, tests, and examples a
person reads stay in their own places, whoever wrote them. The dot form keeps the area out of a
person's default view of the tree, as it does `.claude/`.

Agent state, what an agent keeps between sessions, lives in `.agent/state/`, which the
repository's `.gitignore` lists. A goal record is not agent state: a person reads it, so it stays
tracked in the [working context](context-architecture.md), under `context/goals/`.

A tool's own output is not agent state either. A non-Go tool's publish and pack output, and a
tool's runtime state and measurement output, go in `.state/` at the repository's root, which the
repository's `.gitignore` also lists: a gateway keeps its runtime state in `.state/gateway/`, and
a benchmark writes its results to `.state/bench/`. `.state/` holds what the repository's tools
produce, and `.agent/state/` what an agent keeps.

A project with its own toolchain inside a repository, such as a service's web client, keeps its
own `.agent/` and agent profile, and the root's `.agent/` serves the rest of the repository.

## Tasks and the agent profile

A repository's tasks run through [mise](https://mise.jdx.dev). A one-line task stays inline in
`mise.toml`. A multi-line task is a [file task](https://mise.jdx.dev/tasks/file-tasks.html) in
the visible `mise-tasks/` directory, at `mise-tasks/<group>/<member>`, where a person finds it
beside the source.

Agent tasks are file tasks in `.agent/mise-tasks/`, and only the `agent`
[configuration environment](https://mise.jdx.dev/configuration/environments.html) loads them.
The repository's `mise.agent.toml` includes both task directories:

```toml
[task_config]
includes = ["mise-tasks", ".agent/mise-tasks"]
```

The repository's Claude Code settings set `MISE_ENV=agent` in the `env` of
`.claude/settings.json`, so an agent's mise loads the profile and a person's does not. Under it,
`mise config get` with no file reads `mise.agent.toml`, so a script that reads a pin names the file:
`mise config get -f mise.toml`. An agent task is never a `hide = true` task instead, since a hidden
task still sits in the person's configuration.

A template that [`gonew`](https://pkg.go.dev/golang.org/x/tools/cmd/gonew) copies defines its
agent tasks inline in `mise.agent.toml` instead, each running its step script through `bash`:
`gonew` drops executable bits, and mise skips a file task that is not executable. A generator that
sets file modes ships file tasks.

The check's sub-steps are agent tasks, each wrapping a step script, so an agent runs one step at
a time. A person's `check` runs the step scripts directly, so the person's task list carries the
check and not its parts.

Beside `agent`, a repository may ship a profile that holds only tools, in its `[tools]` table,
named for the `MISE_ENV` that reads it: `mise.ci.toml` for continuous integration, or
`mise.bench.toml` for a benchmark run. The repository's `.gitignore` lists `mise.local.toml`, so
one machine's own settings never enter the repository.

## Go never builds the agent area

The go tool's package patterns skip directories whose names begin with `.` or `_`
([`go help packages`](https://pkg.go.dev/cmd/go#hdr-Package_lists_and_patterns)), so `./...`
never reaches `.agent/`. Go never builds, vets, or tests the agent's scratch work, and a scratch
file that doesn't compile never breaks the check.
