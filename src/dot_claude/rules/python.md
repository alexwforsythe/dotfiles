---
paths:
  - "**/*.py"
  - "**/*.pyi"
---

# Python

Based on the Google Python Style Guide, with these project-default overrides:

- Line length comes from ruff or `pyproject.toml` (default 88), not 80.
- `from module import Name` is allowed.

## Types & Docstrings

- Annotate all public signatures and module boundaries. Use built-in generics
  and unions (`list[str]`, `dict[str, Any]`, `X | None`), never `List` or
  `Optional`.
- Accept abstract types from `collections.abc` (`Sequence`, `Mapping`,
  `Iterable`) and return concrete types.
- Write Google-style docstrings on public APIs with `Args:`, `Returns:` (omit
  when returning `None`), `Yields:`, and `Raises:`.

## Errors

- Catch specific exceptions. No bare `except:`, and no `except Exception` unless
  you re-raise or sit at an isolation boundary.
- Keep `try` bodies minimal. Chain causes with `raise NewError(...) from err`.

## Idioms

- Never use mutable default arguments; default to `None` and build the value in
  the body.
- Use `with` for files, locks, and connections.
- Test `is None` explicitly; rely on truthiness for empty sequences.
- Use comprehensions with one `for` and a simple filter; otherwise write a loop.
- Pass logging arguments as `%s` patterns, not f-strings.
- Avoid mutable module-level state. Guard script entry points with
  `if __name__ == "__main__":`.
