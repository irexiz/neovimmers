return {
	"justinmk/vim-sneak",
	keys = { "s", "S", "z", "Z" },
  lazy = false,
	init = function()
		vim.g["sneak#s_next"] = 1
		vim.keymap.set("n", "s", "<Plug>Sneak_s")
		vim.keymap.set("n", "S", "<Plug>Sneak_S")
	end,
}
