# PR review

Include the full [output-style.md](output-style.md) text in the reviewer handoff. Use it for new blocker summaries and recommendations while preserving returned findings verbatim.

Full lane after the draft PR exists. The user may skip this stage with `skip gate`, `skip review`, or `skip pr-review`. Record any skip. If no `pr-review` skill is available, record that skip too.

Spawn a fresh independent agent under the entrypoint's model and fallback rules. Give it only the draft PR URL, any verifier model substitution disclosure, the full output-style.md text, and this instruction: “Invoke `$pr-review` on <draft PR URL>. Follow it fully, return the report verbatim, and post nothing.” Do not supply the plan, implementation report, or prior conclusions.

`pr-review` includes the installed Ponytail review skill as a required review pass. Its findings go through the same refutation, scoring, and deduplication before entering the single review report. A missing or failed Ponytail pass is a dependency blocker, not a no-defects verdict. Keep this within the existing PR review stage; light lane still skips that stage.

- **No defects**: GO. Write the final report; keep the PR draft.
- **Candidate blockers**: stop. Show every blocker verbatim, including file, line, defect, and evidence. Include advisory items separately and recommend fix, ship anyway, or drop for each. Take no fix action until the user decides. End with an exact resume command, such as `$goal-pcv fix blockers 1 and 3` or `$goal-pcv ship anyway`.
- **Approved fixes**: edit directly, run relevant validation and the full-lane comment/doc pass, refresh the report, and get a fresh verifier PASS using the normal fix-round bound. Ship a new commit and update the agent PR description, then rerun this review. Further blockers require another user decision.
- **Ship anyway**: leave the draft PR as it stands and report the unresolved findings and user's decision.

This stage applies to initial shipping and user-approved review fixes, not later Phase 4 feedback.
