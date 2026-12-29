---
key: release-and-ci
name: Releases and CI
type: principle
level: go-elemental
---

# Releases and CI

How Go Elemental repositories are checked, kept current, versioned, and released. Every repository
releases independently ([independent releases](../../../principles/independent-releases.md)); this
page states the shared mechanics.

## One check per repository

Each repository has one check, `mise run check`, read-only and deterministic, stopping at the first
failing gate; the two lints both run. For every module in the repository's module list, with the
workspace file disabled (`GOWORK=off`) so a broken version pin fails it, it runs the Go SDK's gates
and then golangci-lint:

- `go build -o /dev/null ./...`
- `go vet ./...`
- a `gofmt -l` formatting check
- `go fix -diff ./...`
- `go mod tidy -diff`
- `go test -race ./...`
- `golangci-lint run ./...`

The build gate discards its output, since `go build` writes a binary when `./...` matches a single
`main` package; a person's `build` task writes a module's commands to `bin/` ([tasks](#tasks)).

A repository adds what its code needs: a conventions lint after the loop, such as a SQL
conventions lint, and an integration build tag on vet, fix, and lint, such as
`-tags integration`, so an integration suite compiles and lints too ([tests and
documentation](tests-and-docs.md)). A template's check runs inside its `template/` subtree, and
its lints run there and again at the template repository's root, so a generated project inherits
them and runs them once, at its own root. Last, from the repository root, the check runs the
context lints, such as marathon's `lint-context` and `lint-references`, all of them even when one
fails, and fails if any does; a lint missing from PATH fails the check with a message naming
`mise install`.

CI runs the check on every pull request into `main` and every push to it, and that is where the whole
check runs. A developer runs the tests and lints that their change could break, and pushes when they
pass ([economical tests](../../../principles/economical-tests.md#the-whole-check-runs-once-in-ci)).
The same command reproduces a failure on their machine. A repository whose CI skips nothing has one `check` job that installs the
pinned tools with mise and runs `mise run check`; there is no per-module matrix, because the check
loops over the modules itself. A repository whose CI skips jobs by path, running each part of the
check only when its paths changed, adds a gate job that always runs, last, and fails when a job it
needs failed. Its `main` ruleset requires the gate job, so a job skipped by its paths never blocks
a merge. [docproc's `ci` job](https://github.com/standards-lab/docproc/blob/v0.4.2/.github/workflows/ci.yml)
is an example. A suite beyond the unit tier that CI runs has a job of its own, which runs
the suite's mise task; an `integration` job runs on push to `main` and on manual dispatch. A suite
CI does not run runs on a developer's machine ([tests and documentation](tests-and-docs.md)). A job
that needs containers runs the same mise task a developer runs, and the task prints the
containers' logs when it fails. The Go toolchain and golangci-lint versions are pinned in
`mise.toml`, which CI and a developer's machine both read, so the gate moves only by a deliberate
bump.

## Currency and upgrade

Beside the check, two development-time tasks keep a repository current:

- `mise run currency` runs the repository's `scripts/currency.sh`, which reports every pin that
  trails its latest release and exits non-zero when any it reports is not held. It checks every
  direct requirement, Go version, tool, and action pin, and, where the repository has them, every
  container image tag, read from a compose file's or a workflow's `image:` line, from each compose
  service's Dockerfile `FROM` line, or from a default image the library names in its source, and
  every source a Dockerfile builds, read from its build-argument pin. It reads the network and
  writes nothing.
- `mise run upgrade` bumps the local mise tools, then moves every module's `go` directive to the
  current Go minor, upgrades its direct requirements to their latest, and tidies, then moves the
  workflows' action pins, then every container image tag and Dockerfile build-argument pin that
  currency reports, rewriting each file that holds a pin it moves. It skips a held pin.
  [Rolling currency](../../../principles/rolling-currency.md#how-an-upgrade-runs) states the order
  and the holds.

Currency is not a CI gate: no workflow runs it, so a new upstream release never turns a
repository's CI red. Dependabot covers security only: a repository enables Dependabot security
updates and commits no `dependabot.yml`, so no version-update pull requests open.

## Releases

A releasable artifact is released by pushing its tag: `v<semver>` for a module rooted at the
repository, `<path>/v<semver>` for a nested sub-module (`postgres/v0.1.0`, `template/v0.1.0`).
Each artifact keeps its own `CHANGELOG.md` in Keep-a-Changelog form: dated headings
(`## [vX.Y.Z] - YYYY-MM-DD`), a standing `[Unreleased]` section where changes accumulate
between cuts, and link-reference definitions resolving each bracketed heading to its compare or
tag URL. There is no umbrella version spanning a base module and its sub-modules.

An update that changes nothing a consumer builds, such as tooling, CI, or tests, tags no release. A
dependency bump or a fix is a patch, and before v1 a feature or a break is a minor.

Each repository has one release workflow, triggered by a pushed tag. A repository with one
artifact names its path and changelog in the workflow. A repository with sub-modules derives the
module's path prefix and changelog from the tag. A repository that also releases nested system
tools serves the tools' tags and its Go modules' tags from the same workflow: its first job routes
the tag by its prefix, such as `tools/<format>/` for a tool, and each later job runs for one kind
of tag. [docproc's release workflow](https://github.com/standards-lab/docproc/blob/v0.4.2/.github/workflows/release.yml)
is an example. A release job extracts the matching changelog section and creates the GitHub
release; runs for the same tag are serialized.

Release preparation lands on `main` through a pull request, like any other change: the
changelog date, metadata edits, and the README brought current with the release's changes. A
ruleset on `main` requires the pull request, and the gate job where CI skips jobs by path, and
forbids deleting or force-pushing the branch.

The tag is pushed only after `main`'s CI run passes, the integration job included where the
repository has one, so a release never points at a commit that failed CI. This is practice, not
a gate: no rule holds a tag to a passing run, and the release workflow runs no CI of its own.

A tag whose release failed may be deleted and re-pushed at the same version once the fix is on
`main`. A released tag is never re-cut: once the module proxy has fetched a version, the
checksum database pins that commit permanently, and moving the tag leaves consumers with a
checksum mismatch they cannot resolve.

No release branch is retained; the tag is the durable artifact. Every other branch is deleted
when it merges.

## Coordinating a change across modules

Where a repository contains a base module and provider sub-modules, a committed root `go.work`
resolves them together during local development, so a change spanning them is built and tested
before anything is tagged. Pinned `require` versions are the committed steady state; a `replace`
directive is a transient bridge while a provider builds against unreleased base changes, and it
is removed once the base is tagged. The release ripple runs bottom-up: tag the base, bump the
provider's `require`, note it in the provider's changelog, tag the provider.

The tiers ripple the same way: a core SDK change releases first and is taken up by coordinated
releases in the repositories above it, each pinning the versions it validated against.

The repositories are public: modules resolve through the public Go proxy and checksum database,
and CI needs no private-module configuration.

## What ships in a module zip

A module zip includes every committed file below its `go.mod`, `context/`, `CLAUDE.md`, and
`.claude/` among them. Go provides no supported way to exclude them, and they cost nothing: the
toolchain compiles only imported `.go` files, so they ship as committed. Three module boundaries
are deliberate exceptions:

- A template's boundary at `template/` exists so the management layer never ships.
- A repository that nests system tools in another language under `tools/` puts a `go.mod` there,
  holding no Go code, so the tools' sources and fixtures stay out of the library's module zip: the
  go command stops at a directory holding a `go.mod`. That module is never tagged or required.
  [docproc's `tools/go.mod`](https://github.com/standards-lab/docproc/blob/v0.4.2/tools/go.mod) is
  an example.
- An infrastructure library with scenario examples puts them in a nested `examples/` module
  ([topology](topology-and-naming.md#module-layout-per-tier)), so the examples' dependencies stay
  out of the library's module. That module is never tagged.

## Containers for tests and development

A repository that runs a suite or a development stack against containers defines them with Docker
Compose, in one layout:

- A root `compose.yml` names the project with `name:` and includes the files under `compose/`,
  one per service group.
- Every service builds from `compose/<service>/Dockerfile`. Its `FROM` line is the service's one
  image pin; no `image:` line names an image, in compose or in CI.
- The Dockerfile carries the service's configuration: `ENV` and `CMD`, and `COPY` for
  configuration files. Compose adds only the build context, the published port, and the data
  mount, and bind-mounts no configuration.
- Where the base image can run a probe, a `HEALTHCHECK` in the Dockerfile defines readiness, with
  `--start-period=30s --start-interval=1s --interval=5s --timeout=3s --retries=5`. A distroless
  image has no `HEALTHCHECK`, and compose waits on it as running.
- A stack starts with `docker compose up -d --wait --build` and stops with
  `docker compose down`.
- A test-only stack keeps its data on tmpfs, so every start is empty. A development stack keeps
  its data in named volumes, which `<group>:down` keeps and `<group>:reset` deletes.
- Every published port binds `127.0.0.1` and moves with an environment variable, such as
  `POSTGRES_PORT`, and the repository's settings that name the port follow the variable. Where an
  application's settings keep their own ports instead, the repository's documentation says so.
- A stack's tasks run compose themselves, inline or as a file task; no task hands compose to a
  separate script. Their group names what the stack runs, such as `blob:` or `db:`.

## Tasks

Each repository defines its developer tasks with mise, laid out as
[the agent profile](../../../principles/agent-separation.md#tasks-and-the-agent-profile) states. A
task name with more than one part is `<group>:<member>`, group first, joined by a colon, which is
mise's namespace separator, so `mise run 'db:*'` matches a group.

A person's tasks are `check`, `currency`, and `upgrade`; `build`, which runs
`go build -o bin/ ./...` in each module that has `main` packages, putting its commands in the
git-ignored `bin/`; conveniences such as `fmt` and `tidy`, each wrapping a plain command;
`integration` or `acceptance` where the repository runs such a suite locally; and tasks that start
and stop the containers it runs against, such as `db:up`, `db:down`, and `db:reset`. The check's
sub-steps, `test`, `vet`, and `lint`, are agent tasks. The repository works without mise; the
tasks are a convenience.
