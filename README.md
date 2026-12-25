# devspace

Portable pieces of a macOS developer setup: shell preferences, selected app
settings, and an agent workflow. Nothing is applied just by cloning this repo.

## Contents

- `shell/.zshrc`: Oh My Zsh with the robbyrussell theme, its bundled Git plugin,
  and external-keyboard Home/End bindings.
- `apps/iterm2/devspace.json`: a separate profile containing the local font, colors,
  scrolling, and terminal preferences. Session commands, paths, original profile
  identifiers, AI configuration, and app history are excluded.
- `apps/cursor/settings.json`: automatic light/dark appearance and message steering.
- `skills/goal-pcv/`: a plan, implement, verify, and draft-PR workflow shared across
  agents, with Codex and Claude adapters.
- `skills/pr-review/`: shared review methods and comment drafting, with Codex and
  Claude adapters.
- `skills/ani-design/`: capture a grilling session in a brief, grounded design doc
  using the project's usual documentation tool and reference structure.
- `skills/mini-teach-me-video/`: create a researched, narrated teaching video with
  depth chosen by the user and a prior-knowledge check.
- `skills/mini-teach-me-poster/`: explain a concept at the chosen depth in a
  visual poster, single-page PDF, or banner.
- `skills/_profiles/`: model families, reasoning settings, and fallback choices
  reused by the adapters.
- `make_mac_windows.sh`: the existing Windows-style keyboard setup, kept separate
  because it changes system and Karabiner settings.

These are editable snapshots, not a full machine backup. Runtime versions, editor
extensions, cloud logins, and installed package inventories are not captured.
Company integrations, AWS profiles, machine identifiers, work aliases, credentials,
and repository-specific settings are intentionally excluded.

## Shell

This template assumes Oh My Zsh is already installed at `~/.oh-my-zsh`. It needs
no additional plugins or runtime managers.

Review `shell/.zshrc` before replacing your existing file. Run the following from
this repo's root to back up existing configuration and copy the template:

```sh
backup_dir="$(mktemp -d "$HOME/.devspace-backup.XXXXXX")"
for name in .zshrc; do
  if [ -e "$HOME/$name" ] || [ -L "$HOME/$name" ]; then
    cp -P "$HOME/$name" "$backup_dir/$name"
  fi
  # Remove the old path so an existing symlink's target is not overwritten.
  rm -f "$HOME/$name"
  cp "shell/$name" "$HOME/$name"
done
printf 'Previous shell files: %s\n' "$backup_dir"
```

Open a new terminal to load the configuration. Merge any personal settings you
need into your own `~/.zshrc`; this template does not load separate local files.
Preserve any managed company shell integrations before replacing your existing file.

## App preferences

### iTerm2

