return {
	picker = {
		enabled = true,
		sources = {
			files = {
				hidden = true,
				ignored = true,
				exclude = { "node_modules", "dist", ".git", ".gitlab", "build", ".storybook", "lib" },
			},
			explorer = {
				auto_close = true,
				-- centered float (not fullscreen) so deeply nested paths fit
				layout = {
					preview = false,
					layout = {
						box = "vertical",
						backdrop = false,
						width = 0.5,
						height = 0.8,
						border = "rounded",
						title = "{title} {live} {flags}",
						title_pos = "center",
						{ win = "input", height = 1, border = "bottom" },
						{ win = "list", border = "none" },
					},
				},
				hidden = true,
				ignored = true,
				actions = {
					-- native vim "/" search inside the list, no filtering
					search_list = function()
						vim.api.nvim_feedkeys("/", "n", false)
					end,
				},
				-- native vim "/" search inside the list, no filtering
				win = {
					list = {
						keys = {
							["/"] = "search_list",
						},
					},
				},
			},
			grep = {
				glob = { "!package-lock.json", "!node_modules/**" },
			},
		},
		layouts = {
			default = {
				fullscreen = true,
				layout = {
					reverse = false,
					box = "horizontal",
					backdrop = false,
					width = 0.5,
					height = 0.5,
					border = "none",
					{
						box = "vertical",
						{
							win = "input",
							height = 1,
							border = "rounded",
							title = "{title} {live} {flags}",
							title_pos = "center",
						},
						{ win = "list", title = " Results ", title_pos = "center", border = "rounded" },
					},
					{
						win = "preview",
						title = "{preview:Preview}",
						width = 0.7,
						border = "rounded",
						title_pos = "center",
					},
				},
			},
		},
	},
}
