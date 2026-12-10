# Comment craft

Apply [output-style.md](output-style.md) to new review prose. Preserve this reference's required evidence, comment intent, and report fields. Older examples illustrate reasoning, not the target sentence length or vocabulary.

The voice detail behind §3. Read this when drafting a comment that has to explain a mechanism, or when a draft feels off and you cannot name why.

## The voice

Invite correction while keeping the traced mechanism concrete. This applies even to well-supported findings; uncertainty belongs on the reading or intent, rather than every step of the mechanism.

Hypothetical example:

> I might be misreading the retry path, but the second attempt appears to drop the request's idempotency key. If the first attempt succeeded before its response timed out, the retry could create the item twice. Is the server deduplicating these requests another way?

- **Open on the genuine uncertainty.** Identify the specific part of the trace the author could correct.
- **Gate the consequence on the trace holding.** State the triggering condition before the outcome.
- **Ask about intent at the end.** Invite context rather than demand agreement.
- **Keep the mechanism concrete.** Use exact names from the reviewed code where they help the author check the claim.
- **Say which branch you did not verify.** Separate confirmed behavior from an unresolved dependency or runtime assumption.

## When the finding needs a mechanism explained

Some findings can't lean on the diff — the reader has to follow a trace across two places. Same voice, plus:

- **One step per sentence.** A trace chained through one clause pile-up makes the reader hold four things at once to reach the point. It passes a length check and is still unreadable.
- **Show the instance; do not describe the difference.** `package/index.js` versus `index.js` lands on sight. "Rooted differently" makes the reader reconstruct what you already worked out.
- **Plain nouns beat symbol names for the narration.** "The evidence path" carries the meaning; naming `loadPackage` mid-sentence reads as proof-of-work and costs a lookup. Keep exact names for the things the author must check.
- **End with what would settle it.** "Worth confirming against an npm chain before merge" is actionable. A closing question should ask about intent, not fish for reassurance.

## Rules

1. **Anchor on the evidence; do not describe it.** Guard removed → comment on the red lines. Branch is wrong → anchor on that branch.
2. **Ask the question you actually have.** Not one whose answer you already know.
3. **Hedge the reading, not the finding.** "I might be misreading how X flows" is about your trace and is welcome; "I'm new to this codebase, so this may be nothing" is about your standing and just discounts the comment in advance. Point the uncertainty at a specific step the author can check, never at yourself.
4. **No preamble, headers, tables, or lists** in an inline comment. Structure belongs in the top-level review body.
5. **One thread, one concern.** PR-scope issues (test coverage, stale description) go in the top-level conversation, not inline, where they get buried.
6. **Lead with what is right — once, briefly, and only when true.** Forced praise is noise.
7. **Pick one answer.** When you recommend a placement, a name, or a structure, name the one you would take and the precedent it follows — never a menu of three. A list of options moves the decision back to the author with extra work attached, and reads as unwillingness to commit. One recommendation is still easy to decline.
8. **Offer the fix as a suggestion** when there may be a legitimate reason the author chose otherwise (an architectural boundary, a follow-up ticket).

## Anti-patterns

| Failure | What it sounds like |
|---|---|
| **Socratic** | "Most `ok` returns here carry an `update`, but this one doesn't. What happens downstream?" — you know exactly what happens; this reads as a quiz and lands as passive-aggressive |
| **Self-discounting** | "Still getting my bearings, so ignore me if this is off…" — hedges your standing rather than a step in the trace, and tells the author to weigh the comment less |
| **Fog** | Hedges spread through the mechanism too: "it seems like this might possibly not get the values". The middle of the comment must stay concrete or there is nothing to check |
| **Essay** | Any inline comment over ~4 sentences, or with headers |
| **Compression** | A full trace packed into one clause chain — short enough to pass the length rule, still unreadable. Break it into one step per sentence |
| **Verdict, no question** | "This is a bug." — leaves no room for the author's context |

These are separate failures. A comment can be simultaneously too long, foggy, and leading — and the fix for one is not the fix for another: breaking up a clause chain does not make an assertion open, and adding a hedge does not make a pile-up readable.
