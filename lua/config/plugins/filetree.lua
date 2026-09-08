return {
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      -- Required: disable netrw (Vim's built-in file browser)
      vim.g.loaded_netrw = 1
      vim.g.loaded_netrwPlugin = 1

      require("nvim-tree").setup({
        view = {
          width = 35,        -- sidebar width
          side = "left",
        },
        renderer = {
          group_empty = true,  -- collapse empty folders
          icons = {
            show = {
              file = true,
              folder = true,
              folder_arrow = true,
              git = true,    -- show git status icons
            },
          },
        },
        filters = {
          dotfiles = false,    -- show hidden files (set true to hide them)
        },
        git = {
          enable = true,       -- show git status colours
          ignore = false,
        },
        actions = {
          open_file = {
            quit_on_open = false,  -- keep tree open when opening a file
          },
        },
      })
    end,
  },
}