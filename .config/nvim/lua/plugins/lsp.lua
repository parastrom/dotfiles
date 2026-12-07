-- Per-server settings. Rust is handled by rustaceanvim.
local servers = {
	bashls = {},
	clangd = { cmd = { "clangd", "--offset-encoding=utf-32" } },
	html = {},
	jsonls = {},
	lua_ls = {
		settings = {
			Lua = {
				workspace = { checkThirdParty = false },
				telemetry = { enabled = false },
			},
		},
	},
	marksman = {},
	ruff = {},
	solidity = {},
	sqlls = {},
	ts_ls = {
		-- Drop ts_ls diagnostics.
		handlers = { ["textDocument/publishDiagnostics"] = function() end },
	},
	ty = {},
	yamlls = {},
	zls = {},
}

return {
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		cmd = { "Mason" },
		dependencies = {
			"williamboman/mason.nvim",
			"williamboman/mason-lspconfig.nvim",
			"saghen/blink.cmp",
		},
		config = function()
			require("mason").setup({ ui = { border = "rounded" } })
			require("mason-lspconfig").setup({
				ensure_installed = vim.tbl_keys(servers),
				automatic_enable = false,
			})

			-- blink.cmp loads on InsertEnter, so set its capabilities here before any server starts.
			vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })
			for name, cfg in pairs(servers) do
				vim.lsp.config(name, cfg)
			end
			vim.lsp.enable(vim.tbl_keys(servers))

			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("user_lsp_attach", { clear = true }),
				callback = function(args)
					local client = vim.lsp.get_client_by_id(args.data.client_id)
					-- ty gives the hover.
					if client and client.name == "ruff" then
						client.server_capabilities.hoverProvider = false
					end
					require("user.keymaps").map_lsp_keybinds(args.buf)
				end,
			})

			vim.lsp.inlay_hint.enable(true)
		end,
	},
}
