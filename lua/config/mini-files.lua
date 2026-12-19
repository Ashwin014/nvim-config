require("mini.files").setup({
	options = {
		-- Oil keeps handling directory arguments; mini.files opens from the keymap.
		use_as_default_explorer = false,
		-- Move deleted files to the trash folder instead of deleting them for good.
		permanent_delete = false,
	},
	windows = {
		-- Show a preview of the file or folder under the cursor.
		preview = true,
		-- Width of the preview window in columns.
		width_preview = 60,
	},
})

vim.keymap.set("n", "<leader>e", function()
	local files = require("mini.files")
	if not files.close() then
		files.open()
	end
end, { desc = "MiniFiles: Toggle explorer" })
