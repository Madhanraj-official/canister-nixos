return {
	"elmcgill/springboot-nvim",
	ft = { "java" },

	keys = function()
		local k = require("config.keymaps").SpringBoot

		return {
			{
				k.prefix .. k.run.key,
				"<cmd>SpringBootRun<cr>",
				desc = k.run.description,
			},
			{
				k.prefix .. k.test.key,
				"<cmd>SpringBootTest<cr>",
				desc = k.test.description,
			},
		}
	end,

	config = function()
		require("springboot-nvim").setup()
	end,
}
