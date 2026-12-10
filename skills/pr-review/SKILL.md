---
name: pr-review
description: Review a pull request, branch, or current diff; trace and refute candidate defects, then draft concise review comments without posting.
---

# PR review

## Output style

Read [references/output-style.md](references/output-style.md) before writing prose or reporting results. Apply its ASD-STE100 guidance at approximately a 10th-grade reading level. Preserve required formats, exact evidence, and code contracts. Include the guide's full text in independent-agent handoffs; wording rules do not change workflow gates.


Two jobs, in order: **establish what is actually true**, then **write the shortest comment that gets it answered**. Most bad reviews fail at the first and compensate with length at the second.

## Agent adapter

Identify the running harness, independently of its model provider. Read only the matching adapter, [Codex](adapters/codex.md) or [Claude](adapters/claude.md), and the profile linked there. Shared review methods and report requirements below apply to every harness. A missing adapter/profile is a configuration gap to report rather than guess. Add adapters and profiles for other harnesses without copying the review process.

Accept a PR URL, branch, or no argument for the current diff. Resolve other named skills through the active adapter. This skill drafts review comments; invocation does not authorize posting.

---

## Pick the lane first

Before gathering anything, read the diff stat and decide which review this is. Running the full machine on a config bump is how a two-minute review takes twenty.

**Light** — few files, mechanical or additive: config, dependency bumps, copy, renames, test-only changes. One careful read of the diff. Skip the fan-out, skip the base-branch fetches, and touch only the §2 bullets the diff actually implicates. Complete the Ponytail review pass below before concluding; if nothing survives verification, say so and stop.

**Full** — logic changes, migrations, deletions, auth or permissions, multi-file service changes, anything touching money, data loss, or access control. The discipline below earns its cost here.

When torn, ask what a wrong call costs: a missed bug in a permissions change is expensive, a missed nit in a copy tweak is not. Escalate a light review the instant it turns up something real.

---

## 0. Gather

- PR given → fetch metadata and the unified diff (`gh pr view <n> --json title,body,additions,deletions,changedFiles,baseRefName,baseRefOid,headRefOid` and `gh pr diff <n>`). **Pin both SHAs and say which two you are diffing.** Every line number you cite is a claim about `headRefOid`, and a guessed base is how a review ends up describing commits the PR never made. Cross-check the changed-file list and patch addition/deletion totals against `changedFiles`/`additions`/`deletions` in the metadata. When they disagree you are not reading the diff you think you are — resolve that before reading further, not after writing findings.
- **Read other refs, never move the working tree.** `git show <sha>:<path>` for any file at any commit. Reviewing is not a reason to `checkout`, `switch`, `restore`, `stage`, or `reset` — a review that leaves the user's branch staged over something else has cost more than any finding it produced.
- Branch given → resolve that branch and the repository's configured base branch to SHAs, then review `git diff <base-sha>...<branch-sha>` without switching branches. State the merge base used.
- Nothing given → `git diff @{upstream}...HEAD`, plus `git diff HEAD` if the working tree is dirty; inspect in-scope untracked files too. If there is no upstream, use the repository's configured base branch and state it.
- **When a PR exists, read the conversation before adding to it.** Inline threads must come from GraphQL — REST's `/pulls/<n>/comments` returns a flat comment list with no resolution state, so it cannot tell you which concerns are already closed:

  ```
  gh api graphql -f query='{repository(owner:"O",name:"R"){pullRequest(number:N){reviewThreads(first:50){nodes{isResolved isOutdated path line comments(first:20){nodes{author{login} body}}}}}}}'
  ```

  Add `gh pr view <n> --json comments,reviews` for top-level review bodies and bot comments. Treat `isResolved` or `isOutdated` threads as closed unless a later commit reopened the concern. You are joining a discussion, not opening one — §1 covers not duplicating it.

  The `first:` values are page sizes, not limits on what matters. If a PR returns the full page, paginate before reading — a thread you never fetched is one you will re-raise as new, which is the failure this whole step exists to prevent.
- **Read the base-branch version of files the diff substantially rewrote or moved** — that is where diffs hide moved behavior. `gh api "repos/O/R/contents/<path>?ref=<base-sha>"` decoded from base64. Purely additive files and small edits already show their own context; fetching those is wasted budget.
- **If the PR names an issue in an issue tracker, such as Linear or Jira, read it before judging the diff.** Use supplied links and the target repository's conventions to resolve identifiers through an available integration. Read acceptance criteria and explicit non-goals. Do not assume a particular tracker, identifier format, or connected account. If linked context is inaccessible, report the gap; do not invent its requirements.
- Check CI early, but a red check is the author's loop to close — CI runs on every push, and "your tests fail" is not a review finding. Note it in one line and move on; don't debug someone's failing suite. Before attributing a red job to the PR at all, check whether the same job is red on the base branch — base branches can also have flaky or failing jobs, and "CI is broken" attributed to an innocent diff is a finding you have to walk back. Use CI only as a private signal for your own read: a test the PR *wrote* failing can point at a real correctness bug — then you comment on the bug, not the red X.
- **Green CI is not evidence** either, on a refactor that deleted tests — it may mean the assertions left, not that behavior held.

