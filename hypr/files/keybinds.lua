--  ╭─────────────────╮
--  │    KEYBINDS     │
--  ╰─────────────────╯

-- ══════════════════════════════════════════════════════════════════════════════
--                                VARIABLES
-- ══════════════════════════════════════════════════════════════════════════════

local terminal = "kitty"
local fileManager = "kitty yazi"
local fileManagerSec = "dolphin"
local browser = "zen-browser"
local menu = "quickshell:launcherToggle"
local emoji = "quickshell:emojiPickerToggle"
local mediaPopup = "quickshell:mediaPlayerPopup"
local keybindsPopup = "quickshell:keybindsToggle"
local sessionManager = "quickshell:sessionToggle"
local editor = "kitty --override window_padding_width=0 --override background_opacity=1  -e nvim"
local function toggleFloatingTiled()
	local window = hl.get_active_window()

	if not window then
		return
	end

	if window.floating then
		hl.dispatch(hl.dsp.focus({ window = "tiled" }))
	else
		hl.dispatch(hl.dsp.focus({ window = "floating" }))
	end
end

local mainMod = "SUPER"

-- ══════════════════════════════════════════════════════════════════════════════
--                                LAUNCHERS
-- ══════════════════════════════════════════════════════════════════════════════

-- ── Core apps ─────────────────────────────────────────────────────────────────
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal), { description = "Open terminal" })
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser), { description = "Open browser" })
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager), { description = "Open file manager" })
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd(fileManagerSec), { description = "Open secondary file manager" })

-- ── App launcher ──────────────────────────────────────────────────────────────
hl.bind(mainMod .. " + SPACE", hl.dsp.global(menu), { description = "Opens application launcher" })
hl.bind("XF86Search", hl.dsp.global(menu), { description = "Opens application launcher" })
hl.bind("Menu", hl.dsp.global(menu), { description = "Opens application launcher" })

-- ── Productivity ──────────────────────────────────────────────────────────────
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd(editor), { description = "Open code editor" })
hl.bind(mainMod .. " + M", hl.dsp.global(mediaPopup), { description = "Open music popup" })

-- ── Utilities ─────────────────────────────────────────────────────────────────
hl.bind(mainMod .. " + period", hl.dsp.global(emoji), { description = "Open emoji picker" })
hl.bind(mainMod .. " + V", hl.dsp.global("quickshell:clipboardToggle"), { description = "Open clipboard manager" })
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"), { description = "Run Hyprlock" })

-- ── Custom scripts ────────────────────────────────────────────────────────────
hl.bind(mainMod .. " + TAB", toggleFloatingTiled, { description = "Switch focus between floating and tiled windows" })

-- ══════════════════════════════════════════════════════════════════════════════
--                                WINDOW MANAGEMENT
-- ══════════════════════════════════════════════════════════════════════════════

-- ── Actions ───────────────────────────────────────────────────────────────────
hl.bind(mainMod .. " + C", hl.dsp.window.close(), { description = "Close window" })
hl.bind(
	mainMod .. " + SHIFT + F",
	hl.dsp.window.fullscreen({ action = "toggle" }),
	{ description = "Toggle fullscreen" }
)
hl.bind(mainMod .. " + F", hl.dsp.window.float({ action = "toggle" }), { description = "Toggle floating window" })
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo(), { description = "Toggle pseudo tiling" })
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"), { description = "Toggle split" })

-- ── Focus ─────────────────────────────────────────────────────────────────────
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }), { description = "Focus left window" })
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }), { description = "Focus right window" })
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }), { description = "Focus up window" })
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }), { description = "Focus down window" })

-- ── Mouse ─────────────────────────────────────────────────────────────────────
hl.bind(
	mainMod .. " + mouse:272",
	hl.dsp.window.drag(),
	{ mouse = true, description = "Left click and drag to move window" }
)
hl.bind(
	mainMod .. " + mouse:273",
	hl.dsp.window.resize(),
	{ mouse = true, description = "Right click and drag to resize window" }
)

-- ══════════════════════════════════════════════════════════════════════════════
--                                WORKSPACES
-- ══════════════════════════════════════════════════════════════════════════════

-- ── Switch & move (1–10) ──────────────────────────────────────────────────────
for i = 1, 10 do
	local key = i % 10
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }), { description = "Switch to workspace " .. i })
	hl.bind(
		mainMod .. " + SHIFT + " .. key,
		hl.dsp.window.move({ workspace = i }),
		{ description = "Move window to workspace " .. i }
	)
end

hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.move({ direction = "l" }), { description = "Move window left" })
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "r" }), { description = "Move window right" })
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.move({ direction = "u" }), { description = "Move window up" })
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.move({ direction = "d" }), { description = "Move window down" })

-- ── Resize tiled windows ─────────────────────────────────────────────────────
local resizeStep = 50

hl.bind(
	mainMod .. " + CTRL + left",
	hl.dsp.window.resize({ x = -resizeStep, y = 0, relative = true }),
	{ repeating = true, description = "Shrink window width" }
)

hl.bind(
	mainMod .. " + CTRL + right",
	hl.dsp.window.resize({ x = resizeStep, y = 0, relative = true }),
	{ repeating = true, description = "Expand window width" }
)

