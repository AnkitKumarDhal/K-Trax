local c = require("core.colors").colors

return {
	{
		"akinsho/bufferline.nvim",
		version = "*",
		event = "VeryLazy",
		dependencies = {
			"nvim-tree/nvim-web-devicons",
		},

		opts = {
			options = {
				mode = "buffers",

				numbers = "none",

				close_command = "bdelete %d",
				right_mouse_command = "bdelete %d",
				left_mouse_command = "buffer %d",

				indicator = {
					style = "underline",
				},

				buffer_close_icon = "×",
				modified_icon = "●",
				close_icon = "×",

				left_trunc_marker = "‹",
				right_trunc_marker = "›",

				max_name_length = 24,
				max_prefix_length = 15,
				truncate_names = true,
				tab_size = 16,

				diagnostics = false,

				color_icons = true,
				show_buffer_icons = true,
				show_buffer_close_icons = true,
				show_close_icon = false,
				show_tab_indicators = true,

				separator_style = "slant",
				enforce_regular_tabs = false,

				always_show_bufferline = true,

				offsets = {
					{
						filetype = "NvimTree",
						text = "Files",
						text_align = "center",
						separator = true,
					},
				},

				hover = {
					enabled = false,
				},
			},

			highlights = {
				-- Background behind all tabs
				fill = {
					fg = c.muted,
					bg = c.background,
				},

				-- Inactive buffers
				background = {
					fg = c.muted,
					bg = c.surface,
				},

				buffer = {
					fg = c.muted,
					bg = c.surface,
				},

				buffer_visible = {
					fg = c.foreground,
					bg = c.surface,
				},

				-- Active buffer
				buffer_selected = {
					fg = c.foreground,
					bg = c.surface_high,
					bold = true,
				},

				-- Separators
				separator = {
					fg = c.surface,
					bg = c.background,
				},

				separator_visible = {
					fg = c.surface,
					bg = c.background,
				},

				separator_selected = {
					fg = c.surface_high,
					bg = c.background,
				},

				-- Active buffer indicator
				indicator_selected = {
					fg = c.blue,
					bg = c.surface_high,
				},

				-- Modified indicators
				modified = {
					fg = c.yellow,
					bg = c.surface,
				},

				modified_visible = {
					fg = c.yellow,
					bg = c.surface,
				},

				modified_selected = {
					fg = c.yellow,
					bg = c.surface_high,
				},

				-- Close buttons
				close_button = {
					fg = c.subtle,
					bg = c.surface,
				},

				close_button_visible = {
					fg = c.subtle,
					bg = c.surface,
				},

				close_button_selected = {
					fg = c.red,
					bg = c.surface_high,
				},

				-- Duplicate filename prefixes
				duplicate = {
					fg = c.muted,
					bg = c.surface,
					italic = true,
				},

				duplicate_visible = {
					fg = c.muted,
					bg = c.surface,
					italic = true,
				},

				duplicate_selected = {
					fg = c.subtle,
					bg = c.surface_high,
					italic = true,
				},

				-- NvimTree offset separator
				offset_separator = {
					fg = c.border,
					bg = c.background,
				},

				trunc_marker = {
					fg = c.subtle,
					bg = c.background,
				},
			},
		},
	},
}
