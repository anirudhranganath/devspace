# Goal PCV on Claude

Read the [Claude profile](../../_profiles/claude.yaml) for model families. Resolve them using the models and aliases supported by the active harness and report selections. A required unavailable model is a blocker; do not invent a model ID or reasoning control.

Assess the main session using session metadata or the user's stated settings. Warn only about a confirmed mismatch with the profile; unknown settings alone do not warrant a warning. Do not claim to change the main session's model.

Planning, implementation, prose editing, validation, and every fix round run directly in the main session, following the shared skill. Use the native subagent tool only for its independent verification, PR review, and feedback-triage steps. Start a fresh general-purpose worker with the profile's independent model for each required independent role. Provide the complete role text from the shared references, required task artifacts, and applicable adapter/profile instructions. Keep its context isolated from prior conclusions and give it only the role's permitted tools. Named, preinstalled verifier or responder agents are not required. If fresh independent context cannot be provided, report a blocker rather than verifying your own work.

Resolve named skills from the available skill catalog or the target repository's documented skill locations, reading the actual entrypoint. Resolve links relative to the file containing them, never the target repository's working directory. Missing required skills are blockers; preserve optional-skill skips defined by the workflow. Do not treat an installed skill's existence as authorization to execute it.

Render invocations and resume commands as `/goal-pcv …`. Extract the user's task from the invocation arguments; recover prior artifacts from the conversation on resume. Use the harness's supported editing tools while preserving unrelated changes.
