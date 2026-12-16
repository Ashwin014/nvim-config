return {
	{
		"smoka7/hop.nvim",
		cmd = { "HopWord", "HopChar1", "HopLine" },
		keys = {
			{ "gw", mode = { "n", "x", "o" }, desc = "Hop: Jump to word (labels)" },
			{ "gL", mode = { "n", "x", "o" }, desc = "Hop: Jump to line (labels)" },
			{ "gC", mode = { "n", "x", "o" }, desc = "Hop: Jump to 2-char match" },
		},
		config = function()
			require("config.hop")
		end,
	},
	{
		"kylechui/nvim-surround",
		event = "VeryLazy",
		config = function()
			require("config.surround")
		end,
	},
	{
		"stevearc/aerial.nvim",
		cmd = { "AerialToggle", "AerialOpen", "AerialClose" },
		config = function()
			require("config.aerial")
		end,
	},
	-- {
	-- 	"nvim-tree/nvim-tree.lua",
	-- 	config = function()
	-- 		require("config.nvim-tree")
	-- 	end,
	-- },
	{
		"Wansmer/treesj",
		cmd = { "TSJToggle", "TSJ" },
		config = function()
			require("config.treejs")
		end,
	},
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		keys = { { "<leader>.tp", desc = "Toggle autopairs" } },
		config = function()
			require("config.autopairs")
		end,
	},
}
