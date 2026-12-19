require("crease").setup({
	-- Folds come from the LSP, then treesitter, then indentation.
	sources = { lsp = true, treesitter = true, indent = true },
	-- Close import blocks when a file opens.
	close_imports = true,
	-- Remember closed folds between sessions.
	persist = { enabled = true },
})
