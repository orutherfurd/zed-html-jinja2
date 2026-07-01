# HTML Jinja2 — Zed extension

Syntax highlighting for HTML templated with Jinja2.

## Why this one

Other Zed Jinja extensions either leave the surrounding HTML unparsed or color
each `{{ … }}` as a single blob. This one parses HTML and Jinja together and
highlights *inside* expressions — identifiers, attribute access, filters, tests,
literals, operators — and it supports Jinja **line statements** (`%`) and **line
comments** (`##`), which the others don't.

## Install

1. `git clone https://github.com/orutherfurd/zed-html-jinja2`
2. Zed → command palette → `zed: install dev extension` → pick the folder.
   (Compiling the grammar needs a C toolchain — Xcode Command Line Tools on macOS.)

Applies to `.jinja`, `.j2`, and `.html.jinja`. For plain `.html` templates, map
them per-project in `.zed/settings.json`:

```json
{ "file_types": { "HTML Jinja2": ["**/templates/**/*.html"] } }
```

Line statements assume Jinja's `line_statement_prefix = "%"` and
`line_comment_prefix = "##"`.

## Credits

Built on [tree-sitter-htmljinja2](https://github.com/orutherfurd/tree-sitter-htmljinja2),
a fork of [Ziqi-Yang/tree-sitter-htmljinja2](https://github.com/Ziqi-Yang/tree-sitter-htmljinja2)
by Meow King. MIT.
