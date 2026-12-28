return {
	"wojciech-kulik/xcodebuild.nvim",

	ft = { "swift", "objective-c" },

	cmd = {
		"XcodeBuild",
		"XcodeRun",
		"XcodeTest",
	},

	keys = function()
		local k = require("config.keymaps").Apple

		return {
			{
				k.prefix .. k.build.key,
				"<cmd>XcodeBuild<CR>",
				mode = k.build.modes,
				desc = k.build.description,
			},

			{
				k.prefix .. k.run.key,
				"<cmd>XcodeRun<CR>",
				mode = k.run.modes,
				desc = k.run.description,
			},

			{
				k.prefix .. k.test.key,
				"<cmd>XcodeTest<CR>",
				mode = k.test.modes,
				desc = k.test.description,
			},
		}
	end,
}
