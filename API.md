# NovaUI API reference (v2.0.0)

Every `Add...` method takes one options table. Where an element has a main text, a plain string is shorthand (`Section:AddLabel("hi")`). Every `Add...` method exists on both **Tab** and **Section** objects.

## Library

| Member | Description |
| --- | --- |
| `Library.Version` | Version string. |
| `Library.Themes` | `Dark`, `Midnight`, `Rose`, `Light`. You can add your own entries. |
| `Library.Windows` | List of live windows. |
| `Library:CreateWindow(opts)` | Creates a window (alias `Library:MakeWindow`). |
| `Library:MakeNotification(opts)` | Notification on the newest window. |
| `Library:SetPremium(bool)` | `SetPremium` on every window. |
| `Library:Init()` | Runs `Init` on every window. |
| `Library:DestroyAll()` (alias `Library:Destroy()`) | Destroys every window. |

### CreateWindow options

| Option | Type | Default | Meaning |
| --- | --- | --- | --- |
| `Name` (or `Title`) | string | `"NovaUI"` | Window title; also the key used to replace a previous window when a script is re-executed. |
| `Subtitle` | string | `""` | Small text next to the title. |
| `Theme` | string or table | `"Dark"` | Theme name or a color table (missing keys fall back to Dark). |
| `HidePremium` | boolean | false | Hides the Premium tag in the player card. |
| `Premium` | boolean | Roblox Premium status | Turns Premium on or off for this window. `true` unlocks every `PremiumOnly` tab, `false` locks them, whatever the player's Roblox membership. |
| `SaveConfig` | boolean | false | Auto-saves flagged elements (0.5 s after a change) and loads them when the script starts. File: `<ConfigFolder>/<game.GameId>.json`. |
| `ConfigFolder` | string | `"NovaUI/<Name>"` | Folder for config files. |
| `IntroEnabled` | boolean | true | Short splash when the window is created. |
| `IntroText` | string | window name | Text shown in the splash. |
| `IntroIcon` | string or number | none | Image shown in the splash. |
| `IntroDuration` | number | 1.3 | Seconds before the splash fades. |
| `Icon` | string or number | none | Image in the title bar (and on the docked handle). |
| `CloseCallback` | function | none | Called once when the window is destroyed. |
| `Size` | UDim2 | 460 x 300 | Start size, clamped to the screen. |
| `MinSize` | Vector2 | 340 x 230 | Smallest size when resizing. |
| `Resizable` | boolean | true | Resize grip in the bottom-right corner. |
| `ToggleKey` | Enum.KeyCode or `false` | `RightShift` | Show/hide key. `false` disables it. |
| `ToggleButton` (alias `MobileButton`) | boolean | true on touch devices | Docked handle that appears while the window is hidden. |
| `PlayerCard` | boolean | true | Avatar and name at the bottom of the sidebar. |

### Theme keys

`Background`, `Surface`, `Element`, `ElementHover`, `Field`, `Accent`, `AccentText`, `Text`, `SubText`, `Stroke`, `Success`, `Warning`, `Danger` (all `Color3`). `Background` is the window, `Element` is a row, `Field` is a text box, dropdown button or slider track, `Surface` is a popup or notification.

## Window

| Member | Description |
| --- | --- |
| `Window:AddTab(opts)` | `Name`, optional `Icon` (asset id number or image string), optional `PremiumOnly`. A string is the name. Alias `MakeTab`. First tab is selected automatically. |
| `Window:SelectTab(tabOrName)` | Switches tab. |
| `Window:Notify(opts)` | See Notifications. |
| `Window:SetTheme(nameOrTable)` | Applies a theme live. Returns `false` for an unknown name. |
| `Window:SetVisible(bool)`, `Window:Toggle()` | Show or hide. |
| `Window:SetToggleKey(keyCode)` | Changes the toggle key. |
| `Window:SetTitle(title, subtitle?)` | Updates the header text. |
| `Window:SetPremium(bool)` | Unlocks (`true`) or locks (`false`) every `PremiumOnly` tab and updates the Premium tag. Use it after your own key check. |
| `Window:IsPremium()` | Current Premium state of the window. |
| `Window:Init()` | Loads the config when `SaveConfig` is on. Runs automatically; calling it again is harmless. |
| `Window:SaveConfig(name)` | Returns `true`, or `false, reason`. |
| `Window:LoadConfig(name)` | Returns `true, restoredCount`, or `false, reason`. |
| `Window:ListConfigs()` | Names of saved configs (needs `listfiles`). |
| `Window:Destroy()` | Removes the GUI and disconnects everything. |
| `Window.Flags` | Table of current values by flag. |
| `Window.Elements` | Table of elements by flag. |

## Notifications

`Window:Notify{ Title, Content, Type, Duration, Image }` (`Name` and `Time` also work for Title and Duration). `Type` is `"Info"`, `"Success"`, `"Warning"` or `"Error"`. A string is treated as `Content`. At most 4 are shown; the oldest is dropped.

## Tab options

| Option | Meaning |
| --- | --- |
| `Name` | Tab name. |
| `Icon` | Image shown before the name (asset id number or `"rbxassetid://..."`). |
| `PremiumOnly` | `true` puts a lock cover over the tab until Premium is on (see below). The tab is still built normally, so its elements and flags exist; keybinds on a locked tab do nothing. |
| `LockedText` | Text on the lock cover (default `"Premium only\nThis tab is locked."`). |

### Premium tabs

