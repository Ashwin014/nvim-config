return {
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = {
			{ "mason-org/mason.nvim", cmd = "Mason", opts = {} },
			"mason-org/mason-lspconfig.nvim",
			"WhoIsSethDaniel/mason-tool-installer.nvim",
		},
		config = function()
			require("config.lsp")
		end,
	},

	-- Completion
	{
		"saghen/blink.cmp",
		version = "1.*",
		dependencies = { { "saghen/blink.lib", version = "1.*", build = "cargo build --release" } },
		config = function()
			require("config.completion")
		end,
	},
	{ "rafamadriz/friendly-snippets" },

	-- Formatting
	{
		"stevearc/conform.nvim",
		config = function()
			require("config.formatting")
		end,
	},

	-- Debugging
	{
		"mfussenegger/nvim-dap",
		config = function()
			require("config.dap")
		end,
	},
	{ "rcarriga/nvim-dap-ui" },
	{ "nvim-neotest/nvim-nio" },
	{ "mfussenegger/nvim-dap-python" },
}
