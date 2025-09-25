--Author: Josh Cantwell

-- Map Leader
vim.g.mapleader = " "

--intro


-- File Exploring
vim.keymap.set("n", "<leader>fe", function()

	vim.cmd(":Lexplore 15")
end)
vim.keymap.set("n", "<leader>pv", function()
	vim.cmd(":Ex")

end)
vim.keymap.set("n", '<leader>ww', '<C-w>w')

-- Tab Navigation
vim.keymap.set("n", "<C-S-h>", function()

	vim.cmd(":tabprevious")

end)
vim.keymap.set("n", "<C-S-l>", function()

	vim.cmd(":tabnext")

end)


--.h/.cpp file template
vim.keymap.set("n", "<leader>cc", function()
	local cppClass = vim.fn.input("C++ Class Name: ")
	if cppClass == "" then

	else
		cppClassTemplate(cppClass)
	end
end)

--Quick Format(For floating window)
vim.keymap.set("n", "<leader>ln", function()

	vim.cmd(":set number")
end)

vim.keymap.set("n", "<A-k>", function()

	local direction = "up"

	 MoveFloatingWindow(direction)

end)
vim.keymap.set("n", "<A-j>", function()

	local direction = "down"

	 MoveFloatingWindow(direction)

end)
vim.keymap.set("n", "<A-l>", function()

	local direction = "right"

	 MoveFloatingWindow(direction)

end)

vim.keymap.set("n", "<A-h>", function()

	local direction = "left"

	 MoveFloatingWindow(direction)

end)


vim.keymap.set("n", "<leader>fd", function()

	local direction = "Height"

	 ResizeFloatingWindow(direction)

 end)
vim.keymap.set("n", "<leader>fu", function()

	local direction = "NegH"

	 ResizeFloatingWindow(direction)

 end)
vim.keymap.set("n", "<leader>fr", function()

	local direction = "Width"

	 ResizeFloatingWindow(direction)

 end)
vim.keymap.set("n", "<leader>fl", function()

	local direction = "NegW"

	 ResizeFloatingWindow(direction)

 end)
vim.keymap.set("n", "<leader>pm", function()

	 open_Window("pm")

end)

vim.keymap.set("n", "<leader>pw", function()

	 open_Window("pw")

end)

vim.keymap.set("n", "<leader>cp", function()


	cppProjectTemplate();

end)

vim.keymap.set('n', '<leader>fr',  function()
	vim.ui.input({ prompt = 'Find: ' }, function(find_text)
		if not find_text or find_text == '' then return end

		vim.ui.input({ prompt = string.format('Replace "%s" with: ', find_text) }, function(replace_text)
			if replace_text == nil then return end

			-- Escape slashes in find and replace to avoid breaking the pattern
			local escaped_find = find_text:gsub("/", "\\/")
			local escaped_replace = replace_text:gsub("/", "\\/")

			-- Construct and run the substitute command on the whole buffer
			local cmd = string.format("%%s/%s/%s/g", escaped_find, escaped_replace)
			vim.cmd(cmd)
		end)
	end)
end)

vim.keymap.set('n', '<leader>rw', function()
	local word = vim.fn.expand("<cword>")
	vim.ui.input({ prompt = 'Replace "' .. word .. '" with: ' }, function(replace)
		if replace then
			local cmd = string.format("%%s/\\<%s\\>/%s/g", word, replace)
			vim.cmd(cmd)
		end
	end)
end  )

vim.keymap.set('n', '<leader>gd', '<cmd>Telescope lsp_definitions<CR>', { noremap = true, silent = true })


vim.keymap.set("n", "<leader>cm", function()
	local project_dir = vim.fn.getcwd()
	local output_exe = project_dir .. "/build/app.exe"

	-- Open a horizontal split and create a terminal
	vim.cmd("botright split")
	vim.cmd("resize 15")
	local term_buf = vim.api.nvim_create_buf(false, true)
	local term_win = vim.api.nvim_get_current_win()
	vim.api.nvim_win_set_buf(term_win, term_buf)

	-- Use 'cmd /c' to run, but on failure, run 'pause' to wait for keypress
	-- '&&' runs next command only if previous succeeded
	-- '||' runs next command if previous failed
	local cmd = string.format(
	'cmd /c "make && %s || (echo Compilation or runtime failed. & pause)"',
	output_exe
	)

	vim.fn.termopen(cmd, {
		on_exit = function(_, code)
			-- Close only on success (exit code 0)
			if code == 0 then
				vim.schedule(function()
					if vim.api.nvim_win_is_valid(term_win) then
						vim.api.nvim_win_close(term_win, true)
					end
				end)
			end
			-- If error (non-zero code), terminal stays open until user presses a key on 'pause'
			-- After user presses a key, terminal closes automatically
		end,
	})

	vim.cmd("startinsert")
end, { desc = "Make and Run C++ in terminal split with pause on error" })

vim.keymap.set("n", "<leader>py", function()
	local file_path = vim.api.nvim_buf_get_name(0)
	local file_ext = file_path:match("^.+(%..+)$") or ""

	-- Determine how to run it based on file extension
	local run_cmd
	if file_ext == ".py" then
		run_cmd = string.format('python "%s"', file_path)
	elseif file_ext == ".exe" then
		run_cmd = string.format('"%s"', file_path)
	elseif file_ext == ".bat" then
		run_cmd = string.format('cmd /c "%s"', file_path)
	else
		vim.notify("Unsupported file type: " .. file_ext, vim.log.levels.ERROR)
		return
	end

	-- Open a horizontal split terminal
	vim.cmd("botright split")
	vim.cmd("resize 15")
	local term_buf = vim.api.nvim_create_buf(false, true)
	local term_win = vim.api.nvim_get_current_win()
	vim.api.nvim_win_set_buf(term_win, term_buf)

	-- Run the command with 'pause' if it fails
	local cmd = string.format('cmd /c "%s || (echo Execution failed. & pause)"', run_cmd)

	vim.fn.termopen(cmd, {
		on_exit = function(_, code)
			-- Optionally close terminal on success
			if code == 0 then
				vim.schedule(function()
					if vim.api.nvim_win_is_valid(term_win) then
						vim.api.nvim_win_close(term_win, true)
					end
				end)
			end
			-- If error, terminal stays open until user presses a key
		end,
	})

	vim.cmd("startinsert")
end, { desc = "Run current file in terminal split with pause on error" })

