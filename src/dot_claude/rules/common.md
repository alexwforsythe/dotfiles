# General Engineering & Prose Standards

## Control Flow & Structure

- Project conventions (repo CLAUDE.md, linter and formatter config, surrounding
  code) override these rules.
- Favor guard clauses and early returns over deep conditional nesting.
- Keep functions small, cohesive, and single-purpose with descriptive names (no
  abbreviations); replace magic numbers with named constants.
- Organize modules by feature/domain rather than file type. When writing or
  already changing a file, split it before it grows unwieldy (~400–800 lines).
- Follow idiomatic language defaults for mutability and state rather than
  forcing unnecessary immutability boilerplate; avoid hidden global mutable
  state.
- Prefer composition (small functions, interfaces, and hooks) over class
  inheritance hierarchies.
- Maintain a single source of truth for schemas, types, and configuration;
  decouple modules behind clean, minimal interfaces.

## Error Handling & Boundaries

- Validate untrusted external inputs at system boundaries and fail fast on
  invariant violations.
- Propagate errors explicitly and wrap them with actionable context at module or
  service boundaries; never silently swallow errors.

## Documentation & Technical Prose

- Document public APIs and exported symbols. Keep inline comments minimal—focus
  on _why_ (trade-offs, invariants, edge cases), avoid narrating obvious code,
  and summarize _what_ a block does only when complex logic cannot be made
  self-evident.
- Use literal, concrete language in comments, docstrings, error messages,
  commits, and PR descriptions. Avoid LLM metaphors (e.g. _"load-bearing"_,
  _"seam"_, _"under the hood"_, _"wedge"_) and filler or hype words (e.g.
  _"simply"_, _"just"_, _"robust"_, _"seamless"_, _"comprehensive"_).
- Write docstrings and descriptions in active voice and present tense, stating
  directly what the code does or what failed.
