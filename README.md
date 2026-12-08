# dot_files

My dotfiles: zsh, Neovim, Alacritty, yazi, and the tools they need. macOS + Homebrew.

## Install

Install [Homebrew](https://brew.sh) first, then:

```sh
curl -fsSL https://raw.githubusercontent.com/bewa1t/dot_files/main/install.sh | sh
```

This clones the repo to `~/.dotfiles` (override with `DOT_DIR=...`) and runs:

1. `setup/symlinks.sh` – links the configs into place. A real file already at a
   target is moved to `<target>.backup`.
2. `setup/install.sh` – installs every tool from `checks/` that's missing.
3. `setup/theme-sync.sh` – loads the LaunchAgent that switches Alacritty
   between Catppuccin latte/mocha with macOS light/dark mode.
4. `setup/menu-bar.sh` – builds `menu-bar-sync` and loads its LaunchAgent. The
   menu bar hides "Always" with an external display and "In Full Screen Only"
   without one.

Every step is safe to re-run, so the same command also updates a machine.
After that, a new shell runs these steps by itself whenever the checked-out
commit or `DOT_VIM_MODE` changes (e.g. after `git pull`), and retries them if
one failed. Delete `~/.local/state/dotfiles/setup-done` to force a re-run.

The shell also runs `setup/ai-vim-mode.sh`. It turns vim mode on or off in Zed,
Claude Code, Codex and Pi (via `pi/modal-editor.ts`) from `DOT_VIM_MODE`:
`1` = on, `0` = off (default). Set it per machine in `~/.env/*.sh`, e.g.
`export DOT_VIM_MODE=1`. A new shell applies a change. With `0`, `micro` (always
installed) is the default editor (`EDITOR`, `VISUAL`, git).

## Layout

| Path | What |
|---|---|
| `zshrc.zsh` | `~/.zshrc`: runs the checks, then sources each `setup/*.zsh` |
| `checks/` | One file per tool group. Each line is `tool <name> <default path> <install command>`. Missing tools print a warning on shell start. |
| `setup/*.zsh` | Shell setup, one file per tool. Each skips itself if its tool is missing. |
| `setup/*.sh` | The install steps above (run by hand or by `install.sh`). |
| `env/` | `~/.env`: local env vars and secrets. `*.sh` is git-ignored. |
| `aliases/` | `~/.aliases`: local aliases. `*.sh` is git-ignored. |
| `alacritty/`, `rio/`, `nvim/`, `micro/`, `yazi/`, `zed/` | App configs, linked into `~/.config/` |
| `rio/themes/` | Copy of [bewa1t/seoul256-rio](https://github.com/bewa1t/seoul256-rio) (seoul256 dark/light), added with `git subtree`, so clone and pull include it. Get a new version: `git subtree pull --prefix rio/themes https://github.com/bewa1t/seoul256-rio main --squash` |
| `herdr/config.toml` | herdr config, linked as `~/.config/herdr/config.toml` (only the file) |
| `git/` | `~/.config/git`: shared git defaults (Neovim as merge tool; the editor comes from `EDITOR`) and global ignore. Name and email stay in `~/.gitconfig`. |
| `theme-sync/` | Light/dark theme switcher (Alacritty, micro) + its LaunchAgent template |
| `utils/menu_bar/` | Watcher that modifies menu bar hide options on MacBooks |

## Local-only files

`env/*.sh` and `aliases/*.sh` never get committed. Put machine-specific
settings there, e.g. `env/cpp_setup.sh` or `aliases/personal.sh`.
`zed/prompts/` (Zed's prompt library database) is also git-ignored. So are micro's
history, backups and plugins, and `micro/colorschemes/seoul256-auto.micro`.

## Adding a tool

1. Add a `tool` line to a file in `checks/`.
2. If it needs shell setup, add `setup/<tool>.zsh` starting with
   `has <name> <default path> || return 0`, and source it from `zshrc.zsh`.
