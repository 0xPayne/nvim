<div align="center">

# nvim

A minimal, fast Neovim configuration built on [lazy.nvim](https://github.com/folke/lazy.nvim).

[![Neovim](https://img.shields.io/badge/Neovim-0.11%2B-57A143?logo=neovim&logoColor=white)](https://neovim.io)
[![Lua](https://img.shields.io/badge/Lua-2C2D72?logo=lua&logoColor=white)](https://www.lua.org)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

<!-- Add a screenshot: save it as assets/screenshot.png and uncomment the line below -->
<!-- ![Screenshot](assets/screenshot.png) -->

</div>

## Features

- **LSP** via `nvim-lspconfig` + [Mason](https://github.com/mason-org/mason.nvim): Lua, C/C++, Java, Python, Haskell, LaTeX
- **Completion** with `nvim-cmp`, LuaSnip and lspkind icons
- **Treesitter** highlighting (`main` branch) with automatic fallback to regular syntax
- **Navigation** with Telescope, Harpoon 2 and Oil
- **LaTeX** writing with VimTeX (latexmk, Skim on macOS or the OS default PDF viewer) and spell check
- **Diagnostics** with Trouble
- **Claude Code** integration via `claudecode.nvim`
- **LeetCode** in the editor via `leetcode.nvim`, with C++ imports injected
- **Floating terminal**: a small custom plugin (`plugin/zshfloat.lua`)
- **OneDark (darker)** theme with Monokai-style syntax colors and a transparent background

## Requirements

| Dependency | Why |
| --- | --- |
| [Neovim 0.11+](https://github.com/neovim/neovim/releases) | Uses the `vim.lsp.config` API |
| `git` | Plugin management |
| [`ripgrep`](https://github.com/BurntSushi/ripgrep) | Telescope live grep |
| A C compiler + [`tree-sitter` CLI](https://github.com/tree-sitter/tree-sitter) | Building Treesitter parsers |
| A [Nerd Font](https://www.nerdfonts.com/) | Icons |
| *Optional:* a LaTeX distribution | VimTeX compiling |
| *Optional:* [Skim](https://skim-app.sourceforge.io/) (macOS) | PDF viewing with SyncTeX. Without it, PDFs open in the OS default viewer |
| *Linux only:* `xclip`, `xsel` or `wl-clipboard` | System clipboard (`<C-c>` copy) |

## Installation

**1. Install dependencies**

```sh
# macOS / Linux (Homebrew)
brew install neovim git ripgrep tree-sitter-cli

# Windows (Scoop)
scoop install neovim git ripgrep tree-sitter
```

**2. Back up any existing config, then clone**

```sh
# macOS / Linux
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null
git clone https://github.com/0xPayne/nvim.git ~/.config/nvim
```

```powershell
# Windows (PowerShell)
Move-Item $env:LOCALAPPDATA\nvim $env:LOCALAPPDATA\nvim.bak -ErrorAction SilentlyContinue
git clone https://github.com/0xPayne/nvim.git $env:LOCALAPPDATA\nvim
```

**3. Launch Neovim**

```sh
nvim
```

lazy.nvim bootstraps itself and installs every plugin at the versions pinned in `lazy-lock.json`. Run `:Mason` to install language servers.

> [!TIP]
> To make the config your own instead of tracking this repo, delete the `.git` folder inside the cloned directory.

## Structure

```
nvim/
├── init.lua               # Entry point
├── lazy-lock.json         # Pinned plugin versions
├── lua/
│   ├── config/
│   │   ├── options.lua    # Editor options
│   │   ├── keybinds.lua   # Global keymaps
│   │   └── lazy.lua       # lazy.nvim bootstrap
│   └── plugins/           # One file per plugin spec
└── plugin/
    └── zshfloat.lua       # Floating terminal
```

## Keybinds

`<leader>` is <kbd>Space</kbd>.

<details open>
<summary><b>General</b></summary>

| Keys | Mode | Action |
| --- | --- | --- |
| `<leader>cd` | n | Open Oil file explorer |
| `<leader>tt` | n | Toggle floating terminal |
| `<Esc><Esc>` | t | Exit terminal mode |
| `<C-c>` | v | Copy to system clipboard |
| `<leader>ss` | n | Toggle spell check |

</details>

<details>
<summary><b>Telescope</b></summary>

| Keys | Action |
| --- | --- |
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Open buffers |
| `<leader>fh` | Help tags |

</details>

<details>
<summary><b>Harpoon</b></summary>

| Keys | Action |
| --- | --- |
| `<leader>h` | Add file to Harpoon |
| `<C-e>` | Toggle Harpoon menu |
| `<C-p>` | Previous Harpoon file |
| `<C-n>` | Next Harpoon file |

</details>

<details>
<summary><b>LSP & Completion</b></summary>

| Keys | Mode | Action |
| --- | --- | --- |
| `<leader>cl` | n | Format buffer |
| `<C-Space>` | i | Trigger completion |
| `<Tab>` / `<S-Tab>` | i | Next / previous item |
| `<CR>` | i | Confirm completion |

</details>

<details>
<summary><b>Trouble</b></summary>

| Keys | Action |
| --- | --- |
| `<leader>xx` | Diagnostics |
| `<leader>xX` | Buffer diagnostics |
| `<leader>cs` | Symbols |
| `<leader>xL` | Location list |
| `<leader>xQ` | Quickfix list |

</details>

<details>
<summary><b>VimTeX</b></summary>

| Keys | Action |
| --- | --- |
| `<leader>lat` | Compile and view |
| `z=` | Spelling suggestions |
| `zg` | Add word to dictionary |
| `gx` | Open the PDF under the cursor in Oil |

</details>

<details>
<summary><b>Claude Code</b></summary>

| Keys | Mode | Action |
| --- | --- | --- |
| `<leader>ac` | n | Toggle Claude |
| `<leader>af` | n | Focus Claude |
| `<leader>ar` | n | Resume session |
| `<leader>aC` | n | Continue session |
| `<leader>am` | n | Select model |
| `<leader>ab` | n | Add current buffer |
| `<leader>as` | v | Send selection |
| `<leader>aa` | n | Accept diff |
| `<leader>ad` | n | Deny diff |

</details>

<details>
<summary><b>LeetCode</b></summary>

Start with `nvim leetcode.nvim`, then use `:Leet` commands.

</details>

## License

[MIT](LICENSE)
