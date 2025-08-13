vim.o.number = true
vim.o.clipboard = "unnamedplus"
vim.o.relativenumber = true
vim.o.termguicolors = true

vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.o.expandtab = true
vim.o.smartindent = true

vim.o.cursorline = true
vim.o.cursorlineopt = "number"

vim.o.swapfile = false
vim.o.backup = false

vim.opt.hlsearch = true
vim.opt.incsearch = true

-- No tilda if line is empty at the end
vim.opt.fillchars:append({ eob = " " })

-- highlight when yank
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.highlight.on_yank()
	end,
})
