-- STORM HUB | Steal a Brainrot GUI Shell | by rbcoki
-- Tabs: Main / Settings / Credits
-- This is a UI shell only — wire up your own logic inside the marked sections.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer

if player.PlayerGui:FindFirstChild("StormHubBrainrot") then
    player.PlayerGui.StormHubBrainrot:Destroy()
end

-- ==== COLORS ====
local BG_COLOR = Color3.fromRGB(20, 20, 25)
local ACCENT_COLOR = Color3.fromRGB(90, 60, 200)
local ACCENT_DIM = Color3.fromRGB(45, 45, 55)
local TEXT_COLOR = Color3.fromRGB(255, 255, 255)
local SUBTEXT_COLOR = Color3.fromRGB(150, 150, 160)

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "StormHubBrainrot"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = player:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 480, 0, 340)
Main.Position = UDim2.new(0.5, -240, 0.5, -170)
Main.BackgroundColor3 = BG_COLOR
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = ACCENT_COLOR
UIStroke.Thickness = 2
UIStroke.Parent = Main

-- ==== TOP BAR ====
local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 55)
TopBar.BackgroundTransparency = 1
TopBar.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -40, 0, 30)
Title.Position = UDim2.new(0, 20, 0, 8)
Title.BackgroundTransparency = 1
Title.Text = "STORM HUB"
Title.TextColor3 = TEXT_COLOR
Title.Font = Enum.Font.GothamBold
Title.TextSize = 22
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

local SubTitle = Instance.new("TextLabel")
SubTitle.Size = UDim2.new(1, -40, 0, 18)
SubTitle.Position = UDim2.new(0, 20, 0, 34)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "Steal a Brainrot  |  made by rbcoki"
SubTitle.TextColor3 = SUBTEXT_COLOR
SubTitle.Font = Enum.Font.Gotham
SubTitle.TextSize = 13
SubTitle.TextXAlignment = Enum.TextXAlignment.Left
SubTitle.Parent = TopBar

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -40, 0, 12)
CloseBtn.BackgroundColor3 = ACCENT_DIM
CloseBtn.Text = "X"
CloseBtn.TextColor3 = TEXT_COLOR
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 14
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 8)
CloseBtn.Parent = TopBar

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui.Enabled = false
end)

-- ==== TAB BAR ====
local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, -40, 0, 36)
TabBar.Position = UDim2.new(0, 20, 0, 60)
TabBar.BackgroundTransparency = 1
TabBar.Parent = Main

local TabLayout = Instance.new("UIListLayout")
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.Padding = UDim.new(0, 10)
TabLayout.Parent = TabBar

local tabNames = {"Main", "Settings", "Credits"}
local tabButtons = {}
local tabPages = {}

-- ==== PAGE CONTAINER ====
local PageContainer = Instance.new("Frame")
PageContainer.Size = UDim2.new(1, -40, 1, -160)
PageContainer.Position = UDim2.new(0, 20, 0, 105)
PageContainer.BackgroundColor3 = Color3.fromRGB(26, 26, 32)
PageContainer.BorderSizePixel = 0
Instance.new("UICorner", PageContainer).CornerRadius = UDim.new(0, 10)
PageContainer.Parent = Main

local function createPage(name)
    local page = Instance.new("ScrollingFrame")
    page.Name = name .. "Page"
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 4
    page.ScrollBarImageColor3 = ACCENT_COLOR
    page.Visible = false
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Parent = PageContainer

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 8)
    layout.Parent = page

    local padding = Instance.new("UIPadding")
    padding.PaddingTop = UDim.new(0, 12)
    padding.PaddingLeft = UDim.new(0, 12)
    padding.PaddingRight = UDim.new(0, 12)
    padding.Parent = page

    return page
end

