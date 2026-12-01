---
key: web-elemental
name: Web Elemental
type: standard
architecture: elemental-architecture
status: draft
---

# Web Elemental

The web implementation of the [Elemental Architecture](../../architecture.md), a draft beside
[Go Elemental](../go-elemental/README.md). Web Elemental implements the architecture on the
browser platform, and its goal is to demonstrate what the platform provides by itself: native
modules, sheets, and elements, with the smallest deliberate dependency surface.

## The dependency line

Every Web Elemental package follows one dependency line, enhancing the [minimal, deliberate
dependency footprint](../../principles/minimal-footprint.md):

- **The platform first.** A package takes what the browser provides before any library.
- **Lit, the one runtime dependency.** Beyond the platform, the runtime dependency a package
  declares is Lit.
- **marked, for Markdown alone.** The one exception: marked is allowed for rendering Markdown,
  and only a Markdown module imports it.

## Principles

The conventions every Web Elemental repository shares, enhancing the
[architecture principles](../../principles/README.md). A member repository may enhance one
further, stating the enhancement beside its link to the principle.

- [Packages and releases](principles/packages-and-releases.md) states that each repository is
  one package, how a release is tagged, cut, and published, where the build output lives, how a
  layer resolves another, and how pins are kept.
- [Layout](principles/layout.md) states where a repository's tests and build go, and how its
  tools check the agent area.
- [Examples](principles/examples.md) states where a package's examples live: its `examples/` pages
  and its README snippets.
- [Stable layout](principles/stable-layout.md) states that nothing shifts layout as data arrives,
  and that a value breaks only between its segments.
- [Keys belong to the app](principles/app-keys.md) states which layer binds keys, and the single
  keys, Escape, and composer keys an app binds.
- [Where a dialog opens its focus](principles/dialog-focus.md) states where focus lands as a dialog
  opens, and that the platform's `autofocus` puts it there.
- [Focused workspaces](principles/focused-workspaces.md) states that a workspace focuses one
  feature, opens its other tools on demand, and raises a quiet notice rather than a toast.
- [Scroll regions](principles/scroll-regions.md) states that content that scrolls sits in its own
  region, so the page never scrolls and the tools beside it stay in view.

## Member repositories

By tier: the layers of the stack bottom-up, with the tooling beside them and the template on
top. Each repository documents itself: its README states its place in the standard and the
principles it enhances, and its package documentation states its API.

| Tier | Repository | Purpose |
|------|------------|---------|
| Tooling | [web-tooling](https://github.com/standards-lab/web-tooling) | The browser-test and screenshot tooling, taken as a devDependency. |
| Foundation | [web-foundation](https://github.com/standards-lab/web-foundation) | The bottom layer: native sheets, profiles, keys, and preferences. |
| Icons | [web-icons](https://github.com/standards-lab/web-icons) | The icon modules and a Vite plugin that fills icon markers. |
| Components | [web-components](https://github.com/standards-lab/web-components) | The Lit components, each with a shadow root. |
| SDK | [web-app-sdk](https://github.com/standards-lab/web-app-sdk) | The application SDK beside the components: router, API client, and events. |
| Templates | [webappgen](https://github.com/standards-lab/webappgen) | A Go CLI that writes a client project on the layers. |
