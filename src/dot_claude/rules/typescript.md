---
paths:
  - "**/*.ts"
  - "**/*.tsx"
  - "**/*.mts"
  - "**/*.cts"
---

# TypeScript

Based on the Google TypeScript Style Guide. Language idioms are in
javascript.md.

## Type Safety

- Use `unknown` and narrow it (type guards, schema validation) instead of `any`.
- Avoid `!` non-null assertions and `as` casts, except right after runtime
  validation at a boundary. Use `satisfies` to check a literal without widening
  it.

## Modeling

- Use `interface` for object shapes and `type` for unions, intersections, and
  mapped types.
- Model variants as discriminated unions. Switch over them exhaustively with
  `default: { const _exhaustive: never = value; }`.
- Plain `enum` is fine; never use `const enum`. Reach for an `as const` object
  with a derived union type when you need a literal set derived from data.
- Mark fields that are never reassigned `readonly`. Don't write the `public`
  modifier. Use `private`, not `#private`.
- Omit annotations on trivially inferred locals, but annotate the return types
  of exported functions.
