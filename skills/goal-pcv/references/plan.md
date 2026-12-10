# Plan

Plan in the main loop, read-only until the full-lane approval gate. Use the loaded Ponytail skill to select the smallest complete design; put simplification choices in Context or Plan and skipped work or remaining risks in Risks.

1. Discover repository guides with `rg --files --hidden -g '!\.git' -g 'AGENTS.md' -g 'CLAUDE.md' -g 'CONTRIBUTING*' -g '.cursorrules'`. Read root and nearest applicable guides for every directory to change, and the language, framework, and workflow skills those guides require. Light lane stays with root and nearest guides unless a pointer requires more.
2. Read the task's linked issue from its issue tracker, such as Linear or Jira, and design documents when available. Use available integrations or supplied links, without assuming a particular tracker. Ground each planned path, symbol, and type in files actually read; cite current `path:line` locations.
3. Before nontrivial new logic, search for existing repository helpers or installed dependencies and name the reuse. Isolate a genuinely necessary new dependency as an approval item. Account for incompatible contracts, migrations, rollout, cleanup, triggered code generation, and generated outputs.
4. Discover verification skills and documented test journeys in the target repository. When the touched product area has one, name it under Validation. Use available capture tools when useful for requested visual evidence. Language conventions come through AGENTS.md discovery. Skills that require explicit user invocation remain opt-in.
5. Stop expanding discovery around 30 tool calls; record incompletely explored areas under Risks rather than guessing.

Write these sections; light plans may be short but must retain acceptance criteria and validation:

## Task
Goal and explicit boundaries.

## Applicable guides
Every governing guide's exact path and constraints affecting this task, including required skills.

## Context
Key files and symbols as `path:line`, why they matter, selected reuse, and any dependency proposal.

## Plan
Numbered steps with files, intended changes, applicable conventions, and checkable completion conditions. Keep the tree working at useful checkpoints.

## Validation
Exact commands from the repository's AGENTS.md and configuration, targeted first, then broader within touched languages and packages. Include lint for every touched language, a distinct build when present, required tests, and triggered code generation. A TypeScript-only change runs no Python checks. Name relevant verification skills or journeys and the evidence to retain for the PR. Identify dependency or credential requirements.

## Acceptance criteria
Falsifiable bullets covering observable behavior, required tests, removed callers, generated outputs, and migrations where applicable.

## Risks
Each ambiguity or likely failure with one recommended resolution; leave open only questions requiring user input.
