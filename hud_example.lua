-- NovaUI HUD example: a small progress / status panel for farm (kaitun) scripts.
-- Loads NovaUI from the Novaenhanced repository. While testing with the "NovaUI (2).lua" file, use:
-- https://raw.githubusercontent.com/ahmadpro6791-glitch/Novaenhanced/refs/heads/main/NovaUI%20(2).lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadpro6791-glitch/Novaenhanced/main/NovaUI.lua"))()

----------------------------------------------------------------------------
-- 1. Fill these in with your own script's code. The values below are placeholders.
----------------------------------------------------------------------------
local GOAL = 700                                  -- the level your kaitun script farms up to

local function getLevel()
    return 0                                      -- return the player's current level here
end

local function getQuest()
    return "Quest name", "Killing 0 of 0"        -- return the current quest title and a detail line
end

local function getLocation()
    return "-"                                    -- return where the player is, as text
end

local function getHealth()
    return "-"                                    -- return health as text, for example "14120 / 14120"
end

local function farmStep()
    -- one step of your farm: take the quest, go to the mob, attack. Errors are caught below.
end

----------------------------------------------------------------------------
-- 2. The panel
----------------------------------------------------------------------------
local hud = Library:CreateHUD({
    Title = "Kaitun",
    Badge = "SEA 1",                              -- small chip next to the title (optional)
    Status = "Running",
    Theme = "Dark",                               -- any theme from Library:GetThemes()
    -- Width = 290,                               -- panel width
    -- Position = UDim2.new(0, 12, 0, 64),        -- where it starts; drag the header to move it
    -- Texts = { Complete = "hoan thanh", Pause = "Tam dung" },  -- translate the fixed texts
    OnPause = function(paused)
        print("Paused:", paused)
    end,
})

local location = hud:AddRow("Location", "-")
local health = hud:AddRow("HP", "-")

local remaining = hud:AddPage("Remaining")        -- an extra tab with a checklist
remaining:SetList({ "First quest", { Text = "Second quest", Done = true } })

hud:Log("Script started")

-- Refresh the numbers every second.
hud:Every(1, function()
    hud:SetProgress(getLevel(), GOAL)
    local title, detail = getQuest()
    hud:SetTask("QUEST", title, detail)
    location:Set(getLocation())
    health:Set(getHealth())
end)

----------------------------------------------------------------------------
-- 3. The farm loop: WaitIfPaused makes the Pause button stop it, Error shows problems in the panel
----------------------------------------------------------------------------
task.spawn(function()
    while not hud:IsDestroyed() do
        hud:WaitIfPaused()
        local ok, err = pcall(farmStep)
        if not ok then
            hud:Error(err)                        -- counted in the issues row and written to the Log tab
        end
        if getLevel() >= GOAL then
            hud:SetStatus("Goal reached", "done")
            hud:Log("Goal reached", "success")
            break
        end
        task.wait(0.2)
    end
end)
