require("full-border"):setup({
	type = ui.Border.ROUNDED,
})

require("folder-rules"):setup()

require("git"):setup({
	order = 900,
})

local original_size = Linemode.size
Linemode.size = function(self)
	local size = original_size(self)
	return string.format("%4s", size)
end
