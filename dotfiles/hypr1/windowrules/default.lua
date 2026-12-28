hl.window_rule({
	match = {
		class = "qalculate-gtk",
	},

	float = true,

	size = {
		800,
		500,
	},

	move = {
		"monitor_w - window_w - 20",
		"monitor_h - window_h - 20",
	},
})
