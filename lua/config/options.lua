local opt = vim.opt

-- Line numbers
opt.number = true           -- show line numbers
opt.relativenumber = true   -- relative numbers for jumping (e.g. 5j, 3k)

-- Tabs and indentation
opt.tabstop = 2             -- 2 spaces per tab
opt.shiftwidth = 2          -- indent size
opt.expandtab = true        -- use spaces instead of tabs
opt.smartindent = true      -- auto-indent new lines

-- Appearance
opt.termguicolors = true    -- enable 24-bit colour (required by most themes)
opt.cursorline = true       -- highlight the current line
opt.signcolumn = "yes"      -- always show the gutter (prevents layout jumping)
opt.wrap = false            -- disable line wrapping

-- Search
opt.ignorecase = true       -- case-insensitive search...
opt.smartcase = true        -- ...unless you type a capital letter
opt.hlsearch = false        -- don't keep matches highlighted after searching
opt.incsearch = true        -- highlight as you type

-- System clipboard
opt.clipboard = "unnamedplus"  -- yank/paste uses Windows clipboard (Ctrl+V works)

-- Splits (mirrors VS Code behaviour)
opt.splitright = true       -- new vertical splits open on the right
opt.splitbelow = true       -- new horizontal splits open below

-- Misc
opt.scrolloff = 8           -- keep 8 lines visible above/below cursor
opt.mouse = "a"             -- enable mouse support
opt.undofile = true         -- persistent undo history across sessions
opt.updatetime = 250        -- faster CursorHold events (used by LSP)
opt.timeoutlen = 300        -- faster which-key popup