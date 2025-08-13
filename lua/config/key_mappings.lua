-- Set space as a leader
vim.g.mapleader = " "

-- '-' open directory using Oil plugin
vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })

-- ZZ remaps
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- greatest remap ever
vim.keymap.set("x", "<leader>p", [["_dP]])

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Telescope keymaps
local tele_built = require("telescope.builtin")
vim.keymap.set("n", "<leader>sk", tele_built.keymaps, { desc = "[S]earch [K]eymaps" })
vim.keymap.set("n", "<leader>sf", tele_built.find_files, { desc = "[S]earch [F]iles" })
vim.keymap.set("n", "<leader>sg", tele_built.live_grep, { desc = "[S]earch by [G]rep" })
vim.keymap.set("n", "<leader><leader>", tele_built.buffers, { desc = "[ ] Find existing buffers" })
vim.keymap.set("n", "<leader>sd", tele_built.diagnostics, { desc = "[S]earch [D]iagnostics" })
vim.keymap.set("n", "<leader>sr", tele_built.resume, { desc = "[S]earch [R]esume" })
vim.keymap.set("n", "<leader>s.", tele_built.oldfiles, { desc = '[S]earch Recent Files ("." for repeat)' })
vim.keymap.set("n", "<leader><leader>", tele_built.buffers, { desc = "[ ] Find existing buffers" })
vim.keymap.set("n", "<leader>sh", tele_built.help_tags, { desc = "[S]earch [H]elp" })
vim.keymap.set("n", "<leader>sch", tele_built.command_history, { desc = "[S]earch [C]ommand [H]istory" })
vim.keymap.set("n", "<leader>sw", tele_built.grep_string, { desc = "[S]earch current [W]ord" })
vim.keymap.set("n", "<leader>gs", tele_built.git_status, { desc = "[G]it [S]tatus" })
vim.keymap.set("n", "<leader>ss", tele_built.builtin, { desc = "[T]elescope" })
vim.keymap.set("n", "<leader>go", "<cmd>LazyGit<cr>", { desc = "[G]it [O]pen" })

-- Search word in current buffer
vim.keymap.set("n", "<leader>/", function()
	tele_built.current_buffer_fuzzy_find(require("telescope.themes").get_dropdown({
		winblend = 10,
		previewer = false,
	}))
end, { desc = "[/] Fuzzily search in current buffer" })

-- Search word in open files
vim.keymap.set("n", "<leader>s/", function()
	tele_built.live_grep({
		grep_open_files = true,
		prompt_title = "Live Grep in Open Files",
	})
end, { desc = "[S]earch [/] in Open Files" })

-- Search through neovim config files
vim.keymap.set("n", "<leader>sn", function()
	tele_built.find_files({ cwd = vim.fn.stdpath("config") })
end, { desc = "[S]earch [N]eovim files" })

-- Open and close quickfix
vim.keymap.set("n", "<leader>q", function()
	for _, win in ipairs(vim.fn.getwininfo()) do
		if win.quickfix == 1 then
			vim.cmd("cclose")
			return
		end
	end
	vim.diagnostic.setqflist()
end, { desc = "Toggle [Q]uickfix list" })

--  Moving around quickfix
vim.keymap.set("n", "<M-j>", "<cmd>cnext<CR>zz")
vim.keymap.set("n", "<M-k>", "<cmd>cprev<CR>zz", { desc = "Forward qfixitem" })

-- Keybinds to make split navigation easier.
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })
