return {
	{
		"saghen/blink.cmp",
		version = "*",

		dependencies = {
			"L3MON4D3/LuaSnip",
			"rafamadriz/friendly-snippets",
			"zbirenbaum/copilot.lua",
			"fang2hou/blink-copilot",
		},

		opts = {
			---------------------------------------------------------------------
			-- KEYMAP
			---------------------------------------------------------------------
			keymap = {
				preset = "default",

				["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
				["<C-n>"] = { "select_next" },
				["<C-p>"] = { "select_prev" },

				["<Tab>"] = { "snippet_forward", "fallback" },
				["<S-Tab>"] = { "snippet_backward", "fallback" },

				["<CR>"] = { "accept", "fallback" },
			},

			---------------------------------------------------------------------
			-- APPEARANCE
			---------------------------------------------------------------------
			appearance = {
				nerd_font_variant = "mono",
			},

			---------------------------------------------------------------------
			-- COMPLETION UI
			---------------------------------------------------------------------
			completion = {
				menu = {
					border = "rounded",

					draw = {
						columns = {
							{ "kind_icon" },
							{ "label", "label_description", gap = 1 },
							{ "source_name" },
						},
					},
				},

				documentation = {
					auto_show = true,
					auto_show_delay_ms = 200,
					window = {
						border = "rounded",
					},
				},

				ghost_text = {
					enabled = true,
				},

				accept = {
					auto_brackets = {
						enabled = true,
					},
				},
			},

			---------------------------------------------------------------------
			-- SIGNATURE HELP
			---------------------------------------------------------------------
			signature = {
				enabled = true,
				window = {
					border = "rounded",
				},
			},

			---------------------------------------------------------------------
			-- SNIPPETS
			---------------------------------------------------------------------
			snippets = {
				preset = "luasnip",
			},

			---------------------------------------------------------------------
			-- SOURCES
			---------------------------------------------------------------------
			sources = {
				default = {
					"lsp",
					"path",
					"snippets",
					"buffer",
					-- "copilot",
				},
			},

			---------------------------------------------------------------------
			-- FUZZY ENGINE
			---------------------------------------------------------------------
			fuzzy = {
				implementation = "prefer_rust_with_warning",
			},

			---------------------------------------------------------------------
			-- SOURCE LABELS (what shows on right side)
			---------------------------------------------------------------------
			sources_providers = {
				lsp = {
					name = "LSP",
					module = "blink.cmp.sources.lsp",
				},

				path = {
					name = "Path",
					module = "blink.cmp.sources.path",
				},

				snippets = {
					name = "Snippet",
					module = "blink.cmp.sources.snippets",
				},

				buffer = {
					name = "Buffer",
					module = "blink.cmp.sources.buffer",
				},
				copilot = {
					name = "copilot",
					module = "blink-copilot",
					score_offset = 100,
					async = true,
				},
			},
		},

		-----------------------------------------------------------------------
		-- EXTEND SOURCES CLEANLY
		-----------------------------------------------------------------------
		opts_extend = {
			"sources.default",
		},
	},
}
