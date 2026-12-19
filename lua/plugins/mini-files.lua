return {
	{
		"nvim-mini/mini.files",
		version = false,
		dependencies = { "v1nh1shungry/mini-files-status.nvim" },
		keys = {
			{ "<leader>e", desc = "MiniFiles: Toggle explorer" },
		},
		config = function()
			require("config.mini-files")
		end,
	},
}
