-- return {

-- {
--   "SirVer/ultisnips",
--
--   dependencies = {
--     "honza/vim-snippets",
--   },
--
--   init = function()
--
--     vim.g.UltiSnipsExpandTrigger = "<Tab>"
--     vim.g.UltiSnipsJumpForwardTrigger = "<Tab>"
--     vim.g.UltiSnipsJumpBackwardTrigger = "<S-Tab>"
--
--     vim.g.UltiSnipsSnippetDirectories = {
--       "UltiSnips",
--     }
--   end,
-- },

-- }
return {
	"glepnir/template.nvim",

	event = "BufNewFile",
	cmd = { "Template", "TemProject" },
	config = function()
		require("template").setup({
			temp_dir = vim.fn.stdpath("config") .. "/templates",

			author = "Madhan Raj",
			email = "www.madhanraj.official@gmail.com",

			substitutions = {
				DATE = function()
					return os.date("%Y-%m-%d")
				end,

				TIME = function()
					return os.date("%H:%M:%S")
				end,

				YEAR = function()
					return os.date("%Y")
				end,

				FILENAME = function()
					return vim.fn.expand("%:t")
				end,

				FILEPATH = function()
					return vim.fn.expand("%:p")
				end,
			},
		})
		require("telescope").load_extension("find_template")
		vim.keymap.set("n", "<Leader>tC", function()
			vim.fn.feedkeys(":Template ")
		end, { remap = true })
	end,
}
