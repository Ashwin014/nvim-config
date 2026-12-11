require("nvim-treesitter").install({
	"lua",
	"vim",
	"vimdoc",
	"query",
	"python",
	"javascript",
	"typescript",
	"tsx",
	"bash",
	"json",
	"yaml",
	"toml",
	"html",
	"css",
	"markdown",
	"markdown_inline",
	"regex",
	"diff",
	"rust",
	"c",
	"cpp",
})

vim.api.nvim_create_autocmd("FileType", {
	callback = function(ev)
		local buftype = vim.bo[ev.buf].buftype
		if buftype == "nofile" or buftype == "prompt" or buftype == "quickfix" or buftype == "terminal" then
			return
		end
		local name = vim.api.nvim_buf_get_name(ev.buf)
		if name ~= "" then
			local ok, stat = pcall((vim.uv or vim.loop).fs_stat, name)
			if ok and stat and stat.size > 200 * 1024 then
				return
			end
		end
		-- silently skips filetypes without a parser
		if pcall(vim.treesitter.start, ev.buf) then
			vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
			vim.wo[0][0].foldmethod = "expr"
		end
	end,
})
vim.o.foldlevelstart = 999

require("treesitter-context").setup({ max_lines = 3 })
