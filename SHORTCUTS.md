# Shortcuts (Hyprland)

Source: [`hyprland.lua`](hyprland.lua) (`~/.config/hypr/hyprland.lua`). Mod = `SUPER` (Windows key).
Programs: terminal = `kitty`, file manager = `dolphin`, menu = `rofi -show run`.

## SUPER
| Shortcut | Action | Command / dispatcher |
|---|---|---|
| SUPER + Q | Open terminal | `kitty` |
| SUPER + C | Close window | `hl.dsp.window.close()` |
| SUPER + M | Log out (exit Hyprland) | `hyprshutdown` (fallback: `hyprctl dispatch 'hl.dsp.exit()'`) |
| SUPER + E | File manager | `dolphin` |
| SUPER + V | Toggle floating | `hl.dsp.window.float({ action = "toggle" })` |
| SUPER + R | App launcher | `rofi -show run` |
| SUPER + P | Pseudo-tiling | `hl.dsp.window.pseudo()` |
| SUPER + J | Toggle split (dwindle) | `hl.dsp.layout("togglesplit")` |
| SUPER + F | Maximize window | `hl.dsp.window.fullscreen({ mode = "maximized" })` |
| SUPER + S | Screenshot region to clipboard | `grim -g "$(slurp)" - \| wl-copy --type image/png` |
| SUPER + L | Lock screen | `hyprlock` |
| SUPER + SHIFT + L | Suspend | `systemctl suspend` |
| SUPER + W | Browser | `firefox` |
| SUPER + TAB | Previous workspace | `hl.dsp.focus({ workspace = "previous" })` |
| Print | Screenshot whole screen → `~/Pictures/Screenshots` + clipboard | `grim file.png && wl-copy < file.png` |
| SUPER + ← / → / ↑ / ↓ | Move focus | `hl.dsp.focus({ direction = ... })` |
| SUPER + 1–0 | Go to workspace 1–10 | `hl.dsp.focus({ workspace = N })` |
| SUPER + SHIFT + 1–0 | Move window to workspace 1–10 | `hl.dsp.window.move({ workspace = N })` |
| SUPER + SHIFT + S | Screenshot region → `~/Pictures/Screenshots` + clipboard | `grim -g "$(slurp)" file.png && wl-copy < file.png` |
| SUPER + mouse wheel down / up | Next / previous workspace | `focus({ workspace = "e+1" / "e-1" })` |
| SUPER + left mouse (drag) | Move window | `hl.dsp.window.drag()` |
| SUPER + right mouse (drag) | Resize window | `hl.dsp.window.resize()` |

## Media keys
| Key | Action | Command |
|---|---|---|
| XF86AudioRaiseVolume | Volume +5 % | `wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+` |
| XF86AudioLowerVolume | Volume −5 % | `wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-` |
| XF86AudioMute | Mute audio | `wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle` |
| XF86AudioMicMute | Mute microphone | `wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle` |
| XF86MonBrightnessUp | Brightness +5 % | `screen brightness +5 --notify` |
| XF86MonBrightnessDown | Brightness −5 % | `screen brightness -5 --notify` |
| XF86AudioPlay / XF86AudioPause | Play / pause | `playerctl play-pause` |
| XF86AudioNext | Next track | `playerctl next` |
| XF86AudioPrev | Previous track | `playerctl previous` |

## Terminal commands
| Command | What it does |
|---|---|
| `network` | MrFaws Network Manager (Wi-Fi GUI) |
| `sound` | MrFaws Sound Manager (PipeWire volume) |
| `screen` | MrFaws Display Manager (monitors + brightness) |
| `roblox` | Start Roblox (Sober) in the background |
| `shitdown` | Shut the computer down completely after 5 seconds (Ctrl+C cancels) |
| `shutdown` | Normal system shutdown (1 minute delay, unchanged) |
| `ls`, `grep` | Aliases with `--color=auto` |

Kitty and micro have no custom keybindings.
