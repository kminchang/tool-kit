# Contributing

[한국어](CONTRIBUTING.md) · [English](CONTRIBUTING.en.md)

> Source: CONTRIBUTING.md (ko).

This document defines the human-facing contribution rules for `tool-kit`. AI agent work follows `AGENTS.md`.

## Development Flow

- Use GitHub-flow. Don't push directly to `main`. Create PRs from short-lived work branches.
- PR titles and commit messages follow Conventional Commits: `<type>(<scope>): <subject>`.
- Squash merge is the default merge strategy.

## Getting Started

Use Go 1.26. With mise, install the pinned Go version using `mise install --locked go`.

```bash
./scripts/test.sh
```

`./scripts/setup.sh` is for maintainers. External contributors only need to run `./scripts/test.sh`.

GitHub Actions runs the same script. Maintainers must run `./scripts/ci.sh` and confirm that all checks, including the shared repository checks, pass before merging.

## Definition of Done

Before opening a PR, check:

- [ ] `./scripts/test.sh` passes.
- [ ] Public API, import path, or CLI/TUI usage changes update the relevant module `README.md` and `README.en.md`.
- [ ] Repo operation or security reporting changes update `CONTRIBUTING.md`/`CONTRIBUTING.en.md` or `SECURITY.md`/`SECURITY.en.md`.
- [ ] New behavior has appropriate tests or verification steps.

## Code Rules

- Keep each kit as a small independent Go module.
- When a consuming tool needs direct Bubble Tea/Bubbles usage, first consider whether it belongs in `tui-kit` as an adapter or reusable model.
- Put external process execution behind the testable `run-kit.Runner` boundary.
- Keep public APIs small and explicit.
- Comments should explain why, invariants, or hazards that the code can't express by itself.

## Issues And PRs

- Use the forms under `.github/ISSUE_TEMPLATE/` for bugs, feature requests, tasks, and questions.
- Follow `.github/pull_request_template.md` for PR descriptions.
- Don't report security vulnerabilities in public issues or PRs. Follow `SECURITY.md`.

## Releases

- Each module is versioned independently.
- Release tags use the Go multi-module format `<module>/vX.Y.Z`.
- Maintainers tag only commits that pass `./scripts/ci.sh`.
