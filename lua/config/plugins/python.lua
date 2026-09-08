return {

  -- ── venv-selector: switch virtualenvs with a keypress ─────────────────
  {
    "linux-cultist/venv-selector.nvim",
    dependencies = {
      "neovim/nvim-lspconfig",
      "nvim-telescope/telescope.nvim",
    },
    branch = "regexp",   -- use the maintained branch
    ft     = "python",
    opts = {
      settings = {
        options = {
          notify_user_on_venv_activation = true,
        },
      },
    },
    keys = {
      { "<leader>cv", "<cmd>VenvSelect<cr>",
        desc = "Python: select venv", ft = "python" },
      { "<leader>cV", "<cmd>VenvSelectCached<cr>",
        desc = "Python: reuse last venv", ft = "python" },
    },
  },

  -- ── neotest + neotest-python: run pytest from inside nvim ─────────────
  --
  -- What this looks like in practice:
  --   def test_model_output():          ← ✓ green circle when passing
  --       assert model.predict() == 1   ← ✗ red circle + inline error when failing
  --
  -- Space+tt runs the test your cursor is on
  -- Space+tf runs all tests in the current file
  -- Space+to opens the output panel showing the full traceback
  {
    "nvim-neotest/neotest",
    dependencies = {
      "nvim-neotest/nvim-nio",
      "nvim-lua/plenary.nvim",
      "antoinemadec/FixCursorHold.nvim",
      "nvim-treesitter/nvim-treesitter",
      "nvim-neotest/neotest-python",
    },
    config = function()
      require("neotest").setup({
        adapters = {
          require("neotest-python")({
            runner = "pytest",
            -- Automatically picks up your active venv Python
            python = function()
              local venv = os.getenv("VIRTUAL_ENV")
              if venv then
                -- Windows path separator
                return venv .. "\\Scripts\\python.exe"
              end
              return "python"
            end,
            args = { "--tb=short" },  -- shorter tracebacks in output panel
          }),
        },
        status = {
          virtual_text = true,  -- ✓/✗ shown next to function definitions
          signs        = true,
        },
        output = {
          open_on_run = false,  -- don't auto-open, use Space+to to open manually
        },
      })

      local nt = require("neotest")
      vim.keymap.set("n", "<leader>tt", function() nt.run.run() end,
        { desc = "Test: run nearest" })
      vim.keymap.set("n", "<leader>tf", function() nt.run.run(vim.fn.expand("%")) end,
        { desc = "Test: run file" })
      vim.keymap.set("n", "<leader>ts", function() nt.run.run({ suite = true }) end,
        { desc = "Test: run suite" })
      vim.keymap.set("n", "<leader>to", function() nt.output.open({ enter = true }) end,
        { desc = "Test: open output" })
      vim.keymap.set("n", "<leader>tS", function() nt.summary.toggle() end,
        { desc = "Test: toggle summary" })
      vim.keymap.set("n", "]t", function() nt.jump.next({ status = "failed" }) end,
        { desc = "Test: next failure" })
      vim.keymap.set("n", "[t", function() nt.jump.prev({ status = "failed" }) end,
        { desc = "Test: prev failure" })
    end,
  },

  -- ── toggleterm: persistent terminals inside nvim ──────────────────────
  -- Official Windows/PowerShell config from toggleterm wiki
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
      -- Required PowerShell setup — must come BEFORE toggleterm.setup()
      -- This fixes blank terminal and encoding issues on Windows
      local powershell_options = {
        shell = vim.fn.executable("pwsh") == 1 and "pwsh" or "powershell",
        shellcmdflag = "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command "
          .. "[Console]::InputEncoding=[Console]::OutputEncoding="
          .. "[System.Text.Encoding]::UTF8;",
        shellredir   = "-RedirectStandardOutput %s -NoNewWindow -Wait",
        shellpipe    = "2>&1 | Out-File -Encoding UTF8 %s; exit $LastExitCode",
        shellquote   = "",
        shellxquote  = "",
      }
      for option, value in pairs(powershell_options) do
        vim.opt[option] = value
      end

      require("toggleterm").setup({
        -- Ctrl+\ toggles the terminal (standard toggleterm default)
        open_mapping = [[<c-\>]],
        size = function(term)
          if term.direction == "horizontal" then return 15
          elseif term.direction == "vertical" then
            return math.floor(vim.o.columns * 0.4)
          end
        end,
        direction  = "horizontal",  -- default: bottom pane like VS Code
        close_on_exit  = true,
        start_in_insert = true,
        float_opts = { border = "curved" },
      })

      -- Named terminals for specific tasks
      local Terminal = require("toggleterm.terminal").Terminal

      -- Floating terminal — Space+tu (quick commands)
      local float_term = Terminal:new({ direction = "float" })
      vim.keymap.set("n", "<leader>tu", function()
        float_term:toggle()
      end, { desc = "Terminal: floating" })

      -- Horizontal terminal — Space+th (default bottom pane)
      vim.keymap.set("n", "<leader>th", "<cmd>ToggleTerm direction=horizontal<CR>",
        { desc = "Terminal: horizontal" })

      -- Vertical terminal — Space+tv (side pane)
      vim.keymap.set("n", "<leader>tv", "<cmd>ToggleTerm direction=vertical<CR>",
        { desc = "Terminal: vertical" })

      -- Navigate OUT of terminal back to editor with Ctrl+hjkl
      -- (same keys you use between splits in normal mode)
      vim.api.nvim_create_autocmd("TermOpen", {
        pattern  = "term://*toggleterm#*",
        callback = function()
          local opts = { buffer = 0 }
          vim.keymap.set("t", "<esc>",   [[<C-\><C-n>]],        opts) -- exit terminal mode
          vim.keymap.set("t", "<C-h>",   [[<Cmd>wincmd h<CR>]], opts)
          vim.keymap.set("t", "<C-j>",   [[<Cmd>wincmd j<CR>]], opts)
          vim.keymap.set("t", "<C-k>",   [[<Cmd>wincmd k<CR>]], opts)
          vim.keymap.set("t", "<C-l>",   [[<Cmd>wincmd l<CR>]], opts)
        end,
      })
    end,
  },
}