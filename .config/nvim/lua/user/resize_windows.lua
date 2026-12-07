vim.api.nvim_create_autocmd("VimResized", {
	group = vim.api.nvim_create_augroup("resize_windows", { clear = true }),
	desc = "Equalize window sizes when the terminal is resized",
	command = "wincmd =",
})
