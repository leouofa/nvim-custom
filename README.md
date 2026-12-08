# Neovim Configuration

[![Neovim](https://img.shields.io/badge/Neovim-0.10+-57A143?style=flat-square&logo=neovim&logoColor=white)](https://neovim.io/)
[![LazyVim](https://img.shields.io/badge/LazyVim-Starter-blue?style=flat-square)](https://github.com/LazyVim/LazyVim)
[![Lua](https://img.shields.io/badge/Lua-5.1-2C2D72?style=flat-square&logo=lua&logoColor=white)](https://www.lua.org/)
[![License](https://img.shields.io/badge/License-Apache_2.0-yellow?style=flat-square)](LICENSE)

A stripped-down, high-speed Neovim configuration built on [LazyVim](https://github.com/LazyVim/LazyVim). Designed for developers who live in the terminal—shedding heavy UI chrome in favor of raw startup speed, distraction-free editing, and seamless `tmux` pane navigation.

---

## `super-dotfiles` & `tmux` Integration

This repository is part of the [super-dotfiles](https://github.com/ninja-in-brazil/super-dotfiles) ecosystem, built to act as a unified terminal IDE alongside `tmux`.

- **Unified Pane Navigation**: Powered by [`christoomey/vim-tmux-navigator`](https://github.com/christoomey/vim-tmux-navigator), allowing seamless movement between Neovim splits and `tmux` panes without mental context-switching.
- **Zero-Friction Workflow**: Pairs with terminal-native tooling so you can jump between code, shells, and splits with identical muscle memory.

---

## Plugin Stack & Customizations

Rather than running a bloated distribution, this config intentionally disables heavy UI/motion plugins while keeping core editing ergonomics sharp:

| Category | Customization | Purpose |
| :--- | :--- | :--- |
| **Navigation** | `christoomey/vim-tmux-navigator` | Seamless `<C-h/j/k/l/\>` navigation across Neovim splits & `tmux` panes |
| **Markdown** | `conform.nvim` + `nvim-lint` | Strips out `markdownlint-cli2`; formats Markdown/MDX cleanly with `prettier` only |
| **Syntax** | `leouofa/evox-syntax` | Lazy-loaded syntax highlighting for `evox` filetypes |
| **Completion** | `saghen/blink.cmp` | Configured to auto-disable on prose/custom filetypes (`markdown`, `markdown.mdx`, `evox`) |
| **Minimalism** | `lua/plugins/disable.lua` | Intentionally disables `noice.nvim`, `bufferline.nvim`, `lualine.nvim`, `flash.nvim`, `trouble.nvim`, `mini.pairs`, `mini.ai`, and `which-key.nvim` for maximum speed and minimal visual noise |

---

## Keymaps & Workflow Highlights

### `tmux` & Split Navigation

| Keymap | Action |
| :--- | :--- |
| `<C-h>` | Move to left split / `tmux` pane |
| `<C-j>` | Move to bottom split / `tmux` pane |
| `<C-k>` | Move to top split / `tmux` pane |
| `<C-l>` | Move to right split / `tmux` pane |
| `<C-\>` | Jump to previous split / `tmux` pane |

### Buffer Autocomplete Toggle

| Keymap | Mode | Action |
| :--- | :--- | :--- |
| `<leader>ad` | Normal | Disable autocomplete for the current buffer |
| `<leader>ae` | Normal | Enable autocomplete for the current buffer |

---

## Quick Start

1. **Clone the repository** to your Neovim config directory:
   ```sh
   git clone https://github.com/ninja-in-brazil/nvim.git ~/.config/nvim
   ```
2. **Launch Neovim**:
   ```sh
   nvim
   ```
   `lazy.nvim` will automatically bootstrap and install all configured plugins.
3. **Explore base keymaps**: Refer to the [LazyVim documentation](https://lazyvim.github.io/installation) for underlying defaults.
