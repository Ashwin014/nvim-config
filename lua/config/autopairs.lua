require("nvim-autopairs").setup({
	enable_check_bracket_line = true,
	disable_filetype = {}, -- add filetypes here to turn autopairs off for them
})

vim.keymap.set("n", "<leader>.tp", function()
	local npairs = require("nvim-autopairs")
	if npairs.state.disabled then
		npairs.enable()
	else
		npairs.disable()
	end
end, { desc = "Toggle autopairs" })