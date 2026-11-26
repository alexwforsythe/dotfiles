---
paths:
  - "**/*.js"
  - "**/*.jsx"
  - "**/*.mjs"
  - "**/*.cjs"
  - "**/*.ts"
  - "**/*.tsx"
---

# JavaScript & TypeScript Idioms

Based on the Google JavaScript Style Guide, minus its Closure-specific rules.

## Language

- Throw only `Error` instances or subclasses. Never leave a `catch` block empty
  without a comment.
- Use `for…of` for iterables. Use `for…in` only on dict-style objects.
- Keep parameter destructuring to one level. Never modify builtin prototypes.

## Modules & Naming

- Use named exports in library and domain modules. Use `export default` only
  where a framework requires it (Next.js pages and routes, Vite config,
  `React.lazy` targets).
- Avoid import cycles. Never mutate an exported binding from outside its module.
- Use `lowerCamelCase` for values and functions, `UpperCamelCase` for classes
  and types, `CONSTANT_CASE` for module-level constants. No Hungarian notation.
- In plain JavaScript, document exported functions with JSDoc (`@param`,
  `@returns`).
