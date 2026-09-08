require("lazy").setup({
  -- Load each plugin category from its own file
  { import = "config.plugins.ui" },
  { import = "config.plugins.filetree" },
  { import = "config.plugins.telescope" },
  { import = "config.plugins.treesitter" },
  { import = "config.plugins.lsp" },
  { import = "config.plugins.navigation" },
  { import = "config.plugins.markdown" },
  { import = "config.plugins.quality" },
  { import = "config.plugins.python" },

  -- ── Git ───────────────────────────────────────────────────────────────
  {
    "tpope/vim-fugitive",
    cmd  = { "Git", "G" },
    keys = {
      { "<leader>gg", "<cmd>Git<cr>",              desc = "Git: status" },
      { "<leader>gc", "<cmd>Git commit<cr>",        desc = "Git: commit" },
      { "<leader>gP", "<cmd>Git push<cr>",          desc = "Git: push" },
      { "<leader>gl", "<cmd>Git log --oneline<cr>", desc = "Git: log" },
    },
  },

  -- Autopairs: auto-closes brackets, quotes, etc.
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = true,
  },

  -- Comment toggle: gcc to comment a line, gc in visual mode
  {
    "numToStr/Comment.nvim",
    opts = {},
  },

  -- Git signs in the gutter (like VS Code's source control indicators)
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      signs = {
        add    = { text = "│" },
        change = { text = "│" },
        delete = { text = "_" },
      },
    },
  },

  -- Which-key: shows available key bindings as you type
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    init = function()
      vim.o.timeout = true
      vim.o.timeoutlen = 300
    end,
    opts = {},
  },
})
