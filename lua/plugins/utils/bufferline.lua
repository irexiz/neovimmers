return {
	"akinsho/bufferline.nvim",
	event = "VeryLazy",
	init = function()
		vim.opt.termguicolors = true
		require("bufferline").setup({})

		vim.keymap.set("n", "<C-m>m", ":BufferLinePick<CR>")
		vim.keymap.set("n", "<C-m>d", ":BufferLinePickClose<CR>")
		vim.keymap.set("n", "<Tab>", ":BufferLineCycleNext<CR>")
		vim.keymap.set("n", "<S-Tab>", ":BufferLineCyclePrev<CR>")
	end,
}
