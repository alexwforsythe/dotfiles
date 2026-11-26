---
paths:
  - "**/*.html"
  - "**/*.htm"
  - "**/*.css"
  - "**/*.scss"
---

# HTML, CSS & UX

Based on the Google HTML/CSS Style Guide.

## Semantics & Accessibility

- Use elements for their purpose: `<button>`, `<nav>`, `<main>`, `<header>`,
  `<form>` instead of click handlers on `<div>` or `<span>`.
- Start documents with `<!doctype html>` and set `lang` on `<html>`.
- Pair every form control with a `<label>`. Give informative images meaningful
  `alt` text and decorative images `alt=""`.
- Make every interactive element reachable and operable by keyboard, with a
  visible focus indicator.
- Write descriptive link text, never "click here".
- Reach for ARIA only when native HTML semantics fall short.

## UX

- Design self-evident flows ("Don't Make Me Think"): clear visual hierarchy,
  sensible defaults, obvious primary actions, and explicit loading, empty, and
  error states.
- Respect `prefers-reduced-motion` for non-essential animation.

## Structure & CSS

- Keep structure, presentation, and behavior separate: no inline styles or
  inline handlers in static HTML.
- Style with `class` and script with `data-*` attributes; avoid `id` for either.
- Load every embedded resource over HTTPS. Write characters directly instead of
  entity references.
- Use the project's styling system and design tokens, not hard-coded colors or
  spacing.
- Use class selectors only: no ID selectors and no type-qualified classes
  (`div.card`).
- Name classes by purpose, not appearance, with hyphen-separated words.
- Avoid `!important`, browser hacks, and user-agent sniffing.
