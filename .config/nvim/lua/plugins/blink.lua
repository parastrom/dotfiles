return {
	{
		"saghen/blink.cmp",
		event = "InsertEnter",
		dependencies = { "rafamadriz/friendly-snippets" },
		version = "v1.*",
		opts = {
			completion = {
				accept = { auto_brackets = { enabled = true } },
				trigger = { show_on_insert_on_trigger_character = false },
			},
			signature = { enabled = true },
			sources = {
				-- lazydev completes require() paths and module names in Lua files.
				per_filetype = { lua = { inherit_defaults = true, "lazydev" } },
				providers = {
					lazydev = { name = "LazyDev", module = "lazydev.integrations.blink", score_offset = 100 },
				},
			},
			keymap = {
				["<CR>"] = { "accept", "fallback" },
				-- fallback: with the menu closed, <C-k> runs LSP signature help.
				["<C-j>"] = { "select_next", "fallback" },
				["<C-k>"] = { "select_prev", "fallback" },
			},
		},
	},
}
