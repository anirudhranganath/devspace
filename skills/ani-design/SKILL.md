---
name: ani-design
description: Capture a grilling session or design discussion in a brief design document, using the project's usual documentation tool and existing design-doc structure. Use when the user asks to document the agreed design rather than continue the interview or implement it.
---

# Capture a design

Turn the user's grilling questions and responses into one brief design document.
Start with the overall problem, then explain the design, then its agreed details.
The discussion is the source of design decisions. Existing documents supply
structure and presentation conventions, not facts about the new design.

## 1. Find the source and destination

- Use the current conversation and any grilling transcript the user supplied.
  If the discussion is missing or truncated, request the missing context. Do not
  reconstruct it from memory or start a new grilling interview.
- Find the project's usual design-document tool, location, and documentation
  guidance from the conversation, repository guides, and available connected
  sources. Use an explicit user destination when supplied. If the destination is
  clear, proceed; if it is unknown or ambiguous, ask a focused question before
  creating the document. Do not assume a particular app or repository path.
- Read a few relevant design documents for structure, including the user's own
  documents when available. Use supplied references first. Determine authorship
  from available evidence rather than guessing. Match headings, depth, and visual
  conventions while preserving the requested high-to-low explanation order.
- Resolve any document-tool skill through the available skill catalog and follow
  it when creating the document. If required access or references are unavailable,
  report the gap and ask for the needed location, access, or example. Offer a
  local draft only as an explicit alternative; do not silently change destination.

## 2. Separate decisions from open questions

Make a working list of the problem, sub-problems, goals, constraints, decisions,
rejected options, and unresolved questions supported by the discussion. Keep a
source reference to the relevant question or response for each design claim.
This working list is for verification; do not paste the entire transcript into
the document.

- A user question can establish a concern; it does not select a solution.
- An assistant suggestion becomes a decision only when the user accepts it.
  Silence or an unanswered recommendation is not acceptance.
- Use the user's latest explicit decision when it supersedes an earlier one.
  If answers conflict without a clear resolution, retain the conflict as an open
  question or ask for clarification when it prevents an accurate document.
- Include only supported claims. Do not invent components, interfaces, values,
  failure behavior, owners, dates, performance targets, or implementation plans.
  Facts found in code or other documents do not become design decisions unless
  the user adopted them in the discussion.
- Distinguish unresolved items from decided behavior. Do not turn a proposal into
  a commitment or add an assumptions section to justify unsupported content.

## 3. Write from high level to low level

Follow the relevant reference document's structure when supplied. Otherwise use
this order, omitting empty sections:

1. **Problem and scope.** State the problem clearly, who it affects, and the
   intended outcome. Include goals and non-goals only when established.
2. **Design.** Explain the agreed approach at medium detail. Start each design
   section with the sub-problem it solves, then the decision and its stated
   reason. Include alternatives only when the discussion considered them.
3. **Details.** Record agreed flows, interfaces, data, edge cases, and validation
   at the level the discussion actually reached. Tie each section to its
   sub-problem. Missing detail remains unresolved; do not manufacture it to fill
   this level.
4. **Open questions.** List unresolved questions and conflicts from the discussion.
   Keep them separate from the proposed design.

Keep the document brief. Preserve meaningful constraints and qualifications, but
remove repeated background and transcript-style question-and-answer narration.

Use structured presentation when it explains the design more clearly:

- Diagrams for relationships, flows, or sequences.
- Tables for comparisons, mappings, or decisions with parallel attributes.
- Code or pseudocode for an agreed contract or rule that prose cannot express
  as clearly. Label pseudocode and do not imply that it is implemented.

Every diagram node and arrow, table entry, and code detail must be grounded in
the discussion. Use the destination's supported visual format. Do not invent
architecture to complete a diagram or repeat the same information in every form.

## 4. Use clear technical English

Write in ASD-STE100 Simplified Technical English, targeting approximately a
10th-grade reading level. Refer to the official
[ASD-STE100 writing rules and dictionary](https://www.asd-ste100.org/STE_downloads.html)
when checking vocabulary and sentence rules.

Use short, complete sentences, active voice, and one topic per sentence. Use
simple words with consistent meanings. Avoid idioms, contractions, unexplained
abbreviations, and long noun chains. Define necessary technical terms once and
use the same name for the same concept. Preserve exact identifiers where needed
for accuracy. A reading-grade estimate alone does not establish STE compliance.

## 5. Verify and create the document

Before writing to the selected destination, check every design claim against its
source question or response. Check that the main problem and each section's
sub-problem are explicit. Confirm the high-to-low order, brevity, readable English,
and the accuracy of structured elements. Remove unsupported claims and keep
unsettled decisions visible.

Create the new document using the destination's normal authoring workflow and
the user's existing authorization. Do not overwrite another design, implement
the proposal, create implementation tasks, or start another skill unless asked.
Read back the saved document and inspect its formatting, tables, code, and
diagrams using the tools available for that destination. Correct transfer errors.

Return the document link or path, a brief account of what it captures, and any
open questions or verification limits. Do not claim publication or visual checks
that did not occur.
