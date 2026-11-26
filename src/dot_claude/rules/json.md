---
paths:
  - "**/*.json"
  - "**/*.jsonc"
---

# JSON

Based on the Google JSON Style Guide.

## Config Files

- Preserve the file's existing key order, structure, and `$schema`.
- In strict `.json`, write no comments and no trailing commas. Only JSONC files
  (`.jsonc`, `tsconfig.json`, VS Code settings) allow them.

## Data Shapes

- Use `lowerCamelCase` ASCII property names, unless the file or API already uses
  another convention.
- Represent enum values as strings, dates as RFC 3339, and durations as
  ISO 8601.
- Omit absent values instead of emitting `null`, unless `null` or `0` carries
  meaning.
