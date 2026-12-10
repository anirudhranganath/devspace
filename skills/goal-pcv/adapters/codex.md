# Goal PCV on Codex

Read the [Codex profile](../../_profiles/codex.yaml) for model families and reasoning settings. Resolve each family to the newest exact ID supported by the active collaboration tool; use an alias only when explicitly supported. Report selected IDs. A required model or reasoning setting that is unavailable is a blocker.

Assess the main session using session metadata or the user's stated settings. Warn only about a confirmed mismatch with the profile; unknown settings alone do not warrant a warning. Do not claim to change the main session's model.

Use the native collaboration tools for independent workers, with `fork_turns: "none"`, the resolved independent model, and its reasoning setting. Send the worker its full role, required task artifacts, and applicable adapter/profile instructions because it inherits no parent context. Start a new worker for each verification attempt. Planning, implementation, prose edits, and fixes remain in the main session.

Resolve named skills from the available skill catalog or the target repository's documented skill locations, reading the actual entrypoint. Resolve links relative to the file containing them, never the target repository's working directory. Missing required skills are blockers; preserve optional-skill skips defined by the workflow. Do not treat an installed skill's existence as authorization to execute it.

Render invocations and resume commands as `$goal-pcv …`. Use the harness's supported editing tools while preserving unrelated changes.
