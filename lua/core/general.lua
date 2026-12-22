local yank_group = vim.api.nvim_create_augroup("HighlightYank", { clear = true })
vim.api.nvim_create_autocmd("TextYankPost", {
	group = yank_group,
	callback = function()
		vim.hl.hl_op()
	end,
})

--#region sourced from https://youtu.be/v36vLiFVOXY
local restore_cursor_group = vim.api.nvim_create_augroup("RestoreCursor", { clear = true })
vim.api.nvim_create_autocmd("BufReadPost", {
	group = restore_cursor_group,
	callback = function(args)
		local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
		local line_count = vim.api.nvim_buf_line_count(args.buf)
		if mark[1] > 0 and mark[1] <= line_count then
			vim.api.nvim_win_set_cursor(0, mark)
			-- defer centering slightly so it's applied after render
			vim.schedule(function()
				vim.cmd("normal! zz")
			end)
		end
	end,
})

-- -- open help in vertical split
-- vim.api.nvim_create_autocmd("FileType", {
-- 	pattern = "help",
-- 	command = "wincmd L",
-- })

local resize_group = vim.api.nvim_create_augroup("ResizeSplits", { clear = true })
vim.api.nvim_create_autocmd("VimResized", {
	group = resize_group,
	command = "wincmd =",
})

-- no auto continue comments on new line
vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("no_auto_comment", {}),
	callback = function()
		vim.opt_local.formatoptions:remove({ "c", "r", "o" })
	end,
})

-- ide like highlight when stopping cursor
vim.api.nvim_create_autocmd("CursorHold", {
	group = vim.api.nvim_create_augroup("LspReferenceHighlight", { clear = true }),
	desc = "highlight references under cursor",
	callback = function()
		-- only run if the cursor is not in insert mode
		if vim.fn.mode() ~= "i" then
			local clients = vim.lsp.get_clients({ bufnr = 0 })
			local supports_highlight = false
			for _, client in ipairs(clients) do
				if client.server_capabilities.documentHighlightProvider then
					supports_highlight = true
					break -- found a supporting client, no need to check others
				end
			end

			-- 3. Proceed only if an LSP is active AND supports the feature
			if supports_highlight then
				vim.lsp.buf.clear_references()
				vim.lsp.buf.document_highlight()
			end
		end
	end,
})

-- clear highlights when moving cursor or pausing in insert mode
vim.api.nvim_create_autocmd({ "CursorMoved", "CursorHoldI" }, {
	group = "LspReferenceHighlight",
	desc = "clear highlights when moving cursor or pausing in insert mode",
	callback = function()
		vim.lsp.buf.clear_references()
	end,
})

--#endregion

--

-- Terminal: <leader>t opens a split, <Esc><Esc> leaves terminal mode
-- vim.keymap.set("n", "<leader>`", "<cmd>botright 12split | terminal<cr>", { desc = "Terminal" })
vim.keymap.set("n", "<C-`>", "<cmd>botright 12split | terminal<cr>", { desc = "Terminal" })
vim.keymap.set("t", "<esc><esc>", "<c-\\><c-n>", { desc = "Exit terminal mode" })

--

-- -- auto saving --
-- -- Create an augroup to manage auto-save autocommands cleanly
-- local autosave_group = vim.api.nvim_create_augroup("AutoSaveGroup", { clear = true })
--
-- vim.api.nvim_create_autocmd({ "TextChanged", "InsertLeave", "FocusLost" }, {
-- 	group = autosave_group,
-- 	pattern = "*",
-- 	callback = function()
-- 		-- Ensure the buffer is modifiable, has a file name, and has unsaved changes
-- 		if vim.bo.modifiable and vim.fn.empty(vim.fn.expand("%:t")) == 0 and vim.bo.modified then
-- 			-- Use silent! to prevent annoying errors for read-only or special files
-- 			vim.cmd("silent! update")
-- 		end
-- 	end,
-- })

local group = vim.api.nvim_create_augroup("AutoSaveGroup", { clear = true })

vim.api.nvim_create_autocmd({ "TextChanged", "InsertLeave", "BufLeave", "FocusLost" }, {
	group = group,
	nested = true, -- lets BufWritePre/Post run (format on save, etc.)
	callback = function(args)
		local buf = args.buf
		local bo = vim.bo[buf]

		if bo.buftype ~= "" or bo.readonly or not bo.modifiable then
			return
		end
		if vim.api.nvim_buf_get_name(buf) == "" then
			return
		end

		vim.api.nvim_buf_call(buf, function()
			vim.cmd("silent update")
		end)
	end,
})

-- Disable arrow keys to build hjkl muscle memory
local modes = { "n", "v" }
local keys = { "<Up>", "<Down>", "<Left>", "<Right>" }

for _, mode in ipairs(modes) do
	for _, key in ipairs(keys) do
		vim.keymap.set(mode, key, "<Nop>", { noremap = true, silent = true, desc = "Disable arrow keys" })
	end
end

--
