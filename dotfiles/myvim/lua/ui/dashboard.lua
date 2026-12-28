return {
	{
		"folke/snacks.nvim",
		lazy = false,
		priority = 1000,

		opts = {
			dashboard = {
				enabled = true,

				preset = {
					header = table.concat({
						"",
						"",
						"███╗   ███╗ ██╗   ██╗ ██╗   ██╗ ██╗ ███╗   ███╗",
						"████╗ ████║ ╚██╗ ██╔╝ ██║   ██║ ██║ ████╗ ████║",
						"██╔████╔██║  ╚████╔╝  ██║   ██║ ██║ ██╔████╔██║",
						"██║╚██╔╝██║   ╚██╔╝   ╚██╗ ██╔╝ ██║ ██║╚██╔╝██║",
						"██║ ╚═╝ ██║    ██║     ╚████╔╝  ██║ ██║ ╚═╝ ██║",
						"╚═╝     ╚═╝    ╚═╝      ╚═══╝   ╚═╝ ╚═╝     ╚═╝",
						"",
						"                  Hate Mouse                   ",
						"",
						"                  Madhan Raj                   ",
						"",
						"         https://gitlab.com/myvim/MyVim        ",
						"",
					}, "\n"),

					keys = {
						{
							icon = " ",
							key = "f",
							desc = "Find File",
							action = ":Telescope find_files",
						},
						{
							icon = "󰈚 ",
							key = "r",
							desc = "Recent Files",
							action = ":Telescope oldfiles",
						},
						{
							icon = "󰉋 ",
							key = "l",
							desc = "Projects",
							action = ":Yazi",
						},
						{
							icon = "󰉋 ",
							key = "p",
							desc = "Recent Projects",
							action = ":Telescope projects",
						},
						{
							icon = "󰒲 ",
							key = "L",
							desc = "Lazy",
							action = ":Lazy",
						},
						{
							icon = "󱐥 ",
							key = "m",
							desc = "Mason",
							action = ":Mason",
						},
						{
							icon = " ",
							key = "c",
							desc = "MyVim Config",
							action = ":cd ~/.config/myvim | Telescope find_files",
						},
						{
							icon = "󰗼 ",
							key = "q",
							desc = "Quit",
							action = ":qa",
						},
					},
				},
			},

			bigfile = { enabled = false },
			notifier = { enabled = false },
			quickfile = { enabled = false },
			statuscolumn = { enabled = false },
			words = { enabled = false },
			explorer = { enabled = false },
			picker = { enabled = false },
		},
		config = function(_, opts)
			require("telescope").load_extension("projects")
			require("snacks").setup(opts)
		end,
	},
}
