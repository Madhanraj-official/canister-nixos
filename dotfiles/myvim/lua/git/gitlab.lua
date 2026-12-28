return {
	---------------------------------------------------------------------------
	-- GITLAB INTEGRATION
	---------------------------------------------------------------------------
	{
		"HakonHarnes/img-clip.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },

		keys = function()
			local img = require("config.keymaps").ImgClip

			return {
				{
					img.prefix .. img.paste.key,
					"<cmd>PasteImage<cr>",
					mode = img.paste.modes,
					desc = img.paste.description,
				},

				{
					img.prefix .. img.paste_file.key,
					function()
						require("img-clip").paste_image()
					end,
					mode = img.paste_file.modes,
					desc = img.paste_file.description,
				},

				{
					img.prefix .. img.upload.key,
					function()
						require("img-clip").upload()
					end,
					mode = img.upload.modes,
					desc = img.upload.description,
				},
			}
		end,
	},
	{
		"harrisoncramer/gitlab.nvim",

		config = function()
			require("gitlab").setup()
		end,

		keys = function()
			local gl = require("config.keymaps").GitLab

			return {
				{
					gl.prefix .. gl.issues.key,
					"<cmd>Gitlab issues<cr>",
					mode = gl.issues.modes,
					desc = gl.issues.description,
				},

				{
					gl.prefix .. gl.mrs.key,
					"<cmd>Gitlab mr list<cr>",
					mode = gl.mrs.modes,
					desc = gl.mrs.description,
				},

				{
					gl.prefix .. gl.create_mr.key,
					"<cmd>Gitlab mr create<cr>",
					mode = gl.create_mr.modes,
					desc = gl.create_mr.description,
				},

				{
					gl.prefix .. gl.review.key,
					"<cmd>Gitlab mr review<cr>",
					mode = gl.review.modes,
					desc = gl.review.description,
				},

				{
					gl.prefix .. gl.pipelines.key,
					"<cmd>Gitlab pipelines<cr>",
					mode = gl.pipelines.modes,
					desc = gl.pipelines.description,
				},
			}
		end,
	},
}
