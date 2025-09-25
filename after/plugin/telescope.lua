local builtin = require('telescope.builtin')
local my_pickers = require('custom_pickers') -- adjust the path to match your project
local pickers = require('telescope.pickers')
local finders = require('telescope.finders')
local conf = require('telescope.config').values
local actions = require('telescope.actions')
local action_state = require('telescope.actions.state')
local previewers = require('telescope.previewers')



vim.keymap.set('n', '<leader>pf', builtin.find_files, {})
vim.keymap.set('n', '<C-p>', builtin.git_files, {})
vim.keymap.set('n', '<leader>ps', builtin.live_grep, {})

vim.keymap.set('n', '<leader>cd', my_pickers.colorscheme_picker, {})


-- Set up Telescope with a small window
require('telescope').setup{
	defaults = {
		layout_strategy = 'horizontal',
		-- global default
	},
	pickers = {
		find_files = {
			layout_strategy = 'cursor',
			layout_config = {
				width = 0.5,
				height = 0.3,
			},
		},
		live_grep = {
			layout_config = {
				width = 0.7,
				height = 0.4,
			},
		},
	}
}

vim.keymap.set('n', '<leader>sl', function()
	require('telescope.builtin').find_files({
		prompt_title = "🔒 Secret Libraries",
		cwd = "../../../../../Libraries", -- change to your real path
		hidden = true,
	})
end, { desc = "Find files in secret folder" })

vim.keymap.set('n', '<leader>sn', function()
	require('telescope.builtin').find_files({
		prompt_title = "🔒 Secret Notes",
		cwd = "../../../../../Nvim_Notes", -- change to your real path
		hidden = true,
	})
end, { desc = "Find files in secret folder" })

vim.keymap.set('n', '<leader>nv', function()
	require('telescope.builtin').find_files({
		prompt_title = "🔒 Keymaps",
		cwd = vim.fn.stdpath("config") .. "\\lua\\joshDope", -- change to your real path
		hidden = true,
	})
end, { desc = "Find files in secret folder" })


vim.keymap.set("n", "<leader>ff", function()
	require('telescope.builtin').find_files({
		prompt_title = "Find Code Files",
		cwd = "C:/Users/joshDope/Documents", -- Adjust this to your project or docs folder
		hidden = true,
		find_command = { 
			"fd", "--type", "f",
			"--extension", "cpp", "--extension", "c", "--extension", "h",
			"--extension", "lua", "--extension", "py", "--extension", "js",
			"--extension", "ts", "--extension", "json", "--extension", "html",
			"--extension", "css"
		},
		layout_strategy = "horizontal",
		layout_config = {
			width = 0.85,
			height = 0.85,
			preview_width = 0.8,
			prompt_position = "top",
		},	
		attach_mappings = function(_, map)
			local actions = require("telescope.actions")
			local action_state = require("telescope.actions.state")

			map("i", "<CR>", function(prompt_bufnr)
				local entry = action_state.get_selected_entry()
				local filepath = entry.path or entry.filename
				actions.close(prompt_bufnr)
				open_file_in_floating_window(filepath)
			end)

			return true
		end,
	})
end, { desc = "Find and open file in floating window" })

