return {
	{
		"nvim-telescope/telescope.nvim",
		cmd = "Telescope",
		dependencies = { "nvim-lua/plenary.nvim" },
		keys = {
			{ "<leader>F", desc = "Telescope: Find files in current buffer directory" },
			{ "<leader>/", mode = { "n", "v" }, desc = "Telescope: Grep" },
			{ "<leader>f", desc = "Telescope: Find files" },
			{ "<leader><leader>", desc = "Telescope: Find files" },
			{ "<leader>b", desc = "Telescope: Buffers" },
			{ "<leader>o", desc = "Telescope: Recent files" },
			{ "<leader>h", desc = "Telescope: Help" },
			{ "<leader>s", desc = "Telescope: Symbols (file)" },
			{ "<leader>S", desc = "Telescope: Symbols (project)" },
			{ "<leader>d", desc = "Telescope: Diagnostics" },
			{ "<leader>k", desc = "Telescope: Keymaps" },
			{ "<leader>j", desc = "Telescope: Jumplist" },
			{ "<leader>'", desc = "Telescope: Resume" },
		},
		config = function()
			require("config.telescope")
		end,
	},
	{ "nvim-lua/plenary.nvim", lazy = true },
	{
		"stevearc/oil.nvim",
		cmd = "Oil",
		keys = {
			{ "-", "<CMD>Oil<CR>", desc = "Open parent directory" },
		},
		init = function()
			if vim.fn.argc() > 0 and vim.fn.isdirectory(vim.fn.argv(0)) == 1 then
				require("oil")
			end
		end,
		config = function()
			require("config.oil")
		end,
	},
	{
		"MagicDuck/grug-far.nvim",
		cmd = "GrugFar",
		-- lazy = false,
		config = function()
			require("config.grugfar")
		end,
	},
	{
		"ThePrimeagen/harpoon",
		branch = "harpoon2",
		cmd = { "Harpoon" },
		keys = {
			{ "<leader>a", desc = "Harpoon: add file" },
			{ "<leader>m", desc = "Harpoon: menu" },
			{ "<leader>1", desc = "Harpoon: file 1" },
			{ "<leader>2", desc = "Harpoon: file 2" },
			{ "<leader>3", desc = "Harpoon: file 3" },
			{ "<leader>4", desc = "Harpoon: file 4" },
			{ "<leader>5", desc = "Harpoon: file 5" },
			{ "<leader>6", desc = "Harpoon: file 6" },
			{ "<leader>7", desc = "Harpoon: file 7" },
			{ "<leader>8", desc = "Harpoon: file 8" },
			{ "<leader>9", desc = "Harpoon: file 9" },
			{ "<leader>]", desc = "Harpoon: next" },
			{ "<leader>[", desc = "Harpoon: prev" },
		},
		config = function()
			require("config.harpoon")
		end,
	},
	{
		"mmikeww/autohotkey.vim",
		ft = "autohotkey",
	},
}
