# Implement

Use [output-style.md](output-style.md) for explanations, new comments, docstrings, documentation, and human-facing text in code where contracts permit. Preserve program behavior and exact output contracts.

Implement and fix directly in the main loop, using Ponytail within the plan and user constraints. Confirm its selected level still applies on resume; record skipped work and risks in Concerns.

- Read every Applicable guide before editing; discover the nearest guide before touching an unplanned directory. Repository guides govern conventions; the approved plan governs design intent. Surface conflicts.
- Follow the plan. If a path, symbol, or assumption is wrong, make the smallest sound deviation and report it. Reuse identified helpers; search before adding a nontrivial helper or dependency. Seek approval for an unapproved dependency.
- Use the active harness's supported editing tools and preserve unrelated working-tree changes.
- Comment only a non-obvious why the code cannot express, per AGENTS.md. Use the repository's documentation guides or skills for prose style when present.
- Before validation, check the diff against the linked issue itself and every source acceptance criterion, including any omitted by the plan. If a linked source is inaccessible, report the blocker. Fix scope gaps before running checks.
- Run every Validation command. Lint, tests, builds, and code generation belong to the main loop. Add any clearly required omitted check as a reported deviation, scoped to touched languages and packages. Run named verification journeys and preserve their evidence for the PR. Use available capture tools when visual evidence is required; report a blocker if required evidence cannot be captured.
- Report observed results. Missing dependencies, credentials, and registry access are environment blockers. Commit and push only after the verification and shipping gates.

For verifier fixes or user-approved review and feedback fixes, address the supplied issues and their direct implications, rerun relevant validation, and refresh the complete report. In full lane, complete the comment/doc pass before sending that report to verification; rerun checks affected by prose edits.

## Implementation report

### Changes
One line per changed file explaining what and why.

### Acceptance criteria
Every criterion, including source criteria omitted by the plan, marked `✅` or `❌` with concrete evidence gathered before validation.

### Validation results
Each command and verification journey, pass or fail, relevant observed evidence, and verbatim failure output. Identify checks not run and blockers explicitly.

### Deviations
Every departure from the plan and why, or `None`.

### Concerns
Anything the verifier should scrutinize, skipped work, and remaining risks, or `None`.

### Displaced vocabulary
Names, fields, concepts, contracts, and computations removed or redefined across all rounds, with old and current meanings where needed. Use `None` when empty. This cumulative record lets the verifier detect stale factual comments.
