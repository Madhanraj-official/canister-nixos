return {
	Case = {
		group = "Case Conversion",
		prefix = "<leader>c",

		lower = {
			modes = { "n", "v" },
			key = "<leader>cl",
			title = "Lowercase",
			cmd = "TextCaseToLowerCase",
		},

		upper = {
			modes = { "n", "v" },
			key = "<leader>cu",
			title = "Uppercase",
			cmd = "TextCaseToUpperCase",
		},

		camel = {
			modes = { "n", "v" },
			key = "<leader>cc",
			title = "Camel Case",
			cmd = "TextCaseToCamelCase",
		},

		pascal = {
			modes = { "n", "v" },
			key = "<leader>cp",
			title = "Pascal Case",
			cmd = "TextCaseToPascalCase",
		},

		snake = {
			modes = { "n", "v" },
			key = "<leader>cs",
			title = "Snake Case",
			cmd = "TextCaseToSnakeCase",
		},

		kebab = {
			modes = { "n", "v" },
			key = "<leader>ck",
			title = "Kebab Case",
			cmd = "TextCaseToKebabCase",
		},

		dot = {
			modes = { "n", "v" },
			key = "<leader>cd",
			title = "Dot Case",
			cmd = "TextCaseToDotCase",
		},

		upper_snake = {
			modes = { "n", "v" },
			key = "<leader>cS",
			title = "UPPER_SNAKE_CASE",
			cmd = "TextCaseToConstantCase",
		},

		upper_kebab = {
			modes = { "n", "v" },
			key = "<leader>cK",
			title = "UPPER-KEBAB-CASE",
			cmd = function()
				vim.cmd("TextCaseToKebabCase")
				vim.cmd("normal! gUU")
			end,
		},

		upper_dot = {
			modes = { "n", "v" },
			key = "<leader>cD",
			title = "UPPER.DOT.CASE",
			cmd = function()
				vim.cmd("TextCaseToDotCase")
				vim.cmd("normal! gUU")
			end,
		},
	},
	Search = {
		group = "Search",
		prefix = "<leader>f",
		findFiles = {
			modes = { "n" },
			key = "<leader>ff",
			title = "Find Files",
			description = "Search files in workspace",
		},

		liveGrep = {
			modes = { "n" },
			key = "<leader>fg",
			title = "Live Grep",
			description = "Search text in workspace",
		},

		buffers = {
			modes = { "n" },
			key = "<leader>fb",
			title = "Buffers",
			description = "Search open buffers",
		},

		recentFiles = {
			modes = { "n" },
			key = "<leader>fr",
			title = "Recent Files",
			description = "Search recent files",
		},

		helpTags = {
			modes = { "n" },
			key = "<leader>fh",
			title = "Help Tags",
			description = "Search help pages",
		},

		keymaps = {
			modes = { "n" },
			key = "<leader>fk",
			title = "Keymaps",
			description = "Search keymaps",
		},
	},

	File = {
		group = "File",
		prefix = "<leader>e",

		explorer = {
			modes = { "n" },
			key = "e",
			title = "Explorer",
			description = "Toggle file explorer",
		},

		focus = {
			modes = { "n" },
			key = "f",
			title = "Focus Explorer",
			description = "Focus Neo-tree window",
		},

		reveal = {
			modes = { "n" },
			key = "r",
			title = "Reveal File",
			description = "Reveal current file",
		},

		revealForce = {
			modes = { "n" },
			key = "R",
			title = "Reveal Force",
			description = "Force reveal current file",
		},

		buffers = {
			modes = { "n" },
			key = "b",
			title = "Buffers",
			description = "Open buffer explorer",
		},

		git = {
			modes = { "n" },
			key = "g",
			title = "Git Status",
			description = "Open git status explorer",
		},

		documentSymbols = {
			modes = { "n" },
			key = "s",
			title = "Document Symbols",
			description = "Open document symbols",
		},

		close = {
			modes = { "n" },
			key = "q",
			title = "Close Explorer",
			description = "Close Neo-tree",
		},

		refresh = {
			modes = { "n" },
			key = "c",
			title = "Refresh",
			description = "Refresh explorer",
		},

		float = {
			modes = { "n" },
			key = "t",
			title = "Float Explorer",
			description = "Open floating explorer",
		},
	},
	Yazi = {
		group = "Yazi",

		prefix = "<leader>y",

		open = {
			modes = { "n" },
			key = "y",
			description = "Open Yazi",
		},

		cwd = {
			modes = { "n" },
			key = "c",
			description = "Open Yazi (CWD)",
		},

		file = {
			modes = { "n" },
			key = "f",
			description = "Open Yazi (Current File)",
		},

		toggle = {
			modes = { "n" },
			key = "t",
			description = "Toggle Yazi",
		},
	},
	Project = {
		group = "Project",
		prefix = "<leader>p",

		projects = {
			modes = { "n" },
			key = "p",
			title = "Projects",
			description = "Project picker",
		},

		root = {
			modes = { "n" },
			key = "r",
			title = "Project Root",
			description = "Change to project root",
		},

		info = {
			modes = { "n" },
			key = "i",
			title = "Project Info",
			description = "Show project information",
		},

		files = {
			modes = { "n" },
			key = "f",
			title = "Project Files",
			description = "Find project files",
		},

		grep = {
			modes = { "n" },
			key = "g",
			title = "Project Grep",
			description = "Search in project",
		},

		recent = {
			modes = { "n" },
			key = "h",
			title = "Recent Projects",
			description = "Open recent projects",
		},
	},

	Session = {
		group = "Session",
		prefix = "<leader>q",

		restore = {
			modes = { "n" },
			key = "s",
			title = "Restore Session",
			description = "Restore current session",
		},

		last = {
			modes = { "n" },
			key = "l",
			title = "Restore Last",
			description = "Restore last session",
		},

		stop = {
			modes = { "n" },
			key = "d",
			title = "Disable Saving",
			description = "Stop session saving",
		},

		save = {
			modes = { "n" },
			key = "w",
			title = "Save Session",
			description = "Save current session",
		},

		select = {
			modes = { "n" },
			key = "f",
			title = "Find Session",
			description = "Select session",
		},

		delete = {
			modes = { "n" },
			key = "x",
			title = "Delete Session",
			description = "Delete session",
		},

		restart = {
			modes = { "n" },
			key = "r",
			title = "Restart Session",
			description = "Reload current session",
		},
	},
	-- DAP --
	DAP = {
		group = "Debug",
		prefix = "<leader>d",

		continue = {
			modes = { "n" },
			key = "c",
			description = "Continue",
		},

		runLast = {
			modes = { "n" },
			key = "r",
			description = "Run Last",
		},

		toggleBreakpoint = {
			modes = { "n" },
			key = "b",
			description = "Toggle Breakpoint",
		},

		conditionalBreakpoint = {
			modes = { "n" },
			key = "B",
			description = "Conditional Breakpoint",
		},

		stepOver = {
			modes = { "n" },
			key = "o",
			description = "Step Over",
		},

		stepInto = {
			modes = { "n" },
			key = "i",
			description = "Step Into",
		},

		stepOut = {
			modes = { "n" },
			key = "u",
			description = "Step Out",
		},

		terminate = {
			modes = { "n" },
			key = "t",
			description = "Terminate",
		},

		repl = {
			modes = { "n" },
			key = "x",
			description = "Open REPL",
		},

		evaluate = {
			modes = { "n", "v" },
			key = "e",
			description = "Evaluate",
		},
	},
	DAPTelescope = {
		group = "DAP Telescope",

		prefix = "<leader>dt",

		commands = {
			modes = { "n" },
			key = "c",
			description = "DAP Commands",
		},

		configurations = {
			modes = { "n" },
			key = "f",
			description = "DAP Configurations",
		},

		breakpoints = {
			modes = { "n" },
			key = "b",
			description = "DAP Breakpoints",
		},

		variables = {
			modes = { "n" },
			key = "v",
			description = "DAP Variables",
		},

		frames = {
			modes = { "n" },
			key = "r",
			description = "DAP Frames",
		},
	},
	Fidget = {
		group = "Fidget",
		prefix = "<leader>u",

		history = {
			modes = { "n" },
			key = "h",
			description = "Notification History",
		},

		clear = {
			modes = { "n" },
			key = "c",
			description = "Clear Notifications",
		},

		suppress = {
			modes = { "n" },
			key = "s",
			description = "Suppress Notifications",
		},

		unsuppress = {
			modes = { "n" },
			key = "u",
			description = "Unsuppress Notifications",
		},
	},
	Actions = {
		group = "Code Actions",
		prefix = "<leader>a",

		codeAction = {
			modes = { "n", "v" },
			key = "a",
			description = "Code Actions",
		},

		quickFix = {
			modes = { "n" },
			key = "q",
			description = "Quick Fix",
		},

		refactor = {
			modes = { "n", "v" },
			key = "r",
			description = "Refactor",
		},

		sourceAction = {
			modes = { "n" },
			key = "s",
			description = "Source Actions",
		},

		organizeImports = {
			modes = { "n" },
			key = "o",
			description = "Organize Imports",
		},
	},
	Rename = {
		group = "Rename",
		prefix = "<leader>r",

		rename = {
			modes = { "n" },
			key = "r",
			description = "Rename Symbol",
		},

		renameWord = {
			modes = { "n" },
			key = "w",
			description = "Rename Current Word",
		},

		renameFile = {
			modes = { "n" },
			key = "f",
			description = "Rename File",
		},

		renameBuffer = {
			modes = { "n" },
			key = "b",
			description = "Rename Buffer",
		},

		renameProject = {
			modes = { "n" },
			key = "p",
			description = "Project Rename",
		},
	},
	Diagnostics = {
		group = "Diagnostics",
		prefix = "<leader>e",

		openFloat = {
			modes = { "n" },
			key = "d",
			description = "Line Diagnostic Float",
		},

		next = {
			modes = { "n" },
			key = "n",
			description = "Next Diagnostic",
		},

		prev = {
			modes = { "n" },
			key = "p",
			description = "Previous Diagnostic",
		},

		list = {
			modes = { "n" },
			key = "l",
			description = "Diagnostics List",
		},

		toggle = {
			modes = { "n" },
			key = "t",
			description = "Toggle Diagnostics",
		},
	},
	Lightbulb = {
		group = "Code Actions / Lightbulb",
		prefix = "<leader>c",

		show = {
			modes = { "n" },
			key = "l",
			description = "Show Lightbulb",
		},

		run = {
			modes = { "n" },
			key = "a",
			description = "Run Code Action",
		},

		toggle = {
			modes = { "n" },
			key = "t",
			description = "Toggle Lightbulb",
		},

		line_actions = {
			modes = { "n" },
			key = "L",
			description = "Line Code Actions",
		},
	},
	FileOps = {
		group = "File Operations",
		prefix = "<leader>f",

		rename = {
			modes = { "n" },
			key = "r",
			description = "Rename File",
		},

		move = {
			modes = { "n" },
			key = "m",
			description = "Move File",
		},

		delete = {
			modes = { "n" },
			key = "d",
			description = "Delete File",
		},

		new = {
			modes = { "n" },
			key = "n",
			description = "New File",
		},
	},
	RefJump = {
		group = "LSP References",
		prefix = "<leader>l",

		jump = {
			modes = { "n" },
			key = "r",
			description = "Ref Jump",
		},

		next = {
			modes = { "n" },
			key = "n",
			description = "Next Reference",
		},

		prev = {
			modes = { "n" },
			key = "p",
			description = "Previous Reference",
		},

		open = {
			modes = { "n" },
			key = "o",
			description = "Open Refjump Picker",
		},
	},
	Aerial = {
		group = "Aerial (Symbols)",

		prefix = "<leader>o",

		toggle = {
			modes = { "n" },
			key = "t",
			description = "Toggle Outline",
		},

		open = {
			modes = { "n" },
			key = "o",
			description = "Open Outline",
		},

		close = {
			modes = { "n" },
			key = "c",
			description = "Close Outline",
		},

		next = {
			modes = { "n" },
			key = "n",
			description = "Next Symbol",
		},

		prev = {
			modes = { "n" },
			key = "p",
			description = "Previous Symbol",
		},

		jump = {
			modes = { "n" },
			key = "j",
			description = "Jump to Symbol",
		},

		focus = {
			modes = { "n" },
			key = "f",
			description = "Focus Aerial Window",
		},
	},
	Glance = {
		group = "Glance (LSP Peek)",
		prefix = "<leader>g",

		definition = {
			modes = { "n" },
			key = "d",
			description = "Peek Definition",
		},

		references = {
			modes = { "n" },
			key = "r",
			description = "Peek References",
		},

		implementations = {
			modes = { "n" },
			key = "i",
			description = "Peek Implementations",
		},

		type_definitions = {
			modes = { "n" },
			key = "t",
			description = "Peek Type Definition",
		},

		open = {
			modes = { "n" },
			key = "o",
			description = "Open Glance Picker",
		},

		close = {
			modes = { "n" },
			key = "c",
			description = "Close Glance",
		},
	},
	LSP = {
		group = "LSP",

		prefix = "<leader>l",

		-- navigation
		definition = {
			modes = { "n" },
			key = "d",
			description = "Go to Definition",
		},

		references = {
			modes = { "n" },
			key = "r",
			description = "Find References",
		},

		implementation = {
			modes = { "n" },
			key = "i",
			description = "Go to Implementation",
		},

		hover = {
			modes = { "n" },
			key = "h",
			description = "Hover Documentation",
		},

		signature_help = {
			modes = { "n", "i" },
			key = "s",
			description = "Signature Help",
		},

		-- actions
		rename = {
			modes = { "n" },
			key = "n",
			description = "Rename Symbol",
		},

		code_action = {
			modes = { "n", "v" },
			key = "a",
			description = "Code Action",
		},

		format = {
			modes = { "n", "v" },
			key = "f",
			description = "Format Buffer",
		},

		-- diagnostics
		diagnostic_open = {
			modes = { "n" },
			key = "e",
			description = "Open Diagnostics",
		},

		diagnostic_next = {
			modes = { "n" },
			key = "j",
			description = "Next Diagnostic",
		},

		diagnostic_prev = {
			modes = { "n" },
			key = "k",
			description = "Previous Diagnostic",
		},

		diagnostic_list = {
			modes = { "n" },
			key = "l",
			description = "Diagnostics List",
		},

		-- workspace
		add_workspace_folder = {
			modes = { "n" },
			key = "wa",
			description = "Add Workspace Folder",
		},

		remove_workspace_folder = {
			modes = { "n" },
			key = "wr",
			description = "Remove Workspace Folder",
		},

		list_workspace_folders = {
			modes = { "n" },
			key = "wl",
			description = "List Workspace Folders",
		},

		-- restart / info
		restart = {
			modes = { "n" },
			key = "R",
			description = "Restart LSP",
		},

		info = {
			modes = { "n" },
			key = "i",
			description = "LSP Info",
		},
	},
	SignatureHelp = {
		group = "LSP Signature Help",
		prefix = "<leader>s",

		toggle = {
			modes = { "n" },
			key = "t",
			description = "Toggle Signature Help",
		},

		show = {
			modes = { "n", "i" },
			key = "h",
			description = "Show Signature Help",
		},

		peek = {
			modes = { "n" },
			key = "p",
			description = "Peek Signature",
		},

		reload = {
			modes = { "n" },
			key = "r",
			description = "Reload Signature",
		},
	},
	Trouble = {
		group = "Trouble (Diagnostics)",

		prefix = "<leader>x",

		toggle = {
			modes = { "n" },
			key = "x",
			description = "Toggle Trouble",
		},

		document_diagnostics = {
			modes = { "n" },
			key = "d",
			description = "Document Diagnostics",
		},

		workspace_diagnostics = {
			modes = { "n" },
			key = "w",
			description = "Workspace Diagnostics",
		},

		lsp_references = {
			modes = { "n" },
			key = "r",
			description = "LSP References",
		},

		lsp_definitions = {
			modes = { "n" },
			key = "g",
			description = "LSP Definitions",
		},

		lsp_implementations = {
			modes = { "n" },
			key = "i",
			description = "LSP Implementations",
		},

		quickfix = {
			modes = { "n" },
			key = "q",
			description = "Quickfix List",
		},

		loclist = {
			modes = { "n" },
			key = "l",
			description = "Location List",
		},
	},
	Diffview = {
		group = "Git DiffView",

		prefix = "<leader>g",

		open = {
			modes = { "n" },
			key = "d",
			description = "Open DiffView",
		},

		close = {
			modes = { "n" },
			key = "c",
			description = "Close DiffView",
		},

		file_history = {
			modes = { "n" },
			key = "h",
			description = "File History",
		},

		project_history = {
			modes = { "n" },
			key = "H",
			description = "Project History",
		},

		refresh = {
			modes = { "n" },
			key = "r",
			description = "Refresh DiffView",
		},

		file_panel = {
			modes = { "n" },
			key = "f",
			description = "Toggle File Panel",
		},

		commit_log = {
			modes = { "n" },
			key = "l",
			description = "Commit Log",
		},
	},
	GitConflict = {
		group = "Git Conflicts",

		prefix = "<leader>gc",

		next = {
			modes = { "n" },
			key = "n",
			description = "Next Conflict",
		},

		prev = {
			modes = { "n" },
			key = "p",
			description = "Previous Conflict",
		},

		choose_ours = {
			modes = { "n" },
			key = "o",
			description = "Choose Ours",
		},

		choose_theirs = {
			modes = { "n" },
			key = "t",
			description = "Choose Theirs",
		},

		choose_both = {
			modes = { "n" },
			key = "b",
			description = "Choose Both",
		},

		choose_none = {
			modes = { "n" },
			key = "x",
			description = "Choose None",
		},
	},
	Octo = {
		group = "GitHub (Octo)",

		prefix = "<leader>gh",

		issues = {
			modes = { "n" },
			key = "i",
			title = "Issues",
			description = "List GitHub issues",
		},

		prs = {
			modes = { "n" },
			key = "p",
			title = "Pull Requests",
			description = "List GitHub PRs",
		},

		review = {
			modes = { "n" },
			key = "r",
			title = "Review PR",
			description = "Start PR review",
		},

		checkout_pr = {
			modes = { "n" },
			key = "c",
			title = "Checkout PR",
			description = "Checkout pull request locally",
		},

		comments = {
			modes = { "n" },
			key = "m",
			title = "Comments",
			description = "View issue/PR comments",
		},

		reaction = {
			modes = { "n" },
			key = "a",
			title = "Add Reaction",
			description = "Add GitHub reaction",
		},

		search = {
			modes = { "n" },
			key = "s",
			title = "Search GitHub",
			description = "Search issues/PRs",
		},

		actions = {
			modes = { "n" },
			key = "x",
			title = "Actions",
			description = "Run GitHub actions",
		},
	},
	ImgClip = {
		group = "Image (Clipboard)",

		prefix = "<leader>i",

		paste = {
			modes = { "n", "i" },
			key = "p",
			description = "Paste Image from Clipboard",
		},

		paste_file = {
			modes = { "n" },
			key = "f",
			description = "Paste Image from File Picker",
		},

		upload = {
			modes = { "n" },
			key = "u",
			description = "Upload Image",
		},
	},
	GitLab = {
		group = "GitLab",

		prefix = "<leader>gl",

		issues = {
			modes = { "n" },
			key = "i",
			description = "List Issues",
		},

		mrs = {
			modes = { "n" },
			key = "m",
			description = "Merge Requests",
		},

		create_mr = {
			modes = { "n" },
			key = "c",
			description = "Create Merge Request",
		},

		review = {
			modes = { "n" },
			key = "r",
			description = "Review MR",
		},

		pipelines = {
			modes = { "n" },
			key = "p",
			description = "CI Pipelines",
		},

		actions = {
			modes = { "n" },
			key = "a",
			description = "GitLab Actions",
		},
	},
	GitLinker = {
		group = "Git Linker",

		prefix = "<leader>gy",

		yank_file = {
			modes = { "n" },
			key = "f",
			description = "Yank file URL",
		},

		yank_line = {
			modes = { "n" },
			key = "l",
			description = "Yank line URL",
		},

		yank_range = {
			modes = { "v" },
			key = "y",
			description = "Yank selection URL",
		},

		open = {
			modes = { "n" },
			key = "o",
			description = "Open in browser",
		},
	},
	GitSigns = {
		group = "Git Signs",

		prefix = "<leader>g",

		next_hunk = {
			modes = { "n" },
			key = "n",
			description = "Next Hunk",
		},

		prev_hunk = {
			modes = { "n" },
			key = "p",
			description = "Previous Hunk",
		},

		stage_hunk = {
			modes = { "n" },
			key = "s",
			description = "Stage Hunk",
		},

		reset_hunk = {
			modes = { "n" },
			key = "r",
			description = "Reset Hunk",
		},

		stage_buffer = {
			modes = { "n" },
			key = "S",
			description = "Stage Buffer",
		},

		reset_buffer = {
			modes = { "n" },
			key = "R",
			description = "Reset Buffer",
		},

		preview_hunk = {
			modes = { "n" },
			key = "p",
			description = "Preview Hunk",
		},

		blame_line = {
			modes = { "n" },
			key = "b",
			description = "Blame Line",
		},

		diffthis = {
			modes = { "n" },
			key = "d",
			description = "Diff This Hunk",
		},

		undo_stage_hunk = {
			modes = { "n" },
			key = "u",
			description = "Undo Stage Hunk",
		},
	},
	Neogit = {
		group = "Neogit",

		prefix = "<leader>g",

		open = {
			modes = { "n" },
			key = "g",
			description = "Open Neogit",
		},

		commit = {
			modes = { "n" },
			key = "c",
			description = "Commit",
		},

		push = {
			modes = { "n" },
			key = "p",
			description = "Push",
		},

		pull = {
			modes = { "n" },
			key = "l",
			description = "Pull",
		},

		log = {
			modes = { "n" },
			key = "L",
			description = "Git Log",
		},
	},
	Lint = {
		group = "Lint",

		prefix = "<leader>l",

		run = {
			modes = { "n" },
			key = "l",
			description = "Run Lint",
		},

		format = {
			modes = { "n", "v" },
			key = "f",
			description = "Format (null-ls)",
		},
	},
	Comment = {
		group = "Comment",

		toggle_line = {
			modes = { "n" },
			key = "<leader>/",
			description = "Toggle Line Comment",
		},

		toggle_block = {
			modes = { "n" },
			key = "<leader>?",
			description = "Toggle Block Comment",
		},

		toggle_visual = {
			modes = { "v" },
			key = "<leader>/",
			description = "Toggle Selection Comment",
		},
	},
	Flash = {
		group = "Flash",

		prefix = "<leader>j",

		jump = {
			modes = { "n", "x", "o" },
			key = "j",
			description = "Flash Jump",
		},

		treesitter = {
			modes = { "n", "x", "o" },
			key = "t",
			description = "Treesitter Jump",
		},

		remote = {
			modes = { "o" },
			key = "r",
			description = "Remote Flash",
		},

		search = {
			modes = { "n", "x", "o" },
			key = "s",
			description = "Flash Search",
		},

		toggle = {
			modes = { "n" },
			key = "T",
			description = "Toggle Flash Search",
		},
	},
	Illuminate = {
		group = "Illuminate",

		prefix = "<leader>u",

		next_reference = {
			modes = { "n" },
			key = "n",
			description = "Next Reference",
		},

		prev_reference = {
			modes = { "n" },
			key = "p",
			description = "Previous Reference",
		},

		toggle = {
			modes = { "n" },
			key = "i",
			description = "Toggle Illuminate",
		},
	},
	Substitute = {
		group = "Substitute",

		prefix = "<leader>r",

		operator = {
			modes = { "n" },
			key = "s",
			description = "Substitute Operator",
		},

		line = {
			modes = { "n" },
			key = "l",
			description = "Substitute Line",
		},

		eol = {
			modes = { "n" },
			key = "e",
			description = "Substitute To End Of Line",
		},

		visual = {
			modes = { "x" },
			key = "s",
			description = "Substitute Selection",
		},
	},
	Surround = {
		group = "Surround",

		add = {
			key = "sa",
			description = "Add Surround",
		},

		add_line = {
			key = "sA",
			description = "Add Surround Line",
		},

		delete = {
			key = "sd",
			description = "Delete Surround",
		},

		change = {
			key = "sc",
			description = "Change Surround",
		},

		visual = {
			key = "s",
			description = "Surround Selection",
		},

		visual_line = {
			key = "gS",
			description = "Surround Selection Linewise",
		},
	},
	TodoComments = {
		group = "Todo Comments",

		prefix = "<leader>t",

		todo = {
			modes = { "n" },
			key = "t",
			description = "Todo Telescope",
		},

		quickfix = {
			modes = { "n" },
			key = "q",
			description = "Todo Quickfix",
		},

		loclist = {
			modes = { "n" },
			key = "l",
			description = "Todo Location List",
		},

		next = {
			modes = { "n" },
			key = "n",
			description = "Next Todo",
		},

		prev = {
			modes = { "n" },
			key = "p",
			description = "Previous Todo",
		},
	},
	UndoTree = {
		group = "Undo Tree",

		prefix = "<leader>u",

		toggle = {
			modes = { "n" },
			key = "u",
			description = "Toggle Undo Tree",
		},

		focus = {
			modes = { "n" },
			key = "f",
			description = "Focus Undo Tree",
		},
	},
	Yanky = {
		group = "Yanky",

		prefix = "<leader>y",

		history = {
			modes = { "n" },
			key = "h",
			description = "Yank History",
		},

		next = {
			modes = { "n" },
			key = "n",
			description = "Next Yank Entry",
		},

		prev = {
			modes = { "n" },
			key = "p",
			description = "Previous Yank Entry",
		},

		put_after = {
			modes = { "n", "x" },
			key = "a",
			description = "Put After",
		},

		put_before = {
			modes = { "n", "x" },
			key = "b",
			description = "Put Before",
		},
	},
	Mise = {
		group = "Mise",

		prefix = "<leader>m",

		refresh = {
			modes = { "n" },
			key = "r",
			description = "Refresh Mise Environment",
		},

		info = {
			modes = { "n" },
			key = "i",
			description = "Show Mise Environment",
		},
	},
	Tasks = {
		group = "Overseer",

		prefix = "<leader>o",

		run = {
			modes = { "n" },
			key = "r",
			description = "Run Task",
		},

		toggle = {
			modes = { "n" },
			key = "t",
			description = "Toggle Task List",
		},

		task_action = {
			modes = { "n" },
			key = "a",
			description = "Task Action",
		},

		quick_action = {
			modes = { "n" },
			key = "q",
			description = "Quick Action",
		},

		restart = {
			modes = { "n" },
			key = "R",
			description = "Restart Last Task",
		},

		build = {
			modes = { "n" },
			key = "b",
			description = "Build",
		},

		test = {
			modes = { "n" },
			key = "s",
			description = "Test",
		},

		open_output = {
			modes = { "n" },
			key = "l",
			description = "Task Output",
		},
	},
	ToggleTerm = {
		group = "Terminal",

		prefix = "<leader>t",

		toggle = {
			modes = { "n" },
			key = "t",
			description = "Toggle Terminal",
		},

		float = {
			modes = { "n" },
			key = "f",
			description = "Floating Terminal",
		},

		horizontal = {
			modes = { "n" },
			key = "h",
			description = "Horizontal Terminal",
		},

		vertical = {
			modes = { "n" },
			key = "v",
			description = "Vertical Terminal",
		},

		lazygit = {
			modes = { "n" },
			key = "g",
			description = "LazyGit",
		},

		node = {
			modes = { "n" },
			key = "n",
			description = "Node REPL",
		},

		python = {
			modes = { "n" },
			key = "p",
			description = "Python REPL",
		},
	},
	Overseer = {
		group = "Overseer",

		prefix = "<leader>o",

		run = {
			modes = { "n" },
			key = "r",
			description = "Run Task",
		},

		toggle = {
			modes = { "n" },
			key = "t",
			description = "Toggle Tasks",
		},

		snyk = {
			modes = { "n" },
			key = "s",
			description = "Snyk Scan",
		},

		trivy = {
			modes = { "n" },
			key = "v",
			description = "Trivy Scan",
		},

		semgrep = {
			modes = { "n" },
			key = "m",
			description = "Semgrep Scan",
		},

		gitleaks = {
			modes = { "n" },
			key = "g",
			description = "Gitleaks Scan",
		},

		checkov = {
			modes = { "n" },
			key = "c",
			description = "Checkov Scan",
		},
	},
	Coverage = {
		group = "Coverage",

		prefix = "<leader>c",

		load = {
			modes = { "n" },
			key = "l",
			description = "Load Coverage",
		},

		show = {
			modes = { "n" },
			key = "s",
			description = "Show Coverage",
		},

		hide = {
			modes = { "n" },
			key = "h",
			description = "Hide Coverage",
		},

		toggle = {
			modes = { "n" },
			key = "t",
			description = "Toggle Coverage",
		},

		summary = {
			modes = { "n" },
			key = "p",
			description = "Coverage Summary",
		},
	},
	Neotest = {
		group = "Testing",

		prefix = "<leader>t",

		run = {
			modes = { "n" },
			key = "t",
			description = "Run Nearest Test",
		},

		file = {
			modes = { "n" },
			key = "f",
			description = "Run Test File",
		},

		suite = {
			modes = { "n" },
			key = "a",
			description = "Run Test Suite",
		},

		stop = {
			modes = { "n" },
			key = "x",
			description = "Stop Tests",
		},

		output = {
			modes = { "n" },
			key = "o",
			description = "Open Test Output",
		},

		output_panel = {
			modes = { "n" },
			key = "p",
			description = "Toggle Output Panel",
		},

		summary = {
			modes = { "n" },
			key = "s",
			description = "Toggle Summary",
		},

		attach = {
			modes = { "n" },
			key = "d",
			description = "Debug Test",
		},

		watch = {
			modes = { "n" },
			key = "w",
			description = "Watch Test File",
		},

		jump_next = {
			modes = { "n" },
			key = "n",
			description = "Next Failed Test",
		},

		jump_prev = {
			modes = { "n" },
			key = "b",
			description = "Previous Failed Test",
		},
	},
	BufferLine = {
		group = "Buffers",

		prefix = "<leader>b",

		next = {
			modes = { "n" },
			key = "n",
			description = "Next Buffer",
		},

		prev = {
			modes = { "n" },
			key = "p",
			description = "Previous Buffer",
		},

		pick = {
			modes = { "n" },
			key = "b",
			description = "Pick Buffer",
		},

		close = {
			modes = { "n" },
			key = "c",
			description = "Close Buffer",
		},

		close_others = {
			modes = { "n" },
			key = "o",
			description = "Close Other Buffers",
		},

		close_left = {
			modes = { "n" },
			key = "h",
			description = "Close Buffers Left",
		},

		close_right = {
			modes = { "n" },
			key = "l",
			description = "Close Buffers Right",
		},

		move_next = {
			modes = { "n" },
			key = ">",
			description = "Move Buffer Right",
		},

		move_prev = {
			modes = { "n" },
			key = "<",
			description = "Move Buffer Left",
		},
	},
	Grpc = {
		group = "gRPC",

		prefix = "<leader>r",

		call = {
			modes = { "n" },
			key = "g",
			description = "gRPC Call",
		},

		health = {
			modes = { "n" },
			key = "h",
			description = "gRPC Health Check",
		},

		list = {
			modes = { "n" },
			key = "l",
			description = "List Services",
		},
	},
	Rest = {
		group = "REST Client",

		prefix = "<leader>r",

		run = {
			modes = { "n" },
			key = "r",
			description = "Run Request",
		},

		run_all = {
			modes = { "n" },
			key = "a",
			description = "Run All Requests",
		},

		replay = {
			modes = { "n" },
			key = "R",
			description = "Replay Request",
		},

		view = {
			modes = { "n" },
			key = "p",
			description = "Toggle Response Panel",
		},

		headers = {
			modes = { "n" },
			key = "h",
			description = "Show Headers",
		},

		body = {
			modes = { "n" },
			key = "b",
			description = "Show Body",
		},

		scratchpad = {
			modes = { "n" },
			key = "s",
			description = "Open Scratchpad",
		},

		env = {
			modes = { "n" },
			key = "e",
			description = "Select Environment",
		},

		prev = {
			modes = { "n" },
			key = "k",
			description = "Previous Request",
		},

		next = {
			modes = { "n" },
			key = "j",
			description = "Next Request",
		},
	},
	Ansible = {
		group = "Ansible",

		prefix = "<leader>a",

		run = {
			modes = { "n" },
			key = "r",
			description = "Run Playbook",
		},

		check = {
			modes = { "n" },
			key = "c",
			description = "Check Mode",
		},

		syntax = {
			modes = { "n" },
			key = "s",
			description = "Syntax Check",
		},

		lint = {
			modes = { "n" },
			key = "l",
			description = "Ansible Lint",
		},

		inventory = {
			modes = { "n" },
			key = "i",
			description = "Inventory Graph",
		},

		vault = {
			modes = { "n" },
			key = "v",
			description = "Vault Edit",
		},
	},
	Docker = {
		group = "Docker",

		prefix = "<leader>d",

		ui = {
			modes = { "n" },
			key = "d",
			description = "Docker UI",
		},

		ps = {
			modes = { "n" },
			key = "p",
			description = "Docker Containers",
		},

		images = {
			modes = { "n" },
			key = "i",
			description = "Docker Images",
		},

		volumes = {
			modes = { "n" },
			key = "v",
			description = "Docker Volumes",
		},

		networks = {
			modes = { "n" },
			key = "n",
			description = "Docker Networks",
		},

		compose = {
			modes = { "n" },
			key = "c",
			description = "Docker Compose",
		},
	},
	Helm = {
		group = "Helm",

		prefix = "<leader>h",

		template = {
			modes = { "n" },
			key = "t",
			description = "Helm Template",
		},

		lint = {
			modes = { "n" },
			key = "l",
			description = "Helm Lint",
		},

		install = {
			modes = { "n" },
			key = "i",
			description = "Helm Install",
		},

		upgrade = {
			modes = { "n" },
			key = "u",
			description = "Helm Upgrade",
		},

		uninstall = {
			modes = { "n" },
			key = "d",
			description = "Helm Uninstall",
		},

		list = {
			modes = { "n" },
			key = "s",
			description = "Helm List Releases",
		},

		deps = {
			modes = { "n" },
			key = "b",
			description = "Helm Dependency Build",
		},

		validate = {
			modes = { "n" },
			key = "v",
			description = "Helm Validate",
		},
	},
	Kubernetes = {
		group = "Kubernetes",

		prefix = "<leader>k",

		ui = {
			modes = { "n" },
			key = "k",
			description = "Kubectl UI",
		},

		pods = {
			modes = { "n" },
			key = "p",
			description = "Pods",
		},

		deployments = {
			modes = { "n" },
			key = "d",
			description = "Deployments",
		},

		services = {
			modes = { "n" },
			key = "s",
			description = "Services",
		},

		namespaces = {
			modes = { "n" },
			key = "n",
			description = "Namespaces",
		},

		nodes = {
			modes = { "n" },
			key = "N",
			description = "Nodes",
		},

		events = {
			modes = { "n" },
			key = "e",
			description = "Events",
		},

		contexts = {
			modes = { "n" },
			key = "c",
			description = "Contexts",
		},

		logs = {
			modes = { "n" },
			key = "l",
			description = "Pod Logs",
		},
	},
	Terraform = {
		group = "Terraform",

		prefix = "<leader>t",

		init = {
			modes = { "n" },
			key = "i",
			description = "Terraform Init",
		},

		validate = {
			modes = { "n" },
			key = "v",
			description = "Terraform Validate",
		},

		plan = {
			modes = { "n" },
			key = "p",
			description = "Terraform Plan",
		},

		apply = {
			modes = { "n" },
			key = "a",
			description = "Terraform Apply",
		},

		destroy = {
			modes = { "n" },
			key = "d",
			description = "Terraform Destroy",
		},

		fmt = {
			modes = { "n" },
			key = "f",
			description = "Terraform Format",
		},

		state = {
			modes = { "n" },
			key = "s",
			description = "Terraform State List",
		},

		output = {
			modes = { "n" },
			key = "o",
			description = "Terraform Outputs",
		},
	},
	Windsurf = {
		group = "Windsurf",

		prefix = "<leader>a",

		accept = {
			modes = { "i" },
			key = "<C-g>",
			description = "Accept AI Suggestion",
		},

		next = {
			modes = { "i" },
			key = "<M-]>",
			description = "Next Suggestion",
		},

		prev = {
			modes = { "i" },
			key = "<M-[>",
			description = "Previous Suggestion",
		},

		clear = {
			modes = { "i" },
			key = "<C-]>",
			description = "Clear Suggestion",
		},

		trigger = {
			modes = { "i" },
			key = "<M-\\>",
			description = "Trigger Suggestion",
		},

		word = {
			modes = { "i" },
			key = "<C-k>",
			description = "Accept Word",
		},

		line = {
			modes = { "i" },
			key = "<C-l>",
			description = "Accept Line",
		},
	},
	WTF = {
		group = "WTF",

		prefix = "<leader>w",

		debug = {
			modes = { "n" },
			key = "d",
			description = "Debug Diagnostic",
		},

		fix = {
			modes = { "n" },
			key = "f",
			description = "Fix Diagnostic",
		},

		search = {
			modes = { "n" },
			key = "s",
			description = "Search Diagnostic",
		},

		popup = {
			modes = { "n" },
			key = "p",
			description = "Diagnostic Popup",
		},
	},
	RemoteNvim = {
		group = "Remote Neovim",

		prefix = "<leader>r",

		start = {
			modes = { "n" },
			key = "r",
			description = "Start Remote Session",
		},

		connect = {
			modes = { "n" },
			key = "c",
			description = "Connect Remote",
		},

		reconnect = {
			modes = { "n" },
			key = "R",
			description = "Reconnect Remote",
		},

		stop = {
			modes = { "n" },
			key = "e",
			description = "Exit Remote Session",
		},

		info = {
			modes = { "n" },
			key = "i",
			description = "Remote Info",
		},
	},
	Codespaces = {
		group = "GitHub Codespaces",

		prefix = "<leader>c",

		open = {
			modes = { "n" },
			key = "o",
			description = "Open Codespace",
		},

		list = {
			modes = { "n" },
			key = "l",
			description = "List Codespaces",
		},

		create = {
			modes = { "n" },
			key = "c",
			description = "Create Codespace",
		},

		stop = {
			modes = { "n" },
			key = "s",
			description = "Stop Codespace",
		},
	},
	Database = {
		group = "Database",

		prefix = "<leader>d",

		ui = {
			modes = { "n" },
			key = "b",
			description = "Database UI",
		},

		find_buffer = {
			modes = { "n" },
			key = "f",
			description = "Find Buffer",
		},

		last_query = {
			modes = { "n" },
			key = "l",
			description = "Last Query",
		},

		rename_buffer = {
			modes = { "n" },
			key = "r",
			description = "Rename Buffer",
		},

		save_query = {
			modes = { "n" },
			key = "s",
			description = "Save Query",
		},

		execute = {
			modes = { "n", "v" },
			key = "e",
			description = "Execute Query",
		},
	},
	Android = {
		group = "Android",

		prefix = "<leader>a",

		build = {
			modes = { "n" },
			key = "b",
			description = "Build App",
		},

		run = {
			modes = { "n" },
			key = "r",
			description = "Run App",
		},

		install = {
			modes = { "n" },
			key = "i",
			description = "Install APK",
		},

		uninstall = {
			modes = { "n" },
			key = "u",
			description = "Uninstall App",
		},

		devices = {
			modes = { "n" },
			key = "d",
			description = "List Devices",
		},

		logcat = {
			modes = { "n" },
			key = "l",
			description = "Logcat",
		},

		adb_shell = {
			modes = { "n" },
			key = "s",
			description = "ADB Shell",
		},

		restart = {
			modes = { "n" },
			key = "R",
			description = "Restart App",
		},

		test = {
			modes = { "n" },
			key = "t",
			description = "Run Tests",
		},

		gradle = {
			modes = { "n" },
			key = "g",
			description = "Gradle Task",
		},
	},

	Apple = {
		group = "Apple",

		prefix = "<leader>x",

		build = {
			modes = { "n" },
			key = "b",
			description = "Xcode Build",
		},

		run = {
			modes = { "n" },
			key = "r",
			description = "Xcode Run",
		},

		test = {
			modes = { "n" },
			key = "t",
			description = "Xcode Test",
		},
	},

	Swift = {
		group = "Swift",

		prefix = "<leader>s",

		build = {
			modes = { "n" },
			key = "b",
			description = "Swift Build",
		},

		run = {
			modes = { "n" },
			key = "r",
			description = "Swift Run",
		},

		test = {
			modes = { "n" },
			key = "t",
			description = "Swift Test",
		},

		format = {
			modes = { "n" },
			key = "f",
			description = "Swift Format",
		},
	},

	DroidAI = {
		group = "Droid AI",

		prefix = "<leader>ai",

		chat = {
			modes = { "n", "v" },
			key = "d",
			description = "Droid Chat",
		},

		explain = {
			modes = { "n", "v" },
			key = "e",
			description = "Explain Code",
		},

		refactor = {
			modes = { "n", "v" },
			key = "r",
			description = "Refactor Code",
		},
	},
	---------------------------------------------------------------------------
	-- 🦀 RUST
	---------------------------------------------------------------------------
	Rust = {
		group = "Rust",
		prefix = "<leader>r",
		runnables = {
			key = "r",
			modes = { "n" },
			description = "Rust Runnables",
		},
		testables = {
			key = "t",
			modes = { "n" },
			description = "Rust Testables",
		},
		hover = {
			key = "h",
			modes = { "n" },
			description = "Rust Hover Actions",
		},
	},
	Crates = {
		group = "Crates",

		prefix = "<leader>c",

		update = {
			key = "u",
			modes = { "n" },
			desc = "Update Crate",
		},

		upgrade = {
			key = "U",
			modes = { "n" },
			desc = "Upgrade Crates",
		},

		reload = {
			key = "r",
			modes = { "n" },
			desc = "Reload Crates",
		},

		hover = {
			key = "h",
			modes = { "n" },
			desc = "Show Crate Info",
		},
	},

	---------------------------------------------------------------------------
	-- 🐹 GO
	---------------------------------------------------------------------------
	Go = {
		group = "go",
		prefix = "<leader>g",
		run = {
			key = "r",
			modes = { "n" },
			description = "Go Run",
		},
		test = {
			key = "t",
			modes = { "n" },
			description = "Go Test",
		},
		build = {
			key = "b",
			modes = { "n" },
			description = "Go Build",
		},
	},

	---------------------------------------------------------------------------
	-- 🌐 TYPESCRIPT
	---------------------------------------------------------------------------
	TS = {
		group = "TS",
		prefix = "<leader>t",
		check = {
			key = "c",
			modes = { "n" },
			description = "TSC Check",
		},
		open = {
			key = "o",
			modes = { "n" },
			description = "TSC Open",
		},
	},

	---------------------------------------------------------------------------
	-- ☕ SPRING BOOT
	---------------------------------------------------------------------------
	SpringBoot = {
		group = "Spring",
		prefix = "<leader>s",
		run = {
			key = "r",
			modes = { "n" },
			description = "Spring Boot Run",
		},
		test = {
			key = "t",
			modes = { "n" },
			description = "Spring Boot Test",
		},
	},
}
