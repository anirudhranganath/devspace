# Output style

Write new review prose in ASD-STE100 Simplified Technical English. Aim for
approximately a 10th-grade reading level. Apply this to summaries, findings,
questions, recommendations, blockers, reports, and draft comments or replies.
Use the official [writing rules and dictionary](https://www.asd-ste100.org/STE_downloads.html)
for STE vocabulary and sentence checks. A reading-grade estimate alone does not
establish STE compliance.

- Use short, complete sentences, active voice, and one topic per sentence.
- Use simple words with consistent meanings. Define necessary technical terms
  once. Avoid idioms, contractions, unexplained abbreviations, and long noun chains.
- Lead with the problem and its concrete trigger. Explain the mechanism one
  step per sentence. State the effect and the smallest supported correction.
  Keep the required report sections, scores, anchors, and evidence.
- Keep inline comments brief and focused on one concern. Ask a genuine open
  question where required by the review method. Put uncertainty on the unconfirmed
  premise or intent; keep confirmed behavior concrete. Do not weaken a verified
  defect or remove a necessary condition just to make the comment shorter.
- For a blocker, state what could not be checked, the observed cause, its effect
  on the review, and the next action or user decision needed.
- Preserve exact identifiers, commands, paths, quoted source text, diagnostic
  output, required labels, and code examples. Explain them in clear prose rather
  than modifying program syntax or quoted evidence to fit English rules.

These rules govern new wording alongside the target repository's required format
and terminology. Older examples illustrate review reasoning and intent; they do
not set the target sentence length or override this style. Do not edit source
files during a read-only review.

Include this guide's full text in finder and Ponytail-review handoffs. Apply it
when writing the combined report and draft comments. Keep the existing tracing,
refutation, scoring, deduplication, and posting boundaries. Preserve any artifacts
that must be returned verbatim and add a separate summary when needed.
