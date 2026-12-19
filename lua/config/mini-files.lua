require("mini.files").setup({
	options = {
		-- Oil keeps handling directory arguments; mini.files opens from the keymap.
		use_as_default_explorer = false,
	},
})

vim.keymap.set("n", "<leader>e", function()
	local files = require("mini.files")
	if not files.close() then
		files.open()
	end
end, { desc = "MiniFiles: Toggle explorer" })
