# PR review on Codex

Read the [Codex profile](../../_profiles/codex.yaml). Resolve model families to exact IDs supported by the active collaboration tool, using aliases only when explicitly supported. Report selected models and reasoning settings; report unavailable required settings as blockers. For the main session, warn only about a confirmed mismatch, not unknown settings.

For a full review, use separate finder workers when collaboration is available and permitted. Start them with `fork_turns: "none"`, the independent model and reasoning setting, pinned diff context, the applicable shared review references, and distinct lenses. Give them read-only scope. Refute every returned candidate against code before drafting; agreement among workers is not verification. When delegation is unavailable, use the shared skill's separate focused sweeps.

After a provider 529, overload, or 5xx spawn failure, retry once, then try the profile's supported fallback. Disclose substitutions in the report and any downstream handoff. Other failures are blockers. Do not apply this fallback to the main session automatically.

Resolve `pr-review` and other named skills through the available catalog or target repository guides. Resolve file links relative to their containing file. Render explicit invocations as `$pr-review …`. Draft the review; posting still requires the authorization specified by the shared skill.
