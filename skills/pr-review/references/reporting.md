# Scoring and the defect audit trail

Apply [output-style.md](output-style.md) to new review prose. Preserve this reference's required evidence, comment intent, and report fields. Older examples illustrate reasoning, not the target sentence length or vocabulary.

The detail behind §4's two-line summary. Read this when writing up findings.

## Anchoring the two scores

Refutation (§1) decides whether a finding is *real*. Scoring decides whether it is *worth saying*. A finding can pass the first and fail the second, and reporting it anyway is how a credible review turns into noise.

**Confidence (0–1)** — the probability you are right, after refutation. Anchor it to what you actually verified: traced through every caller and reproduced is high; reasoned from one read of the diff is low. Not "how strongly do I feel about this" but "if the author pushes back, how likely am I to be correct."

**Severity (0–1)** — the cost if it is real. Anchor to consequence: data loss, a security hole, a broken production path is high; a slower query or an awkward name is low. This is the defect's impact, not the effort to fix it.

**Drop anything below 0.4 on either axis — for defect claims.** The two gates are independent because they catch different noise: a confident triviality asserted as a defect (0.9 / 0.2) wastes the author's attention, and a serious hunch (0.3 / 0.9) is the one that gets you argued with in the thread. The second is far more tempting — high stakes make a weak trace feel worth airing. It isn't.

**Questions are gated differently.** §4 ambiguities and §5 callouts keep the confidence floor and lose the severity one. Their value is not blast radius: "is there an enum for this?" and "should this retry count be config?" are worth asking precisely because they are cheap, obvious on sight, and cost the author one line to answer. Running them through a defect's severity bar zeroes out the whole category and leaves a review that only ever speaks when something is on fire. Score them, print the scores, and let a low severity mean *this is a question, not an alarm* rather than *this gets deleted*.

## What must be true for it to matter

A third axis, and neither score covers it. Confidence asks whether you are right about the code; severity asks what it costs if it fires. Reachability asks whether the triggering condition occurs at all in the deployment being reviewed.

A finding can pass both gates and still be dead. An upgrade-path bug is unreachable when nothing has been installed yet; a rolling-deploy incompatibility cannot fire in a single-replica install; a migration hazard needs rows that no customer has. Check that the triggering conditions are reachable before reporting the finding.

So state the precondition as one clause before the severity — *only affects existing installs*, *only when the operator omits the flag*. Writing it down kills some of your own findings before the author has to, and that is the cheapest place for them to die. When you cannot name the condition, you have not finished tracing: a finding whose trigger you cannot describe is one you have not actually reached.

Print the scores with each finding — `(confidence 0.7, severity 0.8)` — so a reader can disagree with your calibration and not just your conclusion.

These digits are a forced ranking, not a measurement. Self-assessed probability is poorly calibrated, and writing 0.7 does not make it 0.7. The value is in having to commit to a number and discard what fails, not in the precision of the number.

## Every defect carries its own audit trail

A defect entry is not finished until someone can check it without redoing your work.

### Behaviour before and after

The delta *is* the finding, so name both halves:

Hypothetical example:

> Previously the related record was removed inside the transaction; now cleanup runs after commit, so a cleanup failure can leave an orphaned record.

When the diff introduces a defect outright rather than changing behaviour, "before" is *this path did not exist* — say that plainly instead of inventing a prior behaviour. Writing both halves is also the cheapest way to catch yourself describing pre-existing behaviour as a regression, which the PR-introduced label already warns about.

### How the reader checks it

Strongest form the finding allows:

1. **A command that shows it** — a test to run, a query, a `git` invocation, a repro script. Best, because it settles the question without trusting you.
2. **Two specific places to compare** — `file:line` here against `file:line` there, and what differs between them. Exact locations, never "trace the callers."
   **When the claim is that two things are equivalent, quote both.** Two queries said to return the same rows, two guards said to enforce the same rule, an old call path and its replacement — paste them side by side rather than asserting the equivalence. Equivalence is where reviews get embarrassed: the two lookups differ by an org filter, a `LIMIT`, a join that drops nulls. Quoting forces you to actually compare them, and it hands the author the comparison instead of your conclusion about it.
3. **The reasoning alone**, when nothing executable exists — and then say outright that it is unverified. That admission is what your confidence score is already reporting; making it explicit costs nothing and buys the reader calibration.

A finding with none of the three is not ready to report. An unfalsifiable claim is precisely the one that costs you the thread, and it should have scored below the confidence threshold before reaching this point.

### Checking the line numbers

A citation is the reader's entry point, so a wrong one discredits the finding before they reach the argument — and it is the cheapest error to catch.

Resolve every number against `headRefOid`, the head commit captured in §0, not against whatever the working tree happens to be on:

```
git show <head-sha>:<path> | sed -n '<line>p'
```

If the commit was never fetched, `gh pr diff <n>` alone does not give you file content — either `git fetch origin pull/<n>/head` first, or read it over the API:

```
gh api "repos/O/R/contents/<path>?ref=<head-sha>" --jq .content | base64 -d | sed -n '<line>p'
```

Print the line and compare it to what you wrote. If it is not the code you are describing, the citation is wrong even when the finding is right.

Three recurring causes:

- **A local checkout on a different commit.** Line numbers read from `main`, from an earlier push, or from a dirty tree. This is the most common by a wide margin, and re-reading the same wrong file confirms nothing.
- **Reading the wrong side of the hunk.** In `@@ -a,b +c,d @@`, `a` counts the base file and `c` counts the head file. New and context lines are numbered from `c`; only deleted lines live in the `a` range. Mixing them lands the citation a few lines off — close enough to look plausible, far enough to be wrong.
- **A stale diff.** The author pushed while you were reviewing. Re-resolve against the current head before reporting, and say which SHA you reviewed so a later drift is visible rather than confusing.

For a range, verify the first and last line rather than the whole span. For a deleted line, the only number that exists is the base-file one — cite it as such, and say the anchor belongs on the left side of the diff.
