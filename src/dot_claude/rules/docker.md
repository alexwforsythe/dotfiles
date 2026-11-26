---
paths:
  - "**/Dockerfile"
  - "**/Dockerfile.*"
  - "**/*.Dockerfile"
  - "**/.dockerignore"
  - "**/compose*.yml"
  - "**/compose*.yaml"
  - "**/docker-compose*.yml"
  - "**/docker-compose*.yaml"
---

# Docker

Based on Docker's build best practices.

## Images & Builds

- Start from a trusted official image and a small runtime image. Pin a specific
  version tag, or a digest when supply-chain integrity matters (then automate
  updates). Never use `:latest`.
- Use multi-stage builds so the final stage holds only runtime artifacts.
- Keep a `.dockerignore` that excludes VCS data, dependencies, secrets, and
  build output.
- Order layers so dependency manifests are copied and installed before the
  source code.

## Instructions

- Run `apt-get update` and `apt-get install --no-install-recommends` in the same
  `RUN`, then `rm -rf /var/lib/apt/lists/*`. Install only needed packages.
- Make piped `RUN` commands fail on any stage with
  `SHELL ["/bin/bash", "-o", "pipefail", "-c"]`; Debian's default `sh` has no
  `pipefail`.
- Use `COPY` instead of `ADD`; use `ADD --checksum` only for remote artifacts.
- Use an absolute `WORKDIR`, never `RUN cd`.
- Use exec form for `CMD` and `ENTRYPOINT`, and end entrypoint scripts with
  `exec "$@"`.
- Create a non-root `USER` with an explicit UID/GID, and don't switch back.
- Add `HEALTHCHECK` when no orchestrator probe covers the service.

## Secrets & Compose

- Never put secrets in `ENV`, `ARG`, image layers, or a copied `.env`; use
  `RUN --mount=type=secret`.
- Run one concern per container. Reference services by name on user-defined
  networks.
- Use named volumes for data and bind mounts only in development. Log to
  stdout/stderr.
