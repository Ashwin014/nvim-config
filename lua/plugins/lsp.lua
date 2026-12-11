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
		event = { "InsertEnter", "CmdlineEnter" },
		dependencies = {
			{ "saghen/blink.lib", version = "1.*", build = "cargo build --release" },
			"rafamadriz/friendly-snippets",
		},
		config = function()
			require("config.completion")
		end,
	},

	-- Formatting
	{
		"stevearc/conform.nvim",
		event = "BufWritePre",
		cmd = "ConformInfo",
		keys = {
			{ "<leader>.f", mode = { "n", "v" }, desc = "Format" },
		},
		config = function()
			require("config.formatting")
		end,
	},

	-- Debugging
	{
		"mfussenegger/nvim-dap",
		cmd = { "DapContinue", "DapToggleBreakpoint", "DapNew" },
		keys = {
			{ "<leader>Dd", desc = "Debug: continue" },
			{ "<leader>Do", desc = "Debug: step over" },
			{ "<leader>Di", desc = "Debug: step into" },
			{ "<leader>DO", desc = "Debug: step out" },
			{ "<leader>Db", desc = "Debug: breakpoint" },
			{ "<leader>DB", desc = "Debug: conditional breakpoint" },
			{ "<leader>Du", desc = "Debug: UI" },
			{ "<leader>Dr", desc = "Debug: restart" },
			{ "<leader>Dt", desc = "Debug: terminate" },
			{ "<leader>Dc", desc = "Debug: run to cursor" },
			{ "<leader>De", desc = "Debug: eval expression under cursor" },
		},
		dependencies = {
			"rcarriga/nvim-dap-ui",
			"nvim-neotest/nvim-nio",
			"mfussenegger/nvim-dap-python",
		},
		config = function()
			require("config.dap")
		end,
	},
}
