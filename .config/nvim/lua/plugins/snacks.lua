local function jump_reference(count)
	return function()
		Snacks.words.jump(count)
		vim.cmd("normal! zz")
	end
end

return {
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		keys = {
			{ "<leader>]", jump_reference(1), desc = "Goto next reference" },
			{ "<leader>[", jump_reference(-1), desc = "Goto previous reference" },
		},
		opts = {
			bigfile = { enabled = true },
			indent = { enabled = true },
			input = { enabled = true },
			scroll = { enabled = true },
			-- LSP reference highlight under the cursor.
			words = { enabled = true },
		},
	},
}
