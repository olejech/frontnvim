require("foyer").setup({
	commands = {
		c = { "claude" },
		z = { "fish", win_type = "float" },
	},
	keys = {
		prompt = { send = { n = "<CR>", i = "<C-j>" } },
		terminal = { cd_root = false },
	},
})
