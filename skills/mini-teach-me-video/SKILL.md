---
name: mini-teach-me-video
description: Create a researched, narrated teaching video at the user's chosen depth. Use for podcast-style educational video requests, with depth and prior-knowledge checks and visual explanations; use ordinary teaching for text-only requests.
---

# Mini teach me: video

Create an actual podcast-style teaching video, with clear narration and useful
visuals. Explain the requested concept at the depth the user needs.
Keep it entertaining through curiosity, a concrete example, and clear reveals.
Keep every explanation precise.

## 1. Establish the learning brief

Use the user's topic, purpose, and prior answers. If the topic is missing, ask for
it. If depth is not already clear, ask how deep the user wants to go: an overall
problem overview, a system/service overview, a file-level explanation, or a small
component in detail. Adapt these choices to the topic. Not every problem needs
every level. Wait for the answer when asking; reuse an earlier depth choice.

Identify prerequisites within the selected scope without assuming the user knows
them. When knowledge is unclear, offer a short concept list and ask which items
are new, familiar, or worth a recap. Do not treat silence as familiarity. If the
user asks you to proceed without questions, state a beginner baseline and start
with a broad overview, not an automatic dive through every level.

Keep a per-concept knowledge map within the selected scope. Knowing one concept
at a level does not imply knowing the whole level. Give known concepts a brief
recap when needed; keep transitions clear. Omit unrelated topics. Reuse answers from
earlier teaching or grilling rather than asking again.

If a `teach` session exists, reuse its relevant mission, glossary, sources, and
learning records. Matt Pocock's upstream skill is named `teach`. These mini skills
complement it; they do not require it or start its full workspace process. Create
or change course records only when the user requests that work.

## 2. Research and build the explanation

Gather reliable sources before scripting. Prefer primary documentation, standards,
original research, or authoritative technical references. Verify current claims
against current sources. Cross-check each central concept with an independent
source or a direct calculation, example, or test. Several pages repeating one
source are not independent evidence. Resolve disagreements before presenting a
claim as settled; disclose remaining uncertainty and single-source limits.

Keep source links and a claim-to-source map for facts, examples, and visuals.
Check units, causal claims, code, and the limits of analogies. Never invent a
benchmark, business benefit, source, or certainty to make the story more exciting.

Use these levels as a flexible guide to scope, not a required chapter sequence.
The PR/monorepo examples below illustrate the idea; other topics need not map
one-to-one to files or services.

| Level | Example scope for a PR or monorepo |
| --- | --- |
| **10000 foot view** | The business problem, user need, and why solving it matters. |
| **1000 foot view** | The service or directory within the larger system or monorepo. |
| **100 foot view** | The overall file or related files and how they work together. |
| **10 foot view** | A small concept, component, function, or precise behavior within that scope. |

Include only the levels needed for the chosen depth. When several levels help,
move from broader context to narrower detail and use one connected example.
Go deep only when the user asks or when the task is already a small concept or
component, such as explaining one part of a PR. That narrow scope does not require
a tour of the whole system or every implementation detail. Add only enough wider
context to make it understandable. Omit unused chapter anchors and stop when the
learning goal is met.

## 3. Write and curate the video

Use ASD-STE100 Simplified Technical English for narration, captions, and visible
text, at approximately a 10th-grade reading level. Consult the official
[rules and dictionary](https://www.asd-ste100.org/STE_downloads.html).
Use short, complete sentences, active voice, and one idea per sentence. Define
necessary technical terms, use consistent names, and avoid unexplained jargon,
idioms, and contractions. Keep exact identifiers and formulas where needed. A
reading-grade estimate alone does not establish STE compliance.

Use conversational narration and an appropriate pace. Explain unfamiliar ideas
before using them. Let the topic and knowledge map determine duration. Use humor
or a brief question only when it helps the explanation. Avoid long introductions,
filler dialogue, and rapid delivery that hides excessive information density.

For each scene, choose the learning point, visual, narration, and supporting
source. Apply [Apple's design principles](https://developer.apple.com/design/human-interface-guidelines)
through clear hierarchy, consistent spacing, restrained color, and deliberate
motion. Every element must provide learning value or a supported business case.
Omit self-evident descriptions and decorative information.

- Prefer a diagram, recognized icon, or visual demonstration over a paragraph.
  Keep a short label when an icon is ambiguous or the learner needs a definition.
- Use real icons from established libraries and authentic logos from official
  brand assets, with appropriate usage rights and attribution. Use logos only
  when relevant. Do not generate, redraw, or substitute emoji for brand marks.
  Original geometric diagrams are suitable for concepts without a brand.
- Curate by meaning: group related ideas, remove duplicates, and keep a clear
  sequence. For large inputs, use semantic search or classification when useful.
  Check the resulting groups against the sources; preserve important caveats.
- Narration should explain the mechanism rather than read a wall of text. Reveal
  visual changes as they are explained. Keep captions available and readable;
  access to captions and essential labels takes priority over removing text.

## 4. Produce and inspect the deliverable

Check available video, speech, and rendering tools before promising a format or
completion time. Follow the relevant tool skills. Use an available speech tool
for narration, and a video tool or local encoder to combine it with the visuals.
Do not assume a specific service, model, or installed encoder. Use narration
without background music by default. Respect the user's existing media workflow.

Render a playable video, normally MP4, in the user's requested format; use 16:9
landscape when no layout is specified. Supply captions or an equivalent accessible
transcript and source notes. A storyboard, script, silent animation, or slide deck
alone is not the requested podcast-style video. If a required capability is
missing, report the blocker and any prepared material as an incomplete draft.
Do not install software or change account settings without authorization.

Play and inspect the rendered result when the tools permit it. Check speech,
pronunciation, narration/visual timing, caption accuracy, the chosen depth, small
labels, contrast, and clipping. Verify the actual file has working audio and video
streams and opens successfully. Report any playback or inspection limits.

Return the video link or file, its duration, captions/transcript, and source links.
Briefly identify the assumed knowledge and unresolved limits. Claim only outputs
and checks that actually completed.
