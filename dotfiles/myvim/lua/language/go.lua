return {
	"ray-x/go.nvim",
	ft = { "go", "gomod" },

	keys = function()
		local k = require("config.keymaps").Go

		return {
			{
				k.prefix .. k.run.key,
				"<cmd>GoRun<cr>",
				desc = k.run.description,
			},
			{
				k.prefix .. k.test.key,
				"<cmd>GoTest<cr>",
				desc = k.test.description,
			},
			{
				k.prefix .. k.build.key,
				"<cmd>GoBuild<cr>",
				desc = k.build.description,
			},
		}
	end,

	config = function()
		require("go").setup()
	end,
}
