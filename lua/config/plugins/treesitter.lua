return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",   -- auto-update parsers on plugin update
    config = function()
      require("nvim-treesitter").setup({
        -- Install parsers for these languages automatically
        ensure_installed = {
          "lua", "python", "javascript", "typescript", "tsx",
          "html", "css", "json", "yaml", "markdown",
          "bash", "c", "cpp", "rust", "go",
        },
        sync_install = false,
        auto_install = true,    -- auto-install parser when opening a new file type
        highlight = {
          enable = true,         -- enable syntax highlighting
          additional_vim_regex_highlighting = false,
        },
        indent = {
          enable = true,         -- use treesitter for smarter indentation
        },
      })
    end,
  },
}