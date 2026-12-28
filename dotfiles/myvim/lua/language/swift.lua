return {
	"devswiftzone/swift.nvim",

	ft = { "swift" },

	keys = function()
		local k = require("config.keymaps").Swift

		return {
			{
				k.prefix .. k.build.key,
				"<cmd>terminal swift build<CR>",
				mode = k.build.modes,
				desc = k.build.description,
			},

			{
				k.prefix .. k.run.key,
				"<cmd>terminal swift run<CR>",
				mode = k.run.modes,
				desc = k.run.description,
			},

			{
				k.prefix .. k.test.key,
				"<cmd>terminal swift test<CR>",
				mode = k.test.modes,
				desc = k.test.description,
			},

			{
				k.prefix .. k.format.key,
				"<cmd>terminal swift format .<CR>",
				mode = k.format.modes,
				desc = k.format.description,
			},
		}
	end,
}
