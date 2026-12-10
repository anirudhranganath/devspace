# Verification traps

The catalogue behind rule zero. These are generic failure modes for candidate findings that do not survive tracing. Read this before asserting anything on a full review; the failure modes repeat far more than they vary.

## Enumerate the writers before claiming a race

Find the *one* place the state mutates, then list every caller and check each one's own guards — status preconditions, "no active operation" flags, mode gates. "A narrower precondition spanning a network call" is a *smell*, not a bug.

A suspected race is refuted when there is no reachable concurrent writer.

## Never cite a code comment as evidence of current behavior

A comment saying enforcement will arrive later can be stale after enforcement ships. Grep for the thing the comment claims is missing.

## Check provenance before attributing

Confirm the line appears as `-` in *this* PR's diff, fetch the file at the PR's base commit, then name the commit:

```
gh api repos/O/R/pulls/<n>/commits
```

"Removed in this PR" and "already gone" produce completely different comments.

## Verify recovery paths before calling a state terminal

Check the transition table for a way out before describing a status as sticky or unrecoverable.

## For "it fails" claims, establish what crosses the wire

"Empty credential → fails" and "nothing is sent" are different findings. For example, a request can transmit its full payload before receiving a 401.

## Settle it by running when you cheaply can

With a venv or node_modules already there, executing the one case in question beats three paragraphs of reasoning that can still be wrong.

This is for behavior you're unsure of — not build health. Whether it compiles, typechecks, or lints is CI's job; re-running that here buys nothing and is the same trap as debugging someone's red check.

## Know the spec before invoking it

Don't propose HTTP 412 without recalling it is for conditional requests (`If-Match`); application-level optimistic concurrency is legitimately 409.

## When a claimed fix is in the thread

An author saying "fixed in `<sha>`" is a claim, not evidence. Confirm the commit is actually an ancestor of the PR head before treating the concern as closed:

```
git merge-base --is-ancestor <sha> <pr-head>
```

Then read the fix itself — a commit can land and still not do what its message says.

## Read the failure path before calling a guard redundant

"This null check is dead — the service already guarantees a row" is a claim about the *abstraction's error behaviour*, and it is usually made without opening it. Read what the thing actually does when it fails: returns `undefined` on a cache miss, resolves to an empty array, throws only in one of three branches, swallows the error and logs.

State that behaviour in the comment. If you cannot say what the abstraction does on error, you have not earned the right to ask for the guard's removal — and asking is the expensive direction, since the author deletes real protection on your word.
