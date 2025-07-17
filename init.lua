-- enable auto save
vim.o.autowriteall = true
vim.api.nvim_create_autocmd({ "BufLeave", "FocusLost" }, {
	pattern = "*",
	command = "silent! wall",
})
-- Setting options

vim.opt.clipboard = "unnamedplus" -- Sync clipboard between OS and Neovim
vim.opt.colorcolumn = "120" -- Show vertical bar to indicate 120 chars
vim.opt.cursorline = true -- Highlight the cursor line
vim.opt.fillchars = "eob: " -- Hide ~ in line number column after end of buffer

vim.opt.grepprg = "rg --vimgrep" -- Use ripgrep for file search
vim.opt.laststatus = 3 -- Always show status line, and only last window
vim.opt.list = true -- Show tabs and trailing whitespace
vim.opt.listchars = "tab:>-,trail:·" -- Set chars to show for tabs or trailing whitespace
vim.opt.scrolloff = 10 -- Show next few lines when searching text
vim.opt.shiftround = true -- Indentation: When at 3 spaces, >> takes to 4, not 5
vim.opt.shiftwidth = 2 -- Tab settings - Use 2 spaces for each indent level
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.updatetime = 200 -- Reduce updatetime
vim.opt.wildmode = "list:full" -- Completion mode: list all matches

-- Line numbers: Show current line
vim.opt.number = true

-- always show the tabline
vim.opt.showtabline = 2

-- Search
vim.opt.hlsearch = true -- Highlight results
vim.opt.incsearch = true -- Show results as you type
vim.opt.ignorecase = true -- Ignore case
vim.opt.smartcase = true -- unless uppercase chars are given

-- tabs
vim.opt.softtabstop = 2 -- Number of spaces tabs count for
vim.opt.tabstop = 2 -- Number of spaces tabs count for
vim.opt.expandtab = true -- Use spaces to insert a tab
vim.opt.smartindent = true -- Use spaces to insert a tab
vim.opt.smarttab = true -- Use spaces to insert a tab
vim.opt.autoindent = true -- Indent: Copy indent from current line when starting new line
vim.opt.shiftwidth = 2

-- set suffixesadd
vim.opt.suffixesadd:append(".js,.jsx,.ts,.tsx,.vue,.py")

vim.g.mapleader = ","

vim.api.nvim_create_user_command("WQ", "wq", {})
vim.api.nvim_create_user_command("Wq", "wq", {})
vim.api.nvim_create_user_command("W", "w", {})
vim.api.nvim_create_user_command("Qa", "qa", {})
vim.api.nvim_create_user_command("Q", "q", {})
vim.keymap.set("n", "<leader>cp", ":let @+=@%<CR>", { noremap = true, silent = true })
vim.keymap.set({ "n", "v" }, "<leader>/", ":Commentary<CR>", { noremap = true, silent = true })

-- Plugin manager: lazy.nvim

-- Install lazy.nvim if not installed already
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	print("Installing lazy.nvim plugin manager")
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

-- load plugins
require("lazy").setup("plugins")
