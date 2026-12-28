---------------------------------------------------------------------------
-- REFERENCES / DEFINITIONS PEEK
---------------------------------------------------------------------------
return {
	"dnlhc/glance.nvim",

	cmd = "Glance",

	keys = function()
		local glance = require("glance")
		local k = require("config.keymaps").Glance

		return {
			{
				k.prefix .. k.definition.key,
				function()
					glance.open("definitions")
				end,
				mode = k.definition.modes,
				desc = k.definition.description,
			},

			{
				k.prefix .. k.references.key,
				function()
					glance.open("references")
				end,
				mode = k.references.modes,
				desc = k.references.description,
			},

			{
				k.prefix .. k.implementations.key,
				function()
					glance.open("implementations")
				end,
				mode = k.implementations.modes,
				desc = k.implementations.description,
			},

			{
				k.prefix .. k.type_definitions.key,
				function()
					glance.open("type_definitions")
				end,
				mode = k.type_definitions.modes,
				desc = k.type_definitions.description,
			},

			{
				k.prefix .. k.open.key,
				"<cmd>Glance<cr>",
				mode = k.open.modes,
				desc = k.open.description,
			},

			{
				k.prefix .. k.close.key,
				function()
					require("glance").close()
				end,
				mode = k.close.modes,
				desc = k.close.description,
			},
		}
	end,

	opts = {},
}
