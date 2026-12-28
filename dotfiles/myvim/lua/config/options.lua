-- ================================
-- Leader
-- ================================
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- ================================
-- UI
-- ================================
vim.o.number = true
vim.o.relativenumber = true
vim.o.cursorline = true
vim.o.signcolumn = "yes"
vim.o.termguicolors = true
vim.o.wrap = false

vim.o.scrolloff = 8
vim.o.sidescrolloff = 8

vim.o.showmode = false
vim.o.cmdheight = 1
vim.o.laststatus = 3
vim.o.pumheight = 10

-- ================================
-- Mouse / clipboard
-- ================================
vim.o.mouse = "a"
vim.o.clipboard = "unnamedplus"

-- ================================
-- Search
-- ================================
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.hlsearch = true
vim.o.incsearch = true

-- ================================
-- Indentation
-- ================================
vim.o.expandtab = true
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.softtabstop = 4
vim.o.smartindent = true
vim.o.autoindent = true
vim.o.breakindent = true

-- ================================
-- Splits
-- ================================
vim.o.splitbelow = true
vim.o.splitright = true

-- ================================
-- Files
-- ================================
vim.o.swapfile = false
vim.o.backup = false
vim.o.writebackup = false
vim.o.undofile = true
vim.o.updatetime = 200
vim.o.timeoutlen = 300

-- ================================
-- Completion
-- ================================
vim.o.completeopt = "menu,menuone,noinsert,noselect"
vim.o.pumblend = 10
vim.o.winblend = 0

-- ================================
-- Folding
-- ================================
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldenable = true

-- ================================
-- Whitespace UI
-- ================================
vim.o.list = true
vim.opt.listchars = {
	tab = "→ ",
	trail = "·",
	nbsp = "␣",
	extends = "❯",
	precedes = "❮",
}

-- ================================
-- Behavior
-- ================================
vim.o.backspace = "indent,eol,start"
vim.o.shortmess = vim.o.shortmess .. "c"
vim.o.confirm = true

-- ================================
-- Sessions
-- ================================
vim.o.sessionoptions = "buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"

vim.o.background = "dark"

-- ================================
-- Providers OFF (faster startup)
-- ================================
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_perl_provider = 0

-- ================================
-- NETRW FULL DISABLE (correct way)
-- ================================
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.netrw_banner = 0
vim.g.netrw_localbrowse_check = 0

vim.cmd([[silent! autocmd! FileExplorer]])
vim.cmd([[silent! autocmd! netrw]])

vim.o.scrolloff = 8

-- ================================
-- RELATIVENUMBER FIX (correct behavior)
-- ================================
vim.api.nvim_create_autocmd("InsertEnter", {
	callback = function()
		vim.opt.relativenumber = false
	end,
})

vim.api.nvim_create_autocmd("InsertLeave", {
	callback = function()
		vim.opt.relativenumber = true
	end,
})

-- ================================
-- OPTIONAL: force clean start UI
-- ================================
vim.api.nvim_create_autocmd("VimEnter", {
	callback = function()
		vim.schedule(function()
			vim.cmd("redraw!")
		end)
	end,
})
