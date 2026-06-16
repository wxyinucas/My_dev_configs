# Dotfiles

This directory contains the user-maintained shell/editor/terminal config that is worth tracking in Git.

## Tracked

- `fish/config.fish`
- `fish/fish_plugins`
- `tmux/.tmux.conf`
- `zed/settings.json`
- `zed/keymap.json`
- `install.sh`

## Not Tracked

These files are machine-generated, host-specific, or vendor code and should stay out of Git:

- `~/.config/fish/fish_variables*`
- `~/.config/fish/fishd.tmp.*`
- `~/.config/fish/conf.d/fish_frozen_*`
- `~/.config/fish/functions/tide*.fish`
- `~/.config/fish/functions/_tide_*`
- `~/.tmux/plugins/*`

## Install

```bash
./dotfiles/install.sh
```

The installer creates timestamped backups before replacing existing files with symlinks.

## tmux plugins

This setup uses TPM. After opening tmux, install plugins with:

```bash
prefix + I
```

With the current config, `prefix` is backtick: `` ` ``.

## Notes

- `fish` stays intentionally light. `tmux` carries the heavier terminal workflow.
- `tide` is tracked through `fish_plugins`, not by committing generated function files.
- Zed settings are stored as-is so your current agent/keymap setup stays portable.