---

## Ponytail review pass

After gathering the review context in §0, invoke the installed `ponytail:ponytail-review` skill (or `ponytail-review` if that is the exposed name) once for the same review snapshot, in both light and full lanes. Read its actual entrypoint and follow it through the harness's skill mechanism; if there is no invocation tool, read and execute its instructions directly. Merely mentioning the skill does not complete this pass.

Give it the explicit PR URL or branch, pinned base/head commits or current-diff snapshot, relevant user constraints, and existing thread context. Keep the pass read-only: no edits, commits, pushes, posting, or thread resolution. Do not let its default scope select a different diff. In full lane, count it as a finder lens rather than repeating the same sweep unnecessarily.

Treat every returned finding as a candidate. Trace and refute it under §1, apply this skill's confidence/severity thresholds, and deduplicate by concern against your findings and existing threads. Integrate survivors into this skill's single final report and comment style. Ponytail's severity labels and verdict do not replace these gates or authorize shipping.

State whether the pass completed in the opening summary and put any limitations under Not verified. If the skill is missing or cannot run, report the dependency blocker and label the review incomplete; do not silently skip it or report an overall clean review. An explicit user-requested skip must be disclosed.

---

## 1. Verification discipline

**Rule zero: every finding is a hypothesis until traced. Assume the first read is wrong.**

Independent passes can share an incorrect assumption. Trace every candidate even when several passes agree.

The traps repeat: claiming a race without enumerating the writers, citing a stale comment as current behavior, attributing a line this PR didn't touch, calling a state terminal without checking the transition table, "it fails" when the payload actually egressed first, invoking a spec from memory, and taking a "fixed in `<sha>`" reply on faith. Check these failure modes explicitly when they apply.

**On a full review, read `references/verification.md` before asserting** — it is short, and it is the difference between a finding that survives the thread and one you have to walk back. Running the code beats reasoning about it when a venv or node_modules is already there; build health is not your job (§0).

### The step that pays for itself

Fan out independent finder passes (separate subagents if available, otherwise separate focused sweeps), then put **every** surviving candidate through a pass whose explicit job is to *refute* it, defaulting to REFUTED when uncertain. Give distinct lenses — correctness, removed-behavior, cross-file callers — rather than repeating one lens.

Scale the machinery to the diff. A multi-file service change or a migration earns three or four distinct lenses; a config tweak or a one-file rename earns a single careful pass. Nothing ships unrefuted, but depth tracks the weight of the claim: anything you would state as a defect gets the full adversarial treatment, a smaller callout gets one honest second look. Spending maximum rigor uniformly does not make the review better — it makes it slow enough that people stop asking for one.

The same gate applies to candidates you did not find yourself — findings handed in by a fan-out review command, a scoring agent, or a teammate. A prior pass surfacing something is not evidence; run it through refutation exactly as if you'd just thought of it. This is what lets this discipline sit downstream of any finder without inheriting its false positives.

**Convergence is not confirmation.** Several passes can agree on a nonexistent race because they share one unexamined assumption. Agreement between reviewers who reason alike is that assumption echoing.

### The thread you're already in

Existing comments are the most literal "candidate handed in by someone else" — treat them exactly so. Read each open thread to the end, replies included: the author may have already answered it, fixed it in a later commit, or explained why it stands. A concern the thread has resolved or refuted is not yours to raise again.

Value is in *not* restating what's there. Confirm an open thread by tracing it yourself — if it holds, reference it rather than echo it; if the evidence overturns it, say so plainly.

"Reference" is literal and small: name the thread, give your verdict, stop. Name it by `file:line` plus the first few words of its opening comment — never by position in a list, since "finding #1" means nothing to a reader whose list is ordered differently or who is looking at the PR instead of your report. One line, no re-derivation of an argument the thread already makes, and no draft comment. Tracing a thread and finding it correct feels like your finding by the end — it isn't, and writing it up as one is the duplication this rule exists to prevent. The tell is that you're about to explain, in your own words, something already sitting on that line.

And treat every flagged line as a hotspot: whoever found one issue there often missed its neighbor. A net-new finding *adjacent to* an existing comment is worth more than a second voice on the comment itself.

---

## 2. Coverage sweep

