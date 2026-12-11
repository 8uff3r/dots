-- Change the default Omarchy look'n'feel.

local function theme_color(key, fallback)
  local pipe = io.popen("omarchy-theme-color " .. key .. " 2>/dev/null")
  if not pipe then return fallback end
  local value = pipe:read("*l")
  pipe:close()
  if not value or value == "" then return fallback end
  return value
end
local bar_bg = theme_color("background", "#1e1e2e")
-- local bar_fg = theme_color("foreground", "#cdd6f4")
local theme_inactive_border = hl.get_config("general.col.inactive_border")
local theme_active_border = hl.get_config("general.col.active_border.colors")
local active_border =  { colors = { "#ffffff00",theme_active_border,theme_active_border,theme_active_border }, angle = 90 }
hl.notification.create({text="hi",timeout=3000})
hl.config({
    general = {
        gaps_in = 3,
        gaps_out = 3,

        border_size = 2,

        col = {
            nogroup_border        = hl.get_config("general.col.inactive_border"),
            nogroup_border_active = hl.get_config("general.col.active_border"),
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = true,

        -- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
        allow_tearing = false,

        layout = "dwindle",
    },

    group = {
        auto_group = true,
        groupbar = {
            font_weight_active = "normal",
            font_weight_inactive = "normal",
            col = {
                active = bar_bg,
                -- inactive = bar_fg,
                -- active = hl.get_config("group.col.border_active"),
                inactive = hl.get_config("group.col.border_inactive"),
            },
            indicator_gap = 0,
            height = 22,
            gaps_in = 5,
            gaps_out = 2,
            keep_upper_gap = false,
            round_only_edges = true,
            gradient_rounding = 0,
            gradient_round_only_edges = true,
            indicator_height = 0,
        },
    },

    decoration = {
        rounding = 0,

        -- Change transparency of focused and unfocused windows
        active_opacity = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
            color = "rgba(ee1a1a1a)",
        },

        blur = {
            enabled = true,
            size = 3,
            passes = 1,
            vibrancy = 0.1696,
            special = true,
        },
    },

    animations = {
        enabled = true,
    },
    misc = {
        focus_on_activate = false,
        enable_anr_dialog = false
    }
})

-- Opt another application in to Omarchy's standard transparency.
-- Find its class with: hyprctl clients
-- o.transparent_window("my-app")
-- o.transparent_window("my-app", "0.9 0.85") -- Custom active/inactive opacity.
