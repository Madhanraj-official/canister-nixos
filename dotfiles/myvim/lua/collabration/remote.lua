return {

	---------------------------------------------------------------------------
	--  REMOTE NEOVIM CORE (PRIMARY)
	---------------------------------------------------------------------------
	{
		"amitds1997/remote-nvim.nvim",

		keys = function()
			local k = require("config.keymaps").RemoteNvim

			return {
				{
					k.prefix .. k.start.key,
					"<cmd>RemoteStart<CR>",
					mode = k.start.modes,
					desc = k.start.description,
				},

				{
					k.prefix .. k.connect.key,
					"<cmd>RemoteConnect<CR>",
					mode = k.connect.modes,
					desc = k.connect.description,
				},

				{
					k.prefix .. k.reconnect.key,
					"<cmd>RemoteReconnect<CR>",
					mode = k.reconnect.modes,
					desc = k.reconnect.description,
				},

				{
					k.prefix .. k.stop.key,
					"<cmd>RemoteExit<CR>",
					mode = k.stop.modes,
					desc = k.stop.description,
				},

				{
					k.prefix .. k.info.key,
					"<cmd>RemoteInfo<CR>",
					mode = k.info.modes,
					desc = k.info.description,
				},
			}
		end,

		opts = {
			remote = {
				ssh = {
					timeout = 3000,
				},
			},
		},
	},
}
