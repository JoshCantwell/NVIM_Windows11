local pickers = require("telescope.pickers")
local finders = require("telescope.finders")
local conf = require("telescope.config").values
local actions = require("telescope.actions")
local action_state = require("telescope.actions.state")




function open_Window(command)

	if command == "pm" then
		vim.cmd(":enew")
		vim.cmd(":set fillchars=eob:\\ ")
		vim.cmd(":set laststatus=0")
		vim.cmd(":setlocal nonumber norelativenumber")
	end

	buf = vim.api.nvim_create_buf(false, true) -- create new emtpy buffer

	vim.api.nvim_buf_set_option(buf, 'bufhidden', 'wipe')


	-- get dimensions
	local width = vim.api.nvim_get_option("columns")
	local height = vim.api.nvim_get_option("lines")

	-- calculate our floating window size
	local win_height = math.ceil(height * 0.4 - 4)
	local win_width = math.ceil(width * 0.4)

	-- and its starting position (Center position)
	--local row = math.ceil((height - win_height) / 2 - 1)
	--local col = math.ceil((width - win_width) / 2)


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

	vim.cmd(":highlight NormalFloat guibg=0")

	vim.cmd(":Ex")

	vim.g.netrw_liststyle = 2

end

-- Used for opening chosen file in a floating window quickly
function open_file_in_floating_window(filepath)
	local buf = vim.api.nvim_create_buf(false, true)
	vim.api.nvim_buf_set_option(buf, 'bufhidden', 'wipe')

	local width = vim.o.columns
	local height = vim.o.lines

	local win_width = math.floor(width * 0.8)
	local win_height = math.floor(height * 0.8)

	local row = math.floor((height - win_height) / 2)
	local col = math.floor((width - win_width) / 2)

	local opts = {
		relative = 'editor',
		width = win_width,
		height = win_height,
		row = row,
		col = col,
		style = 'minimal',
		border = 'rounded',
	}

	local win = vim.api.nvim_open_win(buf, true, opts)

	local ok, lines = pcall(vim.fn.readfile, filepath)
	if ok then
		vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
	else
		vim.api.nvim_buf_set_lines(buf, 0, -1, false, { "Error loading file: " .. filepath })
	end
end


function cppClassTemplate(cppClass)
	local cwd = vim.fn.getcwd()
	local has_src = vim.fn.isdirectory(cwd .. "/src") == 1
	local has_include = vim.fn.isdirectory(cwd .. "/include") == 1

	local header_path = has_include and ("include/" .. cppClass .. ".h") or (cppClass .. ".h")
	local source_path = has_src and ("src/" .. cppClass .. ".cpp") or (cppClass .. ".cpp")

	-- Create .h file
	local header = io.open(header_path, "w")
	header:write(
	"#pragma once" .. cppClass .. "_h\n\n" ..
	"class " .. cppClass .. " {\n\n" ..
	"public:\n\t" .. cppClass .. "();\n\t~" .. cppClass .. "();\n\n" ..
	"private:\n\n};\n\n"
	)
	header:close()

	-- Create .cpp file
	local source = io.open(source_path, "w")
	source:write(
	"#include \"" .. cppClass .. ".h\"\n\n" ..
	cppClass .. "::" .. cppClass .. "() {\n\n}\n\n" ..
	cppClass .. "::~" .. cppClass .. "() {\n\n}"
	)
	source:close()

	-- Optional: open file explorer
	vim.cmd("Ex")
end