local function switchTab(name)
    for tabName, page in pairs(tabPages) do
        page.Visible = (tabName == name)
    end
    for tabName, btn in pairs(tabButtons) do
        if tabName == name then
            btn.BackgroundColor3 = ACCENT_COLOR
            btn.TextColor3 = TEXT_COLOR
        else
            btn.BackgroundColor3 = ACCENT_DIM
            btn.TextColor3 = SUBTEXT_COLOR
        end
    end
end

for _, name in ipairs(tabNames) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 100, 1, 0)
    btn.BackgroundColor3 = ACCENT_DIM
    btn.Text = name
    btn.TextColor3 = SUBTEXT_COLOR
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 14
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
    btn.Parent = TabBar

    btn.MouseButton1Click:Connect(function()
        switchTab(name)
    end)

    tabButtons[name] = btn
    tabPages[name] = createPage(name)
end

-- ==== helper to add a labeled row (icon-free simple row) ====
local function addLabel(page, text, size)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 0, size or 20)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = TEXT_COLOR
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 14
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextWrapped = true
    lbl.Parent = page
    return lbl
end

local function addToggle(page, text, default, callback)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 36)
    row.BackgroundColor3 = Color3.fromRGB(32, 32, 40)
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)
    row.Parent = page

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -60, 1, 0)
    lbl.Position = UDim2.new(0, 12, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = TEXT_COLOR
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 14
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.new(0, 44, 0, 22)
    toggleBtn.Position = UDim2.new(1, -54, 0.5, -11)
    toggleBtn.BackgroundColor3 = default and ACCENT_COLOR or ACCENT_DIM
    toggleBtn.Text = ""
    Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(1, 0)
    toggleBtn.Parent = row

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 18, 0, 18)
    knob.Position = default and UDim2.new(1, -20, 0.5, -9) or UDim2.new(0, 2, 0.5, -9)
    knob.BackgroundColor3 = TEXT_COLOR
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)
    knob.Parent = toggleBtn

    local state = default
    toggleBtn.MouseButton1Click:Connect(function()
        state = not state
        local targetPos = state and UDim2.new(1, -20, 0.5, -9) or UDim2.new(0, 2, 0.5, -9)
        TweenService:Create(knob, TweenInfo.new(0.15), {Position = targetPos}):Play()
        TweenService:Create(toggleBtn, TweenInfo.new(0.15), {BackgroundColor3 = state and ACCENT_COLOR or ACCENT_DIM}):Play()
        if callback then
            callback(state)
        end
    end)

    return row
end

local function addButton(page, text, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 36)
    btn.BackgroundColor3 = ACCENT_COLOR
    btn.Text = text
    btn.TextColor3 = TEXT_COLOR
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 14
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
    btn.Parent = page

    btn.MouseButton1Click:Connect(function()
        if callback then callback() end
    end)

    return btn
end

-- ==== Keybind row: label + action button + "bind" button ====
-- defaultKey: an Enum.KeyCode, e.g. Enum.KeyCode.H
-- callback: function() called both on button click AND when the bound key is pressed
local function addKeybindButton(page, text, defaultKey, callback)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 36)
    row.BackgroundColor3 = Color3.fromRGB(32, 32, 40)
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)
    row.Parent = page

    local actionBtn = Instance.new("TextButton")
    actionBtn.Size = UDim2.new(1, -74, 1, 0)
    actionBtn.Position = UDim2.new(0, 0, 0, 0)
    actionBtn.BackgroundColor3 = ACCENT_COLOR
    actionBtn.Text = text
    actionBtn.TextColor3 = TEXT_COLOR
    actionBtn.Font = Enum.Font.GothamBold
    actionBtn.TextSize = 14
    Instance.new("UICorner", actionBtn).CornerRadius = UDim.new(0, 8)
    actionBtn.Parent = row

    local bindBtn = Instance.new("TextButton")
    bindBtn.Size = UDim2.new(0, 66, 1, 0)
    bindBtn.Position = UDim2.new(1, -66, 0, 0)
    bindBtn.BackgroundColor3 = ACCENT_DIM
    bindBtn.Text = defaultKey and defaultKey.Name or "None"
    bindBtn.TextColor3 = TEXT_COLOR
    bindBtn.Font = Enum.Font.GothamBold
    bindBtn.TextSize = 13
    Instance.new("UICorner", bindBtn).CornerRadius = UDim.new(0, 8)
    bindBtn.Parent = row

    local boundKey = defaultKey
    local listening = false

    actionBtn.MouseButton1Click:Connect(function()
        if callback then callback() end
    end)

    bindBtn.MouseButton1Click:Connect(function()
        if listening then return end
        listening = true
        bindBtn.Text = "..."

        local conn
        conn = UserInputService.InputBegan:Connect(function(input, gameProcessed)
            if input.UserInputType == Enum.UserInputType.Keyboard then
                boundKey = input.KeyCode
                bindBtn.Text = boundKey.Name
                listening = false
                conn:Disconnect()
            end
        end)
    end)

    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed or listening then return end
        if input.UserInputType == Enum.UserInputType.Keyboard and boundKey and input.KeyCode == boundKey then
            if callback then callback() end
        end
    end)

    return row
