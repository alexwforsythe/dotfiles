---
paths:
  - "**/*.tsx"
  - "**/*.jsx"
---

# React

## Components & State

- Keep components small, focused, and presentational; extract reusable logic
  into custom hooks rather than deep wrapper hierarchies.
- Compute derived values during render. Never sync derived state with
  `useEffect`.
- Colocate state with the code that uses it; lift it only when siblings must
  share it.
- Keep props narrow and explicit. Use composition (`children`, slots) instead of
  drilling props through multiple layers.
- Put event-driven logic in event handlers, not effects. Reset state by changing
  `key`.

## Effects & Rendering

- Use `useEffect` only to synchronize with external systems (DOM APIs, network
  subscriptions, timers, third-party widgets), and always clean up what it
  starts.
- Fetch data through the project's data layer (framework loaders, a query
  library), not ad-hoc `useEffect` calls.
- Never use an array index as `key` for lists that can reorder, insert, or
  delete items. Use stable domain IDs.
- Add `useMemo`, `useCallback`, or `memo` only for a measured cost or when a
  dependency needs a stable reference.

## Markup & UX

- Use native elements (`<button>`, `<nav>`, `<main>`, `<form>`) instead of click
  handlers on `<div>` or `<span>`.
- Pair every form control with a label (`htmlFor`/`id`, or wrap the control).
  Give informative images meaningful `alt` text and decorative ones `alt=""`.
- Keep every interactive element keyboard-operable with a visible focus
  indicator. Use ARIA only when native semantics fall short.
- Design self-evident flows: clear hierarchy, sensible defaults, an obvious
  primary action, and explicit loading, empty, and error states.
- Respect `prefers-reduced-motion` for non-essential animation.
