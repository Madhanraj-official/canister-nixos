---------------------------------------------------------------------------
--  CALENDAR / DAILY PLANNING (OPTIONAL)
---------------------------------------------------------------------------
return {
	"itchyny/calendar.vim",
	cmd = { "Calendar" },
	config = function()
		vim.keymap.set("n", "<leader>cal", "<cmd>Calendar<cr>")
	end,
}
