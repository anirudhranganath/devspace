# devspace

Portable pieces of a macOS developer setup: shell preferences and selected app
settings. Nothing is applied just by cloning this repo.

## Contents

- `shell/.zshrc`: Oh My Zsh with the robbyrussell theme, its bundled Git plugin,
  and external-keyboard Home/End bindings.
- `apps/iterm2/devspace.json`: a separate profile containing the local font, colors,
  scrolling, and terminal preferences. Session commands, paths, original profile
  identifiers, AI configuration, and app history are excluded.
- `apps/cursor/settings.json`: automatic light/dark appearance and message steering.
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

## Windows-style keyboard shortcuts

This is independent of the developer setup above. Review the existing script and
preview its changes before applying them:

```sh
bash make_mac_windows.sh --dry-run
```

Run without `--dry-run` only when you want to apply its keyboard and mouse changes.
