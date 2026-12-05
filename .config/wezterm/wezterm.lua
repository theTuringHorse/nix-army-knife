local wezterm = require("wezterm")
local config = {}

if wezterm.config_builder then
	config = wezterm.config_builder() -- get clearer error messages
end

config.check_for_updates = false
config.font = wezterm.font_with_fallback({
	"JetBrainsMono Nerd Font",
	"Symbols Nerd Font Mono",
	"Noto Color Emoji",
})
-- config.color_scheme = 'Kanagawa (Gogh)'
config.font_size = 20
config.adjust_window_size_when_changing_font_size = false

config.hide_tab_bar_if_only_one_tab = true
config.window_background_opacity = 0.9
config.tab_bar_at_bottom = true
-- config.initial_rows = 150
-- config.initial_cols= 150
-- config.default_prog = { '/usr/bin/zsh'}

config.keys = {
	{ key = "l", mods = "ALT", action = wezterm.action.ShowLauncher },
	-- Shift+Enter -> ESC+CR (Alt+Enter), which survives ssh/tmux; Claude Code reads it as newline
	{ key = "Enter", mods = "SHIFT", action = wezterm.action.SendString("\x1b\r") },
	-- Ctrl+Enter -> ESC+LF; zsh binds it to accept-suggestion-and-run
	{ key = "Enter", mods = "CTRL", action = wezterm.action.SendString("\x1b\n") },
}
config.window_padding = {
	left = 2,
	right = 4,
	top = 8,
	bottom = 0,
}

return config
