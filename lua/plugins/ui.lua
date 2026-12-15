return {
	-- Themes
	{ "ember-theme/nvim", name = "ember", lazy = true },
	{ "Mofiqul/vscode.nvim", lazy = true },
	{ "navarasu/onedark.nvim", lazy = true },
	{ "ellisonleao/gruvbox.nvim", lazy = true },
	{ "rezniqov/soviet.nvim", lazy = true },
	{ "ramojus/mellifluous.nvim", lazy = true },
	{
		"daaanny90/zed.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("config.colorschemes")
		end,
	},

	-- UI
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		config = function()
			require("config.which-key")
		end,
	},
	{
		"nvim-lualine/lualine.nvim",
		config = function()
			require("config.lualine")
		end,
	},
	{ "nvim-tree/nvim-web-devicons" },
	{
		"folke/snacks.nvim",
		config = function()
			require("config.snacks")
		end,
	},
	{
		"lukas-reineke/indent-blankline.nvim",
		config = function()
			require("config.indent-blankline")
		end,
	},
	-- {
	-- 	"akinsho/bufferline.nvim",
	-- 	version = "*",
	-- 	dependencies = { "nvim-tree/nvim-web-devicons" },
	-- 	config = function()
	-- 		require("config.bufferline")
	-- 	end,
	-- },
	{
		"sphamba/smear-cursor.nvim",
		event = "VeryLazy",
		config = function()
			require("config.smear-cursor")
		end,
	},
}
