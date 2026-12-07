return {
	{
		"smart-splits-nvim/smart-splits.nvim",
		-- Not lazy: tmux learns that this pane runs Neovim only when the plugin loads.
		lazy = false,
		dependencies = {
			{ "smart-splits-nvim/backend-tmux", main = "smart-splits-backend-tmux" },
		},
		opts = {
			mux = { backend = "smart-splits-backend-tmux" },
		},
	},
}
