# Neovim Complete Setup & Usage Guide

A comprehensive reference for your full Neovim configuration — plugins, commands,
keymaps, and workflow patterns all in one place.

---

## Table of Contents

1. [The Mental Model](#the-mental-model)
2. [Core Editor Basics](#core-editor-basics)
3. [Window & Split Navigation](#window--split-navigation)
4. [File Tree — nvim-tree](#file-tree--nvim-tree)
5. [Fuzzy Finder — Telescope](#fuzzy-finder--telescope)
6. [File Navigation — Harpoon2](#file-navigation--harpoon2)
7. [Cursor Movement — Flash.nvim](#cursor-movement--flashnvim)
8. [Syntax Highlighting — Treesitter](#syntax-highlighting--treesitter)
9. [LSP & IntelliSense](#lsp--intellisense)
10. [Autocompletion — nvim-cmp](#autocompletion--nvim-cmp)
11. [Formatting — conform.nvim](#formatting--conformnvim)
12. [Linting — nvim-lint](#linting--nvim-lint)
13. [Rename — inc-rename](#rename--inc-rename)
14. [Markdown — render-markdown + markdown-preview](#markdown--render-markdown--markdown-preview)
15. [Python Virtualenvs — venv-selector](#python-virtualenvs--venv-selector)
16. [Testing — neotest](#testing--neotest)
17. [Terminal — toggleterm](#terminal--toggleterm)
18. [Git — gitsigns + fugitive](#git--gitsigns--fugitive)
19. [UI — Theme, Statusline, Bufferline](#ui--theme-statusline-bufferline)
20. [Other Plugins](#other-plugins)
21. [Summary Keymap Table](#summary-keymap-table)

---

## The Mental Model

```
┌─────────────────────────────────────────┐
│  Tab bar / Bufferline (open files)      │  ← buffers
├──────────┬──────────────────────────────┤
│          │                              │
│  File    │   Editor / Splits            │  ← windows
│  Tree    │                              │
│          │                              │
├──────────┴──────────────────────────────┤
│  Statusline                             │
└─────────────────────────────────────────┘
```

- **Buffers** — every open file lives in memory as a buffer, shown as tabs at the top
- **Windows** — the visible panes (file tree is a window, editor is a window)
- **Splits** — the editor area can be divided into multiple windows
- **Normal mode** — default mode, all keymaps work here. Press `Escape` to return here
- **Insert mode** — typing mode, entered with `i`. Shows `-- INSERT --` at the bottom
- **Visual mode** — selection mode, entered with `v`

> All `Space+` keymaps only work in Normal mode. If nothing happens, press `Escape` first.

---

## Core Editor Basics

### Modes

| Action | Key |
|---|---|
| Enter insert mode | `i` |
| Insert at end of line | `A` |
| Insert on new line below | `o` |
| Insert on new line above | `O` |
| Return to normal mode | `Escape` |
| Enter visual mode (select) | `v` |
| Visual line select | `V` |

### Editing

| Action | Key |
|---|---|
| Save | `Space+w` |
| Save all open files | `:wa` |
| Quit | `Space+q` |
| Force quit without saving | `:q!` |
| Save and quit | `:wq` |
| Undo | `u` |
| Redo | `Ctrl+r` |
| Delete line | `dd` |
| Copy line | `yy` |
| Paste | `p` |
| Indent selection | `>` (stays in visual mode) |
| Dedent selection | `<` (stays in visual mode) |
| Comment toggle (line) | `gcc` |
| Comment toggle (visual) | `gc` |

### Moving Inside a File

| Action | Key |
|---|---|
| Move character | `h` `j` `k` `l` |
| Jump word forward | `w` |
| Jump word backward | `b` |
| End of line | `$` |
| Start of line | `0` |
| Top of file | `gg` |
| Bottom of file | `G` |
| Jump to line 42 | `42G` |
| Page down | `Ctrl+d` |
| Page up | `Ctrl+u` |
| Find character on line | `f` then the character |

---

## Window & Split Navigation

### Moving Between Panes

| Action | Key |
|---|---|
| Move left (into tree) | `Ctrl+h` |
| Move right | `Ctrl+l` |
| Move down | `Ctrl+j` |
| Move up | `Ctrl+k` |

> This works between the file tree, editor splits, and terminal panes — the whole
> screen is one navigable surface.

### Creating Splits

| Action | Key / Command |
|---|---|
| Vertical split (side by side) | `:vsp` |
| Horizontal split | `:sp` |
| Open file in vertical split (from tree) | `v` |
| Open file in horizontal split (from tree) | `s` |
| Close current split | `Space+q` |

### Buffer (Tab) Management

| Action | Key |
|---|---|
| Next buffer | `Tab` |
| Previous buffer | `Shift+Tab` |
| Close current buffer | `Space+x` |
| Pick buffer by name | `Space+f+b` |

---

## File Tree — nvim-tree

The sidebar file explorer, toggled with `Space+e`. After opening, press `Ctrl+h` to
move your cursor into the tree, and `Ctrl+l` to return to the editor.

### Tree Navigation

| Action | Key |
|---|---|
| Toggle tree open/close | `Space+e` |
| Move up / down | `j` / `k` |
| Open file | `Enter` |
| Open in vertical split | `v` |
| Open in horizontal split | `s` |
| Preview file (cursor stays in tree) | `Tab` |
| Expand folder | `Enter` or `l` |
| Collapse folder | `h` |
| Close tree | `q` |
| Refresh tree | `R` |

### File Management (from inside the tree)

| Action | Key |
|---|---|
| Create new file | `a` |
| Create new folder | `a` then end name with `/` |
| Rename file | `r` |
| Delete file | `d` |
| Copy file | `c` then navigate then `p` |

> **Tip:** `Tab` preview lets you peek at files without losing your place in the tree.
> Keep pressing `j/k` + `Tab` to scan files, then `Enter` to open the right one.

---

## Fuzzy Finder — Telescope

Telescope is your command centre for finding anything — files, text, buffers, LSP
symbols, help docs. Open it from Normal mode anywhere in the editor.

| Action | Key |
|---|---|
| Find file by name (like VS Code Ctrl+P) | `Space+f+f` |
| Search text in all files (like Ctrl+Shift+F) | `Space+f+g` |
| Switch between open buffers | `Space+f+b` |
| Search help docs | `Space+f+h` |
| Find LSP references | `gr` |

### Inside the Telescope Window

| Action | Key |
|---|---|
| Move up / down | `Ctrl+k` / `Ctrl+j` |
| Open selected file | `Enter` |
| Send results to quickfix | `Ctrl+q` |
| Close telescope | `Escape` |

> For large projects, `Space+f+f` is faster than the tree. Type part of any filename
> and it filters instantly across the entire project including nested folders.

---

## File Navigation — Harpoon2

Harpoon lets you pin your active working files and jump between them with a single
keystroke — no searching, no tree browsing.

### How It Works

Pin the files you are actively working on for a task. Jump between them instantly.
Reset the marks when you switch to a different task.

| Action | Key |
|---|---|
| Mark (pin) current file | `Space+H` |
| Open harpoon menu | `Space+h` |
| Jump to pinned file 1 | `Space+1` |
| Jump to pinned file 2 | `Space+2` |
| Jump to pinned file 3 | `Space+3` |
| Jump to pinned file 4 | `Space+4` |
| Next in harpoon list | `]h` |
| Previous in harpoon list | `[h` |

### Managing the List

Press `Space+h` to open the menu. Inside it:
- `j/k` to navigate
- `dd` to remove a file from the list
- `:q` to close the menu

> **Persistence:** the harpoon list saves automatically and persists across sessions.
> Your marks are still there the next day.

### Typical Workflow

```
Open train.py   → Space+H   (slot 1)
Open model.py   → Space+H   (slot 2)
Open dataset.py → Space+H   (slot 3)
Open config.py  → Space+H   (slot 4)

Now from anywhere:
Space+1  → train.py    (instant)
Space+2  → model.py    (instant)
Space+3  → dataset.py  (instant)
Space+4  → config.py   (instant)
```

---

## Cursor Movement — Flash.nvim

Flash lets you teleport your cursor anywhere visible on screen in 3 keystrokes,
replacing scrolling and repeated `hjkl` movement.

### How It Works

```
1. Press s
2. Type 2 characters of your target location
3. Flash labels every match with a coloured letter
4. Press that letter → cursor teleports there
```

If 2 characters match too many things, keep typing — flash narrows further with
each character. When only one match remains it jumps automatically.

| Key | Action |
|---|---|
| `s` | jump anywhere on screen |
| `S` | jump using treesitter nodes (selects whole functions/blocks) |
| `r` (operator-pending) | remote flash — act on distant text without moving cursor |
| `R` (visual/operator) | treesitter search across file |
| `Ctrl+s` (in `/` search) | toggle flash during search |

> **The click moment:** think of `s` as replacing `/` for navigation. Instead of
> `/def train` + Enter, press `s` + `de` + label. Same result, fewer keystrokes,
> no search history pollution. After 2 days it becomes muscle memory.

---

## Syntax Highlighting — Treesitter

Treesitter runs automatically in the background — no keymaps needed. It provides
accurate syntax highlighting, smart indentation, and powers Flash's treesitter mode.

### Managing Parsers

| Command | Action |
|---|---|
| `:TSUpdate` | update all installed parsers |
| `:TSInstall python` | install a parser for a specific language |
| `:TSInstallInfo` | list all available parsers and their status |

Languages installed automatically: `lua`, `python`, `javascript`, `typescript`,
`tsx`, `html`, `css`, `json`, `yaml`, `markdown`, `bash`, `c`, `cpp`, `rust`, `go`.

---

## LSP & IntelliSense

LSP (Language Server Protocol) provides go-to-definition, hover docs, error checking,
and code actions. Mason manages the installation of language servers.

### Installing Language Servers

```
:Mason
```

Opens the Mason UI. Press `/` to search, `i` to install. Or install directly:

```
:MasonInstall pyright ts_ls lua_ls
```

Servers installed automatically: `lua_ls`, `pyright`, `ts_ls`, `html`, `cssls`, `jsonls`.

### LSP Keymaps

| Action | Key |
|---|---|
| Go to definition | `gd` |
| Hover documentation | `K` |
| Find all references | `gr` |
| Rename symbol (with live preview) | `Space+r+n` |
| Code actions (auto-fixes) | `Space+c+a` |
| Show diagnostic popup on current line | `Space+c+d` |
| Format current file | `Space+f` |
| Next diagnostic (error/warning) | `]d` |
| Previous diagnostic | `[d` |

> **Diagnostics:** the statusline shows a warning count (⚠ 3) and bulb count (💡 2).
> Use `]d` to jump to each one. `Space+ca` on a flagged line shows available auto-fixes.
> `Space+cd` shows the full error message in a floating popup.

---

## Autocompletion — nvim-cmp

Completion suggestions appear automatically as you type in insert mode.

| Action | Key |
|---|---|
| Move down in suggestions | `Ctrl+j` |
| Move up in suggestions | `Ctrl+k` |
| Force open suggestions | `Ctrl+Space` |
| Confirm selection | `Enter` |
| Dismiss suggestions | `Ctrl+e` |
| Expand / jump through snippet | `Tab` |

Completion sources in priority order: LSP → snippets → buffer words → file paths.

---

## Formatting — conform.nvim

Files are formatted automatically on save. No keymap needed for daily use.

### Formatters by Language

| Language | Formatter |
|---|---|
| Python | `ruff_format` + `ruff_organize_imports` |
| JavaScript / TypeScript | `prettier` |
| JSON / YAML / Markdown | `prettier` |
| Go | `gofmt` |
| C / C++ | `clang_format` |
| Java | `google-java-format` |
| Lua | `stylua` |
| Jupyter notebooks | `jupytext` |

### Notes

- Python formatting uses **ruff** which replaces both black and isort — it formats
  code style and sorts imports in one pass on every save
- Long lines over 88 characters are automatically wrapped to multiple lines — this
  is correct PEP8 behaviour, not an error
- Run `:ConformInfo` to see which formatters are active for the current file
- If a formatter is missing, install it via `:MasonInstall ruff stylua prettier clang-format`

---

## Linting — nvim-lint

Linting runs automatically after saving and when entering a buffer. Errors and
warnings appear as virtual text beside the relevant lines.

| Action | Key |
|---|---|
| Manually trigger lint | `Space+c+l` |

### Linters by Language

| Language | Linter |
|---|---|
| Python | `ruff` |
| JavaScript | `eslint_d` |
| TypeScript | `eslint_d` |

> **Reading lint output:** the number beside the warning icon in the statusline is
> the total diagnostic count. Use `]d` / `[d` to jump through them, `Space+cd` to
> read the full message, and `Space+ca` to apply an auto-fix where available.

---

## Rename — inc-rename

A live-preview rename that shows every reference updating in real time as you type
the new name, before you confirm.

| Action | Key |
|---|---|
| Rename symbol at cursor | `Space+r+n` |

After pressing `Space+rn`, type the new name and press `Enter` to confirm or
`Escape` to cancel. All references across the file update simultaneously.

---

## Markdown — render-markdown + markdown-preview

Two plugins work together for markdown editing.

### render-markdown.nvim (inline styling)

Activates automatically when you open any `.md` file. Renders inside the buffer:
- Headers styled with icons and coloured backgrounds per level
- Bullet points as real bullet symbols
- Checkboxes as actual tick boxes
- Code blocks with styled backgrounds
- Tables with full borders

| Command | Action |
|---|---|
| `:RenderMarkdown toggle` | toggle rendering on/off |
| `:RenderMarkdown enable` | force enable if not active |

### markdown-preview.nvim (browser preview + mermaid)

Opens a browser tab with full rendered preview, synced to your cursor. Use this
when you need to see mermaid diagrams rendered.

| Action | Key |
|---|---|
| Toggle browser preview | `Space+m+p` |

> **Mermaid:** render-markdown does not render mermaid diagrams inline. Use
> `Space+mp` to open the browser preview — mermaid diagrams render fully there.
> Close the browser tab directly when done, or press `Space+mp` again to stop
> the preview server cleanly.

> **Note:** markdown-preview requires Node.js v14+. If `Space+mp` does nothing,
> run `:call mkdp#util#install()` inside nvim to complete the installation,
> then try again.

---

## Python Virtualenvs — venv-selector

Detects and switches between virtualenvs (venv, pyenv, conda, poetry) with a
telescope picker. Only loads when editing Python files.

| Action | Key |
|---|---|
| Open venv picker | `Space+c+v` |
| Reuse last selected venv | `Space+c+V` |
| Check current active venv | `:VenvSelectCurrent` |

After selecting a venv, pyright and all LSP tools restart using that Python
automatically. A notification confirms the switch.

> **Jupytext workflow:** always open the `.py` paired file directly, never the
> `.ipynb`. If you get `E13: File exists` when saving, use `:w!` to force save —
> it is safe, outputs in the `.ipynb` are never touched when syncing from `.py`.

---

## Testing — neotest

Run pytest tests directly from nvim. Pass/fail status appears as symbols in the
gutter next to each test function.

```python
def test_model_output():    # ✓ green when passing
    assert model.predict() == 1

def test_bad_case():        # ✗ red when failing
    assert model.predict() == 99
```

| Action | Key |
|---|---|
| Run test under cursor | `Space+t+t` |
| Run all tests in current file | `Space+t+l` |
| Run entire test suite | `Space+t+s` |
| Open output panel (full traceback) | `Space+t+o` |
| Toggle summary panel | `Space+t+S` |
| Jump to next failed test | `]T` |
| Jump to previous failed test | `[T` |

> **Requirements:** pytest must be installed in your active venv. If symbols don't
> appear, open a terminal with `Ctrl+\` and run `pip install pytest`, then select
> your venv with `Space+cv`.

---

## Terminal — toggleterm

Persistent terminals inside nvim. Terminals remember their state — hide them and
bring them back without losing your session.

| Action | Key |
|---|---|
| Toggle horizontal terminal (default) | `Ctrl+\` |
| Floating terminal | `Space+t+u` |
| Horizontal terminal pane | `Space+t+h` |
| Vertical terminal pane | `Space+t+v` |

### Inside the Terminal

| Action | Key |
|---|---|
| Exit terminal mode | `Escape` |
| Move to editor (left) | `Ctrl+h` |
| Move to editor (up) | `Ctrl+k` |
| Move between panes | `Ctrl+h/j/k/l` |

### Workflow Pattern

```
Ctrl+\        → open terminal at the bottom
python train.py   → run your script
Ctrl+\        → hide terminal, go back to editing
(edit code)
Ctrl+\        → bring terminal back, output is still there
```

> **AI agents:** run `codex`, `opencode`, or `claude` directly inside toggleterm.
> They open browser login if not already authenticated, then run as full interactive
> agents in the terminal pane while your code stays open in the editor.

---

## Git — gitsigns + fugitive

Two plugins together cover the full git workflow.

### gitsigns — inline change indicators

Gutter markers appear automatically in any git repository:

```
│  ← green  = new lines added
│  ← blue   = lines modified
_  ← red    = lines deleted below
```

| Action | Key |
|---|---|
| Jump to next changed chunk | `]g` |
| Jump to previous changed chunk | `[g` |
| Preview hunk diff (floating popup) | `Space+g+p` |
| Stage this hunk only | `Space+g+s` |
| Unstage this hunk | `Space+g+u` |
| Stage entire file | `Space+g+S` |
| Reset entire file to HEAD | `Space+g+R` |
| Blame current line (who wrote this) | `Space+g+b` |
| Diff current file against HEAD | `Space+g+d` |

> **Hunk staging** is the key feature — instead of `git add .` you stage specific
> chunks of changes, making your commits surgical and reviewable. Use `]g` / `[g`
> to navigate hunks, `Space+gp` to preview what changed, `Space+gs` to stage it.

### vim-fugitive — full git workflow

| Action | Key / Command |
|---|---|
| Open git status window | `Space+g+g` |
| Commit | `Space+g+c` |
| Push | `Space+g+P` |
| View git log | `Space+g+l` |

### Inside the Fugitive Status Window

| Action | Key |
|---|---|
| Expand/collapse file diff inline | `=` |
| Stage a hunk | `s` |
| Unstage a hunk | `u` |
| Open commit message buffer | `cc` |
| Close status window | `q` |

After writing your commit message in the buffer, `:wq` to save and commit.

### Full Git Commit Workflow

```
Space+gg      → open status window
j/k           → navigate to changed file
=             → expand diff inline
Space+gs      → stage specific hunk (or s inside fugitive)
cc            → write commit message
:wq           → commit
Space+gP      → push
```

---

## UI — Theme, Statusline, Bufferline

### Theme — Catppuccin (Mocha)

Dark theme applied globally. No keymaps — set once, always active.

Flavour options if you want to change: `latte` (light), `frappe`, `macchiato`, `mocha` (current).
Change `flavour = "mocha"` in `ui.lua` to switch.

### Statusline — lualine

Bottom bar showing:
- Current mode (NORMAL / INSERT / VISUAL)
- Git branch + diff stats + diagnostics count
- Current filename
- Encoding / filetype
- Cursor position

### Bufferline

Tab bar at the top showing all open buffers. Diagnostic icons appear on tabs with
errors. Navigate with `Tab` / `Shift+Tab` or click.

### which-key

Press `Space` and wait 300ms — a popup shows all available keymaps starting from
Space. Press any key to filter further. Your interactive cheatsheet, always available.

---

## Other Plugins

### nvim-autopairs

Automatically closes brackets, quotes, and parentheses as you type. No configuration
needed — works silently in the background.

### Comment.nvim

| Action | Key |
|---|---|
| Toggle comment on line | `gcc` |
| Toggle comment on selection | `gc` (visual mode) |

### nvim-web-devicons

Provides file type icons in the tree, bufferline, telescope, and statusline.
Requires a Nerd Font — use `UbuntuMono Nerd Font` in Windows Terminal settings.

---

## Opening a Project

Always open nvim from the project root in PowerShell:

```powershell
cd C:\your\project
nvim .
```

This sets the project root so telescope searches, LSP, and the file tree all scope
to your project correctly — same as `code .` in VS Code.

---

## Summary Keymap Table

### Navigation

| Key | Action |
|---|---|
| `Space+e` | toggle file tree |
| `Ctrl+h/j/k/l` | move between windows/splits/terminals |
| `Space+f+f` | find file (fuzzy) |
| `Space+f+g` | search text in all files |
| `Space+f+b` | switch open buffers |
| `Space+H` | harpoon: mark current file |
| `Space+h` | harpoon: open menu |
| `Space+1-4` | harpoon: jump to pinned file |
| `]h` / `[h` | harpoon: next / prev pinned file |
| `s` | flash: jump anywhere on screen |
| `S` | flash: treesitter jump |
| `Tab` / `Shift+Tab` | next / prev buffer |
| `Space+x` | close buffer |

### Editing

| Key | Action |
|---|---|
| `Space+w` | save |
| `Space+q` | quit |
| `u` / `Ctrl+r` | undo / redo |
| `gcc` | comment toggle |
| `gc` (visual) | comment selection |
| `>` / `<` (visual) | indent / dedent |
| `gg` / `G` | top / bottom of file |
| `]d` / `[d` | next / prev diagnostic |

### LSP

| Key | Action |
|---|---|
| `gd` | go to definition |
| `K` | hover docs |
| `gr` | find references |
| `Space+r+n` | rename symbol (live preview) |
| `Space+c+a` | code actions |
| `Space+c+d` | show diagnostic popup |
| `Space+c+l` | run linter manually |
| `Space+f` | format file |

### Git

| Key | Action |
|---|---|
| `Space+g+g` | git status (fugitive) |
| `Space+g+c` | git commit |
| `Space+g+P` | git push |
| `Space+g+l` | git log |
| `]g` / `[g` | next / prev hunk |
| `Space+g+p` | preview hunk |
| `Space+g+s` | stage hunk |
| `Space+g+u` | unstage hunk |
| `Space+g+b` | blame line |
| `Space+g+d` | diff file |

### Terminal

| Key | Action |
|---|---|
| `Ctrl+\` | toggle horizontal terminal |
| `Space+t+u` | floating terminal |
| `Space+t+h` | horizontal terminal |
| `Space+t+v` | vertical terminal |
| `Escape` | exit terminal mode |

### Testing

| Key | Action |
|---|---|
| `Space+t+t` | run test under cursor |
| `Space+t+l` | run tests in current file |
| `Space+t+s` | run full test suite |
| `Space+t+o` | open test output |
| `Space+t+S` | toggle test summary |
| `]T` / `[T` | next / prev failed test |

### Python

| Key | Action |
|---|---|
| `Space+c+v` | select virtualenv |
| `Space+c+V` | reuse last virtualenv |

### Markdown

| Key | Action |
|---|---|
| `Space+m+p` | toggle browser preview (mermaid) |

### Mason / Plugins

| Command | Action |
|---|---|
| `:Mason` | open LSP / tool installer |
| `:MasonInstall ruff` | install a specific tool |
| `:Lazy` | open plugin manager |
| `:Lazy sync` | install / update all plugins |
| `:Lazy update` | update plugins |
| `:ConformInfo` | show active formatters |
| `:VenvSelectCurrent` | show active Python venv |
| `:TSUpdate` | update treesitter parsers |
| `:RenderMarkdown toggle` | toggle markdown rendering |

---

## The 10 Keys to Drill First

| Priority | Key | Action |
|---|---|---|
| 1 | `Escape` | return to normal mode |
| 2 | `i` | start typing |
| 3 | `Ctrl+h` / `Ctrl+l` | move between tree and editor |
| 4 | `Space+e` | toggle file tree |
| 5 | `Space+w` | save |
| 6 | `Space+x` | close buffer |
| 7 | `Tab` / `Shift+Tab` | cycle buffers |
| 8 | `Space+f+f` | find file |
| 9 | `u` | undo |
| 10 | `s` | flash jump |
