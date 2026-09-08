return {

	-- ── conform.nvim: auto-format on save ─────────────────────────────────
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		config = function()
			require("conform").setup({
				formatters = {
					jupytext = {
						command = "jupytext",
						args = { "--to", "py:percent", "--output", "-", "$FILENAME" },
						stdin = false,
					},
				},
				formatters_by_ft = {
					python = { "ruff_format", "ruff_organize_imports" },
					ipynb = { "jupytext" },
					javascript = { "prettier" },
					typescript = { "prettier" },
					json = { "prettier" },
					yaml = { "prettier" },
					markdown = { "prettier" },
					go = { "gofmt" },
					c = { "clang_format" },
					cpp = { "clang_format" },
					java = { "google-java-format" },
					lua = { "stylua" },
				},
				format_on_save = {
					timeout_ms = 3000,
					lsp_fallback = true,
				},
			})
		end,
	},

	-- ── nvim-lint: linting as you type ────────────────────────────────────
	{
		"mfussenegger/nvim-lint",
		event = { "BufReadPost", "BufWritePost", "BufNewFile" },
		config = function()
			local lint = require("lint")

			lint.linters_by_ft = {
				python = { "ruff" }, -- ruff is 100x faster than pylint/flake8
				javascript = { "eslint_d" },
				typescript = { "eslint_d" },
			}

			-- Auto-lint on save and on entering a buffer
			vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
				callback = function()
					lint.try_lint()
				end,
			})

			-- Manually trigger with Space+cl
			vim.keymap.set("n", "<leader>cl", function()
				lint.try_lint()
			end, { desc = "Lint: run on current file" })
		end,
	},

	-- ── inc-rename: live rename preview ───────────────────────────────────
	-- Replaces Space+rn with a version that shows all references updating live
	{
		"smjonas/inc-rename.nvim",
		cmd = "IncRename",
		config = true,
		keys = {
			{
				"<leader>rn",
				function()
					return ":IncRename " .. vim.fn.expand("<cword>")
				end,
				expr = true,
				desc = "LSP: rename with live preview",
			},
		},
	},
}
