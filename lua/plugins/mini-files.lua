return {
	{
		"nvim-mini/mini.files",
		version = false,
		keys = {
			{ "<leader>e", desc = "MiniFiles: Toggle explorer" },
		},
		config = function()
			require("config.mini-files")
		end,
	},
}
