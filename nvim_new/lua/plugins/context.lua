return {
	{
		"nvim-treesitter/nvim-treesitter-context",
		event = { "BufReadPost", "BufNewFile" },
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
		},

		config = function()
			require("treesitter-context").setup({
				enable = true,

				-- Show all relevant enclosing scopes.
				max_lines = 0,

				-- Avoid using sticky context in tiny splits.
				min_window_height = 12,

				line_numbers = false,

				-- Calculate context from the cursor's position.
				mode = "cursor",

				-- Keep outer and inner scopes when possible.
				trim_scope = "outer",

				-- Separate the pinned context from the actual buffer.
				separator = "─",

				zindex = 20,
			})
		end,
	},
}
