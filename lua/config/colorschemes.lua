-- #region system theme detection
--
-- Detect whether the OS is currently using a dark or light theme.
-- Supports Windows (registry), macOS (defaults), and Linux (gsettings).
--
--- Asynchronously detect the OS background ("dark" or "light") and invoke `callback(bg)`.
local function detect_system_background(callback)
	local cmd, parse
	if vim.fn.has("win32") == 1 then
		cmd = {
			"reg",
			"query",
			"HKCU\\Software\\Microsoft\\Windows\\CurrentVersion\\Themes\\Personalize",
			"/v",
			"AppsUseLightTheme",
		}
		parse = function(stdout)
			if stdout:match("0x0") then
				return "dark"
			end
			if stdout:match("0x1") then
				return "light"
			end
			return "light"
		end
	elseif vim.fn.has("mac") == 1 then
		cmd = { "defaults", "read", "-g", "AppleInterfaceStyle" }
		parse = function(stdout)
			return stdout:match("Dark") and "dark" or "light"
		end
	else
		cmd = { "gsettings", "get", "org.gnome.desktop.interface", "color-scheme" }
		parse = function(stdout)
			return stdout:match("dark") and "dark" or "light"
		end
	end

	pcall(vim.system, cmd, { text = true }, function(res)
		local bg = parse(res.stdout or "")
		vim.schedule(function()
			callback(bg)
		end)
	end)
end
-- #endregion

-- #region per-theme setup
--
-- Each entry receives the system background ("dark" | "light") and is
-- responsible for configuring that theme before it is loaded.  Add new
-- themes here as you adopt them; no other part of this file needs to change.
--
local theme_setup = {
	ember = function(bg)
		require("ember").setup({
			variant = "ember-auto",
			dark_variant = "ember",
			light_variant = "ember-light",

			on_highlights = function(hl, c)
				for _, group in pairs(hl) do
					if type(group) == "table" then
						group.bold = false
					end
				end
			end,
		})
	end,

	vscode = function(bg)
		require("vscode").setup({
			style = bg,
			italic_comments = true,
			transparency = true,
		})
	end,

	soviet = function(bg)
		require("soviet").setup({
			-- remove boldness
			lualine_bold = false,
			on_highlights = function(hl, c)
				for _, group in pairs(hl) do
					if type(group) == "table" then
						group.bold = false
					end
				end
			end,
		})
		require("soviet").load(bg)
	end,

	mellifluous = function(bg)
		require("mellifluous").setup({})
	end,

	["zed-one-dark"] = function(bg)
		require("zed").setup({
			variant = "one-dark",
			italic_comments = true,
		})
	end,
}

-- Map a theme key to the actual `:colorscheme` name.  Most themes load by
-- their own key, but ember must load "ember-auto" so the plugin can resolve
-- dark_variant / light_variant at load time.
local colorscheme_for = {
	ember = "ember-auto",
	vscode = "vscode",
	school = "school",
	mellifluous = "mellifluous",
	["onedark-zed"] = "onedark-zed",
	["zed-one-dark"] = "zed-one-dark",
}
-- #endregion

-- #region comment colors
--
local M = {}

-- Default comment foreground colors. A theme can override these below.
local default_comment_colors = {
	dark = "#4F5258",
	light = "#6b7280",
}

-- Add custom comment colors per theme here. Keys can be a theme key or a
-- colorscheme name. Each entry can set `dark`, `light`, or both.
local comment_colors = {
	vscode = { dark = "#5A5A5A", light = "#969696" },
	ember = { dark = "#5e584b", light = "#918670" },
	mellifluous = { dark = "#525252", light = "#919191" },
	soviet = { dark = "#4D4C3F", light = "#9D987C" },
	["zed-one-dark"] = { dark = "#4E5A5F", light = "#4E5A5F" },
}

local function resolve_theme_key(name)
	if not name then
		return nil
	end
	for key, scheme in pairs(colorscheme_for) do
		if scheme == name then
			return key
		end
	end
	return name
end

local function apply_comment_color()
	local key = resolve_theme_key(vim.g.colors_name)
	if not comment_colors[key] then
		key = M.current_theme
	end
	local entry = comment_colors[key] or {}
	local bg = vim.o.background == "light" and "light" or "dark"
	local color = entry[bg] or default_comment_colors[bg]
	if color then
		vim.api.nvim_set_hl(0, "Comment", { fg = color, italic = true })
		vim.api.nvim_set_hl(0, "@comment", { fg = color, italic = true })
	end
end
-- #endregion

--- Apply a theme keyed by `name`.  Sets `vim.o.background` first (required
-- by ember-auto before it loads), runs that theme's setup, then loads the
-- colorscheme.
function M.apply(name, bg)
	local active_bg = bg or vim.o.background
	vim.o.background = active_bg

	local setup = theme_setup[name]
	if setup then
		setup(active_bg)
	end

	local scheme = colorscheme_for[name]
	if scheme then
		-- Only call :colorscheme for themes that have a colorscheme file.
		-- Themes like soviet self-load via require(...).load(style).
		vim.cmd.colorscheme(scheme)
	end

	M.current_theme = name
	apply_comment_color()

	if not bg then
		detect_system_background(function(new_bg)
			if vim.o.background ~= new_bg and M.current_theme == name then
				M.apply(name, new_bg)
			end
		end)
	end
end

-- #region refresh UI plugins on colorscheme change
--
-- Keep lualine and indent-blankline in sync whenever the colorscheme changes.
--
vim.api.nvim_create_autocmd("ColorScheme", {
	callback = function()
		if vim.v.vim_did_enter == 0 then
			return
		end
		vim.schedule(function()
			pcall(dofile, vim.fn.stdpath("config") .. "/lua/config/lualine.lua")
			pcall(dofile, vim.fn.stdpath("config") .. "/lua/config/indent-blankline.lua")
		end)
	end,
})
-- #endregion

-- Keep comment foreground color after every colorscheme change.
vim.api.nvim_create_autocmd("ColorScheme", {
	callback = function()
		vim.schedule(apply_comment_color)
	end,
})

-- #region follow system theme while Neovim is open
--
-- When Neovim regains focus, re-check the system theme.  If it changed,
-- reload the current theme with the new light/dark variant.
--
vim.api.nvim_create_autocmd("FocusGained", {
	callback = function()
		if not M.current_theme then
			return
		end
		detect_system_background(function(new_bg)
			if vim.o.background ~= new_bg and M.current_theme then
				M.apply(M.current_theme, new_bg)
				vim.schedule(function()
					pcall(dofile, vim.fn.stdpath("config") .. "/lua/config/lualine.lua")
					pcall(dofile, vim.fn.stdpath("config") .. "/lua/config/indent-blankline.lua")
				end)
			end
		end)
	end,
})
-- #endregion

-- Activate ember at startup.
-- M.apply("ember")
-- M.apply("vscode")
M.apply("soviet")
-- M.apply("mellifluous")

-- These themes is fine as one theme. Okay in light/dark
-- M.apply("school")
-- M.apply("onedark-zed")

-- M.apply("zed-one-dark")

-- require("config.transparency")

-- Remove BG of inlay hints to match zed-one-dark them
local function set_hint_hl()
	vim.api.nvim_set_hl(0, "LspInlayHint", { fg = "#5D636F", bg = "NONE", italic = true })
end
set_hint_hl()
vim.api.nvim_create_autocmd("ColorScheme", { callback = set_hint_hl })
