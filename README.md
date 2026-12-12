# Neovim Dotfiles

A small, TypeScript-focused Neovim setup with IDE features and no plugin-manager framework.

![Neovim](https://img.shields.io/badge/Neovim-0.12%2B-57A143?logo=neovim&logoColor=white)
![TypeScript](https://img.shields.io/badge/TypeScript-7%2B-3178C6?logo=typescript&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-yellow.svg)

## Why this config?

Most Neovim distributions are powerful, but they also bring a large stack of plugins, defaults, and framework conventions. This project takes the opposite approach: a compact, auditable configuration for everyday TypeScript/JavaScript work.

- **Small by design** — six plugins, clear file layout, no hidden magic.
- **TypeScript-first** — native `tsc` language server, Prettier formatting, Blink completion.
- **No plugin-manager bootstrap** — uses Neovim 0.12's built-in `vim.pack`; plugin management only needs Neovim and Git.
- **Reproducible** — plugin revisions are pinned in `nvim-pack-lock.json`.
- **Portable** — managed as a [Chezmoi](https://www.chezmoi.io/) source tree and installable on any Linux machine.

## Features

| Area | What you get |
| --- | --- |
| **Navigation** | Fuzzy file picker, project-wide grep, buffer switcher, recent files, file explorer |
| **Completion** | [blink.cmp](https://github.com/saghen/blink.cmp) with automatic documentation |
| **LSP** | TypeScript 7+ native language server (`tsc --lsp`), diagnostics, hover, go-to-definition |
| **Formatting** | Format on save with [conform.nvim](https://github.com/stevearc/conform.nvim) |
| **Git** | Inline hunk signs, stage/reset/preview hunks, line blame via [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) |
| **Syntax** | [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) highlighting |
| **Editing** | Relative numbers, 2-space indentation, persistent undo, system clipboard, centered scrolling, trailing-whitespace cleanup |

## Requirements

| Requirement | Notes |
| --- | --- |
| **Neovim 0.12+** | Required for the built-in `vim.pack` plugin manager |
| **Git** | Used by `vim.pack` to install and update plugins |
| **TypeScript 7+** | Provides the native LSP server. Verify with `tsc --version` |
| **ripgrep** | Required for project-wide search (`<Space>/`) |
| **fd** *(recommended)* | Faster file finder; Snacks falls back to `find` without it |
| **Formatters** *(optional)* | Install only the ones you use |

Install TypeScript globally if you do not already have a suitable `tsc` binary:

```sh
npm install -g typescript
```

The language server only attaches when `tsc --version` reports **7.0 or newer**. Older TypeScript versions and legacy `tsserver` are intentionally not used.

## Installation

### Recommended: Chezmoi

If you already have a Neovim configuration, back it up first:

```sh
mv ~/.config/nvim ~/.config/nvim.backup
```

Install [Chezmoi](https://www.chezmoi.io/install/), then apply this repository as your source:

```sh
chezmoi init --apply https://github.com/dev-himel-0o0/neovim-dotfiles.git
```

If you already manage dotfiles with Chezmoi, apply this repository from a separate clone instead:

```sh
git clone https://github.com/dev-himel-0o0/neovim-dotfiles.git ~/dotfiles/neovim
chezmoi --source ~/dotfiles/neovim diff
chezmoi --source ~/dotfiles/neovim apply
```

Preview changes with `chezmoi diff` and apply them with `chezmoi apply`; update a normal Chezmoi install with `chezmoi update`. When using a separate clone via `--source`, pass that flag to these commands as well.

### Try it without installing

Run the configuration directly from a clone, with plugins and state isolated from your real setup:

```sh
git clone https://github.com/dev-himel-0o0/neovim-dotfiles.git
cd neovim-dotfiles

XDG_CONFIG_HOME="$PWD/dot_config" \
XDG_DATA_HOME=/tmp/nvim-dotfiles/data \
XDG_STATE_HOME=/tmp/nvim-dotfiles/state \
XDG_CACHE_HOME=/tmp/nvim-dotfiles/cache \
nvim
```

The first launch clones the plugins, so it needs network access and may take a few seconds. Later launches use the cached copies under `/tmp/nvim-dotfiles`.

### Manual install

Without Chezmoi, back up an existing configuration and copy the tree into place:

```sh
[ -e ~/.config/nvim ] && mv ~/.config/nvim ~/.config/nvim.backup
git clone https://github.com/dev-himel-0o0/neovim-dotfiles.git
cp -R neovim-dotfiles/dot_config/nvim ~/.config/nvim
```

Updates then require pulling the repository and copying the files again; Chezmoi is the better choice for long-term use.

## First launch

1. Start Neovim and let `vim.pack` install the six plugins.
2. Run `:checkhealth` and resolve anything marked as an error.
3. Confirm the TypeScript server is available with `tsc --version`.
4. Install the Treesitter parsers you need, for example:

   ```vim
   :TSInstall typescript tsx javascript lua json yaml markdown
   ```

5. Optionally install formatters. Format-on-save uses these external tools:

   | File types | Formatter |
   | --- | --- |
   | JavaScript, TypeScript, JSON, HTML, CSS, SCSS, Markdown, YAML | `prettier` |
   | Lua | `stylua` |
   | Bash / shell | `shfmt` |
   | Go | `gofmt` |
   | Rust | `rustfmt` |
   | SQL | `pg_format` |

   Run `:ConformInfo` to see which formatters are available.

## Keymaps

Leader key: **Space**.

### General and windows

| Key | Action |
| --- | --- |
| `<Space>w` | Save file |
| `<Space>q` | Quit window |
| `<Esc>` | Clear search highlights |
| `<C-h>` `<C-j>` `<C-k>` `<C-l>` | Move between windows |
| `<Space>sv` / `<Space>sh` | Vertical / horizontal split |
| `<Space>se` | Equalize splits |
| `<Space>sx` | Close split |
| `<C-d>` / `<C-u>` | Half-page scroll, centered |
| `n` / `N` | Next / previous search result, centered |
| `J` / `K` (visual) | Move selected lines down / up |

### Search and files

| Key | Action |
| --- | --- |
| `<Space>ff` | Find files |
| `<Space>fg` | Find Git files |
| `<Space>/` | Search project |
| `<Space>fb` | Find buffers |
| `<Space>fr` | Recent files |
| `<Space>e` | File explorer |

### LSP and Git

| Key | Action |
| --- | --- |
| `gd` | Go to definition |
| `K` | Hover documentation |
| `]c` / `[c` | Next / previous Git hunk |
| `<Space>hs` / `<Space>hr` | Stage / reset hunk |
| `<Space>hS` / `<Space>hR` | Stage / reset buffer |
| `<Space>hp` | Preview hunk |
| `<Space>hb` | Show line blame |
| `<Space>tb` | Toggle inline line blame |
| `ih` (operator/visual) | Select Git hunk |

## Project structure

```text
dot_config/nvim/
├── init.lua                 # entry point and load order
├── nvim-pack-lock.json      # pinned plugin revisions (commit this)
└── lua/
    ├── config/
    │   ├── options.lua      # editor options
    │   ├── keymaps.lua      # global keymaps
    │   ├── autocmds.lua     # yank highlight, whitespace trim, Treesitter
    │   └── lsp.lua          # tsc language server and diagnostics
    └── plugins/
        ├── init.lua         # vim.pack specs and setup imports
        └── *.lua            # per-plugin configuration
```

The Chezmoi `dot_config/` prefix maps directly to `~/.config/` when applied. Root documentation files are excluded via `.chezmoiignore`, so only the Neovim configuration is deployed. [AGENTS.md](AGENTS.md) contains additional maintenance notes for AI coding agents.

## Customization

### Add a plugin

1. Add its source to `vim.pack.add()` in `dot_config/nvim/lua/plugins/init.lua`.
2. Create `dot_config/nvim/lua/plugins/<name>.lua` with its setup.
3. Add `require("plugins.<name>")` at the bottom of `plugins/init.lua`.
4. Restart Neovim and commit the updated `nvim-pack-lock.json`.

### Update plugins

```vim
:lua vim.pack.update()
```

Review the proposed changes in the buffer, then `:write` to confirm or `:quit` to discard. Commit the updated lockfile afterward. Do not edit `nvim-pack-lock.json` by hand.

## Troubleshooting

| Problem | Fix |
| --- | --- |
| TypeScript LSP is not attaching | Check `tsc --version` is 7+ and run `:checkhealth vim.lsp` |
| Picker finds nothing | Install `ripgrep` for search and `fd` for faster file lists; check `:messages` |
| Format-on-save does nothing | Install the formatter for that file type and check `:ConformInfo` |
| No Treesitter highlighting | Install the parser with `:TSInstall <language>` |
| Clipboard does not work | Install `wl-clipboard` on Wayland or `xclip`/`xsel` on X11 |
| First start seems frozen | `vim.pack` is cloning plugins; wait for the install to finish |

## License

Released under the [MIT License](LICENSE). Copyright © 2026 Shahadat Himel.

Built on the work of the Neovim team and the maintainers of Snacks, Blink, conform.nvim, gitsigns.nvim, nvim-lspconfig, and nvim-treesitter.
