# Output style

Write new prose in ASD-STE100 Simplified Technical English. Aim for approximately
a 10th-grade reading level. Apply this to plans, updates, code explanations,
documentation, PR descriptions, reports, feedback, blockers, and draft replies.
Use the official [writing rules and dictionary](https://www.asd-ste100.org/STE_downloads.html)
for STE vocabulary and sentence checks. A reading-grade estimate alone does not
establish STE compliance.

- Use short, complete sentences, active voice, and one topic per sentence.
- Use simple words with consistent meanings. Define necessary technical terms
  once. Avoid idioms, contractions, unexplained abbreviations, and long noun chains.
- Lead with the result, problem, or required decision. Add supporting detail in
  order from high level to low level. Use tables, lists, diagrams, or code when
  they explain the information more clearly; keep required report fields intact.
- For a blocker, state what is blocked, the observed cause, its effect, and the
  next action or user decision needed. Separate confirmed facts from uncertainty.
  Keep evidence and meaningful qualifications even when a shorter report is possible.
- In code, use this style for new comments, docstrings, and human-facing text
  where the existing contract permits it. Preserve executable syntax, behavior,
  identifiers, schemas, and exact output contracts. Do not rename symbols or
  change public strings only to meet a reading-level target.
- Preserve exact commands, paths, API names, required labels, quoted source text,
  diagnostic output, and artifacts that must be passed verbatim. Explain them
  separately in clear prose rather than rewriting the evidence.

These rules govern wording alongside the target repository's required structure,
terminology, and content. Keep style edits within the task's scope; do not rewrite
unrelated code or documents. If an older reference uses a different voice or a
long example, retain its technical requirements and use this guide for new prose.

Include this guide's full text in each independent verifier, PR reviewer, and
feedback-responder handoff. They must apply it to their own reports and replies.
Keep their required formats and the main workflow's approval and validation gates.
Preserve returned artifacts when a later step requires them verbatim; add a clear
summary rather than silently editing the original findings.
