require("blink.cmp").setup({
	keymap = { preset = "default" }, -- <C-y> accept, <C-n>/<C-p> move, <C-space> open; <CR> always makes a new line
	completion = { documentation = { auto_show = true, auto_show_delay_ms = 200 } },
	signature = { enabled = true },
	sources = { default = { "lsp", "path", "snippets", "buffer" } },
	fuzzy = { implementation = "prefer_rust_with_warning" },
})
