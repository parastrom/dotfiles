return {
	{
		"mrjones2014/smart-splits.nvim",
		-- not lazy: the tmux backend sets @pane-is-vim only when the plugin loads
		lazy = false,
		opts = {
			mux = { backend = "smart-splits-backend-tmux" },
		},
		dependencies = {
			{ "smart-splits-nvim/backend-tmux", main = "smart-splits-backend-tmux" },
		},
	},
}
