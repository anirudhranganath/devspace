---
name: mini-teach-me-video
description: Create a researched, narrated video that teaches a concept through four levels of detail. Use for podcast-style educational video requests, with a prior-knowledge check and visual explanations; use ordinary teaching for text-only requests.
---

# Mini teach me: video

Create an actual podcast-style teaching video, with clear narration and useful
visuals. Teach the requested concept from the problem to its detailed mechanism.
Keep it entertaining through curiosity, a concrete example, and clear reveals.
Keep every explanation precise.

## 1. Establish the learning brief

Use the user's topic, purpose, and prior answers. If the topic is missing, ask for
it. Identify the prerequisite concepts without assuming the user knows them.
When prior knowledge is unclear, offer one short list grouped by the four levels
below. Ask the user to mark concepts as new, familiar, or worth a short recap.
Wait for an answer when asking; do not guess that silence means familiarity.
If the user asks you to proceed without questions, state a beginner baseline.

Keep a per-concept knowledge map. Knowing one concept at a level does not imply
knowing the whole level. Reduce explanations only for concepts the user knows;
keep short transitions so later details still make sense. Reuse answers from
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

Use these four chapter names and keep their order:

| Level | What the learner should understand |
| --- | --- |
| **10000 foot view** | The problem, why it matters, and the central idea in familiar terms. |
| **1000 foot view** | The main parts, their roles, and how they work together. Define new terms. |
| **100 foot view** | A concrete example, followed step by step through the mechanism. |
| **10 foot view** | The precise detail that explains the example, plus a relevant limit or failure case. |

Use one connected example where possible. Link each level to the previous one.
Keep all four chapter anchors when the user already knows part of the material;
make those parts brief rather than repeating a full lesson. Select detail for the
user's learning goal instead of listing every fact you found.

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
pronunciation, narration/visual timing, caption accuracy, all four chapters, small
labels, contrast, and clipping. Verify the actual file has working audio and video
streams and opens successfully. Report any playback or inspection limits.

Return the video link or file, its duration, captions/transcript, and source links.
Briefly identify the assumed knowledge and unresolved limits. Claim only outputs
and checks that actually completed.
