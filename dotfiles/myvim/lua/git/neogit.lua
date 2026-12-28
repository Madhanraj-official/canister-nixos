return {
	---------------------------------------------------------------------------
	-- FULL GIT UI (COMMIT / BRANCH / STAGING)
	---------------------------------------------------------------------------
	{
		"NeogitOrg/neogit",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"sindrets/diffview.nvim",
		},

		keys = function()
			local ng = require("neogit")

			local k = require("config.keymaps").Neogit

			return {
				------------------------------------------------------------------
				-- MAIN UI
				------------------------------------------------------------------
				{
					k.prefix .. k.open.key,
					function()
						ng.open()
					end,
					mode = k.open.modes,
					desc = k.open.description,
				},

				------------------------------------------------------------------
				-- COMMIT
				------------------------------------------------------------------
				{
					k.prefix .. k.commit.key,
					function()
						ng.open({ "commit" })
					end,
					mode = k.commit.modes,
					desc = k.commit.description,
				},

				------------------------------------------------------------------
				-- PUSH
				------------------------------------------------------------------
				{
					k.prefix .. k.push.key,
					function()
						ng.open({ "push" })
					end,
					mode = k.push.modes,
					desc = k.push.description,
				},

				------------------------------------------------------------------
				-- PULL
				------------------------------------------------------------------
				{
					k.prefix .. k.pull.key,
					function()
						ng.open({ "pull" })
					end,
					mode = k.pull.modes,
					desc = k.pull.description,
				},

				------------------------------------------------------------------
				-- LOG
				------------------------------------------------------------------
				{
					k.prefix .. k.log.key,
					function()
						ng.open({ "log" })
					end,
					mode = k.log.modes,
					desc = k.log.description,
				},
			}
		end,

		config = function()
			require("neogit").setup({
				integrations = {
					diffview = true,
				},
				disable_commit_confirmation = true,
				disable_insert_on_commit = false,
				kind = "tab", -- clean UI behavior
			})
		end,
	},
}
