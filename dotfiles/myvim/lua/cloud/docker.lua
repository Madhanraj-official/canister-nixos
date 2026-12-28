return {

	---------------------------------------------------------------------------
	-- DOCKER CONTROL (NEOVIM LEVEL)
	---------------------------------------------------------------------------
	{
		"Lanjelin/nvim-docker",

		cmd = { "Docker" },

		keys = function()
			local k = require("config.keymaps").Docker

			return {
				{
					k.prefix .. k.ui.key,
					"<cmd>Docker<CR>",
					mode = k.ui.modes,
					desc = k.ui.description,
				},

				{
					k.prefix .. k.ps.key,
					"<cmd>terminal docker ps -a<CR>",
					mode = k.ps.modes,
					desc = k.ps.description,
				},

				{
					k.prefix .. k.images.key,
					"<cmd>terminal docker images<CR>",
					mode = k.images.modes,
					desc = k.images.description,
				},

				{
					k.prefix .. k.volumes.key,
					"<cmd>terminal docker volume ls<CR>",
					mode = k.volumes.modes,
					desc = k.volumes.description,
				},

				{
					k.prefix .. k.networks.key,
					"<cmd>terminal docker network ls<CR>",
					mode = k.networks.modes,
					desc = k.networks.description,
				},

				{
					k.prefix .. k.compose.key,
					"<cmd>terminal docker compose ps<CR>",
					mode = k.compose.modes,
					desc = k.compose.description,
				},
			}
		end,

		opts = {
			docker_path = "docker",
		},
	},
}
