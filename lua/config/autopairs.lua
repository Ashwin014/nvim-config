require("nvim-autopairs").setup({
	enable_check_bracket_line = true,
	disable_filetype = {}, -- unused when starting disabled, left here in case you re-enable per-filetype later
})

require("nvim-autopairs").disable()

vim.keymap.set("n", "<leader>.tp", function()
	local npairs = require("nvim-autopairs")
	if npairs.state.disabled then
		npairs.enable()
	else
		npairs.disable()
	end
end, { desc = "Toggle autopairs" })