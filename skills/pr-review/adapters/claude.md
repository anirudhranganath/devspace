# PR review on Claude

Read the [Claude profile](../../_profiles/claude.yaml). Resolve model families using supported models or aliases and report the selections. Report an unavailable required model as a blocker. For the main session, warn only about a confirmed mismatch, not unknown settings; do not invent a reasoning control.

For a full review, use fresh general-purpose finder workers when the native subagent tool is available and delegation is permitted. Select the independent model and provide pinned diff context, applicable shared review references, distinct lenses, and a read-only tool boundary. Keep workers independent of prior findings. Refute every returned candidate against code before drafting; agreement among workers is not verification. When delegation is unavailable, use the shared skill's separate focused sweeps.

After a provider 529, overload, or 5xx spawn failure, retry once, then try the profile's supported fallback. Disclose substitutions in the report and any downstream handoff. Other failures are blockers. Do not apply this fallback to the main session automatically.

Resolve `pr-review` and other named skills through the available catalog or target repository guides. Resolve file links relative to their containing file. Render explicit invocations as `/pr-review …`. Draft the review; posting still requires the authorization specified by the shared skill.