```lua
local Window = Library:CreateWindow({ Name = "My Script", Premium = false })  -- locked for everyone at first
local Vip = Window:AddTab({ Name = "VIP", PremiumOnly = true })
Vip:AddToggle({ Name = "VIP feature", Flag = "vip" })

-- later, after your own key or whitelist check:
Window:SetPremium(true)
```

Leave `Premium` out to use the player's Roblox Premium membership. This is a UI gate only: the script runs on the player's machine, so it cannot enforce access by itself.

## Tab and Section

| Member | Description |
| --- | --- |
| `Tab:AddSection(opts)` | `Title` (or `Name`), `Collapsed`. A string is the title. Returns a Section. |
| `Section:SetCollapsed(bool)`, `Section:SetTitle(text)`, `Section:Destroy()` | Section controls. |

## Common element options and methods

| Option | Meaning |
| --- | --- |
| `Title` | Row title (also searched by the sidebar search box). |
| `Description` | Optional wrapped text under the title. |
| `Flag` | Key in `Window.Flags` and in config files. Elements without a flag are not saved. |
| `Save` | `false` keeps a flagged element out of config files. |
| `Throttle` | Seconds. Coalesces rapid changes: the first fires at once, the latest value is delivered when the interval ends. |
| `Callback` | Called with the new value when the user (or a non-silent `Set`) changes it. Not called when the element is created. |

Methods on every element except Divider: `Get()`, `OnChanged(fn)` (returns a function that removes the listener), `SetTitle`, `SetDescription`, `SetVisible`, `Destroy`. Value elements also have `Set(value, silent?)`; pass `true` to skip callbacks.

## Elements

**Label**: `AddLabel("text")`. Method: `Set(text)`.

**Paragraph**: `AddParagraph({ Title, Content })`. Method: `Set(title, content)`.

**Divider**: `AddDivider()`.

**Button**: `Title`, `Description`, `Callback`. Methods: `Fire()`, `SetCallback(fn)`, `Set(text)`.

**Toggle**: `Default` (boolean), `Color` (on-state color). Value: boolean. Methods: `Set`, `Toggle()`.

**Slider**: `Min` (0), `Max` (100), `Step` (1), `Default`, `Suffix`, `Color`. Value: number. Tap the number to type a value.

**Dropdown**
| Option | Default | Meaning |
| --- | --- | --- |
| `Options` (or `Values`) | `{}` | List of strings. |
| `Default` | none | String, or a list when `Multi` is true. |
| `Multi` | false | Multi-select; the value is a list in option order. |
| `Search` | true if more than 8 options | Search box in the popup. |
| `MaxHeight` | 160 | Maximum popup height in pixels. |
| `AllowDeselect` | false | Single mode: tapping the selected option clears it. |
| `Placeholder` | `"None"` | Text shown when nothing is selected. |

`el.Options` holds the current list. Methods: `Set`, `Refresh(list)` (drops selections that no longer exist, no callback), `AddOptions(list)`, `Open()`, `Close()`.

**Input**: `Default`, `Placeholder`, `Numeric` (digits, `.`, `-`), `Live` (callback on every change), `Width` (fixed pixels; default scales with the row), `TextDisappear` (callback on focus lost, then clear). Value: string.

**Keybind**
| Option | Default | Meaning |
| --- | --- | --- |
| `Default` | none | `Enum.KeyCode` or its name. |
| `Mode` | `"Press"` | `"Press"` calls `Callback()` on key down. `"Hold"` calls `Callback(true)` on key down and `Callback(false)` on key up. |
| `Callback` | none | The action. This is the activation callback, not the change callback. |
| `ChangedCallback` | none | Called with the new `Enum.KeyCode` (or `nil`) when the user rebinds. |

Tap the key box, then press a key; Escape clears. Ignored while a text box has focus.

**ColorPicker**: `Default` (`Color3` or hex string). `Set` accepts a `Color3`, `"#RRGGBB"` or `{ r, g, b }`. Tap the swatch to open the picker.

## Orion-style names

These work in addition to the NovaUI names, so scripts can use either.

| Orion-style | Same as | Notes |
| --- | --- | --- |
| `Library:MakeWindow(opts)` | `CreateWindow` | |
| `Window:MakeTab(opts)` | `AddTab` | |
| `Library:MakeNotification{ Name, Content, Image, Time }` | `Window:Notify` on the newest window | |
| `Library:Init()`, `Library:Destroy()` | `Window:Init()` on every window, `DestroyAll` | |
| `AddBind{ Name, Default, Hold, Callback }` | `AddKeybind` | `Hold = true` gives `Callback(true)` on key down and `Callback(false)` on release. |
| `AddTextbox{ Name, Default, TextDisappear, Callback }` | `AddInput` | |
| `AddColorpicker{ Name, Default, Callback }` | `AddColorPicker` | |
| `AddSlider{ ..., Increment, ValueName }` | `AddSlider` | `ValueName` is shown after the number (`"5 bananas"`). |
| `AddParagraph("Title", "Content")` | `AddParagraph{ Title, Content }` | |
| `Dropdown:Refresh(list, delete)` | `Refresh(list)` / `AddOptions(list)` | `Refresh(list)` or `Refresh(list, true)` replaces the options; `Refresh(list, false)` adds to them. |

`Name` works wherever `Title` does, and `Time` works for `Duration`.

## Config file format

`SaveConfig` writes `<ConfigFolder>/<name>.json`: an object mapping each saved flag to its value. A dropdown with nothing selected is `""`, keybinds are key names, color pickers are `{ "r", "g", "b" }` with 0 to 1 channels.

## Custom themes

```lua
Window:SetTheme({ Accent = Color3.fromRGB(255, 120, 0) }) -- only the keys you give are overridden
```