Correctness leads: a bug that ships outranks any amount of cleanliness. The readability and structure passes at the end are real work, but they never crowd out a defect or soften how plainly you state it — and a review that opens with style notes and buries the one bug has failed at its job.

These are triggers, not a checklist. Match them against what the diff actually does and skip the rest — a sweep that doesn't apply costs attention and buys nothing.

**`references/coverage.md` carries the check behind each trigger — open it for the ones the diff hits.** The triggers: deletes or narrows lines · removes a symbol, route, or flag · adds policy or logic files · adds an enum value or widens a union · adds a default, fallback, or mount · states a rule that already exists elsewhere · claims something in its description · touches a repo with `CLAUDE.md` / `AGENTS.md` · compares or assigns a bare literal · hardcodes an operational number · depends on ambient semantics · adds telemetry · puts new logic somewhere new · adds or widens an interface · adds a helper, validator, or mapper · touches authorization or data access.

**When you find one instance, sweep for its siblings before drafting.** These patterns repeat: the literal appears in four call sites, `now()` in three queries. One comment naming the pattern and saying it also applies elsewhere is worth more than four comments on four lines, and far more than one comment on the single instance you happened to notice. This is the opposite of "one thread, one concern" (§3) — that rule keeps separate concerns apart, this one keeps a single concern together.

### Against the linked issue

When §0 pulled an issue, walk its acceptance criteria one bullet at a time. Each sorts into **met**, **met differently**, **absent**, or **superseded** — and only *absent* is a finding, subject to rule zero like anything else. Check the reverse too: a PR doing substantially more than its issue asked earns one scope question. And run your candidates past the issue's explicit non-goals before drafting, because an issue that already ruled something out has answered the reviewer who raises it. **`references/coverage.md` has the four verdicts in full.**

Then, once correctness is settled and only if something stands out:

- **Readability, as cost not taste.** Flag code a competent reader or agent will have to reverse-engineer — a name that misleads, a function doing three things the call site can't see, a non-obvious decision with no *why* comment. The bar is concrete cost to the next maintainer. Skip whatever a formatter or linter already owns.
- **Structure, argued by cost.** Coupling, misplaced responsibility, a leaky abstraction are real findings — but name what they make harder to change, test, or reuse, never the principle. "This retry path can't be tested without a live external service" lands; "violates DIP" starts a fight and teaches nothing.
- **Proportion, on a full review.** One question, not a sweep: is the machinery proportionate to the problem? A factory with one implementation, an interface with one caller, a config surface for something nobody will tune, four files where the change is eight lines. The evidence here is something that does not exist, so refutation cannot help you — you cannot disprove the absence of a simpler version, and a refutation pass will kill every candidate. Argue it by writing that version instead: sketch the three-line alternative in the comment. If you cannot write it, you have a preference rather than a finding. Check the linked issue before raising it, since machinery that looks disproportionate to the diff is often proportionate to a constraint the issue states.

---

## 3. The comment

**Target: one to three sentences. Anchored on a diff line. One open question, or one concrete thing to confirm.**

**This skill drafts; it does not post.** The output is comment text handed back for a human to place. Posting — an inline comment, a top-level review, `gh pr comment` — is a separate step that needs explicit go-ahead, because the author and the team see it the moment it lands. When a fan-out command wants to post automatically, this skill's job ends at the draft; let the human decide when it goes out.

**Draft only for findings no thread already covers.** Before writing a single comment, match each finding against the inline threads pulled in §0 — by file and line, and by *concern*, since the same defect gets described in different words and may sit on a neighbouring line. If a thread covers it, the deliverable is a short reply to that thread, or nothing at all when the author has already answered. Never a fresh comment on the same defect. A second comment saying what the first said costs the author twice the reading, buries the net-new findings among the echoes, and makes the whole review read as automated.

The form that works:

> Was dropping this check intentional? Trying to work out whether `ensureAllowed` on the update covers the same thing.

Anchored on the deleted `-` lines, so the diff supplies the context and no written setup is needed. Hand over the anchor as `path:line` plus which side of the diff it sits on — a deleted line is only addressable on the left, at its base-file number, and a draft anchored to the wrong side is one a human cannot place without redoing your work.

Anchor on the evidence rather than describing it, and ask the question you actually have.

**Leave the author room to correct you.** Open on the real uncertainty — "I might be misreading how the values flow here, but…" — gate the consequence on it — "if I have that right…" — and close by asking whether the behaviour is intentional. The hedges belong on the trace and on intent; the mechanism between them stays concrete and checkable, because that is the part the author has to be able to disagree with. One honest opening hedge plus a closing intent question is the whole shape: stacking qualifiers past that fogs the claim rather than softening it. No headers or lists inline; one thread, one concern.

