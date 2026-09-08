return {

  -- ── render-markdown.nvim: styled markdown inside the buffer ───────────
  -- Headers, bullets, code blocks, tables all render with visual styling
  -- Mermaid blocks are NOT rendered inline — use Space+mp for that
  {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-tree/nvim-web-devicons",
    },
    ft = { "markdown" },  -- only loads when opening a .md file
    opts = {
      heading = {
        enabled = true,
        sign    = true,
        -- Different icon per heading level (H1 through H6)
        icons   = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
      },
      code = {
        enabled = true,
        style   = "full",   -- highlight the whole block not just the fence
        width   = "block",
      },
      bullet = {
        enabled = true,
        icons   = { "●", "○", "◆", "◇" },
      },
      checkbox = {
        enabled   = true,
        unchecked = { icon = "󰄱 " },
        checked   = { icon = "󰱒 " },
      },
      pipe_table = {
        enabled = true,
        style   = "full",   -- full table borders
      },
    },
  },

  -- ── markdown-preview.nvim: browser preview with mermaid support ────────
  -- Use this when you need to see mermaid diagrams rendered
  -- Toggle with Space+mp — opens a browser tab synced to your cursor
  {
    "iamcco/markdown-preview.nvim",
    cmd   = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    ft    = { "markdown" },
    build = function()
      -- Must load the plugin first before calling the install function
      -- This is the fix for E117: Unknown function: mkdp#util#install
      require("lazy").load({ plugins = { "markdown-preview.nvim" } })
      vim.fn["mkdp#util#install"]()
    end,
    config = function()
      vim.cmd([[do FileType]])   -- required after the lazy load fix
      vim.g.mkdp_auto_close   = 1
      vim.g.mkdp_refresh_slow = 0
      vim.g.mkdp_browser      = ""
      vim.g.mkdp_preview_options = {
        mermaid             = {},
        disable_sync_scroll = 0,
      }
      vim.keymap.set("n", "<leader>mp",
        "<cmd>MarkdownPreviewToggle<CR>",
        { desc = "Markdown: toggle browser preview" })
    end,
  },
}