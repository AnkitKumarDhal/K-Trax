-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

M.base46 = {
    theme = "yoru",
    theme_toggle = { "yoru", "yoru" },
    transparent_background = false,
    hl_override = {
        Comment = { italic = true },
        ["@comment"] = { italic = true },
    },
}

M.term = {
    winopts = { number = false },
    sizes = { sp = 0.4, vsp = 0.2, ["bo sp"] = 0.4, ["bo vsp"] = 0.2 },
    float = {
        row = 0.3,
        col = 0.25,
        width = 0.5,
        height = 0.4,
        border = "single",
    },
}
-- M.nvdash = { load_on_startup = true }
M.ui = {
    theme = "yoru", -- or whatever theme you use

    statusline = {
        theme = "default", -- "default" | "vscode" | "vscode_colored" | "minimal"
        separator_style = "default", -- "default" | "round" | "block" | "arrow"

        -- Override specific modules
        order = { "mode", "file", "git", "%=", "lsp_msg", "%=", "diagnostics", "lsp", "cursor", "cwd" },

        modules = {
            -- Add a custom module, e.g. show recording macro status
            macro = function()
                local reg = vim.fn.reg_recording()
                return reg ~= "" and ("  @" .. reg .. " ") or ""
            end,
        },
    },

    tabufline = {
        order = { "treeOffset", "buffers", "tabs", "btns" },
    },
}

return M
