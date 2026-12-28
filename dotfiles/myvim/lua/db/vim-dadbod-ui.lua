return {
	---------------------------------------------------------------------------
	-- DATABASE UI
	---------------------------------------------------------------------------
	{
		"kristijanhusak/vim-dadbod-ui",

		dependencies = {
			"tpope/vim-dadbod",
			"kristijanhusak/vim-dadbod-completion",
		},

		cmd = {
			"DBUI",
			"DBUIToggle",
			"DBUIAddConnection",
			"DBUIFindBuffer",
		},

		keys = function()
			local k = require("config.keymaps").Database

			return {
				{
					k.prefix .. k.ui.key,
					"<cmd>DBUIToggle<CR>",
					mode = k.ui.modes,
					desc = k.ui.description,
				},

				{
					k.prefix .. k.find_buffer.key,
					"<cmd>DBUIFindBuffer<CR>",
					mode = k.find_buffer.modes,
					desc = k.find_buffer.description,
				},

				{
					k.prefix .. k.last_query.key,
					"<cmd>DBUILastQueryInfo<CR>",
					mode = k.last_query.modes,
					desc = k.last_query.description,
				},

				{
					k.prefix .. k.rename_buffer.key,
					"<cmd>DBUIRenameBuffer<CR>",
					mode = k.rename_buffer.modes,
					desc = k.rename_buffer.description,
				},

				{
					k.prefix .. k.save_query.key,
					"<cmd>DBUISaveQuery<CR>",
					mode = k.save_query.modes,
					desc = k.save_query.description,
				},

				{
					k.prefix .. k.execute.key,
					"<Plug>(DBUI_ExecuteQuery)",
					mode = k.execute.modes,
					desc = k.execute.description,
				},
			}
		end,

		config = function()
			vim.g.db_ui_use_nerd_fonts = 1
			vim.g.db_ui_show_database_icon = 1
		end,
	},
}
