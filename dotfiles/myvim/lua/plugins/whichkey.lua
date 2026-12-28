-- return {
-- 	{
-- 		"folke/which-key.nvim",
-- 		event = "VeryLazy",
--
-- 		config = function()
-- 			local wk = require("which-key")
-- 			local keys = require("config.keymaps")
--
-- 			wk.setup({})
--
-- 			local groups = {}
--
-- 			for _, category in pairs(keys) do
-- 				if category.group and category.prefix then
-- 					table.insert(groups, {
-- 						category.prefix,
-- 						group = category.group,
-- 					})
-- 				end
-- 			end
--
-- 			wk.add(groups)
-- 		end,
-- 	},
-- }
-- return {
-- 	{
-- 		"folke/which-key.nvim",
-- 		event = "VeryLazy",
--
-- 		config = function()
-- 			local wk = require("which-key")
-- 			local keys = require("config.keymaps")
--
-- 			wk.setup({})
--
-- 			local groups = {}
-- 			local mappings = {}
--
-- 			for _, category in pairs(keys) do
-- 				if category.group and category.prefix then
-- 					-- register group
-- 					table.insert(groups, {
-- 						category.prefix,
-- 						group = category.group,
-- 					})
--
-- 					-- register ALL keymaps under prefix
-- 					for name, map in pairs(category) do
-- 						if type(map) == "table" and map.key then
-- 							table.insert(mappings, {
-- 								map.modes or { "n" },
-- 								category.prefix .. map.key,
-- 								desc = map.title or map.description or name,
-- 							})
-- 						end
-- 					end
-- 				end
-- 			end
--
-- 			wk.add(groups)
-- 			wk.add(mappings)
-- 		end,
-- 	},
-- }
-- return {
-- 	{
-- 		"folke/which-key.nvim",
-- 		event = "VeryLazy",
--
-- 		config = function()
-- 			local wk = require("which-key")
-- 			local keys = require("config.keymaps")
--
-- 			wk.setup({
-- 				preset = "modern",
-- 				anchor = "SE", -- South-East (bottom right)
--
-- 				win = {
-- 					border = "single",
-- 					width = { min = 30, max = 100 },
-- 					wo = {
-- 						winblend = 0,
-- 					},
-- 				},
--
-- 				layout = {
-- 					width = { min = 30, max = 80 },
-- 					spacing = 6,
-- 					align = "left",
-- 				},
-- 			})
-- 			-- STEP 1: group by prefix
-- 			local merged = {}
--
-- 			for _, category in pairs(keys) do
-- 				if category.prefix and category.group then
-- 					local prefix = category.prefix
--
-- 					-- init bucket
-- 					if not merged[prefix] then
-- 						merged[prefix] = {
-- 							group = {},
-- 							maps = {},
-- 						}
-- 					end
--
-- 					-- collect group names (for title merging)
-- 					table.insert(merged[prefix].group, category.group)
--
-- 					-- collect keymaps
-- 					for _, action in pairs(category) do
-- 						if type(action) == "table" and action.key then
-- 							table.insert(merged[prefix].maps, {
-- 								action.modes or { "n" },
-- 								prefix .. action.key,
-- 								action.title or action.description or "",
-- 							})
-- 						end
-- 					end
-- 				end
-- 			end
--
-- 			-- STEP 2: flatten for which-key
-- 			local wk_items = {}
--
-- 			for prefix, data in pairs(merged) do
-- 				-- merge group names -> "Git, LSP, Debug"
-- 				table.insert(wk_items, {
-- 					prefix,
-- 					group = table.concat(data.group, ", "),
-- 				})
--
-- 				-- add mappings
-- 				for _, map in ipairs(data.maps) do
-- 					table.insert(wk_items, map)
-- 				end
-- 			end
--
-- 			wk.add(wk_items)
-- 		end,
-- 	},
-- }
return {
	{
		"folke/which-key.nvim",
		event = "VeryLazy",

		config = function()
			local wk = require("which-key")
			local keys = require("config.keymaps")

			wk.setup({
				preset = "modern",
				anchor = "SE",

				win = {
					border = "single",
					width = { min = 30, max = 100 },
					wo = {
						winblend = 0,
					},
				},

				layout = {
					width = { min = 30, max = 80 },
					spacing = 6,
					align = "left",
				},
			})

			-------------------------------------------------------------------
			-- STEP 1: MERGE BY PREFIX
			-------------------------------------------------------------------
			local merged = {}

			for _, category in pairs(keys) do
				if category.prefix and category.group then
					local prefix = category.prefix

					if not merged[prefix] then
						merged[prefix] = {
							groups = {},
							maps = {},
						}
					end

					table.insert(merged[prefix].groups, category.group)

					for _, action in pairs(category) do
						if type(action) == "table" and action.key then
							table.insert(merged[prefix].maps, action)
						end
					end
				end
			end

			-------------------------------------------------------------------
			-- STEP 2: BUILD WHICH-KEY ITEMS
			-------------------------------------------------------------------
			local wk_items = {}

			for prefix, data in pairs(merged) do
				----------------------------------------------------------------
				-- GROUP LABEL
				----------------------------------------------------------------
				table.insert(wk_items, {
					prefix,
					group = table.concat(data.groups, ", "),
				})

				----------------------------------------------------------------
				-- MAPPINGS
				----------------------------------------------------------------
				for _, action in ipairs(data.maps) do
					for _, mode in ipairs(action.modes or { "n" }) do
						local full_key = prefix .. action.key

						-- safety: avoid prefix collision
						if action.key ~= nil and action.key ~= "" and full_key ~= prefix then
							table.insert(wk_items, {
								mode = mode,
								lhs = full_key,
								desc = action.description or action.title or "",
							})
						end
					end
				end
			end

			-------------------------------------------------------------------
			-- REGISTER
			-------------------------------------------------------------------
			wk.add(wk_items)
		end,
	},
}
