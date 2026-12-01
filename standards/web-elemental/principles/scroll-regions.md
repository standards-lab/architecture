---
key: scroll-regions
name: Scroll regions
type: principle
level: web-elemental
---

# Scroll regions

Content that scrolls sits in its own region, so the tools beside it stay in view and the page
itself never scrolls.

## The rule

- **An application page is the viewport.** It is exactly the viewport's height, its header stays
  in place, and its main area is the one region that scrolls. A reading page keeps the
  document's scroll.
- **A view's fixed rows sit around its regions.** A toolbar, a status line, and an input keep
  their own heights; the regions between them take the rest and scroll inside. Several regions
  share that height equally, so content arriving in one moves no other.
- **A dialog is a header, a scrolling body, and an action row.** The header and the actions stay
  fixed while the body scrolls, and a body may hold regions of its own, each scrolling apart.
- **A component scrolls inside the height its host gives it.** Given a held height, a list
  scrolls while its summary, status line, and page controls stay in view; given none, it is as
  tall as its content.
- **The narrow case is 390px with text at 100%,** and nothing scrolls sideways there.

## Why

When the page scrolls as a whole, the toolbar, the composer, and a dialog's Save button scroll
away with the content, and the reader hunts for the control they came to use. A region of its own
for each scrolling thing keeps every control where the reader last saw it, and makes plain which
part of the screen will move. Equal shares keep one region's new content from resizing its
neighbours, as [stable layout](stable-layout.md) asks. It is the layout half of
[focused workspaces](focused-workspaces.md).

## Where it is expressed

- web-foundation v0.5.0 at `3623de7`: `page-app` and its scrolling `main` in
  [`layout.css`](https://github.com/standards-lab/web-foundation/blob/3623de7cb95a48376ed201487b5d627b7550c98a/src/layout.css),
  `.fixed-rows` around `.scroll-frame` in
  [`utilities.css`](https://github.com/standards-lab/web-foundation/blob/3623de7cb95a48376ed201487b5d627b7550c98a/src/utilities.css),
  and `.dialog-body` with `.dialog-actions` in
  [`dialog.css`](https://github.com/standards-lab/web-foundation/blob/3623de7cb95a48376ed201487b5d627b7550c98a/src/dialog.css).
- web-components v0.4.0 at `a9136e5`: `sl-pagination`, `sl-document-list`, and
  `sl-search-results` scroll inside a held host, in
  [`pagination.css`](https://github.com/standards-lab/web-components/blob/a9136e554a874b4286da6b90b9fa1d56be65aefa/src/pagination.css).
- webappgen v0.4.0 at `9638b8a`: the starter's Help and Settings dialogs take the dialog body, in
  [`index.html.tmpl`](https://github.com/standards-lab/webappgen/blob/9638b8ac27710855d0207a63057f2bd9de311b30/internal/standalone/files/index.html.tmpl).
