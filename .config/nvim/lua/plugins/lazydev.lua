return {
	{
		"folke/lazydev.nvim",
		ft = "lua",
		opts = {
			library = {
				-- Load the luv types when the file uses vim.uv.
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
				-- Load the snacks.nvim types for its Snacks global.
				{ path = "snacks.nvim", words = { "Snacks" } },
			},
		},
	},
}