**Read `references/comment-craft.md` before drafting anything longer than the example above** — the full rules, the anti-patterns that pass a length check while still being unreadable, and a worked before/after on a comment that had to explain a mechanism.

---

## 4. Report format

**Score each of your own findings 0–1 on two axes and print both:** *confidence* (how likely you are right, given what you actually verified) and *severity* (the cost if it is real). **Drop anything below 0.4 on either** — a near-certain triviality and a serious hunch are both noise, and the second is the tempting one. Refutation decided whether a finding is real; scoring decides whether it is worth saying.

**The severity floor governs defect claims only.** A question is not a small defect, and scoring it as one deletes it — "should this retry count be configurable?" is high confidence and low blast radius, and a severity floor drops exactly the comment worth writing. For §4 and §5 the test is confidence plus whether it earns one line of the author's attention.

**Every finding names what must be true for it to matter.** One clause, before the severity: *only affects existing installs*, *only when the operator omits the flag*, *only on a rolling deploy*. Neither score covers this, and a finding can be right about the code, serious if it fires, and still dead because the world it needs does not exist. When you cannot name the condition, you have not finished tracing.

**Every defect states behaviour before and after, plus how to check it** — a command that shows it, or two exact `file:line`s to compare, or reasoning explicitly labelled unverified. A finding with none of the three is not ready to report.

**Check every `file:line` against `headRefOid` before printing it.** A citation that lands on unrelated code makes a correct finding look unverified, and it is the first thing the author checks.

`references/reporting.md` has the anchoring for both scores, the full audit-trail form, and the line-number check in detail.

1. **Two or three sentences on what the PR does**, plus one honest sentence on what is genuinely good about it. When an issue is linked, name it and say in one clause whether the diff covers its acceptance criteria — "covers all twelve", "covers all but the projection tests". Not a bullet list of criteria; the reader wants the verdict, and the gaps appear below as findings.
2. **Defects, PR-introduced and net-new** — `file:line`, behaviour before and after, the concrete trigger, the wrong outcome, and how to check it (see below). Ranked by severity, with confidence as the tiebreak, so the order matches the scores printed beside each one. Nothing that an existing thread already covers appears in this section, however severe.
3. **Existing threads, adjudicated** — one line each: which thread, and whether tracing it held, killed it, or found it already fixed at HEAD. The thread carries the argument; do not restate it here.
4. **Ambiguities and design questions** — needing the author's intent, not a fix. An acceptance criterion the diff misses belongs in §2 when the gap is functional, and here when what is unclear is whether the criterion still applies.
5. **Smaller callouts** — efficiency, duplication, conventions.
6. **"Checked and cleared"** — name what you verified as fine, especially candidates you killed. This prevents re-litigation and is what makes the rest credible.
7. **"Not verified"** — the inverse of §6, and the section it is most tempting to skip: files you reasoned about but did not read in full, and every claim about runtime behaviour you did not confirm by reading code. Name them plainly. A review that lists what it did not check is trusted on what it did, and this is what makes the confidence scores mean something rather than decorate the report.

Scores and audit trails attach to your own claims only — sections 2, 4, and 5. **§3 is never scored**: those are other people's findings you adjudicated, and putting your confidence number on someone else's comment re-litigates a thread that already carries its own argument. **§6 is never scored** either; nothing there survived as a finding.

**Re-run the §0 thread query immediately before you report.** A long review outlives the snapshot it started from: the author pushes, bots comment, someone resolves the thread you were about to confirm. Reporting against a stale fetch is how a review raises something that was answered while it ran.

Close with one line naming how many findings the threshold dropped, and nothing else about them. Silence would hide a miscalibrated bar — a review that discards eight findings every time is not being disciplined, it is being run with the wrong threshold.

Label every finding **PR-introduced** vs **pre-existing, in touched code**. Conflating them is the fastest way to lose the author.

Sections 2 and 3 do not overlap, and the split is not by severity. When the worst thing in the PR is already in someone else's thread, that belongs in §3 with the opening summary saying so — promoting it into §2 because it is the biggest problem is precisely the duplication being avoided. A review whose §2 is empty and §3 confirms four threads is a good review.

State corrections plainly when a later check overturns an earlier claim. "I had this wrong" costs nothing; it is the difference between a review that gets trusted and one that gets argued with.

If everything refutes, that is a finished review, not a failed one. "I traced X, Y, and Z and they hold" is a real, useful result; reaching for a weak finding to justify the pass is its own failure mode, distinct from the wrong-finding one below.

**Why the discipline is worth it:** a confidently wrong finding costs far more than a missed one, because you are the one who has to defend it in the thread.
