# Agent setup

Set up the shared workflow, design, and mini teaching skills for Codex or Claude Code,
plus Teach, Grilling, Ponytail, and the upstream skills below. These are opt-in instructions;
cloning this repo changes no agent settings or installed skills.

## What to install

| Component | Source | Purpose |
| --- | --- | --- |
| `goal-pcv` | This repo's `skills/goal-pcv/` | Plan, implement, verify, and ship a draft PR |
| `pr-review` | This repo's `skills/pr-review/` | Combine its review with Ponytail review, verify findings, and draft comments |
| `ani-design` | This repo's `skills/ani-design/` | Capture the grilling discussion in the project's usual design-doc tool |
| `mini-teach-me-video` | This repo's `skills/mini-teach-me-video/` | Make a narrated teaching video at the requested depth |
| `mini-teach-me-poster` | This repo's `skills/mini-teach-me-poster/` | Make a poster, single-page PDF, or banner with the same teaching approach |
| `_profiles` | This repo's `skills/_profiles/` | Model choices shared by the adapters |
| `teach` | [Matt Pocock's teaching skill](https://github.com/mattpocock/skills/blob/main/skills/productivity/teach/SKILL.md) | Continue a learning mission over multiple sessions |
| `grill-me` and `grilling` | [Matt Pocock's skills](https://www.aihero.dev/skills-grill-me) | Explore decisions before implementation |
| Additional upstream skills | [Restore list](#additional-skills-to-restore) | Writing, debugging, testing, research, and design |
| Full Ponytail plugin | [Dietrich Gebert's Ponytail](https://github.com/DietrichGebert/ponytail) | Implementation guidance, review and companion skills, and native integration |

Third-party skills stay upstream; no copies are bundled here. The AI Hero guide
installs both `grill-me` and its `grilling` dependency. The workflow and review
skills use the model-independent instructions in this repo, with harness-specific
adapters. `_profiles` contains instructions for model selection, not native app
configuration.

`goal-pcv` and `pr-review` include `references/output-style.md`. Keep it when
copying either skill. It sets ASD-STE100 English at approximately a 10th-grade
reading level for new prose, including reports, feedback, blockers, comments,
and documentation. Independent agents receive the same guidance. Executable
syntax, identifiers, exact contracts, quoted evidence, and report fields remain
unchanged. `ani-design` includes this writing preference in its own instructions.
Both mini teaching skills also require ASD-STE100 English, at approximately a
10th-grade reading level, for their narration and visible explanations.

## Prerequisites

- A working Codex or Claude Code setup with the models in its profile available.
  `goal-pcv` needs fresh independent subagents for verification; its main session
  performs planning, implementation, documentation, validation, and fixes.
- Git, plus authenticated GitHub CLI (`gh`) when reviewing remote PRs or shipping.
  Use `gh auth status` to check existing authentication. Keep credentials outside
  this repo.
- Node.js 22.20 or later and npm/npx for the external skill commands below, per
  the [skills CLI requirements](https://github.com/vercel-labs/skills#install-a-skill).
  Ponytail's lifecycle hooks also need `node` on the agent process's PATH.
- The target project's validation tools and access to any supplied issue-tracker
  or design links. An issue tracker, such as Linear or Jira, is not mandatory when
  no issue is linked.
- For a teaching video, available speech synthesis and video rendering tools or
  an encoder such as FFmpeg. For a poster, PDF or design/export tools. Follow the
  relevant tool skills. These skill files do not install media software or grant
  access to a paid service; they report missing capabilities as blockers.

## 1. Copy the local workflow bundle

Review the files first. Run this from the devspace repo root. Choose one target;
repeat for the other agent if needed. This backs up existing entries, including
symlinks, before copying. It does not modify their symlink targets.

```bash
# Codex target. For Claude Code, use the commented assignment instead.
agent_skills_dir="${CODEX_HOME:-$HOME/.codex}/skills"
# agent_skills_dir="$HOME/.claude/skills"

(
  set -eu
  for name in goal-pcv pr-review ani-design mini-teach-me-video mini-teach-me-poster _profiles; do
    test -d "skills/$name"
  done
  agent_backup_dir="$(mktemp -d "$HOME/.devspace-agent-backup.XXXXXX")"
  mkdir -p "$agent_skills_dir"
  for name in goal-pcv pr-review ani-design mini-teach-me-video mini-teach-me-poster _profiles; do
    if [ -e "$agent_skills_dir/$name" ] || [ -L "$agent_skills_dir/$name" ]; then
      mv "$agent_skills_dir/$name" "$agent_backup_dir/$name"
    fi
    cp -R "skills/$name" "$agent_skills_dir/$name"
  done
  printf 'Previous skill entries: %s\n' "$agent_backup_dir"
)
```

Keep `_profiles`, `goal-pcv`, and `pr-review` as siblings. Copy each skill's complete
directory, including references, adapters, and discovery metadata. Installing
only its `SKILL.md` breaks the supporting references. Use the manual bundle copy
above for these local skills so the sibling profiles are retained.
`ani-design`, `mini-teach-me-video`, and `mini-teach-me-poster` are self-contained
and can each be copied on their own; they have no adapter or profile dependency.

To undo the copy, move the newly installed entries aside and restore the entries
from the printed backup directory. If an entry had no previous backup, leave it
absent. Back up the bundle again before applying future updates.

## 2. Install Teach and Grilling

The commands below use the [skills CLI](https://github.com/vercel-labs/skills/blob/main/docs/commands.md#skills-add)
to install selected upstream skills globally for both agents. Remove either
agent name if you only use one. Review existing installations and back up any
customized copies before running the installer. Review its prompts. These commands
fetch current upstream content rather than restore a pinned version.

```bash
npx skills@latest add mattpocock/skills \
  --skill teach --skill grill-me --skill grilling --global --agent codex claude-code --copy
```

`grill-me` calls `grilling`; if the host cannot run that wrapper, explicitly ask
it to load and follow the `grilling` skill.

The upstream teaching skill is named `teach`, rather than `teach-me`. Install its
whole directory, including its format references. It manages a teaching workspace
for an ongoing learning mission. The mini skills are complementary formats and
can reuse relevant learning context; they do not require a full teaching session
or create course records automatically. Third-party teaching files stay upstream.

The CLI manages its own agent installation paths; see its
[agent directory reference](https://github.com/vercel-labs/skills/blob/main/docs/agents.md).
Those paths may differ from the manual local-bundle target above. To check skills
managed by the CLI, run `npx skills@latest list -g`; inspect the manual bundle in
the directory you selected separately.

### Additional skills to restore

Include these Matt Pocock skills when restoring the broader setup. They are
upstream skills, not custom skills maintained in this repo. Follow the source
links to review and install them; no skill files are bundled here.

| Skill and source | Purpose |
| --- | --- |
| [writing-for-agents](https://github.com/mattpocock/skills/blob/main/skills/productivity/writing-for-agents/SKILL.md) | Write skills and agent instructions. |
| [diagnosing-bugs](https://github.com/mattpocock/skills/blob/main/skills/engineering/diagnosing-bugs/SKILL.md) | Diagnose bugs and performance regressions. |
| [tdd](https://github.com/mattpocock/skills/blob/main/skills/engineering/tdd/SKILL.md) | Use test-driven development when requested. |
| [resolving-merge-conflicts](https://github.com/mattpocock/skills/blob/153fc1b93de6584562765cdce299324e1ff9e661/skills/engineering/resolving-merge-conflicts/SKILL.md) | Resolve merge and rebase conflicts; use the historical source noted below. |
| [research](https://github.com/mattpocock/skills/blob/main/skills/engineering/research/SKILL.md) | Research a question using primary sources. |
| [prototype](https://github.com/mattpocock/skills/blob/main/skills/engineering/prototype/SKILL.md) | Test a design question with a throwaway prototype. |
| [codebase-design](https://github.com/mattpocock/skills/blob/main/skills/engineering/codebase-design/SKILL.md) | Design module interfaces and boundaries. |
| [domain-modeling](https://github.com/mattpocock/skills/blob/main/skills/engineering/domain-modeling/SKILL.md) | Define project terms and record domain decisions. |

`resolving-merge-conflicts` is absent from the current upstream `main` tree.
Its link points to a historical version that exactly matches the installed copy
checked when this list was added. Restore it from that revision rather than
assuming the current skill installer can find it by name. The other links follow
upstream `main` and can change over time.

## 3. Install the full Ponytail plugin

Use the author's native plugin setup below, verified against its
[installation guide](https://github.com/DietrichGebert/ponytail/blob/main/INSTALL.md).
This includes Ponytail's companion skills and lifecycle integration, not just its
main prompt. If you already have it installed, confirm it is enabled and exposes
both the main and review skills. Back up and retire duplicate standalone copies
through their original installer before switching to the plugin.

For Codex, run these in a terminal:

```bash
codex plugin marketplace add DietrichGebert/ponytail
codex plugin add ponytail@ponytail
```

Then open `/hooks` in Codex, review the two lifecycle hooks, and trust them if
you accept them. Start a new thread; restart the desktop app if using it.

For Claude Code, send these as **two separate prompts** inside Claude Code:

```text
/plugin marketplace add DietrichGebert/ponytail
```

```text
/plugin install ponytail@ponytail
```

Start a fresh session and verify the plugin's skills are available. Keep any
existing unrelated hooks and settings. Plugin setup is performed through the host;
this repo does not write native hook configuration files.

## 4. Check discovery and use the skills

Start a fresh agent session and ask it to list the available skills. Confirm it
can find `goal-pcv`, `pr-review`, `ani-design`, both `mini-teach-me-*` skills,
`teach`, `grill-me`, `grilling`, and the plugin's main and
review skills (`ponytail:ponytail` and `ponytail:ponytail-review`, or their exposed
host names). Confirm there is one active Ponytail install.
Ask it to read its `goal-pcv` adapter and linked profile without starting the
workflow. Confirm the profile's model families resolve to supported models;
unknown main-session settings alone should not cause a model warning.

| Task | Codex | Claude Code |
| --- | --- | --- |
| Discuss an idea | `$grill-me <idea>` | `/grill-me <idea>` |
| Start or continue teaching | `$teach <concept>` | `/teach <concept>` |
| Create a teaching video | `$mini-teach-me-video <concept>` | `/mini-teach-me-video <concept>` |
| Create a teaching poster | `$mini-teach-me-poster <concept>` | `/mini-teach-me-poster <concept>` |
| Capture the agreed design | `$ani-design` | `/ani-design` |
| Enable Ponytail full mode | `$ponytail:ponytail full` | `/ponytail full` |
| Small implementation | `$goal-pcv light: <task>` | `/goal-pcv light: <task>` |
| Larger implementation | `$goal-pcv full: <task>` | `/goal-pcv full: <task>` |
| Independent PR review | `$pr-review <PR URL>` | `/pr-review <PR URL>` |
| Ponytail review alone | `$ponytail:ponytail-review <PR URL>` | `/ponytail-review <PR URL>` |

Use the exact skill names exposed by your host if they differ from these examples.
Grilling is a separate discussion step; it is not automatically added to
`goal-pcv`. Finish the decisions, then explicitly request implementation.

Use `ani-design` between the discussion and implementation when you want a design
doc. It discovers the usual destination and reads relevant examples, including
your own where available. It uses only the discussion's supported decisions,
keeps open questions visible, and writes from high level to low level in brief
ASD-STE100 English at approximately a 10th-grade reading level. Supply the
destination or examples if the agent cannot discover them. It creates the doc
without starting implementation or creating tasks.

The mini teaching skills ask how deep to go when that choice is unclear and
calibrate knowledge per concept. They use only the levels the topic needs.
For a PR, a **10000 foot view** might cover the business problem, **1000 foot**
the service or monorepo directory, **100 foot** the file or related files, and
**10 foot** a small component or precise behavior. These are examples, not fixed
mappings or required chapters. Deep detail is for an explicit request or an
already narrow concept; a broad overview does not require a dive into code.

Both skills cross-check central claims, curate useful visuals, and use official
brand assets and established icon libraries when relevant. Known concepts get
less explanation. A video includes narration and captions or a transcript; a
poster stays legible at its intended size. Prepared source material is labeled
incomplete if rendering fails.

`goal-pcv` loads Ponytail's main skill in full mode for planning and implementation
unless you select another mode or disable it. Its full-lane PR review calls
`pr-review`, which must run Ponytail's review skill on the same diff in both of
its review lanes. Findings are refuted, scored, and deduplicated into one report;
Ponytail's own verdict does not bypass approval or shipping gates. A missing
Ponytail review skill makes the review incomplete. `goal-pcv` light lane still
skips the PR review stage, as defined by the shared workflow.

`goal-pcv` discovers the current project's shipping skill and conventions. Supply
task constraints, acceptance criteria, and any issue or design links. Full lane
asks for links or an explicit `none`, then plan approval unless you waive it.
Shipping requires verification PASS; PRs stay draft. Review comments remain drafts
unless you explicitly authorize posting. Installing skills grants no additional
permissions.

## Other agents

Cursor, Gemini, and other harnesses need their own profile, per-skill adapters,
and any required discovery metadata for `goal-pcv` and `pr-review`. The design
and mini teaching skills have shared instructions and use available host tools.
See the [root README](../README.md#agent-skills). Installing an external skill for
one of those agents does not add the missing workflow adapters automatically.
