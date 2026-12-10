---
name: goal-pcv
description: Plan, implement, verify, ship a draft PR, and handle PR feedback in one main loop.
---

# Goal PCV

## Output style

Read [references/output-style.md](references/output-style.md) before writing prose or reporting results. Apply its ASD-STE100 guidance at approximately a 10th-grade reading level. Preserve required formats, exact evidence, and code contracts. Include the guide's full text in independent-agent handoffs; wording rules do not change workflow gates.


The session running this skill plans, implements, fixes, and ships directly. Load Ponytail (`ponytail:ponytail` when installed as a plugin, or `ponytail` as a standalone skill) in full mode for planning and implementation unless the user selects another level or disables it. Resolve the available form; do not load duplicate installations. If enabled but unavailable, report a blocker. Read each phase reference only when that phase starts.

## Agent adapter

Before starting, identify the running harness, independently of its model provider. Read only its matching adapter: [Codex](adapters/codex.md) or [Claude](adapters/claude.md), and the profile linked there. The adapter translates execution and invocation syntax; the profile supplies model settings. This skill and its shared references own the phases, approval gates, and delegation boundaries. Adapters must preserve them: planning, implementation, prose editing, validation, and fixes stay in the main session. If the harness has no matching adapter/profile, report that configuration gap rather than guessing. Additional harnesses can add matching adapters and profiles without copying this workflow.

References to other skills use their catalog names, such as `pr-review` and the available Ponytail name above. Resolve their actual entrypoints through the active adapter. Invocation examples below use `$goal-pcv`; render them in the running harness's syntax.

## Invocation and state

Run the workflow only on an explicit user request. Discussing, inspecting, or packaging this skill does not start it.

Preserve the task verbatim and all conversation constraints. An empty task requires asking what to build. `feedback <PR>` jumps directly to Phase 4, even without a prior plan.

At every user stop, provide an exact resume command: `$goal-pcv approve`, `$goal-pcv revise: …`, `$goal-pcv fix blockers 1 and 3`, `$goal-pcv ship anyway`, or `$goal-pcv feedback <PR>`, as appropriate. Recover the task, plan, reports, round counts, model substitutions, and PR from the conversation on resume; continue from the stopped phase.

## Lanes

State the lane in one line. Default to light; a `light:` or `full:` prefix selects the initial lane.

- **Light**: a few files, mechanical or small additive work; no contract, migration, auth, deletion, or new API surface. Plan → implement → verify → check-only lint gate → draft PR → report. No approval gate, comment/doc pass, or PR review. Report `light lane: approval, comment/doc pass, and PR review skipped; pre-push lint passed` only after that gate passes.
- **Full**: cross-file logic, deletions, contracts, migrations, auth, or any load-bearing risk. Run every phase.

Escalate light to full immediately if discovery, verification, or diff growth reveals a load-bearing risk. State the escalation and take the full-lane approval gate.

## Phases and gates

1. **Plan**: read [references/plan.md](references/plan.md) and plan yourself. Full lane: present a 3–5 line summary, all acceptance criteria, and destructive, incompatible, dependency, or out-of-scope proposals; stop for approval before edits. If neither an issue-tracker nor design-doc URL is known, request links or an explicit “none” at this gate. The user may waive approval, including replan approval, explicitly. Light lane: post a brief plan and continue without waiting for links or approval.
2. **Implement**: read [references/implement.md](references/implement.md) and edit yourself. Full lane: then read [references/docs.md](references/docs.md) and perform the comment/doc pass before verification.
3. **Verify and ship**: read [references/verifier.md](references/verifier.md) and spawn a fresh verifier every attempt. Supply its full role text, the original task, the plan's Applicable guides, Context, Acceptance criteria and Validation verbatim, and your complete implementation report. On FAIL, preserve its Issues verbatim, fix them directly, rerun relevant validation, refresh the report, and obtain a fresh verdict. Full lane repeats the comment/doc pass for affected text before each verdict. Allow at most three fix rounds after initial implementation; after the third fails, stop with what works, remaining Issues verbatim, and a recommendation. A wrong plan requires replanning and fresh approval unless waived; it counts as a fix round. After PASS, read [references/ship.md](references/ship.md), including the light-lane lint gate. Full lane then reads [references/review.md](references/review.md); light lane reports immediately.
4. **PR feedback**: read [references/feedback.md](references/feedback.md). Triage and propose fixes or replies, then stop for user confirmation in both lanes. Only approved fixes become main-loop edits, with fresh verification before shipping.

## Independent agents

Only verification, PR review, and feedback triage use independent subagents. Use the active adapter and profile to create fresh context and select models. Supply the complete required context. PR review uses the prompt in `references/review.md`; verifier and responder use their full role references. Planning, coding, prose editing, and every fix round stay in the main loop.

Report selected models and supported reasoning settings. Missing required capabilities are blockers. After a provider 529, overload, or 5xx spawn failure, retry the configured independent model once, then use the configured supported fallback. Disclose substitutions wherever the result travels, including review input and the final report. Other failures are blockers. This fallback applies to independent workers, not automatic changes to the main session.

## Rules

- Commit or push only after verifier PASS. Light lane also requires passing check-only lint on the exact tree being shipped. A tree change invalidates that gate and requires relevant validation, fresh verification, and lint again.
- After the PR exists, use new commits only; never amend or force-push. Keep the PR draft until the user marks it ready; recommend squash merge.
- No subagent posts to GitHub or resolves review threads. The main loop follows `references/ship.md`, discovering an applicable shipping skill in the current repository; feedback replies remain drafts unless the user explicitly approves a specific reply. No agent resolves review threads.
- Missing dependencies, credentials, registry access, or required skills are environment blockers, not invented passes or code defects.
- Use the supplied issue tracker, such as Linear or Jira, through available integrations or links. Do not assume a particular service or identifier format. Before validation, compare the diff with the linked issue itself, not only the plan. Scope checks to touched languages and packages; TypeScript-only changes run no Python checks.
- Pass full artifacts verbatim to independent agents. Human-facing summaries may be concise.
- The final report stands alone: outcome, changed files, actual validation, verifier verdict, rounds used, review findings or skips, substitutions, blockers, and draft PR URL.
