function FindAndReplaceInBuffer()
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
end


function ReplaceWordUnderCursor()
	local word = vim.fn.expand("<cword>")
	vim.ui.input({ prompt = 'Replace "' .. word .. '" with: ' }, function(replace)
		if replace then
			local cmd = string.format("%%s/\\<%s\\>/%s/g", word, replace)
			vim.cmd(cmd)
		end
	end)
end
