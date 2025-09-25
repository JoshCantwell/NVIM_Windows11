local M = {}

-- Helper: Run a shell command and return output
local function run_cmd(cmd)
	local output = vim.fn.system(cmd)
	local code = vim.v.shell_error
	return output, code
end

-- Show output in a floating window
local function show_output(title, text)
	local buf = vim.api.nvim_create_buf(false, true)
	vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.split(text, "\n"))

	local width = math.floor(vim.o.columns * 0.6)
	local height = math.floor(vim.o.lines * 0.4)
	local row = math.floor((vim.o.lines - height) / 2)
	local col = math.floor((vim.o.columns - width) / 2)

	vim.api.nvim_open_win(buf, true, {
		relative = "editor",
		width = width,
		height = height,
		row = row,
		col = col,
		style = "minimal",
		border = "rounded",
		title = title,
		title_pos = "center",
	})
end

---------------------------------------------------------------------
-- Git Add
---------------------------------------------------------------------
function M.git_add()
	local output, code = run_cmd("git add .")
	if code == 0 then
		vim.notify("✅ Git add successful", vim.log.levels.INFO)
	else
		show_output("Git Add Error", output)
	end
end

---------------------------------------------------------------------
-- Git Commit
---------------------------------------------------------------------
function M.git_commit()
	-- Ask for a commit message
	local commit_msg = vim.fn.input("Commit message: ")
	if commit_msg == "" then
		vim.notify("❌ Commit aborted: empty message", vim.log.levels.WARN)
		return
	end

	local output, code = run_cmd("git commit -m \"" .. commit_msg .. "\"")
	if code == 0 then
		show_output("Git Commit", output)
	else
		show_output("Git Commit Error", output)
	end
end

---------------------------------------------------------------------
-- Git Push
---------------------------------------------------------------------
function M.git_push()
	local output, code = run_cmd("git push")
	if code == 0 then
		show_output("Git Push", output)
	else
		show_output("Git Push Error", output)
	end
end

return M

