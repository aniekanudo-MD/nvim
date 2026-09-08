vim.g.mapleader = " "       -- Space is the leader key (like VS Code's Ctrl+Shift+P trigger)

local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- ─── File tree ────────────────────────────────────────────────
map("n", "<leader>e", ":NvimTreeToggle<CR>", opts)   -- Space+e toggles sidebar

-- ─── Telescope (fuzzy finder) ─────────────────────────────────
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>", opts)   -- Space+ff = find file (like Ctrl+P)
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", opts)    -- Space+fg = search in files
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>", opts)      -- Space+fb = open buffers
map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", opts)    -- Space+fh = help

-- ─── Window navigation (move between splits) ──────────────────
map("n", "<C-h>", "<C-w>h", opts)   -- Ctrl+h = move left
map("n", "<C-j>", "<C-w>j", opts)   -- Ctrl+j = move down
map("n", "<C-k>", "<C-w>k", opts)   -- Ctrl+k = move up
map("n", "<C-l>", "<C-w>l", opts)   -- Ctrl+l = move right

-- ─── Buffer management (tabs) ─────────────────────────────────
map("n", "<Tab>", ":bnext<CR>", opts)       -- Tab = next buffer
map("n", "<S-Tab>", ":bprev<CR>", opts)     -- Shift+Tab = prev buffer
map("n", "<leader>x", ":bdelete<CR>", opts) -- Space+x = close buffer

-- ─── LSP actions (these activate when LSP attaches) ───────────
map("n", "gd", vim.lsp.buf.definition, opts)          -- go to definition
map("n", "K",  vim.lsp.buf.hover, opts)               -- hover docs (like VS Code)
map("n", "<leader>rn", vim.lsp.buf.rename, opts)      -- rename symbol
map("n", "<leader>ca", vim.lsp.buf.code_action, opts) -- code actions
map("n", "gr", "<cmd>Telescope lsp_references<CR>", opts) -- find references  
map("n", "]d", function() vim.diagnostic.jump({ count = 1,  float = true }) end, { desc = "LSP: next diagnostic" }) -- next error
map("n", "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, { desc = "LSP: prev diagnostic" }) -- prev error  

-- ─── Convenience ──────────────────────────────────────────────
map("n", "<leader>w", ":w<CR>", opts)   -- Space+w = save
map("n", "<leader>q", ":q<CR>", opts)   -- Space+q = quit
map("v", "<", "<gv", opts)              -- stay in visual mode after indent
map("v", ">", ">gv", opts)

-- ─── For linters: Check full error after ]d or [d ──────────────────────────────────────────────

map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "LSP: show diagnostic popup" })

-- ── Gitsigns: add these alongside your existing keymaps ──────────────────
-- Must be inside a function that runs after gitsigns loads, or use on_attach
vim.api.nvim_create_autocmd("User", {
  pattern  = "GitSignsLoaded",
  once     = true,
  callback = function()
    local gs = require("gitsigns")

    -- Navigate between hunks (chunks of changes in the file)
    map("n", "]g", gs.next_hunk, { desc = "Git: next hunk" })
    map("n", "[g", gs.prev_hunk, { desc = "Git: prev hunk" })

    -- Stage a single hunk — the killer feature vs plain git add
    map("n", "<leader>gs", gs.stage_hunk,      { desc = "Git: stage hunk" })
    map("n", "<leader>gu", gs.undo_stage_hunk, { desc = "Git: unstage hunk" })
    map("n", "<leader>gS", gs.stage_buffer,    { desc = "Git: stage whole file" })
    map("n", "<leader>gR", gs.reset_buffer,    { desc = "Git: reset whole file" })

    -- Preview what changed in this hunk (floating diff popup)
    map("n", "<leader>gp", gs.preview_hunk,    { desc = "Git: preview hunk" })

    -- Inline blame for the current line
    map("n", "<leader>gb", gs.blame_line,      { desc = "Git: blame line" })

    -- Diff current file against HEAD
    map("n", "<leader>gd", gs.diffthis,        { desc = "Git: diff this file" })
  end,
})