return {

  -- ── Harpoon2: pin files, jump with one keystroke ──────────────────────
  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local harpoon = require("harpoon")

      harpoon:setup({
        settings = {
          save_on_toggle  = true,  -- persist marks when closing menu
          sync_on_ui_close = true,
        },
      })

      -- Mark current file (add to harpoon list)
      vim.keymap.set("n", "<leader>H", function()
        harpoon:list():add()
        vim.notify("󰛢 Harpoon: file marked", vim.log.levels.INFO)
      end, { desc = "Harpoon: mark file" })

      -- Open harpoon menu to see / reorder marks
      vim.keymap.set("n", "<leader>h", function()
        harpoon.ui:toggle_quick_menu(harpoon:list())
      end, { desc = "Harpoon: open menu" })

      -- Jump to pinned file by slot number (Space+1 through Space+4)
      for i = 1, 4 do
        vim.keymap.set("n", "<leader>" .. i, function()
          harpoon:list():select(i)
        end, { desc = "Harpoon: jump to file " .. i })
      end

      -- Cycle forward / backward through harpoon list
      vim.keymap.set("n", "]h", function()
        harpoon:list():next()
      end, { desc = "Harpoon: next file" })

      vim.keymap.set("n", "[h", function()
        harpoon:list():prev()
      end, { desc = "Harpoon: prev file" })
    end,
  },

  -- ── Flash.nvim: teleport cursor anywhere on screen in 3 keystrokes ────
  -- Taken directly from official README to avoid known config issues
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = {
      labels = "asdfghjklqwertyuiopzxcvbnm",
      search = {
        multi_window = true,   -- works across all visible splits
      },
      label = {
        uppercase = false,
        rainbow = {
          enabled = true,      -- colour-code labels by distance
          shade   = 5,
        },
      },
      modes = {
        char = {
          jump_labels = true,  -- enhances f/F/t/T with labels on multiple matches
        },
      },
    },
    -- Keys are defined here, not in keymaps.lua, because flash needs
    -- a lua function reference — using :lua breaks dot-repeat
    keys = {
      { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end,
        desc = "Flash: jump" },
      { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end,
        desc = "Flash: treesitter jump" },
      { "r", mode = "o",               function() require("flash").remote() end,
        desc = "Flash: remote" },
      { "R", mode = { "o", "x" },      function() require("flash").treesitter_search() end,
        desc = "Flash: treesitter search" },
      { "<c-s>", mode = { "c" },        function() require("flash").toggle() end,
        desc = "Flash: toggle in / search" },
    },
  },
}