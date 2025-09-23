vim.api.nvim_create_autocmd("TextYankPost", {
	group = vim.api.nvim_create_augroup("highlight_yank", { clear = true }),
	desc = "Highlight selection on yank",
	callback = function()
		if vim.highlight and vim.highlight.on_yank then
			vim.highlight.on_yank({ higroup = "IncSearch", timeout = 200, on_visual = true })
		end
	end,
})
