require("foyer").setup({
	commands = {
		c = { "claude" },
		s = { "fish", win_type = "float" },
		l = { "lazygit", win_type = "float" },
	},
	keys = {
		prompt = { send = { n = "<CR>", i = "<C-j>" } },
		terminal = { cd_root = false },
	},
})
