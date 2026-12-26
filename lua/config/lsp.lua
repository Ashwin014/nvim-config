local ok, blink = pcall(require, "blink.cmp")
local capabilities = ok and blink.get_lsp_capabilities() or vim.lsp.protocol.make_client_capabilities()
vim.lsp.config("*", {
	capabilities = capabilities,
})

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			runtime = { version = "LuaJIT" },
			diagnostics = { globals = { "vim", "Snacks" } },
			workspace = { checkThirdParty = false, library = { vim.env.VIMRUNTIME } },
			telemetry = { enable = false },
		},
	},
})

--

vim.lsp.codelens.enable(true)

local lenses = {
	implementationsCodeLens = { enabled = true },
	referencesCodeLens = { enabled = true },
}

vim.lsp.config(
	"ts_ls",
	{ settings = { typescript = lenses, javascript = { referencesCodeLens = { enabled = true } } } }
)

--

-- installs servers and auto-enables them via vim.lsp.enable
require("mason-lspconfig").setup({
	ensure_installed = {
		"lua_ls",
		"pyright",
		"ruff",
		"ts_ls",
		"eslint",
		"bashls",
		"jsonls",
		"html",
		"cssls",
		"rust_analyzer",
		"clangd", -- drop what you don't use
		"yamlls",
		"taplo",
		"marksman",
		"emmet_language_server",
	},
	automatic_enable = true,
})

-- formatters / debuggers (non-LSP tools)
require("mason-tool-installer").setup({
	ensure_installed = { "stylua", "prettier", "debugpy", "js-debug-adapter", "codelldb" },
	run_on_start = false,
})

vim.diagnostic.config({
	virtual_text = { spacing = 2, prefix = "●" },
	severity_sort = true,
	update_in_insert = false,
	float = { source = true },
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "E",
			[vim.diagnostic.severity.WARN] = "W",
			[vim.diagnostic.severity.INFO] = "I",
			[vim.diagnostic.severity.HINT] = "H",
		},
	},
})

-- Built-in defaults already give you:
--   K hover, grn rename, gra code action, grr references,
--   gri implementation, grt type def, gO doc symbols,
--   [d ]d diagnostics, <C-s> signature help (insert)
vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		local buf = ev.buf
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		local map = function(lhs, rhs, desc)
			vim.keymap.set("n", lhs, rhs, { buffer = buf, desc = desc })
		end

		map("grd", vim.lsp.buf.definition, "Goto definition")
		map("grD", vim.lsp.buf.declaration, "Goto declaration")
		map("grl", vim.diagnostic.open_float, "Line diagnostics")
		map("grq", vim.diagnostic.setqflist, "Diagnostics to quickfix")
		-- map("gr", vim.lsp.buf.references, "Goto references")
		-- map("gi", vim.lsp.buf.implementation, "Goto implementation")
		map("grci", vim.lsp.buf.incoming_calls, "Incoming calls")
		map("grco", vim.lsp.buf.outgoing_calls, "Outgoing calls")

		if client and client:supports_method("textDocument/inlayHint") then
			-- vim.lsp.inlay_hint.enable(true, { bufnr = buf })
			map("<leader>.ti", function()
				vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = buf }), { bufnr = buf })
			end, "Toggle inlay hints")
		end

		-- ruff = lint/format only; let pyright handle hover
		if client and client.name == "ruff" then
			client.server_capabilities.hoverProvider = false
		end
	end,
})

-- AutoHotkey v2
vim.lsp.config("ahk2", {
	cmd = { "node", "C:/Users/ashwi/vscode-autohotkey2-lsp/server/dist/server.js", "--stdio" },
	filetypes = { "autohotkey" },
	root_markers = { ".git" },
})
vim.lsp.enable("ahk2")

vim.filetype.add({
	extension = { ahk = "autohotkey" },
})
