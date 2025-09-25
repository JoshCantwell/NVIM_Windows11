require("joshDope.packer")
require("joshDope.remap")


require("joshDope.after")

require("plugins.cmp")

local git = require("git_utils")

vim.keymap.set("n", "<leader>ga", git.git_add, { desc = "Git Add all" })
vim.keymap.set("n", "<leader>gc", git.git_commit, { desc = "Git Commit" })
vim.keymap.set("n", "<leader>gp", git.git_push, { desc = "Git Push" })

