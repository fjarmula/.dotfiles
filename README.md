# Dotfiles

Personal macOS configuration for Zsh, Ghostty, Neovim, Zed, AeroSpace, Raycast,
and IdeaVim.

## Install

```bash
git clone https://github.com/fjarmula/.dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./bootstrap.sh
```

Bootstrap installs Homebrew if needed, installs the core CLI tools and apps,
links the configs into your home directory, and opens the Raycast settings
backup for import. It replaces existing files at the linked config paths and
disables Spotlight's **Cmd + Space** shortcut for Raycast.

The [`Brewfile`](Brewfile) contains a broader app and package list than
bootstrap. To install that list as well, run:

```bash
brew bundle --file=Brewfile
```

## Shell behavior

Every interactive Zsh shell gets the shared Homebrew and asdf `PATH` entries,
`EDITOR` and `VISUAL` set to `nvim`, and a basic `ls` alias. Ghostty alone loads
Starship, fzf, zoxide, Zsh autosuggestions, syntax highlighting, and Vi key
bindings.
The check requires both `TERM_PROGRAM=ghostty` and `GHOSTTY_RESOURCES_DIR`.
Terminal.app and integrated editor terminals keep the macOS prompt and key bindings.
Zed's Vim mode affects its editor, not its terminal.

## Linked configs

| Repository file or directory | Destination |
| --- | --- |
| `.zshrc` | `~/.zshrc` |
| `.config/ghostty`, `.config/starship.toml` | `~/.config/ghostty`, `~/.config/starship.toml` |
| `.config/nvim`, `.config/bat` | `~/.config/nvim`, `~/.config/bat` |
| `.config/zed/settings.json`, `.config/zed/keymap.json` | `~/.config/zed/` |
| `.config/aerospace` | `~/.config/aerospace` |
| `.ideavimrc` | `~/.ideavimrc` |

See [`cheatsheet.vim`](cheatsheet.vim) for Neovim shortcuts and terminal usage.

Zed's `auto_install_extensions` setting records which extensions to install on
a fresh setup. The extension files themselves remain in Zed's application data
outside this repository. When adding or removing an extension, update its entry
in `.config/zed/settings.json` to keep the list in sync.

## Window management

AeroSpace provides seven persistent workspaces. New windows float; Raycast moves
and resizes them.

| Shortcut | Action |
| --- | --- |
| Option + 1–7 | Switch workspace |
| Option + Shift + 1–7 | Move window to workspace |
| Option + Tab | Return to previous workspace |
| Option + Shift + Tab | Move workspace to next monitor |
| Option + Cmd + H/J/K/L | Move window to left/bottom/top/right half |
| Option + F | Maximize window |
| Option + Cmd + C | Almost maximize window |

Run `aerospace reload-config` once after setup to enable automatic reloads. Its
floating rule applies to newly detected windows; run
`aerospace run-callback --for-every-window on-window-detected` to apply it to
windows that are already open.

## Finish Raycast setup

Bootstrap opens the encrypted [`raycast/window-management.rayconfig`](raycast/window-management.rayconfig)
backup. The import needs a few manual steps:

1. Enter the export passphrase; it is not stored in this repository.
2. Import only **Settings, Aliases & Hotkeys**. The backup is a full Raycast export,
   so leave its other data categories unselected.
3. Grant Raycast and AeroSpace access in **System Settings → Privacy & Security → Accessibility**.
4. Set Raycast's launcher to **Cmd + Space** if needed. Log out and back in if
   macOS still intercepts that shortcut.

To reopen the import without rerunning bootstrap, run
`bash ~/.dotfiles/raycast/restore.sh`.
