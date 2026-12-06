return {
	{
		"nvim-neotest/neotest",
		cmd = { "Neotest" },
		keys = {
			{
				"<leader>to",
				function()
					require("neotest").output_panel.toggle()
				end,
				desc = "Neotest: Toggle output panel",
			},
		},
		dependencies = {
			"nvim-neotest/nvim-nio",
			"nvim-lua/plenary.nvim",
			"nvim-treesitter/nvim-treesitter",
			"mrcjkb/rustaceanvim",
		},
		config = function()
			require("neotest").setup({
				adapters = { require("rustaceanvim.neotest") },
				output_panel = {
					enabled = true,
					open = "botright vsplit | vertical resize 80",
					open_on_run = true,
				},
			})
		end,
	},
}
