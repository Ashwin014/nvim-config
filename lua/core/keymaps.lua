local m = require("core.map")
local nmap = m.nmap
local vmap = m.vmap
local imap = m.imap
local xmap = m.xmap

-- leader is set in init.lua before this module loads

-- map CAPSLOCK (F13) as Esc
nmap("<F13>", "<Esc>", { desc = "Escape (Caps Lock)" })
imap("<F13>", "<Esc>", { desc = "Escape (Caps Lock)" })
vmap("<F13>", "<Esc>", { desc = "Escape (Caps Lock)" })
xmap("<F13>", "<Esc>", { desc = "Escape (Caps Lock)" })

nmap("<C-c>", "<Esc>", { desc = "Escape" })
imap("<C-c>", "<Esc>", { desc = "Escape" })
vmap("<C-c>", "<Esc>", { desc = "Escape" })

-- ========================================================
-- WINDOW
-- ========================================================

vim.api.nvim_create_user_command("W", "w", { nargs = "*" }) -- make :W equal to :w
vim.api.nvim_create_user_command("WR", "write | restart", {}) -- :write | restart
vim.api.nvim_create_user_command("R", "restart", {})

-- window navigation
nmap("<C-h>", "<C-w>h", { desc = "Window left" })
nmap("<C-l>", "<C-w>l", { desc = "Window right" })
nmap("<C-j>", "<C-w>j", { desc = "Window down" })
nmap("<C-k>", "<C-w>k", { desc = "Window up" })

-- window resize
nmap("<C-Up>", "<cmd>resize +10<cr>", { desc = "Resize up" })
nmap("<C-Down>", "<cmd>resize -10<cr>", { desc = "Resize down" })
nmap("<C-Left>", "<cmd>vertical resize -10<cr>", { desc = "Resize left" })
nmap("<C-Right>", "<cmd>vertical resize +10<cr>", { desc = "Resize right" })

-----------------------------------------------------------

-- nmap("<leader>bn", ":bn<CR>", { desc = "Goto next buffer" })
-- nmap("<leader>bp", ":bp<CR>", { desc = "Goto prev buffer" })
-- nmap("<leader>bd", ":bd<CR>", { desc = "Delete buffer" })
-- nmap("<leader>.bd", ":bd<CR>", { desc = "Delete buffer" })
-- nmap("<leader>bs", ":b#<CR>", { desc = "Switch buffers" })

-- nmap("<A-Left>", "<C-o>")
-- nmap("<A-Right>", "<C-i>")

-- Create a user command :CloseOtherBuffers
-- vim.api.nvim_create_user_command("CloseOtherBuffers", function()
-- 	local current_buf = vim.api.nvim_get_current_buf()
-- 	for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
-- 		if bufnr ~= current_buf and vim.api.nvim_buf_is_loaded(bufnr) then
-- 			vim.api.nvim_buf_delete(bufnr, {})
-- 		end
-- 	end
-- end, {})

-- Optional: Map it to <leader>bo (Buffer Only)
-- nmap("<leader>bo", ":CloseOtherBuffers<CR>", { silent = true, desc = "Close all other buffers" })
-- nmap("<leader>.bo", ":CloseOtherBuffers<CR>", { silent = true, desc = "Close all other buffers" })

-----------------------------------------------------------

-- Tabs
-- nmap("<leader>tn", "<cmd>tabnew<cr>", { desc = "New tab" })
-- nmap("<leader>tc", "<cmd>tabclose<cr>", { desc = "Close tab" })
-- nmap("<leader>to", "<cmd>tabonly<cr>", { desc = "Close other tabs" })
-- nmap("<leader>tl", "<cmd>tabnext<cr>", { desc = "Next tab" })
-- nmap("<leader>th", "<cmd>tabprevious<cr>", { desc = "Prev tab" })
-- nmap("<leader>ti", "<cmd>tabs<cr>", { desc = "List tabs" }) -- was inlay hints toggle
--
-----------------------------------------------------------
-- BRACKET-BASED NEXT/PREV NAVIGATION
-----------------------------------------------------------

-- Buffers
nmap("[b", ":bprevious<CR>", { desc = "Previous buffer" })
nmap("]b", ":bnext<CR>", { desc = "Next buffer" })

-- Tabs
nmap("[t", "<cmd>tabprevious<CR>", { desc = "Previous tab" })
nmap("]t", "<cmd>tabnext<CR>", { desc = "Next tab" })

-- Quickfix / Location list
nmap("[q", "<cmd>cprevious<CR>", { desc = "Previous quickfix" })
nmap("]q", "<cmd>cnext<CR>", { desc = "Next quickfix" })
nmap("[l", "<cmd>lprevious<CR>", { desc = "Previous location list" })
nmap("]l", "<cmd>lnext<CR>", { desc = "Next location list" })

