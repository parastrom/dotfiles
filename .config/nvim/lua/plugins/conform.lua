return {
	{
		"stevearc/conform.nvim",
		event = "BufWritePre",
		cmd = { "ConformInfo", "Format" },
		opts = {
			formatters_by_ft = {
				lua = { "stylua" },
				python = { "ruff_format" },
				json = { "prettier" },
				yaml = { "prettier" },
				markdown = { "prettier" },
				rust = { "rustfmt" },
				c = { "clang_format" },
				cpp = { "clang_format" },
			},
			default_format_opts = { lsp_format = "fallback" },
			format_on_save = { timeout_ms = 500 },
		},
		config = function(_, opts)
			local conform = require("conform")
			conform.setup(opts)
			vim.api.nvim_create_user_command("Format", function()
				conform.format()
			end, { desc = "Format current buffer" })
		end,
	},
}
