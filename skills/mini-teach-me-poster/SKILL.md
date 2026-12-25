---
name: mini-teach-me-poster
description: Create a researched educational poster, single-page PDF, or banner at the user's chosen depth. Use for visual teaching handouts and posters, with depth and prior-knowledge checks; use the video skill for narrated media.
---

# Mini teach me: poster

Create a concise visual explanation of the user's concept as a poster, banner,
or single-page PDF. Explain the concept at the depth the user needs. Make it
interesting through a clear example and visual discovery.
Keep every explanation precise.

## 1. Establish the learning brief

Use the user's topic, purpose, and prior answers. Ask for the topic if it is
missing. If depth is not already clear, ask how deep the user wants to go: an
overall problem overview, a system/service overview, a file-level explanation,
or a small component in detail. Adapt these choices to the topic. Not every
problem needs every level. Wait for the answer when asking; reuse a prior choice.

Identify prerequisites within the selected scope without assuming the user knows
them. When knowledge is unclear, offer a short concept list and ask which items
are new, familiar, or need a recap. Do not treat silence as knowledge. If the user
asks you to proceed without questions, state a beginner baseline and start with
a broad overview, not an automatic dive through every level.

Track knowledge per concept within the selected scope, not just per level. Keep
needed definitions and connections; shorten known concepts and omit unrelated topics. Reuse relevant
answers from earlier teaching or grilling. If a `teach` session exists, reuse
its mission, glossary, sources, and learning records when relevant. Matt Pocock's
upstream skill is named `teach`; this skill complements it and works on its own.
Do not start a course workspace or change its records unless requested.

Use the requested page size, orientation, file type, and viewing distance. Ask
about dimensions when they materially affect the result. Otherwise, make a
single-page PDF, choose a legible page size, and state that choice.

## 2. Research and structure the explanation

Use reliable sources before choosing the layout. Prefer primary documentation,
standards, original research, or authoritative technical references. Check current
claims against current sources. Corroborate each central concept with an
independent source or a direct calculation, example, or test. Repeated copies of
one source do not count as independent confirmation. Resolve disagreements or
make the uncertainty visible; disclose single-source limits.

Keep a claim-to-source map. Check numbers, units, causal arrows, code, and the
limits of analogies. Do not invent a statistic, business case, or technical detail
to fill a panel. Facts and useful qualifications take priority over decoration.

Use these levels as a flexible guide to scope, not four required panels. These
PR/monorepo examples do not impose a one-to-one mapping on other topics.

| Level | Example scope for a PR or monorepo |
| --- | --- |
| **10000 foot view** | The business problem, user need, and why solving it matters. |
| **1000 foot view** | The service or directory within the larger system or monorepo. |
| **100 foot view** | The overall file or related files and how they work together. |
| **10 foot view** | A small concept, component, function, or precise behavior within that scope. |

Include only the levels needed for the chosen depth. Go deep only when requested
or when explaining an already narrow concept or component, such as one part of a
PR. Include only enough wider context to make that explanation clear; do not add
an entire business-to-code hierarchy. Omit unused level labels and empty panels.
If several levels help, order them from broad to narrow with one connected example.
A poster is not a transcript: select the few ideas that serve the learning goal.
If the scope will not fit legibly, narrow the example or ask the user to choose
a scope; do not shrink a full lesson into unreadable text or add pages silently.

## 3. Design the page

Use ASD-STE100 Simplified Technical English at approximately a 10th-grade reading
level for headings, labels, notes, and explanations. Use the official
[rules and dictionary](https://www.asd-ste100.org/STE_downloads.html)
for vocabulary and sentence checks. Use short, complete sentences, active voice,
and one idea per sentence. Define technical terms once and use the same name for
the same idea. Avoid idioms, contractions, and unexplained jargon. Preserve exact
identifiers and formulas. A reading-grade estimate alone is not STE verification.

Apply [Apple's design principles](https://developer.apple.com/design/human-interface-guidelines)
through a clear hierarchy, consistent alignment, generous space, restrained
color, and careful typography. Every visible element must add learning value or
a supported business case. Remove information that is self-evident or redundant.

- Prefer diagrams, recognized icons, and real examples over paragraphs. Use
  tables for useful comparisons and small code excerpts only when they explain
  the mechanism better than a visual. Keep essential definitions and labels.
- Use real icons from established libraries and authentic official logos where
  relevant, with appropriate usage rights and attribution. Do not generate or
  redraw brand marks, invent logos, or use emoji as substitutes. Use original
  geometric diagrams for unbranded concepts. If a required asset is unavailable,
  report it rather than manufacture it.
- Curate by meaning. Group related facts and remove duplicates. Use semantic
  search or classification for large inputs when useful; check each group and
  label against the sources. Do not hide caveats to make a view look cleaner.
- Use clear hierarchy for the selected scope and levels. Add a short caption only when
  the visual needs interpretation. Support accessibility with readable labels,
  sufficient contrast, and an accompanying text description; never rely on color
  or an unexplained icon alone.
- Keep compact, readable source references on the page. Use linked source notes
  when full citations would overwhelm it. Do not use a source or logo as ornament.

## 4. Export and inspect

Use the available PDF or design tools and follow their relevant skills. Preserve
the requested format: a banner uses the requested dimensions, and a single-page
PDF remains one page. Prefer vector diagrams and sharp official assets. Retain
selectable text and working links in PDF when supported. Supply an image preview
when useful and feasible. HTML or editable source alone is not the finished
poster; label it an incomplete draft if export is blocked.

Render and inspect the final page at its intended viewing size. Check the page
count, reading order, the chosen depth, technical accuracy, fonts, clipping, whitespace,
contrast, logo quality, and legibility. Verify the exported file opens and that
citations remain accessible. Report checks that the available tools cannot do.
Do not install software or change account settings without authorization.

Return the poster/PDF/banner file or link, its dimensions, source links, and a
brief accessible text description. Note the assumed knowledge and unresolved
limits. Claim only artifacts and inspections that actually completed.
