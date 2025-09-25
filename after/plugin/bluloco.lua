require("bluloco").setup({
	style = "auto",               -- "auto" | "dark" | "light"
	transparent = true,
	italics = false,
	terminal = vim.fn.has("gui_running") == 1, -- bluoco colors are enabled in gui terminals per default.
	guicursor   = true,
})

vim.opt.termguicolors = true
vim.cmd('colorscheme bluloco-dark')
vim.cmd('set relativenumber')
vim.cmd('highlight LineNrBelow guifg=#8AD8FF')
vim.cmd('highlight LineNrAbove guifg=#88FF88')
