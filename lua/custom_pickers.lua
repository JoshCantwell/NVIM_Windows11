local pickers = require('telescope.pickers')
local finders = require('telescope.finders')
local conf = require('telescope.config').values
local actions = require('telescope.actions')
local action_state = require('telescope.actions.state')

local M = {}

M.colorscheme_picker = function()
	local colors = vim.fn.getcompletion('', 'color')

	local last_previewed = nil

	pickers.new({
		layout_strategy = 'center',
		layout_config = {
			width = 0.2,
			height = 0.4,
		},
	}, {
		prompt_title = 'Live Colorscheme Picker',
		finder = finders.new_table {
			results = colors,
		},
		sorter = conf.generic_sorter({}),
		attach_mappings = function(prompt_bufnr, map)
			map('i', '<Up>', function()
				actions.move_selection_previous(prompt_bufnr)
				local selection = action_state.get_selected_entry()
				if selection and selection[1] ~= last_previewed then
					last_previewed = selection[1]
					vim.cmd('colorscheme ' .. selection[1])
				end
			end)

			map('i', '<Down>', function()
				actions.move_selection_next(prompt_bufnr)
				local selection = action_state.get_selected_entry()
				if selection and selection[1] ~= last_previewed then
					last_previewed = selection[1]
					vim.cmd('colorscheme ' .. selection[1])
				end
			end)

			actions.select_default:replace(function()
				actions.close(prompt_bufnr)
				local selection = action_state.get_selected_entry()
				vim.cmd('colorscheme ' .. selection[1])
			end)

			return true
		end,
	}):find()

end

return M