-- Diagnostics
nmap("[d", function()
	vim.diagnostic.jump({ count = -1 })
end, { desc = "Previous diagnostic" })

nmap("]d", function()
	vim.diagnostic.jump({ count = 1 })
end, { desc = "Next diagnostic" })

nmap("[e", function()
	vim.diagnostic.jump({ count = -1, severity = vim.diagnostic.severity.ERROR })
end, { desc = "Previous error" })

nmap("]e", function()
	vim.diagnostic.jump({ count = 1, severity = vim.diagnostic.severity.ERROR })
end, { desc = "Next error" })

-- Search
nmap("[/", "N", { desc = "Previous search match" })
nmap("]/", "n", { desc = "Next search match" })

-- ========================================================
-- EDITOR
-- ========================================================
-- clear search highlight
nmap("<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- move selected lines down/up
vmap("J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vmap("K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })
-- keep selection when indenting
vmap("<", "<gv", { desc = "Indent selection left" })
vmap(">", ">gv", { desc = "Indent selection right" })

-- keep cursor centered on scroll
-- nmap("<C-d>", "<C-d>zz", { desc = "Scroll down and center" })
-- nmap("<C-u>", "<C-u>zz", { desc = "Scroll up and center" })
-- nmap("<C-f>", "<C-f>zz", { desc = "Page down and center" })
-- nmap("<C-b>", "<C-b>zz", { desc = "Page up and center" })
-- -- same for search jumps
-- nmap("n", "nzzzv", { desc = "Next search match (center)" })
-- nmap("N", "Nzzzv", { desc = "Previous search match (center)" })
--
-- nmap("G", "Gzz", { desc = "Goto last line (center)" })
--
-- nmap("{", "{zz", { desc = "Previous paragraph (center)" })
-- nmap("}", "}zz", { desc = "Next paragraph (center)" })

-- xmap("<leader>p", '"_dP', { desc = "paste over selection without losing your yank" })
-- keep last yanked when pasting
vmap("p", '"_dP', { noremap = true, silent = true, desc = "Paste over selection without losing yank" })

-- TEXT ---------------------------------------------------

nmap("<leader>.a", "gg<S-v>G", { desc = "Select all text" })

-- delete single character without copying into register/clipboard
nmap("x", '"_x', { noremap = true, silent = true, desc = "Delete char without yanking" })

-- Toggle comment
nmap("<C-/>", "gcc", { remap = true, silent = true, desc = "Toggle comment" })
vmap("<C-/>", "gc", { remap = true, silent = true, desc = "Toggle comment" })
imap("<C-/>", "<Esc>gccA", { remap = true, silent = true, desc = "Toggle comment" })

-- LINES --------------------------------------------------

-- Goto line position
nmap("gh", "0", { desc = "Goto line start" })
nmap("gl", "$", { desc = "Goto line end" })
nmap("gs", "^", { desc = "Goto first non-blank line" })

-- Move line(s) up/down — Alt+Up/Down and Alt+j/e
nmap("<A-Down>", "<cmd>m .+1<cr>==", { desc = "Move line down" })
nmap("<A-Up>", "<cmd>m .-2<cr>==", { desc = "Move line up" })
nmap("<A-j>", "<cmd>m .+1<cr>==", { desc = "Move line down" })
nmap("<A-k>", "<cmd>m .-2<cr>==", { desc = "Move line up" })

imap("<A-Down>", "<Esc><cmd>m .+1<cr>==gi", { desc = "Move line down" })
imap("<A-Up>", "<Esc><cmd>m .-2<cr>==gi", { desc = "Move line up" })
imap("<A-j>", "<Esc><cmd>m .+1<cr>==gi", { desc = "Move line down" })
imap("<A-k>", "<Esc><cmd>m .-2<cr>==gi", { desc = "Move line up" })

-- Duplicate a line and comment out the first line
nmap("<leader>.d", "yygccp", { remap = true, desc = "Duplicate + comment out line" })

-- This solution flickers the cmdline
vmap("<A-Down>", ":m '>+1<cr>gv=gv", { desc = "Move selection down" })
vmap("<A-Up>", ":m '<-2<cr>gv=gv", { desc = "Move selection up" })
vmap("<A-j>", ":m '>+1<cr>gv=gv", { desc = "Move selection down" })
vmap("<A-k>", ":m '<-2<cr>gv=gv", { desc = "Move selection up" })

-- sourced from https://www.reddit.com/r/neovim/comments/1gryk36/what_are_some_of_your_favorite_small_custom/
-- nvmap("<left>", "zh")
-- nvmap("<down>", "<c-e>")
-- nvmap("<up>", "<c-y>")
-- nvmap("<right>", "zl")