end

-- ============================================================
-- SERVER HOPPER — joins a random public server with open slots
-- (no filtering, no data reading — just a plain rejoin/hop)
-- ============================================================
local function hopServer()
    local placeId = game.PlaceId
    local success, response = pcall(function()
        return HttpService:JSONDecode(game:HttpGet(
            "https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=Asc&limit=100"
        ))
    end)

    if not success or not response.data then
        warn("STORM HUB: could not fetch server list")
        return
    end

    local currentJobId = game.JobId
    local candidates = {}

    for _, server in ipairs(response.data) do
        if server.id ~= currentJobId and server.playing < server.maxPlayers then
            table.insert(candidates, server.id)
        end
    end

    if #candidates > 0 then
        local target = candidates[math.random(1, #candidates)]
        TeleportService:TeleportToPlaceInstance(placeId, target, player)
    else
        warn("STORM HUB: no available servers found, rejoining current server")
        TeleportService:Teleport(placeId, player)
    end
end

-- ============================================================
-- MAIN TAB — put your inventory / stats / core features here
-- ============================================================
local mainPage = tabPages["Main"]
addLabel(mainPage, "Overview", 22).Font = Enum.Font.GothamBold
addLabel(mainPage, "Brainrots owned: 0")
addLabel(mainPage, "Total value: $0")

addKeybindButton(mainPage, "Hop Server", Enum.KeyCode.H, function()
    hopServer()
end)

addToggle(mainPage, "Example Toggle 1", false, function(state)
    -- ==== YOUR LOGIC HERE ====
    print("Toggle 1:", state)
end)

addToggle(mainPage, "Example Toggle 2", false, function(state)
    -- ==== YOUR LOGIC HERE ====
    print("Toggle 2:", state)
end)

addButton(mainPage, "Example Action Button", function()
    -- ==== YOUR LOGIC HERE ====
    print("Button pressed")
end)

-- ============================================================
-- SETTINGS TAB — put config toggles/sliders here
-- ============================================================
local settingsPage = tabPages["Settings"]
addLabel(settingsPage, "Settings", 22).Font = Enum.Font.GothamBold

addToggle(settingsPage, "Auto Reconnect", false, function(state)
    -- ==== YOUR LOGIC HERE ====
end)

addToggle(settingsPage, "Notifications", true, function(state)
    -- ==== YOUR LOGIC HERE ====
end)

-- ============================================================
-- CREDITS TAB
-- ============================================================
local creditsPage = tabPages["Credits"]
addLabel(creditsPage, "Credits", 22).Font = Enum.Font.GothamBold
addLabel(creditsPage, "STORM HUB")
addLabel(creditsPage, "Created by: rbcoki")
addLabel(creditsPage, "UI Shell — customize freely for your project.")

-- ==== Default tab ====
switchTab("Main")
