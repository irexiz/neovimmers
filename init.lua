vim.g.mapleader = " "

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
	local repo = "https://github.com/folke/lazy.nvim.git"
	vim.fn.system({ "git", "clone", "--filter=blob:none", repo, "--branch=stable", lazypath })
end

vim.opt.rtp:prepend(lazypath)

local lazy_config = require("configs.lazy")

require("lazy").setup({
	{ import = "plugins" },
}, lazy_config)

vim.schedule(function()
	require("options")
	require("highlights").setup()
	require("configs.lualine")
	require("configs.cmp")
	require("mappings")
	require("autocommands")
end)
