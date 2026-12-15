# NovaUI

A compact UI library for Roblox executor scripts, written in Luau. One file, no dependencies.

Windows with sidebar tabs, sections, labels, paragraphs, buttons, toggles, sliders, dropdowns (single, multi, searchable), inputs, keybinds, color pickers, notifications, a short intro, a player card, four themes that switch live, a resizable responsive window, per-tab search and config saving.

> Status: run against a stub of the Roblox API to check logic (every element, drags, dropdown popups, theme switching, intro, autosave, cleanup). **Not run inside Roblox**, so layout, fonts and touch feel still need a visual check in your executor.

## Quick start

```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadpro6791-glitch/Novaenhanced/main/NovaUI.lua"))()

local Window = Library:CreateWindow({
    Name = "My Script",
    SaveConfig = true,
    ConfigFolder = "MyScript",
    IntroEnabled = true,
    IntroText = "My Script",
})

local Tab = Window:AddTab({ Name = "Main" })
local Section = Tab:AddSection("Features")

Section:AddToggle({ Title = "Enabled", Flag = "enabled", Callback = function(on) print(on) end })
Section:AddSlider({ Title = "Speed", Flag = "speed", Min = 0, Max = 100, Default = 25 })
Section:AddKeybind({ Title = "Action", Default = Enum.KeyCode.E, Callback = function() print("pressed") end })
Section:AddLabel("Plain label")

Window:Notify({ Title = "Loaded", Content = "Press RightShift to hide or show.", Type = "Success" })
```

`example.lua` uses every element and option. Full reference: [docs/API.md](docs/API.md).

## Window options

| Option | Meaning |
| --- | --- |
| `Name` (or `Title`) | Window title. |
| `HidePremium` | `true` hides the Premium tag in the player card. |
| `Premium` | `true` or `false` sets Premium for the window (default: the player's Roblox Premium). `PremiumOnly` tabs stay locked until it is on; `Window:SetPremium(true)` unlocks them later. |
| `SaveConfig` | `true` auto-saves flagged elements and loads them when the script starts. |
| `ConfigFolder` | Folder for config files. |
| `IntroEnabled` | Short splash when the script loads. On by default; `false` skips it. |
| `IntroText` | Text in the splash (defaults to the window title). |
| `IntroIcon` | Image in the splash. |
| `Icon` | Image in the title bar. |
| `CloseCallback` | Function called once when the window is closed. |

Also: `Subtitle`, `Theme`, `Size`, `MinSize`, `Resizable`, `ToggleKey`, `ToggleButton`, `PlayerCard`. See the API reference.

Orion-style names (`MakeWindow`, `MakeTab`, `AddBind`, `AddTextbox`, `AddColorpicker`, `MakeNotification`, `Name`, `Time`, `PremiumOnly`) work alongside the NovaUI names; the table is at the end of [docs/API.md](docs/API.md).

## How the UI behaves

- **Light mode:** every themed part is recorded in a plain list and updated on every theme switch. The earlier bug (top bar, sidebar and dropdown buttons staying dark) came from a weak table keyed by Instances, which let Roblox collect entries.
- **Compact and responsive:** default window is 460 x 300 and is clamped to the screen. The sidebar width follows the window, controls scale with it, the window can be resized from the bottom-right grip, and it stays on screen when the viewport changes.
- **Dropdowns:** the list is a popup above the page, so it is never clipped. It opens upwards when there is no room below, has a search box when there are more than 8 options, and closes on outside tap, selection (single mode), tab change or window hide.
- **Scrolling:** the page behind does not scroll while a dropdown is open or a slider or color is being dragged.
- **Slider:** the knob follows the pointer smoothly while the value snaps to its step.
- **Icons** are drawn shapes, not font glyphs (Gotham renders missing glyphs as empty boxes).
- **Show/hide on touch:** there is no permanent floating button. After you minimize, a small docked handle appears at the screen edge; tap to restore, drag to move.

## Hosting on GitHub

1. In your `Novaenhanced` repository, upload `NovaUI.lua`, `example.lua`, `README.md` and the `docs` folder.
2. The load link is `https://raw.githubusercontent.com/ahmadpro6791-glitch/Novaenhanced/main/NovaUI.lua`.
3. For scripts you share, pin the link to a tag or commit: `https://raw.githubusercontent.com/ahmadpro6791-glitch/Novaenhanced/v2.0.0/NovaUI.lua`
4. Add a `LICENSE` file of your choice.

## Executor functions used (all optional)

| Function | Used for | Without it |
| --- | --- | --- |
| `gethui` | Parent for the GUI | Falls back to CoreGui, then PlayerGui |
| `protectgui` or `syn.protect_gui` | Hiding the GUI from game scripts | GUI is not protected |
| `getgenv` | Replacing a previous window of the same title | Falls back to `_G` |
| `writefile`, `readfile`, `isfile`, `isfolder`, `makefolder` | Config save/load | `SaveConfig` and `LoadConfig` return `false` and a message |
| `listfiles` | `ListConfigs` | Returns an empty list |

## Known limits

- Searching filters rows by title; a section is not hidden when all its rows are filtered out.
- The avatar loads through `GetUserThumbnailAsync`; if that fails the card shows without a picture.
- The Premium tag uses `Player.MembershipType`.
- `ScreenGui.IgnoreGuiInset` is `false` so pointer positions line up with `AbsolutePosition`.
- Config auto-load runs once after your script finishes building the window. If your script yields in the middle of building (for example a slow `HttpGet`), call `Window:Init()` at the end yourself.
