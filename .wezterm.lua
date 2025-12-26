local wezterm = require("wezterm")

return {
	-- Barra de tabs oculta para un look minimalista
	enable_tab_bar = false,

	-- Transparencia del fondo (0.0 = completamente transparente, 1.0 = opaco)
	window_background_opacity = 0.95, -- fondo ligeramente transparente
	text_background_opacity = 1.0, -- texto no transparente
	-- window_decorations = "RESIZE", -- solo los bordes de la ventana

	window_padding = {
		left = 2,
		right = 0,
		top = 2,
		bottom = 2,
	},
	-- Color scheme minimalista
	-- colors = {
	-- 	foreground = "#D8DEE9", -- color del texto
	-- 	background = "#1E1E2E", -- fondo oscuro, combina con transparencia
	-- 	cursor_bg = "#FFB86C", -- cursor
	-- 	cursor_border = "#FFB86C",
	-- 	cursor_fg = "#1E1E2E",
	-- 	selection_bg = "#44475A",
	-- 	selection_fg = "#F8F8F2",
	-- 	split = "#373844", -- línea de separación entre panes
	-- },

	colors = {
		-- Colores base
		foreground = "#cdd6f4", -- text
		background = "#1e1e2e", -- base

		-- Cursor
		cursor_bg = "#f5c2e7", -- pink
		cursor_border = "#f5c2e7",
		cursor_fg = "#1e1e2e",

		-- Selección
		selection_fg = "#cdd6f4",
		selection_bg = "#313244", -- surface0

		-- Separadores de splits
		split = "#45475a", -- surface1

		-- Barra de tabs (aunque esté oculta)
		tab_bar = {
			background = "#11111b", -- crust
			active_tab = {
				bg_color = "#1e1e2e", -- base
				fg_color = "#cdd6f4",
			},
			inactive_tab = {
				bg_color = "#181825", -- mantle
				fg_color = "#a6adc8", -- subtext0
			},
			inactive_tab_hover = {
				bg_color = "#313244",
				fg_color = "#cdd6f4",
			},
			new_tab = {
				bg_color = "#181825",
				fg_color = "#a6adc8",
			},
			new_tab_hover = {
				bg_color = "#313244",
				fg_color = "#cdd6f4",
			},
		},
	},
	-- Fuente
	font = wezterm.font_with_fallback({
		"FiraCode Nerd Font",
		"monospace",
	}),
	font_size = 12.0,

	-- Atajos de teclado
	keys = {
		-- Nueva pestaña
		{
			key = "T",
			mods = "CTRL|SHIFT",
			action = wezterm.action.SpawnTab("CurrentPaneDomain"),
		},

		-- Navegar pestañas
		{
			key = "Tab",
			mods = "CTRL",
			action = wezterm.action.ActivateTabRelative(1),
		},
		{
			key = "Tab",
			mods = "CTRL|SHIFT",
			action = wezterm.action.ActivateTabRelative(-1),
		},

		-- Ir a pestaña 1..9
		{
			key = "1",
			mods = "CTRL",
			action = wezterm.action.ActivateTab(0),
		},
		{ key = "2", mods = "CTRL", action = wezterm.action.ActivateTab(1) },
		{ key = "3", mods = "CTRL", action = wezterm.action.ActivateTab(2) },
		{ key = "4", mods = "CTRL", action = wezterm.action.ActivateTab(3) },
		{ key = "5", mods = "CTRL", action = wezterm.action.ActivateTab(4) },
		{ key = "6", mods = "CTRL", action = wezterm.action.ActivateTab(5) },
		{ key = "7", mods = "CTRL", action = wezterm.action.ActivateTab(6) },
		{ key = "8", mods = "CTRL", action = wezterm.action.ActivateTab(7) },
		{ key = "9", mods = "CTRL", action = wezterm.action.ActivateTab(8) },

		-- Cerrar pestaña
		{
			key = "W",
			mods = "CTRL",
			action = wezterm.action.CloseCurrentTab({ confirm = true }),
		},

		-- =====================
		-- SPLITS / PANELES
		-- =====================

		-- Split vertical
		{
			key = "E",
			mods = "CTRL|SHIFT",
			action = wezterm.action.SplitVertical({
				domain = "CurrentPaneDomain",
			}),
		},

		-- Split horizontal
		{
			key = "O",
			mods = "CTRL|SHIFT",
			action = wezterm.action.SplitHorizontal({
				domain = "CurrentPaneDomain",
			}),
		},

		-- Cerrar panel
		{
			key = "W",
			mods = "CTRL|SHIFT",
			action = wezterm.action.CloseCurrentPane({ confirm = true }),
		},

		-- =====================
		-- NAVEGACIÓN ENTRE PANELES
		-- =====================
		{
			key = "H",
			mods = "CTRL|SHIFT",
			action = wezterm.action.ActivatePaneDirection("Left"),
		},
		{
			key = "J",
			mods = "CTRL|SHIFT",
			action = wezterm.action.ActivatePaneDirection("Down"),
		},
		{
			key = "K",
			mods = "CTRL|SHIFT",
			action = wezterm.action.ActivatePaneDirection("Up"),
		},
		{
			key = "L",
			mods = "CTRL|SHIFT",
			action = wezterm.action.ActivatePaneDirection("Right"),
		},
	},
}
