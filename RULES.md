# Work Item Rules

These rules apply to all work items in this repository.

## Cross-Repo Context

- Mill core codebase is located at `../qpointz`.
- For Mill architecture context, consult `../qpointz/docs/design`.
- When example behavior depends on Mill internals, reference those design docs before finalizing scope/acceptance criteria.

## Examples Backlog Policy

- Track examples as backlog items in `BACKLOG.md`.
- Use one backlog item per example (`E-<n>`).
- Number examples sequentially in definition order as `Example #001`, `Example #002`, and so on.
- Always maintain a stable example ID (`Example #NNN`) once assigned.
- Never reuse, renumber, or recycle an existing example ID, even if an item is cancelled.
- Use one GitLab issue per example (no umbrella issue for multiple examples).
- Keep each example minimal and runnable end-to-end.
- Every backlog item must reference its GitLab issue in `Source` (for example `qpointz/examples#12`).
- Root `README.md` must include a list of all examples with a short description for each.

## Labels (Minimal Set)

- Use only these labels on example issues:
  - `python` (`#3572A5`)
  - `java` (`#B07219`)
  - `embedded` (`#6F42C1`)
  - `database` (`#0E8A16`) for external DB connectivity examples
- Apply only relevant labels; avoid extra taxonomy labels.

## Branching

- Use a dedicated branch per work item.
- Rebase on the target integration branch before merge.
- Do not commit directly to the integration branch.

## Commits

- Keep commits focused and minimal.
- Prefer one logical commit per work item.
- Use bracketed commit prefixes: `[feat]`, `[fix]`, `[docs]`, `[refactor]`, `[wip]`.

## Completion

- When a work item is complete, move it to milestone completed status.
- Update `BACKLOG.md` status for related items.
- Keep `BACKLOG.md` and GitLab issue labels/status aligned.
