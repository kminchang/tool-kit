# tool-kit

> Zero-context agent entrypoint. Keep this file self-contained and aligned with the repo.
> `CLAUDE.md` and `GEMINI.md` are symlinks to this file; edit `AGENTS.md` only.

## Overview

Go 1.26 multi-module repo for shared CLI/TUI building blocks:

- `cli-kit`: Cobra command helpers.
- `run-kit`: injectable command runner and task execution helpers.
- `tui-kit`: Bubble Tea/Bubbles adapters and reusable TUI models.

## Commands

Run the Go checks in a fresh clone with Go 1.26 on PATH. With mise, install Go using `mise install --locked go`.

```bash
./scripts/test.sh
```

Maintainers run `./scripts/setup.sh` once to install the pinned tools and connect the tracked Git hooks.
An independent clone can run the Go checks without access to the hook repository.
The full checks require a matching Dagger engine and an SSH agent with read access to the shared hook repository.

Run `./scripts/ci.sh` to check the committed tree. The script refreshes `origin/main` for the shared PR scope check.
The shared hooks also enforce root document names, the root English README, commit messages, and secret checks.
To check working tree changes, stage new files with `git add` first, then run `mise exec -- prek run --all-files --stage manual`.

The [pre-commit](docs/hooks/pre-commit.md), [commit-msg](docs/hooks/commit-msg.md), and [pre-push](docs/hooks/pre-push.md) docs describe when each check runs.

**Definition of Done: before finishing**

- [ ] `./scripts/test.sh` passes. Maintainers must also run `./scripts/ci.sh` and confirm it passes before merging.
- [ ] Public API changes are reflected in the relevant module `README.md` and `README.en.md`.
- [ ] Module paths and tag examples remain aligned with `github.com/kminchang/tool-kit/<kit>`.
- [ ] `AGENTS.md` still matches the actual structure, commands, and testing approach.

## Project Structure

```text
cli-kit/      # module github.com/kminchang/tool-kit/cli-kit
run-kit/      # module github.com/kminchang/tool-kit/run-kit
tui-kit/      # module github.com/kminchang/tool-kit/tui-kit
scripts/      # setup and verification scripts
  test.sh     # build, vet, and test each Go module
docs/         # Git hook documentation
.githooks/    # tracked Git hook entry points
.github/      # PR, issue, and CI configuration
```

Root files:

- `README.md`: Korean source README.
- `README.en.md`: English translation; keep it aligned with `README.md`.
- `CONTRIBUTING.md`: Korean source contribution guide.
- `CONTRIBUTING.en.md`: English contribution guide translation.
- `SECURITY.md`: Korean source security reporting policy.
- `SECURITY.en.md`: English security reporting policy translation.
- `LICENSE`: MIT license.
- `go.work`: local multi-module development workspace.
- `mise.toml` and `mise.lock`: tool requirements and resolved versions.
- `.gitattributes`: line-ending and binary normalization.
- `.pre-commit-config.yaml`: check list and hook stages.
- `.markdownlint-cli2.jsonc`: project Markdown lint settings.

## Code Style

Keep APIs small, explicit, and tool-agnostic.

```go
type Runner interface {
 Run(ctx context.Context, spec CommandSpec) ([]byte, error)
 Stream(ctx context.Context, spec CommandSpec) (<-chan Line, error)
}
```

- Add shared Bubble Tea/Bubbles adapters or reusable models to `tui-kit` before consumers import those libraries directly.
- Keep command execution behind `run-kit.Runner` when behavior needs tests.
- Use English for code identifiers, package docs, CLI-facing API names, and commit messages.
- Keep README source in Korean and maintain `README.en.md` for public surface docs.
- Comments: default to none. First remove the need for a comment with a better name, an extraction, or a type. Use comments only to explain the remaining _why_ (intent, invariant, hazard, rejected alternative, non-obvious constraint). Never restate code, narrate steps ("now validate X"), leave commented-out code, or add section banners. Safety-critical invariants (security, concurrency, external-bug workarounds) MUST be commented. Write code comments in English.
- Public API uses the language's doc-comment (docstring/JSDoc/Go doc) for the caller contract; inline comments carry the _why_ for maintainers.
- Don't put external tracker IDs, issue numbers, or ADR IDs in code comments. Put the reason inline; traceability belongs in commits, PRs, and docs.

## Testing

- Each module keeps unit tests beside its package.
- Use fake runners for process execution behavior.
- Tests must not require device, emulator, network service, or host-specific state.
- GitHub Actions runs `./scripts/test.sh` in the `ci` job. Keep the Go checks in that script so the workflow and the full local checks use the same commands.

## Git Workflow

Use GitHub-flow, Conventional Commits, squash merge by default, and SemVer module tags.

- Default branch: `main`.
- **MUST: never edit or commit directly on `main`.** Create a `<type>/<summary>` work branch (`git switch -c <type>/<summary>`) before the first change, then land it via PR (squash). Every agent must follow this rule. If you are already on `main` with uncommitted changes, branch first. `git switch -c` carries the working changes onto the new branch.
- Work branches: `<type>/<issue#>-<kebab-summary>`; issue number may be omitted.
- Commit format: `<type>(<scope>): <subject>`.
- Types: `feat fix docs refactor test chore build ci perf style revert`.
- Breaking changes: `feat!:` or `BREAKING CHANGE:`.
- PR merge default: squash merge.
- Rebase personal work branches on the latest `main`. Don't rewrite shared branch history.
- GitHub repo settings: default branch `main`, squash merge enabled by default, delete head branches after merge.
- Branch protection: no direct push or force push to `main`; the required GitHub Actions check is `ci`.
- Module tags: `cli-kit/vX.Y.Z`, `run-kit/vX.Y.Z`, `tui-kit/vX.Y.Z`.
- Release candidates: `<module>/vX.Y.Z-rc.N`; final release tags the same commit as `<module>/vX.Y.Z`.
- Backports, if ever needed, use `cherry-pick -x` onto a maintenance branch.
- PR titles use Conventional Commit format. Public API or usage changes must update `README.md` and `README.en.md`.

## Boundaries

- **Always:** keep public API docs and tests aligned with code changes.
- **Always:** keep root and module README translations aligned when public behavior changes.
- **Always:** keep the full check list in `.pre-commit-config.yaml`. Run it through `scripts/ci.sh` before merging.
- **Ask first:** module path changes, dependency upgrades, toolchain pin changes, file or directory moves.
- **Ask first:** repo initialization, commit, push, tag publishing, or release publishing.
- **Never:** commit secrets, `.env` values, generated build caches, or machine-local state.
- **Never:** add tests that require real devices, emulators, external services, or private host configuration.
- **Never:** run public PR jobs on self-hosted runners.
