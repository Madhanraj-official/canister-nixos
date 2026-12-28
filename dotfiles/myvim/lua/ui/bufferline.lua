---------------------------------------------------------------------------
-- BUFFERLINE (tabs)
---------------------------------------------------------------------------
return {
	"akinsho/bufferline.nvim",

	event = "VeryLazy",

	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},

	keys = function()
		local k = require("config.keymaps").BufferLine

		return {
			{
				k.prefix .. k.next.key,
				"<cmd>BufferLineCycleNext<CR>",
				mode = k.next.modes,
				desc = k.next.description,
			},

			{
				k.prefix .. k.prev.key,
				"<cmd>BufferLineCyclePrev<CR>",
				mode = k.prev.modes,
				desc = k.prev.description,
			},

			{
				k.prefix .. k.pick.key,
				"<cmd>BufferLinePick<CR>",
				mode = k.pick.modes,
				desc = k.pick.description,
			},

			{
				k.prefix .. k.close.key,
				"<cmd>bdelete<CR>",
				mode = k.close.modes,
				desc = k.close.description,
			},

			{
				k.prefix .. k.close_others.key,
				"<cmd>BufferLineCloseOthers<CR>",
				mode = k.close_others.modes,
				desc = k.close_others.description,
			},

			{
				k.prefix .. k.close_left.key,
				"<cmd>BufferLineCloseLeft<CR>",
				mode = k.close_left.modes,
				desc = k.close_left.description,
			},

			{
				k.prefix .. k.close_right.key,
				"<cmd>BufferLineCloseRight<CR>",
				mode = k.close_right.modes,
				desc = k.close_right.description,
			},

			{
				k.prefix .. k.move_next.key,
				"<cmd>BufferLineMoveNext<CR>",
				mode = k.move_next.modes,
				desc = k.move_next.description,
			},

			{
				k.prefix .. k.move_prev.key,
				"<cmd>BufferLineMovePrev<CR>",
				mode = k.move_prev.modes,
				desc = k.move_prev.description,
			},

			-- Optional Vim-style shortcuts
			{
				"]b",
				"<cmd>BufferLineCycleNext<CR>",
				desc = "Next Buffer",
			},

			{
				"[b",
				"<cmd>BufferLineCyclePrev<CR>",
				desc = "Previous Buffer",
			},
		}
	end,

	opts = {
		options = {
			mode = "buffers",

			always_show_bufferline = false,

			show_buffer_close_icons = false,
			show_close_icon = false,

			separator_style = "thin",

			offsets = {
				{
					filetype = "neo-tree",
					text = "󰙅 Explorer",
					text_align = "center",
					separator = true,
				},
			},
		},
	},

	config = function(_, opts)
		require("bufferline").setup(opts)

		local group = vim.api.nvim_create_augroup("NeoTreeBufferline", { clear = true })

		local function update_tabline()
			local wins = vim.api.nvim_tabpage_list_wins(0)

			if #wins == 1 then
				local buf = vim.api.nvim_win_get_buf(wins[1])

				if vim.bo[buf].filetype == "neo-tree" then
					vim.opt.showtabline = 0
					return
				end
			end

			vim.opt.showtabline = 2
		end

		vim.api.nvim_create_autocmd({
			"BufEnter",
			"BufWinEnter",
			"WinEnter",
			"TabEnter",
			"VimResized",
		}, {
			group = group,
			callback = update_tabline,
		})
	end,
}
