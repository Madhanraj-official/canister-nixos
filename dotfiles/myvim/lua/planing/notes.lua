if true then
	return {}
end
return {

	---------------------------------------------------------------------------
	--  OBSIDIAN STYLE KNOWLEDGE BASE (PRIMARY)
	---------------------------------------------------------------------------
	{
		"epwalsh/obsidian.nvim",
		ft = "markdown",
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
		config = function()
			require("obsidian").setup({
				dir = "~/vaults/main", -- your knowledge base
				completion = {
					nvim_cmp = true,
				},
				daily_notes = {
					folder = "daily",
					date_format = "%Y-%m-%d",
				},
				note_id_func = function(title)
					return title:gsub(" ", "-"):lower()
				end,
			})
		end,
	},
}
