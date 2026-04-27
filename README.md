# South Bend Zoning Ordinance — Accessible HTML

Unofficial, accessibility-first HTML rendering of the **City of South Bend Zoning Ordinance, Chapter 21** (effective January 28, 2026).

This is a static site — three files (`index.html`, `styles.css`, `app.js`) plus a small `img/` folder. No build step, no framework, no backend. Open `index.html` in any browser.

> **In case of conflict between this HTML version and the official PDF, the official PDF controls.** This rendering exists for convenience and accessibility only.

## What's in this repo

```
.
├── index.html      Full ordinance page with sticky TOC + anchor-based navigation
├── styles.css      Brand-aligned stylesheet (Merriweather + Lato; SB navy/yellow/red)
├── app.js          Mobile TOC drawer toggle (52 lines, vanilla JS)
├── img/            City flag SVGs and city seal PNG
├── serve.cmd       Local dev helper (Windows): launches a tiny PowerShell static server
├── serve.ps1       The PowerShell static server itself
└── README.md       This file
```

## How to view it

### Open it directly

Double-click `index.html`. Works in any modern browser. No server needed.

### Or run the local dev server

If you want pretty `http://localhost:3001/` URLs (and live `serve.log` request logging while you're editing):

```cmd
serve.cmd
```

That just shells out to `serve.ps1`, which opens a `System.Net.HttpListener` on port 3001 and serves the folder. Stop it with Ctrl+C.

> macOS / Linux users: `python3 -m http.server 3001` from this folder works too.

## What's done

- **Article 21-01** is fully converted, verbatim from the PDF:
  - Section 21-01.01 subsections (a)–(n)
  - Section 21-01.02 subsections (a)–(h), including Tables 21-01A and 21-01B
  - The Zoning District Overview infographic (PDF pages 1-6 through 1-9) reflowed as 14 semantic district cards with all *Intent / Typical Characteristics / Building Types* text preserved.
- **Articles 21-02 through 21-14** are TOC stubs with working section anchors, ready to be filled in.
- Plain-language **"In plain terms"** callouts at the top of each article and section, so a resident with no zoning background can skim and stay oriented.
- Sticky table-of-contents sidebar on desktop; off-canvas drawer on mobile (toggled by the **Contents** button).
- City brand styling: SB flag in the hero, yellow river-wave divider, navy/red/gold color palette, Merriweather + Lato typography from Google Fonts.

## Accessibility (WCAG 2.1 AA target)

- `<html lang="en">` — 3.1.1 *Language of Page*
- Skip-to-main link as first Tab stop — 2.4.1 *Bypass Blocks*
- Semantic landmarks: `<header role="banner">`, `<nav aria-label="Table of contents">`, `<main>`, `<footer role="contentinfo">` — 1.3.1 *Info and Relationships*
- Heading outline: `h1` → `h2` (Article) → `h3` (Section) → `h4` (subsection letter) → `h5/h6` (district cards) — 1.3.1, 2.4.6
- Every `<section>` linked to its heading via `aria-labelledby` — 4.1.2 *Name, Role, Value*
- Tables use `<caption>`, `<thead>`, `<th scope>`, and subheader rows — 1.3.1
- Image placeholders use `<figure>` + `<figcaption>` so the descriptive text is read by screen readers in lieu of the missing diagram — 1.1.1 *Non-text Content*
- Visible `:focus-visible` outlines (3px solid yellow) — 2.4.7 *Focus Visible*
- Body text contrast meets AA on the brand palette — 1.4.3 *Contrast (Minimum)*
- `prefers-reduced-motion` and `prefers-color-scheme: dark` both respected
- Print stylesheet included: TOC and skip link hidden; brand chrome flattened; deep-links work as anchor URLs

## Anchor / deep-link conventions

Stable IDs let external pages, emails, and letters link directly to any chunk:

| Level | Pattern | Example |
|---|---|---|
| Article | `#article-21-XX` | `#article-21-03` |
| Section | `#section-21-XX-YY` | `#section-21-03-03` |
| Subsection (letter) | `#s-21-XX-YY-a` | `#s-21-01-02-e` |
| Numbered item | `#s-21-XX-YY-a-N` | `#s-21-01-02-e-7` |
| Table | `#table-21-XXa` | `#table-21-01b` |
| District overview card | `#zdo-XX` | `#zdo-u1`, `#zdo-nnzo` |

(Dots in ordinance identifiers become hyphens because `.` is reserved in CSS/JS selectors.)

## Adding the rest of the articles

For each of Articles 21-02 through 21-14:

1. Extract the article's text from the source PDF (e.g. `pdftotext -f <first> -l <last> "Chapter 21 Zoning Ordinance.pdf" article-XX.txt`).
2. Replace the matching `<article id="article-21-XX">…</article>` stub in `index.html`, following the Article 21-01 pattern:
   - Each `(a)`, `(b)`, … subsection becomes a `<section id="s-21-XX-YY-a">` with an `<h4>(a) Title</h4>`.
   - `(1)(2)(3)` lists become `<ol class="ord-numeric">` with IDs in the form `s-21-XX-YY-a-N`.
   - Roman `(i)(ii)` lists can use `<ol class="ord-roman">`.
   - Tables get `<caption>`, `<thead>`, `<th scope>`, and `tr.subheader-row` for category headings.
   - Each diagram or map becomes a `<figure>` with a descriptive `<figcaption>` that names the PDF page and what the image shows. When real images are dropped into `img/`, replace the placeholder with `<img src="img/…" alt="…">`, reusing the figcaption text as the alt.
3. Add a plain-language `<p class="plain-summary"><strong>In plain terms:</strong> …</p>` at the top of each article and section.

## Deploying

### Option 1 — GitHub Pages (free, easy)

1. Push this repo to GitHub.
2. **Settings → Pages → Source: Deploy from a branch → Branch: `main` / root → Save.**
3. Within a minute or two, your site is live at `https://<your-username>.github.io/<repo-name>/`.

No Actions workflow needed — Pages serves the static files directly.

### Option 2 — City webserver

Drop the folder onto any static-file host. There's nothing to configure.

## Source

- **PDF:** *Chapter 21 Zoning Ordinance, 2026.01-28 (current).pdf*
- **Effective date:** January 28, 2026
- **Source for ordinance text:** City of South Bend, Indiana

The PDF itself is not included in this repo. Link to the city-hosted canonical copy when its URL is known.

## License

Code (HTML / CSS / JS) is released under the [MIT License](LICENSE).

The **ordinance text** is a work of the City of South Bend, Indiana, reproduced verbatim from the official PDF for accessibility purposes. The MIT license covers the rendering, not the underlying ordinance content.

The **South Bend flag and city seal** are City of South Bend marks; their use in this rendering is intended only for identifying the document as a City of South Bend ordinance and is not a license for downstream use.

## Out of scope right now

- Full text of Articles 21-02 through 21-14 (stubs only — waiting for sign-off on the Article 21-01 pattern)
- Real diagram / map images (replacing the descriptive `<figure>` placeholders with extracted PNGs)
- Full-text search UI (browser Ctrl+F on the single long page works in the meantime)
- Hosting on the city website
