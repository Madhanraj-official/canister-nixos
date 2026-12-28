return {

	---------------------------------------------------------------------------
	-- CORE FUZZY FINDER (TELESCOPE)
	---------------------------------------------------------------------------
	{
		"nvim-telescope/telescope.nvim",
		-- branch = "0.1.x",

		keys = function()
			local builtin = require("telescope.builtin")
			local keys = require("config.keymaps")

			return {
				{
					keys.Search.findFiles.key,
					builtin.find_files,
					mode = keys.Search.findFiles.modes,
					desc = keys.Search.findFiles.description,
				},

				{
					keys.Search.liveGrep.key,
					builtin.live_grep,
					mode = keys.Search.liveGrep.modes,
					desc = keys.Search.liveGrep.description,
				},

				{
					keys.Search.buffers.key,
					builtin.buffers,
					mode = keys.Search.buffers.modes,
					desc = keys.Search.buffers.description,
				},

				{
					keys.Search.recentFiles.key,
					builtin.oldfiles,
					mode = keys.Search.recentFiles.modes,
					desc = keys.Search.recentFiles.description,
				},

				{
					keys.Search.helpTags.key,
					builtin.help_tags,
					mode = keys.Search.helpTags.modes,
					desc = keys.Search.helpTags.description,
				},

				{
					keys.Search.keymaps.key,
					builtin.keymaps,
					mode = keys.Search.keymaps.modes,
					desc = keys.Search.keymaps.description,
				},
			}
		end,

		dependencies = {
			"nvim-lua/plenary.nvim",

			{
				"nvim-telescope/telescope-fzf-native.nvim",
				build = "make",
			},

			"nvim-telescope/telescope-ui-select.nvim",
		},

		opts = {
			defaults = {
				file_ignore_patterns = {
					"node_modules",
					".git/",
				},
			},

			extensions = {
				["ui-select"] = require("telescope.themes").get_dropdown(),
			},
		},

		config = function(_, opts)
			local telescope = require("telescope")

			telescope.setup(opts)

			telescope.load_extension("fzf")
			telescope.load_extension("ui-select")
		end,
	},
}
