return {
  {
    "nvim-telescope/telescope.nvim",
    version = "*", -- Updated from branch = "0.1.x" for Neovim 0.11+ compatibility
    dependencies = {
      "nvim-lua/plenary.nvim",
      {
        "nvim-telescope/telescope-fzf-native.nvim",
        build = function(plugin)
          local is_win = vim.fn.has("win32") == 1
          local cmd

          if vim.fn.executable("cmake") == 1 then
            cmd = is_win
                and
                "cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release && cmake --install build --prefix build"
                or "cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release"
          elseif not is_win and vim.fn.executable("make") == 1 then
            cmd = "make"
          else
            vim.notify(
              "telescope-fzf-native: Install cmake (and a C compiler) then run :Lazy build telescope-fzf-native.nvim",
              vim.log.levels.WARN
            )
            return
          end

          local obj = vim.system({ is_win and "cmd" or "sh", is_win and "/c" or "-c", cmd }, { cwd = plugin.dir }):wait()
          if obj.code ~= 0 then
            vim.notify("telescope-fzf-native build failed:\n" .. (obj.stderr or ""), vim.log.levels.ERROR)
          end
        end,
      },
    },
    config = function()
      local telescope = require("telescope")
      local actions   = require("telescope.actions")

      telescope.setup({
        defaults = {
          file_ignore_patterns = { "node_modules", ".git", "dist", "build" },
          mappings = {
            i = {
              ["<C-k>"] = actions.move_selection_previous,
              ["<C-j>"] = actions.move_selection_next,
              ["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist,
              ["<esc>"] = actions.close,
            },
          },
          layout_config = {
            horizontal = { preview_width = 0.55 },
          },
        },
        pickers = {
          find_files = { hidden = true },
        },
      })

      -- Safely load fzf so Telescope still works even if cmake wasn't installed yet
      pcall(telescope.load_extension, "fzf")
    end,
  },
}