function cppProjectTemplate()
	vim.ui.input({ prompt = "Enter project name: " }, function(input)
		if input == nil or input == "" then
			print("Project name cannot be empty!")
			return
		end

		-- Create main project folder
		vim.fn.mkdir(input, "p")

		-- Create subfolders inside the project folder
		local subfolders = { "include", "build", "src", "assets" }
		for _, folder in ipairs(subfolders) do
			vim.fn.mkdir(input .. "/" .. folder, "p")
		end

		-- Define path for main.cpp
		local main_cpp_path = input .. "/src/main.cpp"

		-- C++ Hello World code lines
		local hello_world_code = {
			'#include <iostream>',
			'',
			'int main() {',

			'',
			'    std::cout << "Hello, World!" << std::endl;',

			'',
			'    return 0;',

			'',
			'}'
		}

		-- Write the Hello World program to main.cpp
		local file = io.open(main_cpp_path, "w")
		if file then
			for _, line in ipairs(hello_world_code) do
				file:write(line .. "\n")
			end
			file:close()
			print("Created " .. main_cpp_path)
		else
			print("Error: Could not create " .. main_cpp_path)
		end


		-- Define path for main.cpp
		local clangd_path = input .. "/.clangd"

		-- C++ Hello World code lines
		local clangd_code = {
			'CompileFlags:',
			'  Add:',
			'    -',
		}

		-- Write the Hello World program to main.cpp
		local file = io.open(clangd_path, "w")
		if file then
			for _, line in ipairs(clangd_code) do
				file:write(line .. "\n")
			end
			file:close()
			print("Created " .. main_cpp_path)
		else
			print("Error: Could not create " .. main_cpp_path)
		end

		-- Write Makefile
		local makefile_path = input .. "/Makefile"
		local makefile_content = {
			"CXX := g++",
			"CXXFLAGS := -Wall -Wextra -std=c++17 -Iinclude",
			"",
			"SRCDIR := src",
			"BUILDDIR := build",
			"TARGET := $(BUILDDIR)/app",
			"",
			"SOURCES := $(wildcard $(SRCDIR)/*.cpp)",
			"OBJECTS := $(patsubst $(SRCDIR)/%.cpp, $(BUILDDIR)/%.o, $(SOURCES))",
			"",
			"all: $(TARGET)",
			"",
			"$(TARGET): $(OBJECTS)",
			"\t$(CXX) $(CXXFLAGS) $^ -o $@",
			"",
			"$(BUILDDIR)/%.o: $(SRCDIR)/%.cpp | $(BUILDDIR)",
			"\t$(CXX) $(CXXFLAGS) -c $< -o $@",
			"",
			"$(BUILDDIR):",
			"\tmkdir -p $(BUILDDIR)",
			"",
			"clean:",
			"\trm -rf $(BUILDDIR) $(TARGET)",
			"",
			".PHONY: all clean",
		}	

		local mf = io.open(makefile_path, "w")
		if mf then
			for _, line in ipairs(makefile_content) do
				mf:write(line .. "\n")
			end
			mf:close()
			print("Created " .. makefile_path)
		else
			print("Error: Could not create " .. makefile_path)
		end


		-- Change Neovim's working directory to new project folder
		vim.cmd("cd " .. input)

		print("Created project folder and subdirectories for: " .. input)
		vim.cmd("Ex")          -- opens netrw explorer at current directory

	end)
end

function addGladCpp()


	
end


local my_functions = {
	GLAD = function() vim.api.nvim_out_write("You picked Option 1!\n") end,
	GLFW = function() vim.notify("You picked Option 2!") end,
	ImGUI = function() vim.notify("You picked Option 3!") end,
	SDL = function() vim.notify("you picked Option 4!") end,
}	


-- Telescope menu
vim.keymap.set("n", "<leader>ll", function()

	local opts = {} -- telescope opts

	pickers.new(opts, {
		prompt_title = "My Custom Menu",
		finder = finders.new_table {
			results = vim.tbl_keys(my_functions), -- show all option names
		},
		sorter = conf.generic_sorter(opts),
		attach_mappings = function(prompt_bufnr, map)
			actions.select_default:replace(function()
				actions.close(prompt_bufnr)
				local selection = action_state.get_selected_entry()
				if selection and my_functions[selection[1]] then
					my_functions[selection[1]]()
				else
					print("No function mapped for selection")
				end
			end)
			return true
		end,
	}):find()
end)



