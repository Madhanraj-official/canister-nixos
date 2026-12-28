return {

	---------------------------------------------------------------------------
	-- FILE EXPLORER (IDE STYLE)
	---------------------------------------------------------------------------
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",

		keys = function()
			local k = require("config.keymaps").File
			vim.g.root_spec = { "cwd" }
			return {
				{
					k.prefix .. k.explorer.key,
					"<cmd>Neotree toggle<cr>",
					mode = k.explorer.modes,
					desc = k.explorer.description,
				},

				{
					k.prefix .. k.focus.key,
					"<cmd>Neotree focus<cr>",
					mode = k.focus.modes,
					desc = k.focus.description,
				},

				{
					k.prefix .. k.reveal.key,
					"<cmd>Neotree reveal<cr>",
					mode = k.reveal.modes,
					desc = k.reveal.description,
				},

				{
					k.prefix .. k.buffers.key,
					"<cmd>Neotree buffers toggle<cr>",
					mode = k.buffers.modes,
					desc = k.buffers.description,
				},

				{
					k.prefix .. k.git.key,
					"<cmd>Neotree git_status toggle<cr>",
					mode = k.git.modes,
					desc = k.git.description,
				},
			}
		end,

		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-web-devicons",
			"MunifTanjim/nui.nvim",
		},

		opts = {
			async_directory_scan = "always",
			text_trunc_to_fit = true,
			hide_root_node = false,         -- Hide the root node.
			retain_hidden_root_indent = false, -- IF the root node is hidden, keep the indentation anyhow.
			components = {
				name = function(_, node)
					return node.name
				end,
			},
			filesystem = {
				hide_root_node = true,         -- Hides the root folder name
				retain_hidden_root_indent = false, -- Removes the extra indentation
				filtered_items = {
					hide_dotfiles = false,
					hide_gitignored = false,
				},
			},
			-- show absolute path in UI
			default_component_configs = {
				file_size = {
					enabled = false,
				},
				path = {
					highlight = "NeoTreeFileName",
					-- forces full path display
					format = "absolute",
				},
			},

			window = {
				position = "left",
				width = 30,
				title_pos = "center",
				title = false,
			},
		},
	},

	---------------------------------------------------------------------------
	-- PROJECT DETECTION
	---------------------------------------------------------------------------
	{
		"ahmedkhalf/project.nvim",
		lazy = false,
		priority = 1000,
		keys = function()
			local k = require("config.keymaps").Project

			return {
				{
					k.prefix .. k.projects.key,
					"<cmd>Telescope projects<cr>",
					mode = k.projects.modes,
					desc = k.projects.description,
				},

				{
					k.prefix .. k.root.key,
					function()
						local root = require("project_nvim.project").get_project_root()
						if root then
							vim.cmd.cd(root)
						end
					end,
					mode = k.root.modes,
					desc = k.root.description,
				},
			}
		end,

		config = function()
			require("project_nvim").setup({
				detection_methods = { "pattern" },
				patterns = {
					".git",
					"package.json",
					"Cargo.toml",
					"go.mod",
					"pyproject.toml",
					"Makefile",
				},
			})

			require("telescope").load_extension("projects")
		end,
	},

	---------------------------------------------------------------------------
	-- SESSION RESTORE
	---------------------------------------------------------------------------
	{
		"folke/persistence.nvim",
		event = "BufReadPre",

		keys = function()
			local k = require("config.keymaps").Session

			return {
				{
					k.prefix .. k.restore.key,
					function()
						require("persistence").load()
					end,
					mode = k.restore.modes,
					desc = k.restore.description,
				},

				{
					k.prefix .. k.last.key,
					function()
						require("persistence").load({ last = true })
					end,
					mode = k.last.modes,
					desc = k.last.description,
				},

				{
					k.prefix .. k.stop.key,
					function()
						require("persistence").stop()
					end,
					mode = k.stop.modes,
					desc = k.stop.description,
				},
			}
		end,

		opts = {
			dir = vim.fn.stdpath("state") .. "/sessions/",
		},
	},
}
