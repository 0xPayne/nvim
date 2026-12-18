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
- **LaTeX** writing with VimTeX (latexmk, Skim on macOS or the OS default PDF viewer) and spell check
- **IDE layout**: [Neo-tree](https://github.com/nvim-neo-tree/neo-tree.nvim) file tree on the left, code in the middle, Claude Code on the right
- **Live file tree** that updates as you or Claude create, delete or rename files, plus open buffers that reload when a file changes on disk
- **Navigation** with Telescope, Harpoon 2 and Oil (floating, for bulk renames)
- **Diagnostics** with Trouble
- **Claude Code** integration via `claudecode.nvim`: diffs, sending selections and files, and pane navigation without leaving the terminal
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

## IDE layout

```
┌──────────┬──────────────────────┬──────────────┐
│ Neo-tree │ code                 │ Claude Code  │
│          │                      │              │
└──────────┴──────────────────────┴──────────────┘
```

- `nvim` or `nvim <dir>` opens the file tree beside an empty editor. `nvim <file>` opens just the file, so quick edits and `git commit` stay uncluttered.
- <kbd>Space</kbd> <kbd>a</kbd> <kbd>i</kbd> opens the full layout and puts you in Claude.
- <kbd>Ctrl</kbd>+<kbd>h</kbd>/<kbd>j</kbd>/<kbd>k</kbd>/<kbd>l</kbd> moves between panes, including straight out of the Claude terminal.
- The tree watches the file system, so files Claude creates or deletes show up immediately, and it follows the file you're editing.
- Open buffers reload within a second when a file changes on disk (e.g. edits Claude makes in auto-accept mode). A buffer with unsaved changes asks before reloading.

## Keybinds

`<leader>` is <kbd>Space</kbd>.

<details open>
<summary><b>General</b></summary>

| Keys | Mode | Action |
| --- | --- | --- |
| `<C-h>` `<C-j>` `<C-k>` `<C-l>` | n | Move to the window left / below / above / right |
| `<leader>cd` | n | Open Oil in a floating window |
| `<leader>tt` | n | Toggle floating terminal |
| `<Esc><Esc>` | t | Exit terminal mode |
| `<leader>ss` | n | Toggle spell check |

</details>

<details open>
<summary><b>Copy & paste</b></summary>

`y` and `p` use the macOS clipboard (`clipboard=unnamedplus`), so yanking in Neovim and pasting elsewhere works both ways. Yanked text flashes so you can see the copy happened.

| Keys | Mode | Action |
| --- | --- | --- |
| `y` / `yy` | n, v | Copy to the system clipboard |
| `p` / `P` | n | Paste after / before the cursor |
| `P` | v | Replace the selection and keep the clipboard (`p` swaps the replaced text into it) |
| `x` / `X` | n | Delete a character without touching the clipboard |
| <kbd>Cmd</kbd>+<kbd>V</kbd> | any | Paste from the terminal, including into the Claude prompt |

**Copying from the Claude pane:** drag over the text with the mouse, or press `<Esc><Esc>` and select with `v`, then press `y`. Don't use <kbd>Ctrl</kbd>+<kbd>C</kbd> there, because it interrupts Claude. Press `i` to go back to typing.

`d`, `c` and `s` still put what they remove on the clipboard, like a cut.

</details>

<details open>
<summary><b>File tree (Neo-tree)</b></summary>

| Keys | Action |
| --- | --- |
| `<leader>e` | Toggle file tree |
| `<leader>E` | Reveal current file in the tree |

Inside the tree:

| Keys | Action |
| --- | --- |
| `<CR>` | Open file / expand folder |
| `s` / `S` | Open in vertical / horizontal split |
| `P` | Toggle preview |
| `a` / `A` | Add file / folder (end a name with `/` to make a folder) |
| `d` | Delete |
| `r` | Rename |
| `c` / `m` | Copy / move |
| `y` / `x` / `p` | Copy / cut / paste to clipboard |
| `H` | Toggle hidden (dot and gitignored) files |
| `/` | Fuzzy filter |
| `.` / `<BS>` | Set root / go up a directory |
| `R` | Refresh |
| `<leader>as` | Add file (or visual selection of files) to Claude |
| `?` | Show all tree keybinds |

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
| `<leader>xl` | LSP definitions / references |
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
| `<leader>ai` | n | Open the IDE layout (tree + Claude) and focus Claude |
| `<leader>ac` | n | Toggle Claude |
| `<leader>af` | n | Focus Claude |
| `<leader>ar` | n | Resume session |
| `<leader>aC` | n | Continue session |
| `<leader>am` | n | Select model |
| `<leader>ab` | n | Add current buffer |
| `<leader>as` | v | Send selection (and focus Claude) |
| `<leader>as` | n (tree / Oil) | Add file under the cursor |
| `<leader>aa` | n | Accept diff |
| `<leader>ad` | n | Deny diff |
| `<C-h>` `<C-j>` `<C-k>` `<C-l>` | t (Claude) | Leave the Claude terminal for the window in that direction |
| `<S-CR>` | t (Claude) | New line in the prompt |

The integration starts on launch, so running `claude` in another terminal and typing `/ide` also connects to this Neovim.

</details>

<details>
<summary><b>LeetCode</b></summary>

Start with `nvim leetcode.nvim`, then use `:Leet` commands.

</details>

## License

[MIT](LICENSE)
