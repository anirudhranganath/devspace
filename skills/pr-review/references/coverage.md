# Coverage sweep detail

The check behind each §2 trigger, and the full form of the acceptance-criteria walk. Open this for the triggers the diff actually hits — not front to back.

## The triggers

| When the diff… | Check |
|---|---|
| **deletes or narrows lines** | what invariant each deleted line enforced, and where it is re-established: guards, error paths, validation, org scoping, transaction boundaries |
| **removes a symbol, route, or flag** | every language and surface, not just the one being changed — Go, Python, CLI, helm, docs, e2e |
| **adds policy or logic files** | whether the new logic is actually covered. If a coverage bot already commented per-file numbers, read them — recomputing LOC ratios is slower and less accurate than what is already on the PR. Absent that, compare new test LOC against new source LOC by directory. A 400-line policy file with no test file is a finding even when overall coverage rises |
| **adds an enum value or widens a union** | rolling-deploy compatibility — can an old pod read a value its code rejects? — plus exhaustiveness holes and runtime lookups the type checker will not catch |
| **adds a default, fallback, or mount** | what happens when the operator forgets to set it. A default that parses and boots defers detection to first use; prefer an obviously-invalid sentinel or a boot guard. Permissive-by-default in a customer-controlled deployment is a standing question |
| **states a rule that already exists elsewhere** | whether the copies already disagree — capability predicates vs command guards, client vs server validation |
| **claims something in its description** | that the diff agrees. "Schema unchanged" next to a new migration changes how someone reviews and deploys |
| **touches a repo with `CLAUDE.md` / `AGENTS.md`** | violations you can quote rule-and-line for. Nothing weaker |
| **compares or assigns a bare literal** | whether the compiler would catch a typo. A literal tested against a string-literal union is **not** a magic string — TypeScript rejects `"pasword"`, the union is already the source of truth, and asking for an enum just duplicates it. It is magic when the surrounding type is plain `string`: record and cache keys, env var names, event names crossing a wire or queue, values written into raw SQL, header names, `switch` over an untyped string. There a typo compiles and silently takes the wrong branch. Check the declared type before calling it magic — that is a ten-second refutation |
| **hardcodes an operational number** | retry counts, timeouts, batch sizes, page limits. Ask whether it belongs in config: the tell is whether anyone would want to change it during an incident without a deploy |
| **depends on ambient semantics** | database `now()`, server clock, timezone, locale, collation. What the value means depends on where it runs, the diff almost never says, and the default is usually right by luck rather than by decision |
| **adds telemetry** | whether each new Sentry capture or log line is actionable. A warning nobody can act on trains people to ignore the ones they can, so new noise is a real cost even though nothing breaks |
| **puts new logic somewhere new** | whether it sits in the layer that already owns the concept. Two shapes: feature-specific logic landing in a shared or generic module, and a helper defined beside its one caller when a canonical home exists. `AGENTS.md` carries the repo map — read it before proposing a move, because "wrong place" is only a finding when you can name the right one |
| **adds or widens an interface** | what the caller must know to use it correctly. A parameter that only makes sense once you have read the implementation, a returned row shape that pins callers to the storage layer, cleanup the caller has to remember — each is a leak. Say it as the knowledge the caller should not need, never as "leaky abstraction" |
| **adds a helper, validator, or mapper** | whether one already exists. Grep the canonical location before flagging it: a near-duplicate is a real finding and a wrongly-claimed one is embarrassing, and the two are indistinguishable until you search. Two copies of a rule that can drift apart are worse than two that cannot |
| **touches authorization or data access** | who the query is scoped to, and where that scoping is enforced. Org or tenant filters dropped from a `WHERE`, a check moved from the server to the client, a capability read from a request instead of the session, a new query path that skips the service method everyone else goes through. A permission rule duplicated outside its canonical home is a defect rather than a nit, because the copies drift and only one of them gets fixed |

## Against the linked issue

When §0 pulled a tracker issue, walk its acceptance criteria one bullet at a time. Each sorts into one of four verdicts, and only one of them is a finding:

- **Met** — nothing to say.
- **Met differently** — the stated outcome holds by another mechanism. Not a finding. Acceptance criteria constrain the result, not the implementation, unless the issue named the mechanism deliberately.
- **Absent** — subject to rule zero like anything else. "AC 4 isn't implemented" is a hypothesis until you have grepped for it and read the tests. A criterion you failed to find is not the same as one the PR fails to satisfy, and the two are indistinguishable from a first read of the diff.
- **Superseded** — a thread, a later issue comment, or the PR description says the criterion changed. Say so plainly and move on. An issue records intent at the time it was written and goes stale exactly like a code comment, so it is evidence about the goal, never proof about the code.

Then check the other direction: a PR doing substantially more than its issue asked is worth one question about scope, since the extra work is the part nobody specified and nobody is expecting to review.

**Run your own candidates past the issue's non-goals before drafting anything.** An issue that says "successes only — do not add failure events for permission denial or rate limits" has already answered the reviewer who asks why failures aren't audited. That is a decision to disagree with in the issue if you must, never a defect in the PR.
