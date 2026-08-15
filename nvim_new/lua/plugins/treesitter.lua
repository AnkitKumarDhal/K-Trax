return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		build = ":TSUpdate",
		lazy = false, -- MUST be false so Treesitter is ready before the first draw
		config = function()
			local ensure_installed = {
				"vim",
				"lua",
				"vimdoc",
				"html",
				"css",
				"javascript",
				"typescript",
				"tsx",
				"json",
				"bash",
				"markdown", -- jsonc removed here
				"markdown_inline",
				"regex",
				"comment",
			}
			local already_installed = require("nvim-treesitter.config").get_installed()
			local to_install = vim.iter(ensure_installed)
				:filter(function(p)
					return not vim.tbl_contains(already_installed, p)
				end)
				:totable()

			if #to_install > 0 then
				require("nvim-treesitter").install(to_install)
			end

			-- Helper function to attach Treesitter to a specific buffer
			local function setup_treesitter(buf)
				local ft = vim.bo[buf].filetype
				if ft == "" or ft == "NvimTree" then
					return
				end

				local lang = vim.treesitter.language.get_lang(ft)
				if lang then
					pcall(vim.treesitter.start, buf)
				end

				-- 1. Buffer-local option (Safe to use { buf = buf })
				vim.api.nvim_set_option_value(
					"indentexpr",
					"v:lua.require'nvim-treesitter'.indentexpr()",
					{ buf = buf }
				)

				-- 2. Window-local options
				-- We must find all windows currently displaying this buffer to avoid the API crash
				for _, win in ipairs(vim.fn.win_findbuf(buf)) do
					vim.api.nvim_set_option_value("foldmethod", "expr", { win = win })
					vim.api.nvim_set_option_value("foldexpr", "v:lua.vim.treesitter.foldexpr()", { win = win })
					vim.api.nvim_set_option_value("foldenable", false, { win = win })
				end
			end

			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("TreesitterSetup", { clear = true }),
				callback = function(ev)
					setup_treesitter(ev.buf)
				end,
			})

			for _, buf in ipairs(vim.api.nvim_list_bufs()) do
				if vim.api.nvim_buf_is_valid(buf) and vim.api.nvim_buf_is_loaded(buf) then
					setup_treesitter(buf)
				end
			end
		end,
	},
	{
		"windwp/nvim-ts-autotag",
		event = "InsertEnter",
		opts = {},
	},
}
