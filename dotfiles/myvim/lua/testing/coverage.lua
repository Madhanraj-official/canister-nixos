---------------------------------------------------------------------------
-- COVERAGE VISUALIZATION (OPTIONAL)
---------------------------------------------------------------------------
return {
	"andythigpen/nvim-coverage",

	cmd = {
		"Coverage",
		"CoverageLoad",
		"CoverageShow",
		"CoverageHide",
		"CoverageToggle",
		"CoverageSummary",
	},

	keys = function()
		local coverage = require("coverage")
		local k = require("config.keymaps").Coverage

		return {
			{
				k.prefix .. k.load.key,
				function()
					coverage.load(true)
				end,
				mode = k.load.modes,
				desc = k.load.description,
			},

			{
				k.prefix .. k.show.key,
				function()
					coverage.show()
				end,
				mode = k.show.modes,
				desc = k.show.description,
			},

			{
				k.prefix .. k.hide.key,
				function()
					coverage.hide()
				end,
				mode = k.hide.modes,
				desc = k.hide.description,
			},

			{
				k.prefix .. k.toggle.key,
				"<cmd>CoverageToggle<CR>",
				mode = k.toggle.modes,
				desc = k.toggle.description,
			},

			{
				k.prefix .. k.summary.key,
				"<cmd>CoverageSummary<CR>",
				mode = k.summary.modes,
				desc = k.summary.description,
			},
		}
	end,

	opts = {
		commands = true,

		highlights = {
			covered = { fg = "#A6E3A1" },
			uncovered = { fg = "#F38BA8" },
		},
	},
}
