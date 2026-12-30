return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		build = ":TSUpdate",
		lazy = false,

		config = function()
			local ts = require("nvim-treesitter")

			local parsers = {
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
				"markdown",
				"markdown_inline",
				"regex",
				"comment",
				"qmljs",
			}

			-- Install missing parsers asynchronously.
			ts.install(parsers)

			local qml_highlights = {
				["@keyword.qmljs"] = "Keyword",
				["@keyword.import.qmljs"] = "PreProc",
				["@keyword.modifier.qmljs"] = "Keyword",
				["@keyword.type.qmljs"] = "Type",

				["@type.qmljs"] = "Type",
				["@type.builtin.qmljs"] = "Type",

				["@function.qmljs"] = "Function",
				["@variable.qmljs"] = "Identifier",

				["@property.qmljs"] = "Special",
				["@module.qmljs"] = "PreProc",
				["@attribute.qmljs"] = "PreProc",

				["@operator.qmljs"] = "Operator",
				["@punctuation.bracket.qmljs"] = "Delimiter",
			}

			for group, target in pairs(qml_highlights) do
				vim.api.nvim_set_hl(0, group, { link = target })
			end

			local function setup_treesitter(buf)
				if not vim.api.nvim_buf_is_valid(buf) then
					return
				end

				if not vim.api.nvim_buf_is_loaded(buf) then
					return
				end

				local ft = vim.bo[buf].filetype
				if ft == "" or ft == "NvimTree" then
					return
				end

				local lang = vim.treesitter.language.get_lang(ft)
				if not lang then
					return
				end

				-- Only start Treesitter once for this buffer.
				if vim.treesitter.highlighter.active[buf] then
					return
				end

				-- The parser must actually exist before starting highlighting.
				if not vim.treesitter.language.add(lang) then
					return
				end

				vim.treesitter.start(buf, lang)

				if lang ~= "qmljs" then
					vim.api.nvim_set_option_value(
						"indentexpr",
						"v:lua.require'nvim-treesitter'.indentexpr()",
						{ buf = buf }
					)
				end

				for _, win in ipairs(vim.fn.win_findbuf(buf)) do
					vim.api.nvim_set_option_value("foldmethod", "expr", { win = win })

					vim.api.nvim_set_option_value("foldexpr", "v:lua.vim.treesitter.foldexpr()", { win = win })

					vim.api.nvim_set_option_value("foldenable", false, { win = win })
				end
			end

			local group = vim.api.nvim_create_augroup("TreesitterSetup", { clear = true })

			-- Normal file opening.
			vim.api.nvim_create_autocmd("FileType", {
				group = group,
				callback = function(ev)
					setup_treesitter(ev.buf)
				end,
			})

			-- Buffers restored by sessions may not emit FileType again.
			vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
				group = group,
				callback = function(ev)
					setup_treesitter(ev.buf)
				end,
			})

			-- Handle buffers that already existed before this config ran.
			vim.schedule(function()
				for _, buf in ipairs(vim.api.nvim_list_bufs()) do
					setup_treesitter(buf)
				end
			end)
		end,
	},

	{
		"windwp/nvim-ts-autotag",
		event = "InsertEnter",
		opts = {},
	},
}
