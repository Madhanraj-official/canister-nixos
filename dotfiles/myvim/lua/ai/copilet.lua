if true then
	return {
		{
			"github/copilot.vim",
			event = "InsertEnter",
			init = function()
				vim.g.copilot_no_tab_map = true
				vim.g.copilot_enabled = 1
			end,
			config = function()
				vim.keymap.set("i", "<C-l>", function()
					return vim.fn["copilot#Accept"]("<CR>")
				end, {
					expr = true,
					silent = true,
					replace_keycodes = true,
				})
			end,
		},
	}
else
	return {

		---------------------------------------------------------------------------
		--  COMPLETION LAYER (FAST PATH)
		---------------------------------------------------------------------------
		{
			"zbirenbaum/copilot.lua",

			event = "InsertEnter",

			opts = {
				suggestion = {
					enabled = false,
				},

				panel = {
					enabled = false,
				},
			},
		},
	}
end