-- imap("<left>", "<Esc>zh")
-- imap("<down>", "<Esc><c-e>")
-- imap("<up>", "<Esc><c-y>")
-- imap("<right>", "<Esc>zl")

-- nvmap("<S-left>", "zH")
-- nvmap("<S-right>", "zL")

-- nmap("<up>", "^kzz")
-- nmap("<down>", "^jzz")
-- nmap("k", "^kzz")
-- nmap("j", "^jzz")

--

-- ========================================================
-- UTILS
-- ========================================================

imap("jk", "<Esc>", { desc = "Escape to normal mode" })

-- Video, audio and everything else: open with the system app.
-- `gx` (native) opens the URL/file under the cursor; in Oil, `gx` opens the file.
nmap("<leader>.e", function()
	vim.ui.open(vim.fn.expand("%:p"))
end, { desc = "Open current file externally" })

-- quickly jump to init.lua & wezterm.lua
nmap("<leader>.i", "<cmd>edit $MYVIMRC<cr>", { desc = "Edit init.lua" })
nmap("<leader>.w", "<cmd>edit ~/.config/wezterm/wezterm.lua<cr>", { desc = "Edit wezterm.lua" })

nmap("<leader>.c", function()
	vim.fn.setreg("+", vim.fn.expand("%"))
	print("Copied relative path!")
end, { desc = "Copy relative path" })

nmap("<F5>", ":restart<CR>", { desc = "Restart Neovim" })

-----------------------------------------------------------

-- write + restart
vim.api.nvim_create_user_command("Wr", "write | source %", {})

-----------------------------------------------------------
-- Mouse TEMP

-- Ctrl+click: go to definition
vim.keymap.set(
	"n",
	"<C-LeftMouse>",
	"<LeftMouse><cmd>lua vim.lsp.buf.definition()<CR>",
	{ desc = "Go to definition (mouse)" }
)

-- Right-click: hover docs
vim.keymap.set("n", "<RightMouse>", "<LeftMouse><cmd>lua vim.lsp.buf.hover()<CR>", { desc = "Hover docs (mouse)" })

--
-- -----------------------------------------------------------------
-- user commands
-- -----------------------------------------------------------------
local cmd = vim.api.nvim_create_user_command

-- Trim trailing spaces
cmd("Trim", [[keeppatterns %s/\s\+$//e]], {})

-- Copy the file's full path
cmd("CopyPath", function()
	vim.fn.setreg("+", vim.fn.expand("%:p"))
end, {})

-- cd to the current file's folder
cmd("Here", "cd %:p:h", {})

-- Open your config
cmd("Config", "edit $MYVIMRC", {})

-- Empty throwaway buffer
cmd("Scratch", "enew | setlocal buftype=nofile bufhidden=wipe", {})

-- Show any command's output in a buffer, e.g. :Out messages
cmd("Out", function(o)
	local out = vim.fn.execute(o.args)
	vim.cmd("new | setlocal buftype=nofile bufhidden=wipe")
	vim.api.nvim_buf_set_lines(0, 0, -1, false, vim.split(out, "\n"))
end, { nargs = "+", complete = "command" })

-- Delete blank lines
cmd("NoBlank", "keeppatterns g/^\\s*$/d", {})

-- Open the current folder in Explorer
cmd("Explore", function()
	vim.ui.open(vim.fn.expand("%:p:h"))
end, {})

-- Toggle line wrap
cmd("Wrap", "set wrap!", {})

vim.api.nvim_create_user_command("BufOnly", function(opts)
	local current = vim.api.nvim_get_current_buf()
	local deleted = 0
	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		if buf ~= current and vim.api.nvim_buf_is_loaded(buf) then
			local ok = pcall(vim.api.nvim_buf_delete, buf, { force = opts.bang })
			if ok then
				deleted = deleted + 1
			end
		end
	end
	vim.notify("Closed " .. deleted .. " buffers", vim.log.levels.INFO)
end, { bang = true, desc = "Delete all buffers except current" })

--
vim.api.nvim_create_user_command("Rename", function(opts)
	local old_path = vim.api.nvim_buf_get_name(0)
	if old_path == "" then
		vim.notify("Cannot rename an unnamed buffer", vim.log.levels.ERROR)
		return
	end
	local dir = vim.fn.fnamemodify(old_path, ":h")
	local new_path = vim.fs.normalize(dir .. "/" .. opts.args)
	local ok, err = vim.uv.fs_rename(old_path, new_path)
	if not ok then
		vim.notify("Rename failed: " .. tostring(err), vim.log.levels.ERROR)
		return
	end
	vim.api.nvim_buf_set_name(0, new_path)
	vim.cmd.write({ bang = true })
	vim.notify("Renamed to " .. opts.args, vim.log.levels.INFO)
end, {
	nargs = 1,
	complete = "file",
	desc = "Rename current file on disk and update buffer",
})
