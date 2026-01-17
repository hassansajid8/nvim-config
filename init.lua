require("config.lazy")

-- treat .agi files as .py
vim.filetype.add({
	extension = {
		agi = "python",
	},
})

-- show line numbers
vim.opt.number = true

-- mapleader
vim.g.mapleader = ","