The file uses iTerm2's documented
[dynamic profile format](https://iterm2.com/documentation-dynamic-profiles.html).
To add it as a separate profile, run from this repo's root:

```sh
mkdir -p "$HOME/Library/Application Support/iTerm2/DynamicProfiles"
cp -i apps/iterm2/devspace.json \
  "$HOME/Library/Application Support/iTerm2/DynamicProfiles/devspace.json"
```

Select **Devspace** in iTerm2's Profiles menu. It does not replace your existing
profile or change the default. Edit the JSON and copy it again to update it.

### Cursor

Open **Preferences: Open User Settings (JSON)** from Cursor's command palette and
merge the two entries in `apps/cursor/settings.json` into your existing settings.
This preserves other settings. No workspace settings, extensions, history, MCP
servers, or account configuration are included. No VS Code user settings file
was present in the source setup.

## Agent skills

See the [agent setup guide](agent-setup/README.md) for backup/copy commands,
Teach, Grilling, and full Ponytail plugin installation, prerequisites, and usage examples.

Shared instructions live in each skill's `SKILL.md` and any `references/` files.
For `goal-pcv` and `pr-review`, `adapters/` contain guidance for the running harness. The sibling `_profiles/`
directory holds model settings; it is reference data for the agent to read, not
native application configuration. Codex and Claude have separate profiles using
the model families from the original skills, resolved against available models
at runtime. Selecting a different model provider does not change the harness.

The shared `goal-pcv` workflow is based on the newer Codex skill. The main session
plans, implements, edits prose, runs validation, and fixes issues. Fresh subagents
provide independent verification, PR review, and feedback triage. Claude uses
the same workflow; its adapter translates execution details rather than restoring
an older orchestration process or introducing separate planner and coding agents.

`goal-pcv` and `pr-review` use ASD-STE100 English at approximately a 10th-grade
reading level for new prose, including feedback, blockers, reports, comments,
and documentation. Each skill keeps its guidance in `references/output-style.md`
and passes it to independent agents. Code syntax, identifiers, exact output
contracts, quoted evidence, and required report formats remain intact.

To install manually, back up existing skills and copy the selected skill's entire
directory into the harness's skills directory. For `goal-pcv` and `pr-review`,
also copy `_profiles/`, preserving it as a sibling. `ani-design` and both
`mini-teach-me-*` skills are self-contained.
For Codex, the destination is `${CODEX_HOME:-$HOME/.codex}/skills/`;
for the existing Claude layout, it is `~/.claude/skills/`. Include references,
adapters, and existing discovery metadata. This repo does not install or replace
anything. `goal-pcv` retains its Codex explicit-invocation policy in
`agents/openai.yaml`; host-specific discovery metadata is separate from workflow
instructions. Invocation examples below are Codex syntax; Claude adapters use
the corresponding slash commands.

- `goal-pcv`: invoke with `$goal-pcv light: <task>` or `$goal-pcv full: <task>`.
  Requires independent subagents and the profile's supported models. Supply task
  constraints, acceptance criteria, and issue or design links. Full lane requests
  links or an explicit `none` before approval. It loads the external
  Ponytail skill (`ponytail:ponytail` as a plugin, or `ponytail` standalone) unless
  you explicitly disable it; Ponytail is not bundled.
- `pr-review`: invoke with `$pr-review <PR URL or branch>`, or omit the argument
  to review the current diff. It traces and refutes candidates, then drafts
  comments without posting. Every review includes the installed
  `ponytail:ponytail-review` skill (or its exposed `ponytail-review` name); its
  findings are verified and deduplicated into the same report. A missing pass
  blocks a complete review. Full reviews use independent finder agents when
  available, with separate focused sweeps as the fallback when delegation is
  unavailable. `goal-pcv` finds it by skill name; if absent, that workflow records
  its optional review skip.
- `ani-design`: invoke with `$ani-design` after a grilling session, or supply the
  discussion and design-doc destination. It follows existing design examples,
  writes from high level to low level in clear ASD-STE100 English, and records
  open questions instead of inventing decisions. Its shared instructions need no
  model-specific adapters or profile.

- `mini-teach-me-video`: invoke with `$mini-teach-me-video <concept>` for a
  podcast-style video. It researches the topic, asks how deep to go when unclear,
  and calibrates prior knowledge. The 10000 to 10 foot views are optional guides.
- `mini-teach-me-poster`: invoke with `$mini-teach-me-poster <concept>` for the
  same depth-aware teaching approach in a single-page PDF, poster, or banner. Both mini skills
  use ASD-STE100 English and curated visuals. Rendering needs available media or
  PDF/design tools; missing capabilities are reported rather than hidden.

Matt Pocock's upstream `teach` skill provides ongoing teaching sessions. Its
source and install selection are recorded alongside Grilling in the setup guide.
The mini skills can reuse that learning context and also work independently.

Git identity and authenticated GitHub CLI (`gh`) are needed for shipping. Review
of remote PRs needs GitHub read access; validation needs the target repo's tools.
Linked issues from an issue tracker, such as Linear or Jira, and design documents
must be accessible when supplied; neither tracker is assumed or required by name.

Shipping discovers an applicable skill in the current repository, such as `ship`
or `create-pr`, following its guides. If none is provided or required, the workflow
uses generic Git/`gh` draft-PR instructions. Company-specific guides, private
examples, existing-repository references, and credentials are excluded.

To add another harness, such as Cursor or Gemini, add its YAML profile and matching
adapters for `goal-pcv` and `pr-review`, then link them from the entrypoints. Keep
workflow rules in each skill and model choices in the profile. The self-contained
design and mini teaching skills use the host's available tools without model
profiles. Add only the discovery metadata the new harness needs; do not copy a
workflow into a second implementation. Profiles alone do not enable a new harness.

## Windows-style keyboard shortcuts

This is independent of the developer setup above. Review the existing script and
preview its changes before applying them:

```sh
bash make_mac_windows.sh --dry-run
```

Run without `--dry-run` only when you want to apply its keyboard and mouse changes.
