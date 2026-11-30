# Blog

Markdown → Pandoc → static HTML, styled with [LaTeX.css](https://latex.vercel.app/).

```
./build.sh          # writes the site to public/
```

Requires only `pandoc` (3.x). Open `public/index.html` directly, or serve it:
`python3 -m http.server -d public`.

## Writing a post

Create `posts/<slug>.md`. The file name becomes the URL (`posts/<slug>.html`).

```markdown
---
title: On something
date: 2026-11-30          # YYYY-MM-DD; used for ordering on the index
description: Optional one-line summary (used in <meta>).
toc: true                 # optional, default false
numbersections: false     # optional, default true
draft: true               # optional; skipped by the build
---

# First section

Text with a footnote.[^1] Math: $a^2 + b^2 = c^2$.

::: theorem
A statement.
:::

::: proof
The argument.
:::

[^1]: Rendered as a sidenote in the margin.
```

- `#` is a section, `##` a subsection. The post title comes from front matter.
- `# Heading {-}` leaves a heading unnumbered; add `.unlisted` to drop it from the contents.
- Other LaTeX.css blocks work the same way: `::: lemma`, `::: definition`.
- Images and other non-Markdown files in `posts/` are copied as-is.

## Files

| Path                   | Purpose                                                         |
| ---------------------- | --------------------------------------------------------------- |
| `build.sh`             | The whole pipeline: one Pandoc call per post, then the index    |
| `site.yaml`            | Site title, language, and defaults any post can override        |
| `index.md`             | Intro text shown above the post list on the home page           |
| `templates/page.html`  | HTML template for posts and the index                           |
| `templates/meta.txt`   | Tiny template used to read date/title for the index             |
| `filters/sidenotes.lua`| Turns footnotes into LaTeX.css sidenotes                        |
| `filters/math.lua`     | Marks pages with math so the math font is preloaded only there  |
| `static/latex.css`     | LaTeX.css 1.14.0, unmodified (MIT), with Latin Modern fonts     |
| `static/site.css`      | Additions: no-jump font loading, numbering, contents, dark theme |

Math is converted to MathML at build time and set in Latin Modern Math; pages
load no JavaScript. Dark mode follows the reader's system setting.
