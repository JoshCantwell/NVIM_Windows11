-- File for quick macros to complete tasks such as create class/project pretemplated out
--
-- Author: Josh Cantwell
-- Date: 10-31-23


function openWindow()

	buf = vim.api.nvim_create_buf(false, true) -- create new emtpy buffer



	vim.api.nvim_buf_set_option(buf, 'bufhidden', 'wipe')

	-- get dimensions
	local width = vim.api.nvim_get_option("columns")
	local height = vim.api.nvim_get_option("lines")

	-- calculate our floating window size
	local win_height = math.ceil(height * 0.4 - 4)
	local win_width = math.ceil(width * 0.4)

	-- and its starting position
--	local row = math.ceil((height - win_height) / 2 - 1)
--	local col = math.ceil((width - win_width) / 2)



	-- Top-right corner position
	local row = 1  -- close to the top
	local col = width - win_width - 1  -- aligned to the right


	-- set some options
	local opts = {
		border = "rounded",
		style = "minimal",
		relative = "editor",
		width = win_width,
		height = win_height,
		row = row,
		col = col
	}

	-- and finally create it with buffer attached

	win = vim.api.nvim_open_win(buf, true, opts)

	--vim.api.nvim_win_set_config(win, { row = 15, col = 15, relative = 'editor'})


	vim.cmd([[Telescope find_files]])
end


function telescopeOpen()

	local buf = vim.api.nvim_create_buf(false, true)

end

function moveFloatingWindow()
	local win = vim.api.nvim_get_current_win()
	local opt = vim.api.nvim_win_get_config(win)


	vim.api.nvim_win_set_config(win, {

		row = 0,
		col = 10,
		relative = "editor"

	})
end


















