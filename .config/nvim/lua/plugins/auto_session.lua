return {
	{
		"rmagatti/auto-session",
		lazy = false,
		opts = {
			log_level = "error",
			suppressed_dirs = { "~/", "~/Downloads", "/" },
			root_dir = vim.fn.stdpath("data") .. "/sessions/",
		},
	},
}
