---
title: Hello, world
date: 2026-11-30
description: A first post, showing what the pipeline supports.
toc: true
---

# Writing

Posts are plain Markdown with a short front matter block. Headings start at
`#`; they are numbered automatically, like sections in a LaTeX article.
Footnotes become sidenotes in the margin.[^1]

## Mathematics

Inline math such as $e^{i\pi} + 1 = 0$ and display math are converted to
MathML when the site is built, so no JavaScript is needed to show them:

$$
\int_{-\infty}^{\infty} e^{-x^2}\,dx = \sqrt{\pi}.
$$

::: theorem
Every bounded monotone sequence of real numbers converges.
:::

::: proof
Let $(a_n)$ be increasing and bounded, and let $s = \sup_n a_n$. For any
$\varepsilon > 0$ some $a_N > s - \varepsilon$, and monotonicity gives
$|a_n - s| < \varepsilon$ for all $n \ge N$.
:::

# Code

```python
def fib(n):
    a, b = 0, 1
    for _ in range(n):
        a, b = b, a + b
    return a
```

# Unnumbered section {- .unlisted}

Add `{-}` after a heading to leave it unnumbered, and `.unlisted` to keep it
out of the table of contents.

[^1]: On narrow screens, tap the number to show the note.
