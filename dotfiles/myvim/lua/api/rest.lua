return {

	---------------------------------------------------------------------------
	-- MODERN REST CLIENT (POSTMAN-LIKE)
	---------------------------------------------------------------------------
	{
		"mistweaverco/kulala.nvim",

		ft = { "http", "rest" },

		keys = function()
			local kulala = require("kulala")
			local k = require("config.keymaps").Rest

			return {
				{
					k.prefix .. k.run.key,
					function()
						kulala.run()
					end,
					mode = k.run.modes,
					desc = k.run.description,
				},

				{
					k.prefix .. k.run_all.key,
					function()
						kulala.run_all()
					end,
					mode = k.run_all.modes,
					desc = k.run_all.description,
				},

				{
					k.prefix .. k.replay.key,
					function()
						kulala.replay()
					end,
					mode = k.replay.modes,
					desc = k.replay.description,
				},

				{
					k.prefix .. k.view.key,
					function()
						kulala.toggle_view()
					end,
					mode = k.view.modes,
					desc = k.view.description,
				},

				{
					k.prefix .. k.headers.key,
					"<cmd>lua require('kulala').show_headers()<CR>",
					mode = k.headers.modes,
					desc = k.headers.description,
				},

				{
					k.prefix .. k.body.key,
					"<cmd>lua require('kulala').show_body()<CR>",
					mode = k.body.modes,
					desc = k.body.description,
				},

				{
					k.prefix .. k.scratchpad.key,
					"<cmd>lua require('kulala').scratchpad()<CR>",
					mode = k.scratchpad.modes,
					desc = k.scratchpad.description,
				},

				{
					k.prefix .. k.env.key,
					"<cmd>lua require('kulala').select_env()<CR>",
					mode = k.env.modes,
					desc = k.env.description,
				},

				{
					k.prefix .. k.next.key,
					"<cmd>lua require('kulala').jump_next()<CR>",
					mode = k.next.modes,
					desc = k.next.description,
				},

				{
					k.prefix .. k.prev.key,
					"<cmd>lua require('kulala').jump_prev()<CR>",
					mode = k.prev.modes,
					desc = k.prev.description,
				},
			}
		end,

		opts = {
			default_view = "body",
			default_env = "dev",

			contenttypes = {
				["application/json"] = {
					ft = "json",
				},
			},
		},
	},
}