hl.bind(
	mainMod .. " + CTRL + up",
	hl.dsp.window.resize({ x = 0, y = -resizeStep, relative = true }),
	{ repeating = true, description = "Shrink window height" }
)

hl.bind(
	mainMod .. " + CTRL + down",
	hl.dsp.window.resize({ x = 0, y = resizeStep, relative = true }),
	{ repeating = true, description = "Expand window height" }
)

-- ── Special workspace ─────────────────────────────────────────────────────────
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"), { description = "Go to special workspace" })
hl.bind(
	mainMod .. " + CTRL + S",
	hl.dsp.window.move({ workspace = "special:magic" }),
	{ description = "Move window to special workspace" }
)

-- ── Mouse wheel ───────────────────────────────────────────────────────────────
hl.bind(
	mainMod .. " + mouse_down",
	hl.dsp.focus({ workspace = "e+1" }),
	{ description = "Scroll down to move to next workspace" }
)
hl.bind(
	mainMod .. " + mouse_up",
	hl.dsp.focus({ workspace = "e-1" }),
	{ description = "Scroll up to move to previous workspace" }
)

-- ══════════════════════════════════════════════════════════════════════════════
--                                MEDIA
-- ══════════════════════════════════════════════════════════════════════════════

-- ── Volume ────────────────────────────────────────────────────────────────────
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true, description = "Increase volume" }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true, description = "Decrease volume" }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true, description = "Mute audio" }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true, description = "Mute mic" }
)

-- ── Brightness ────────────────────────────────────────────────────────────────
hl.bind(
	"XF86MonBrightnessUp",
	hl.dsp.exec_cmd("brightnessctl -n2 set 5%+"),
	{ locked = true, repeating = true, description = "Increase Brightness" }
)
hl.bind(
	"XF86MonBrightnessDown",
	hl.dsp.exec_cmd("brightnessctl -n2 set 5%-"),
	{ locked = true, repeating = true, description = "Decrease Brightness" }
)

-- ── Playback ──────────────────────────────────────────────────────────────────
hl.bind(
	"XF86AudioPlay",
	hl.dsp.exec_cmd("playerctl play-pause"),
	{ locked = true, description = "Toggle play / pause" }
)
hl.bind(
	"XF86AudioPause",
	hl.dsp.exec_cmd("playerctl play-pause"),
	{ locked = true, description = "Toggle play / pause" }
)
hl.bind(
	mainMod .. " + backslash",
	hl.dsp.exec_cmd("playerctl play-pause"),
	{ locked = true, description = "Toggle play / pause" }
)
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true, description = "Skip to next track" })
hl.bind(
	mainMod .. " + bracketright",
	hl.dsp.exec_cmd("playerctl next"),
	{ locked = true, description = "Skip to next track" }
)
hl.bind(
	"XF86AudioPrev",
	hl.dsp.exec_cmd("playerctl previous"),
	{ locked = true, description = "Skip to previous track" }
)
hl.bind(
	mainMod .. " + bracketleft",
	hl.dsp.exec_cmd("playerctl previous"),
	{ locked = true, description = "Skip to previous track" }
)

-- ══════════════════════════════════════════════════════════════════════════════
--                                SCREENSHOTS
-- ══════════════════════════════════════════════════════════════════════════════

hl.bind(
	"PRINT",
	hl.dsp.exec_cmd("hyprshot -z -m active -m output -o ~/Pictures"),
	{ locked = true, description = "Screenshot active monitor" }
)
hl.bind(
	mainMod .. " + SHIFT + S",
	hl.dsp.exec_cmd("hyprshot -z -m region -o ~/Pictures"),
	{ description = "Screenshot a region" }
)
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.exec_cmd("normcap -n True"), { description = "Take OCR" })

-- ══════════════════════════════════════════════════════════════════════════════
--                                SYSTEM
-- ══════════════════════════════════════════════════════════════════════════════

hl.bind(
	"CTRL + Escape",
	hl.dsp.exec_cmd("killall qs || qs"),
	{ description = "Kill all quickshell processes or start them again" }
)
hl.bind(mainMod .. " + CTRL + Escape", hl.dsp.global(sessionManager), { description = "Open session manager" })
hl.bind(mainMod .. " + Z", hl.dsp.global("quickshell:barHideToggle"), { description = "Hide the top bar" })
hl.bind(mainMod .. " + X", hl.dsp.global("quickshell:focusModeToggle"), { description = "Toggle focus mode" })

hl.bind(
	"SUPER + SHIFT + code:201",
	hl.dsp.global("quickshell:wallpaperPickerToggle"),
	{ description = "(Mapped to the Copilot Key) Open wallpaper picker" }
)

hl.bind(mainMod .. " + SLASH", hl.dsp.global(keybindsPopup), { description = "Open keybinds viewer" })

hl.bind(
	"switch:on:Lid Switch",
	hl.dsp.dpms({ action = "disable", monitor = "eDP-1" }),
	{ locked = true, description = "Disable laptop display when lid closes" }
)

hl.bind(
	"switch:off:Lid Switch",
	hl.dsp.dpms({ action = "enable", monitor = "eDP-1" }),
	{ locked = true, description = "Enable laptop display when lid opens" }
)

hl.bind(
	mainMod .. " + SHIFT + D",
	hl.dsp.dpms({ action = "enable" }),
	{ locked = true, description = "Force enable all displays" }
)
