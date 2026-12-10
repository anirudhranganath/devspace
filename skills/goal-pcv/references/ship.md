# Ship

For light lane, after verifier PASS and before any commit or push, run the repository's check-only lint for every touched language on the exact tree. Require actual passing output. A code failure returns to direct fixes, relevant validation, and a fresh verifier; then repeat lint. If lint rewrites files, inspect the changes, rerun relevant validation and fresh verification, then repeat the check-only gate. Missing tooling or credentials blocks shipping. Any subsequent tree change invalidates the result.

After PASS and any required lint gate, follow the session's authorization and the current repository's shipping conventions. Discover an applicable shipping skill through that repository's guides and documented skill locations; it may be named `ship`, `create-pr`, or something else. Read and follow it for title, issue linking, PR body, and evidence conventions. If repository guides require a skill that is missing or unreadable, report a blocker rather than bypassing it.

When the repository does not provide or require a shipping skill, use Git and authenticated `gh` to commit on the current task branch, push that branch, and open a draft PR against the repository's configured base branch. Use the existing Git identity; missing identity or authentication is a blocker. Preserve unrelated edits, include only task files, and do not rename a branch without user authorization. Follow any host-app requirements for linking the PR. Apply these conventions unless the repository requires another format:

- Include known issue-tracker and design-doc URLs as full links. Preserve existing human-written PR text. Do not invent missing links or block light lane for their absence.
- Keep the agent-written portion of the PR description current using the task, plan, implementation report, and final diff. Explain what changed, why, and reviewer implications in plain English; distill the report. Add a before/after table, small Mermaid diagram, example, or reading order when useful.
- Embed evidence from relevant verification skills and journeys following repository conventions. Claim only observed validation; call agent-run journeys “agent-verified” and never imply human testing.

Return the PR URL. Once it exists, subsequent fixes are new commits only; never amend or force-push. The PR stays draft. Full lane proceeds to PR review; light lane writes the final report.
