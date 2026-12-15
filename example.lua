-- NovaUI example: window options, intro, labels, keybinds, notifications and every element.
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadpro6791-glitch/Novaenhanced/main/NovaUI.lua"))()

local Window = Library:CreateWindow({
    Name = "NovaUI",                 -- window title ("Title" works too)
    Subtitle = "demo",
    Theme = "Dark",                  -- Dark, Midnight, Rose, Light, or your own color table
    HidePremium = false,             -- true hides the Premium tag in the player card
    -- Premium = true,               -- true unlocks PremiumOnly tabs (default: the player's Roblox Premium status)
    SaveConfig = true,               -- auto-saves flagged elements and loads them on start
    ConfigFolder = "NovaUIDemo",     -- folder used for configs
    IntroEnabled = true,             -- short splash when the script loads (false to skip)
    IntroText = "NovaUI",            -- text shown in the splash
    -- IntroIcon = "rbxassetid://<id>", -- image shown in the splash
    -- Icon = "rbxassetid://<id>",      -- image shown in the title bar
    CloseCallback = function()
        print("NovaUI closed")
    end,
    ToggleKey = Enum.KeyCode.RightShift,
})

----------------------------------------------------------------------------
local Main = Window:AddTab({ Name = "Main" })

local Controls = Main:AddSection({ Title = "Controls" })

Controls:AddLabel("Plain label")
Controls:AddParagraph({
    Title = "Paragraph",
    Content = "Longer wrapped text that explains something to the user. It grows with its content.",
})

Controls:AddToggle({
    Title = "Enabled",
    Description = "Master switch for the feature",
    Flag = "enabled",
    Default = false,
    Callback = function(value)
        print("Enabled:", value)
    end,
})

Controls:AddSlider({
    Title = "Speed",
    Flag = "speed",
    Min = 0, Max = 100, Step = 1, Default = 25, Suffix = "%",
    Callback = function(value)
        print("Speed:", value)
    end,
})

Controls:AddDropdown({
    Title = "Mode",
    Flag = "mode",
    Options = { "Easy", "Normal", "Hard" },
    Default = "Normal",
    Callback = function(value)
        print("Mode:", value)
    end,
})

local targets = Controls:AddDropdown({
    Title = "Targets",
    Flag = "targets",
    Multi = true,
    Options = { "Players", "NPCs", "Items", "Chests", "Vehicles", "Doors", "Traps", "Signs", "Exits" },
    Default = { "Players" },
    Callback = function(list)
        print("Targets:", table.concat(list, ", "))
    end,
})

Controls:AddInput({
    Title = "Name",
    Flag = "name",
    Placeholder = "type here",
    Callback = function(text)
        print("Name:", text)
    end,
})

Controls:AddKeybind({
    Title = "Action key",
    Flag = "actionKey",
    Default = Enum.KeyCode.E,
    Mode = "Press",              -- "Press" or "Hold"
    Callback = function()
        Window:Notify({ Title = "Keybind", Content = "Action key pressed", Duration = 2 })
    end,
})

Controls:AddKeybind({
    Title = "Hold key",
    Flag = "holdKey",
    Default = Enum.KeyCode.Q,
    Mode = "Hold",
    Callback = function(isDown)
        print("Hold key:", isDown)
    end,
})

Controls:AddColorPicker({
    Title = "Accent color",
    Flag = "color",
    Default = Color3.fromRGB(62, 126, 240),
    Callback = function(color)
        print("Color:", color)
    end,
})

local Actions = Main:AddSection({ Title = "Notifications" })

Actions:AddButton({
    Title = "Info notification",
    Callback = function()
        Window:Notify({ Title = "Hello", Content = "This is an info notification.", Duration = 4 })
    end,
})

Actions:AddButton({
    Title = "Success notification",
    Callback = function()
        Window:Notify({ Title = "Done", Content = "Everything worked.", Type = "Success", Duration = 4 })
    end,
})

Actions:AddButton({
    Title = "Refresh targets list",
    Callback = function()
        targets:Refresh({ "Players", "NPCs", "Bosses" })
    end,
})

----------------------------------------------------------------------------
local Settings = Window:AddTab({ Name = "Settings" })

local Appearance = Settings:AddSection({ Title = "Appearance" })
Appearance:AddDropdown({
    Title = "Theme",
    Options = { "Dark", "Midnight", "Rose", "Light" },
    Default = "Dark",
    Save = false,                -- not stored in the config file
    Callback = function(name)
        Window:SetTheme(name)
    end,
})

local Config = Settings:AddSection({ Title = "Config" })
local configName = "default"
Config:AddInput({
    Title = "Config name",
    Default = configName,
    Callback = function(text)
        configName = text
    end,
})
Config:AddButton({
    Title = "Save config",
    Callback = function()
        local ok, err = Window:SaveConfig(configName)
        Window:Notify({ Title = "Config", Content = ok and "Saved." or tostring(err), Type = ok and "Success" or "Error" })
    end,
})
Config:AddButton({
    Title = "Load config",
    Callback = function()
        local ok, info = Window:LoadConfig(configName)
        Window:Notify({
            Title = "Config",
            Content = ok and ("Restored " .. tostring(info) .. " values.") or tostring(info),
            Type = ok and "Success" or "Error",
        })
    end,
})
Config:AddButton({
    Title = "Unload UI",
    Callback = function()
        Window:Destroy()
    end,
})

----------------------------------------------------------------------------
-- Orion-style names work too: MakeTab, AddBind, AddTextbox, AddColorpicker, MakeNotification.
local Extra = Window:MakeTab({
    Name = "Extra",
    -- Icon = "rbxassetid://<id>",
    PremiumOnly = false,         -- true: a lock cover hides the tab until Premium is on (Window:SetPremium(true))
})
local Tools = Extra:AddSection({ Name = "Tools" })

Tools:AddBind({
    Name = "Bind",
    Default = Enum.KeyCode.R,
    Hold = false,                -- true: Callback(true) while held, Callback(false) on release
    Callback = function()
        print("press")
    end,
})
Tools:AddTextbox({
    Name = "Textbox",
    Default = "default box input",
    TextDisappear = true,        -- clear the box after the callback
    Callback = function(text)
        print(text)
    end,
})
Tools:AddColorpicker({
    Name = "Colorpicker",
    Default = Color3.fromRGB(255, 0, 0),
    Callback = function(color)
        print(color)
    end,
})
Tools:AddSlider({
    Name = "Slider",
    Min = 0, Max = 20, Default = 5, Increment = 1,
    ValueName = "bananas",       -- shown after the number
    Callback = function(value)
        print(value)
    end,
})
Tools:AddParagraph("Paragraph", "Title and content can also be passed as two strings.")
Tools:AddButton({
    Name = "Notify",
    Callback = function()
        Library:MakeNotification({
            Name = "Title!",
            Content = "Notification content... what will it say??",
            -- Image = "rbxassetid://<id>",
            Time = 5,
        })
    end,
})

Window:Notify({ Title = "NovaUI", Content = "Loaded. Press RightShift to hide or show.", Duration = 4 })
