return {
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,

		opts = {
			animate = {
				fps = 120,
				duration = {
					step = 8,
					total = 180,
				},
			},

			scroll = {
				animate = {
					duration = { step = 8, total = 180 },
					easing = "linear",
				},

				animate_repeat = {
					delay = 100,
					duration = { step = 5, total = 80 },
					easing = "linear",
				},
			},
		},
	},
}
