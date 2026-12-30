return {
	"R-nvim/R.nvim",
	lazy = false,
	ft = "r",
	config = function()
		require("r").setup({
			hook = {
				on_filetype = function()
					vim.api.nvim_buf_set_keymap(0, "n", "<Enter>", "<Plug>RDSendLine", {})
					vim.api.nvim_buf_set_keymap(0, "v", "<Enter>", "<Plug>RSendSelection", {})
				end,
			},
			R_args = { "--quiet", "--no-save" },
			min_editor_width = 72,
			rconsole_width = 78,
			objbr_mappings = { -- object browser
				c = "class",
				["$"] = "open",
			},
		})
	end,
}
