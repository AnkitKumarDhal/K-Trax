return {
    "rcarriga/nvim-notify",
    lazy = false,
    config = function()
        vim.notify = require "notify"
        require("notify").setup {
            background_colour = "Normal",
            render = "compact",
            stages = "fade",
            timeout = 2500,
            max_width = 50,
        }
    end,
}
