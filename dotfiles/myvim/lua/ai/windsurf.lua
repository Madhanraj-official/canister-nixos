return {
	---------------------------------------------------------------------------
	--  WINDSURF (EXTERNAL AI IDE LAYER)
	---------------------------------------------------------------------------
	{
		"Exafunction/windsurf.nvim",

		event = "InsertEnter",

		init = function()
			vim.g.codeium_disable_bindings = 1
			vim.g.windsurf_auto_context = false
		end,

		keys = function()
			local k = require("config.keymaps").Windsurf

			return {
				{
					k.accept.key,
					function()
						return vim.fn["codeium#Accept"]()
					end,
					mode = k.accept.modes,
					expr = true,
					silent = true,
					desc = k.accept.description,
				},

				{
					k.word.key,
					function()
						return vim.fn["codeium#AcceptNextWord"]()
					end,
					mode = k.word.modes,
					expr = true,
					silent = true,
					desc = k.word.description,
				},

				{
					k.line.key,
					function()
						return vim.fn["codeium#AcceptNextLine"]()
					end,
					mode = k.line.modes,
					expr = true,
					silent = true,
					desc = k.line.description,
				},

				{
					k.next.key,
					function()
						vim.fn["codeium#CycleCompletions"](1)
					end,
					mode = k.next.modes,
					desc = k.next.description,
				},

				{
					k.prev.key,
					function()
						vim.fn["codeium#CycleCompletions"](-1)
					end,
					mode = k.prev.modes,
					desc = k.prev.description,
				},

				{
					k.clear.key,
					function()
						vim.fn["codeium#Clear"]()
					end,
					mode = k.clear.modes,
					desc = k.clear.description,
				},

				{
					k.trigger.key,
					function()
						vim.fn["codeium#Complete"]()
					end,
					mode = k.trigger.modes,
					desc = k.trigger.description,
				},
			}
		end,
	},
}
