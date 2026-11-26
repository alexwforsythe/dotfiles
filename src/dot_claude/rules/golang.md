---
paths:
  - "**/*.go"
---

# Go

Based on the Google Go Style Guide, Effective Go, and Go Code Review Comments.

## Naming

- Use `MixedCaps`. Keep initialisms one case (`URL`, `userID`, never `Url`).
- Omit `Get` from getter names. Avoid repeating the package name (`widget.New`,
  not `widget.NewWidget`).
- Name single-method interfaces with an `-er` suffix.
- Use short, consistent receiver names; never `this` or `self`.
- Avoid `util`, `common`, and `helpers` package names.

## Errors

- Write error strings in lowercase without trailing punctuation.
- Wrap with `%w` at the end (`"load config: %w"`) when callers need
  `errors.Is`/`errors.As`; use `%v` to hide implementation details.
- Handle each error once: return it or log it, not both.
- Don't discard errors with `_` unless a comment says why that is safe.
- Don't `panic` for expected failures. Return `error` as the last result.

## APIs & Concurrency

- Define small interfaces in the consuming package and return concrete types.
  Don't define interfaces on the producer side for mocking.
- Pass `ctx context.Context` as the first parameter; never store it in a struct.
- Declare empty slices as `var s []T`. Don't make APIs distinguish nil from
  empty.
- Make zero values usable. Don't name results just to avoid declaring a `var`.
- Prefer synchronous functions and let callers add concurrency. Give every
  goroutine a clear exit (context cancellation, closed channel, `errgroup`).

## Docs & Tests

- Start doc comments on exported names with the name, as full sentences.
- Write table-driven tests with `t.Run` and failure messages in `got X, want Y`
  form.
