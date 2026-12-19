require("oil").setup({
	view_options = { show_hidden = true },
	skip_confirm_for_simple_edits = true,
	-- Open the preview window inside the floating window.
	float = {
		preview_split = "auto",
	},
	-- Keep the preview updated while moving the cursor.
	preview_win = {
		update_on_cursor_moved = true,
	},
})

vim.keymap.set("n", "-", "<CMD>Oil --float --preview<CR>", { desc = "Open parent directory in float with preview" })

-- vim.keymap.set("n", "<leader>_f", function(
-- 	require("oil").toggle_float()
-- end, { desc = "Oil float" })

-- oil.nvim dep
require("nvim-web-devicons").setup({})
