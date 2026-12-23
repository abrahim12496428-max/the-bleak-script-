-- THE BLEAK SCRIPT (STX UI - Clean Cards, No Descriptions, Clean Discord)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local DISCORD_INVITE = "https://discord.gg/gCJtZBa7mQ"

local Settings = {
    PlayersESP = true,
    CoinsESP = false,
    SpeedEnabled = false,
    WalkSpeed = 24
}

local function clearOldUI()
    for _, parent in ipairs({game:GetService("CoreGui"), LocalPlayer:FindFirstChildOfClass("PlayerGui")}) do
        if parent then
            local old = parent:FindFirstChild("TheBleak_STX_UI")
            if old then pcall(function() old:Destroy() end) end
        end
    end
end

clearOldUI()

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TheBleak_STX_UI"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local placed = false
pcall(function()
    if gethui then
        ScreenGui.Parent = gethui()
        placed = true
    end
end)
if not placed then
    local ok = pcall(function() ScreenGui.Parent = game:GetService("CoreGui") end)
    if not ok or not ScreenGui.Parent then
        ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    end
end

local EspOverlay = Instance.new("Folder")
EspOverlay.Name = "TB_2D_Overlay"
EspOverlay.Parent = ScreenGui

local overlayLabels = {}
local function getOverlayLabel(key)
    local lbl = overlayLabels[key]
    if lbl and lbl.Parent then return lbl end
    lbl = Instance.new("TextLabel")
    lbl.Name = "TB_2D_Tag"
    lbl.BackgroundTransparency = 1
    lbl.Size = UDim2.fromOffset(230, 32)
    lbl.AnchorPoint = Vector2.new(0.5, 0.5)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 12
    lbl.TextStrokeTransparency = 0.1
    lbl.Visible = false
    lbl.ZIndex = 15
    lbl.Parent = EspOverlay
    overlayLabels[key] = lbl
    return lbl
end

local function clearOverlay()
    for _, lbl in pairs(overlayLabels) do
        pcall(function() lbl:Destroy() end)
    end
    table.clear(overlayLabels)
end

local coinTags = {}
local function clearAllESP()
    clearOverlay()
    for _, gui in ipairs(coinTags) do
        pcall(function() gui:Destroy() end)
    end
    table.clear(coinTags)

    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj.Name == "TB_Tag" or obj.Name == "TB_PlayerHL" or obj.Name == "TB_CoinTag" then
            pcall(function() obj:Destroy() end)
        end
    end
end

local OpenBtn = Instance.new("TextButton")
OpenBtn.Size = UDim2.fromOffset(54, 54)
OpenBtn.Position = UDim2.fromScale(0.03, 0.2)
OpenBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
OpenBtn.Text = "TB"
OpenBtn.TextColor3 = Color3.fromRGB(245, 245, 250)
OpenBtn.Font = Enum.Font.GothamBold
OpenBtn.TextSize = 16
OpenBtn.Visible = false
OpenBtn.ZIndex = 20
OpenBtn.Parent = ScreenGui
Instance.new("UICorner", OpenBtn).CornerRadius = UDim.new(1, 0)
local openStroke = Instance.new("UIStroke", OpenBtn)
openStroke.Color = Color3.fromRGB(80, 80, 95)
openStroke.Thickness = 1.2

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(560, 320)
Main.Position = UDim2.fromScale(0.22, 0.16)
Main.BackgroundColor3 = Color3.fromRGB(12, 12, 15)
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 14)

local mainStroke = Instance.new("UIStroke", Main)
mainStroke.Color = Color3.fromRGB(58, 58, 70)
mainStroke.Thickness = 1.3

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 46)
TopBar.BackgroundColor3 = Color3.fromRGB(17, 17, 21)
TopBar.BorderSizePixel = 0
TopBar.Active = true
TopBar.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -165, 1, 0)
Title.Position = UDim2.fromOffset(18, 0)
Title.BackgroundTransparency = 1
Title.Text = "THE BLEAK SCRIPT"
Title.TextColor3 = Color3.fromRGB(240, 240, 246)
Title.Font = Enum.Font.GothamMedium
Title.TextSize = 14
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

do
    local dragging = false
    local activeInput = nil
    local dragStart = Vector2.zero
    local startPos = UDim2.new()

    TopBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            activeInput = input
            dragStart = input.Position
            startPos = Main.Position
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and input == activeInput then
            if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                local delta = input.Position - dragStart
                Main.Position = UDim2.new(
                    startPos.X.Scale,
                    startPos.X.Offset + delta.X,
                    startPos.Y.Scale,
                    startPos.Y.Offset + delta.Y
                )
            end
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input == activeInput then
            dragging = false
            activeInput = nil
        end
    end)
end

local scriptAlive = true

local function makeTopBtn(txt, offsetX, onClick)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(34, 34)
    b.Position = UDim2.new(1, offsetX, 0.5, -17)
    b.BackgroundTransparency = 1
    b.Text = txt
    b.TextColor3 = Color3.fromRGB(215, 215, 225)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 16
    b.ZIndex = 6
    b.Parent = TopBar
    b.MouseButton1Click:Connect(onClick)
    return b
end

local normalSize = Main.Size
local normalPos = Main.Position
local expanded = false

makeTopBtn("—", -118, function()
    Main.Visible = false
    OpenBtn.Visible = true
end)

makeTopBtn("□", -80, function()
    expanded = not expanded
    if expanded then
        Main.Size = UDim2.new(0.84, 0, 0.78, 0)
        Main.Position = UDim2.fromScale(0.08, 0.11)
    else
        Main.Size = normalSize
        Main.Position = normalPos
    end
end)

do
    local closeBtn = makeTopBtn("", -42, function()
        scriptAlive = false
        Settings.SpeedEnabled = false
        clearAllESP()
        pcall(function() ScreenGui:Destroy() end)
    end)

    local function makeBar(angle)
        local bar = Instance.new("Frame")
        bar.Size = UDim2.fromOffset(16, 2)
        bar.Position = UDim2.fromScale(0.5, 0.5)
        bar.AnchorPoint = Vector2.new(0.5, 0.5)
        bar.Rotation = angle
        bar.BackgroundColor3 = Color3.fromRGB(235, 90, 90)
        bar.BorderSizePixel = 0
        bar.ZIndex = 7
        bar.Parent = closeBtn
    end
    makeBar(45)
    makeBar(-45)
end

OpenBtn.MouseButton1Click:Connect(function()
    Main.Visible = true
    OpenBtn.Visible = false
end)

local hLine = Instance.new("Frame")
hLine.Size = UDim2.new(1, 0, 0, 1)
hLine.Position = UDim2.fromOffset(0, 46)
hLine.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
hLine.BorderSizePixel = 0
hLine.Parent = Main

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 165, 1, -47)
Sidebar.Position = UDim2.fromOffset(0, 47)
Sidebar.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main

local sideLayout = Instance.new("UIListLayout", Sidebar)
sideLayout.Padding = UDim.new(0, 6)
local sidePad = Instance.new("UIPadding", Sidebar)
sidePad.PaddingTop = UDim.new(0, 10)
sidePad.PaddingLeft = UDim.new(0, 10)
sidePad.PaddingRight = UDim.new(0, 10)

local vLine = Instance.new("Frame")
vLine.Size = UDim2.new(0, 1, 1, -47)
vLine.Position = UDim2.fromOffset(165, 47)
vLine.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
vLine.BorderSizePixel = 0
vLine.Parent = Main

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -166, 1, -47)
Content.Position = UDim2.fromOffset(166, 47)
Content.BackgroundTransparency = 1
Content.Parent = Main

local pages = {}
local tabButtons = {}

local function createPage(name)
    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Size = UDim2.fromScale(1, 1)
    page.BackgroundTransparency = 1
    page.ScrollBarThickness = 3
    page.Visible = false
    page.Parent = Content

    local layout = Instance.new("UIListLayout", page)
    layout.Padding = UDim.new(0, 10)
    local pad = Instance.new("UIPadding", page)
    pad.PaddingTop = UDim.new(0, 12)
    pad.PaddingLeft = UDim.new(0, 14)
    pad.PaddingRight = UDim.new(0, 14)

    pages[name] = page
    return page
end

local function selectTab(name)
    for k, p in pairs(pages) do p.Visible = (k == name) end
    for k, b in pairs(tabButtons) do
        b.BackgroundColor3 = (k == name) and Color3.fromRGB(28, 28, 35) or Color3.fromRGB(14, 14, 18)
        b.TextColor3 = (k == name) and Color3.fromRGB(245, 245, 250) or Color3.fromRGB(165, 165, 178)
    end
end

local function addTab(name)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 36)
    btn.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
    btn.Text = "  " .. name
    btn.TextColor3 = Color3.fromRGB(165, 165, 178)
    btn.Font = Enum.Font.GothamMedium
    btn.TextSize = 13
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = Sidebar
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
    tabButtons[name] = btn

    btn.MouseButton1Click:Connect(function()
        selectTab(name)
    end)
    return createPage(name)
end

local function addCard(page, titleText, badgeText, onClick)
    local card = Instance.new("TextButton")
    card.Size = UDim2.new(1, 0, 0, 54)
    card.BackgroundColor3 = Color3.fromRGB(21, 21, 26)
    card.Text = ""
    card.AutoButtonColor = false
    card.Parent = page
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 11)

    local stroke = Instance.new("UIStroke", card)
    stroke.Color = Color3.fromRGB(46, 46, 58)
    stroke.Thickness = 1

    local t = Instance.new("TextLabel")
    t.Size = UDim2.new(1, -95, 1, 0)
    t.Position = UDim2.fromOffset(16, 0)
    t.BackgroundTransparency = 1
    t.Text = titleText
    t.TextColor3 = Color3.fromRGB(240, 240, 246)
    t.Font = Enum.Font.GothamBold
    t.TextSize = 14
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.Parent = card

    local badge = Instance.new("TextLabel")
    badge.Size = UDim2.fromOffset(66, 26)
    badge.Position = UDim2.new(1, -80, 0.5, -13)
    badge.BackgroundColor3 = Color3.fromRGB(32, 32, 40)
    badge.Text = badgeText or ""
    badge.TextColor3 = Color3.fromRGB(215, 215, 225)
    badge.Font = Enum.Font.GothamMedium
    badge.TextSize = 11
    badge.Parent = card
    Instance.new("UICorner", badge).CornerRadius = UDim.new(0, 6)

    if onClick then
        card.MouseButton1Click:Connect(function()
            onClick(badge, card)
        end)
    end
    return badge
end

local mainPage = addTab("Main")
local discordPage = addTab("Discord")
selectTab("Main")

local function isDowned(char, hum)
    if not char or not hum then return false end
    if hum.PlatformStand or hum.Sit then return true end
    local state = hum:GetState()
    if state == Enum.HumanoidStateType.FallingDown or state == Enum.HumanoidStateType.Ragdoll or state == Enum.HumanoidStateType.Physics then
        return true
    end
    local torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or char:FindFirstChild("HumanoidRootPart")
    if torso and torso.CFrame.UpVector.Y < 0.35 then
        return true
    end
    return false
end

local function getCharacterHeight(char)
    local ok, extents = pcall(function() return char:GetExtentsSize() end)
    if ok and extents and extents.Y > 0 then return extents.Y end
    return 5
end

local function getAnchorPart(char)
    if not char then return nil end
    local candidates = {"HumanoidRootPart", "UpperTorso", "Torso", "Head"}
    for _, name in ipairs(candidates) do
        local p = char:FindFirstChild(name)
        if p and p:IsA("BasePart") then return p end
    end
    for _, obj in ipairs(char:GetDescendants()) do
        if obj:IsA("BasePart") then return obj end
    end
    return nil
end

local function getDistanceToLocal(char)
    local myAnchor = getAnchorPart(LocalPlayer.Character)
    local theirAnchor = getAnchorPart(char)
    if myAnchor and theirAnchor then
        return (myAnchor.Position - theirAnchor.Position).Magnitude
    end
    return math.huge
end

local function setHighlightSafe(target, name, color, enabled)
    if not target or not target.Parent then return end
    pcall(function()
        local hl = target:FindFirstChild(name)
        if not enabled then
            if hl then hl:Destroy() end
            return
        end
        if not hl then
            hl = Instance.new("Highlight")
            hl.Name = name
            hl.Adornee = target
            hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            hl.FillTransparency = 0.68
            hl.OutlineTransparency = 0.1
            hl.Parent = target
        end
        hl.FillColor = color
        hl.OutlineColor = color
    end)
end

local function updateCoinsESP(enabled)
    for _, gui in ipairs(coinTags) do
        pcall(function() gui:Destroy() end)
    end
    table.clear(coinTags)
    if not enabled then return end

    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") and string.find(string.lower(obj.Name), "coin", 1, true) then
            local c = obj.Color
            if c.R > 0.65 and c.G > 0.55 and c.B < 0.35 then
                pcall(function()
                    local gui = Instance.new("BillboardGui")
                    gui.Name = "TB_CoinTag"
                    gui.Adornee = obj
                    gui.Size = UDim2.new(0, 56, 0, 16)
                    gui.AlwaysOnTop = true
                    gui.Parent = obj

                    local lbl = Instance.new("TextLabel")
                    lbl.Size = UDim2.fromScale(1, 1)
                    lbl.BackgroundTransparency = 1
                    lbl.Text = "COIN"
                    lbl.TextColor3 = Color3.fromRGB(255, 215, 50)
                    lbl.TextStrokeTransparency = 0.2
                    lbl.Font = Enum.Font.GothamBold
                    lbl.TextSize = 10
                    lbl.Parent = gui
                    table.insert(coinTags, gui)
                end)
            end
        end
    end
end

addCard(mainPage, "ESP", "ON", function(badge)
    Settings.PlayersESP = not Settings.PlayersESP
    badge.Text = Settings.PlayersESP and "ON" or "OFF"
end)

addCard(mainPage, "Coins ESP", "OFF", function(badge)
    Settings.CoinsESP = not Settings.CoinsESP
    badge.Text = Settings.CoinsESP and "ON" or "OFF"
    updateCoinsESP(Settings.CoinsESP)
end)

addCard(mainPage, "Speed Toggle", "OFF", function(badge)
    Settings.SpeedEnabled = not Settings.SpeedEnabled
    badge.Text = Settings.SpeedEnabled and "ON" or "OFF"
end)

local plusBadge, minusBadge
local function syncSpeedBadges()
    if plusBadge then plusBadge.Text = tostring(Settings.WalkSpeed) end
    if minusBadge then minusBadge.Text = tostring(Settings.WalkSpeed) end
end

plusBadge = addCard(mainPage, "WalkSpeed +4", tostring(Settings.WalkSpeed), function()
    Settings.WalkSpeed = math.clamp(Settings.WalkSpeed + 4, 16, 60)
    syncSpeedBadges()
end)

minusBadge = addCard(mainPage, "WalkSpeed -4", tostring(Settings.WalkSpeed), function()
    Settings.WalkSpeed = math.clamp(Settings.WalkSpeed - 4, 16, 60)
    syncSpeedBadges()
end)

addCard(discordPage, "Copy Discord Link", "COPY", function(badge)
    pcall(function()
        if setclipboard then setclipboard(DISCORD_INVITE) end
    end)
    badge.Text = "COPIED"
end)

local activeEspData = {}

RunService.RenderStepped:Connect(function()
    if not scriptAlive then return end
    Camera = workspace.CurrentCamera

    if Settings.SpeedEnabled then
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum and hum.WalkSpeed ~= Settings.WalkSpeed then
            pcall(function() hum.WalkSpeed = Settings.WalkSpeed end)
        end
    end

    if not Settings.PlayersESP or not Camera then
        for _, lbl in pairs(overlayLabels) do
            lbl.Visible = false
        end
        return
    end

    local seen = {}
    for key, info in pairs(activeEspData) do
        seen[key] = true
        local lbl = getOverlayLabel(key)
        local anchor = getAnchorPart(info.char)
        if not anchor or not info.char.Parent then
            lbl.Visible = false
        else
            local dist = math.floor(getDistanceToLocal(info.char))
            local worldPos = anchor.Position + Vector3.new(0, 3.0, 0)
            local screenPos, onScreen = Camera:WorldToViewportPoint(worldPos)
            if onScreen and screenPos.Z > 0 then
                lbl.Visible = true
                lbl.Position = UDim2.fromOffset(screenPos.X, screenPos.Y)
                lbl.Text = string.format("%s\n%d studs", info.text, dist)
                lbl.TextColor3 = info.color
            else
                lbl.Visible = false
            end
        end
    end

    for key, lbl in pairs(overlayLabels) do
        if not seen[key] then
            lbl.Visible = false
        end
    end
end)

task.spawn(function()
    while scriptAlive and ScreenGui.Parent do
        local candidates = {}
        local knownChars = {}

        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character and getAnchorPart(plr.Character) then
                local hum = plr.Character:FindFirstChildOfClass("Humanoid")
                if not hum or hum.Health > 0 then
                    knownChars[plr.Character] = true
                    table.insert(candidates, {
                        key = plr,
                        plr = plr,
                        char = plr.Character,
                        hum = hum,
                        h = getCharacterHeight(plr.Character),
                        dist = getDistanceToLocal(plr.Character)
                    })
                end
            end
        end

        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("Humanoid") and obj.Health > 0 then
                local char = obj.Parent
                if char and char:IsA("Model") and char ~= LocalPlayer.Character and not knownChars[char] and getAnchorPart(char) then
                    knownChars[char] = true
                    table.insert(candidates, {
                        key = char,
                        plr = nil,
                        char = char,
                        hum = obj,
                        h = getCharacterHeight(char),
                        dist = getDistanceToLocal(char)
                    })
                end
            end
        end

        local heightsSorted = {}
        for _, item in ipairs(candidates) do
            table.insert(heightsSorted, item.h)
        end
        table.sort(heightsSorted)

        local medianHeight = 5
        if #heightsSorted > 0 then
            medianHeight = heightsSorted[math.ceil(#heightsSorted / 2)]
        end

        local trueMonsterKey = nil
        if #candidates >= 2 then
            local tallestItem = candidates[1]
            for _, item in ipairs(candidates) do
                if item.h > tallestItem.h then
                    tallestItem = item
                end
            end
            if tallestItem.h > medianHeight * 1.45 then
                trueMonsterKey = tallestItem.key
            end
        end

        table.sort(candidates, function(a, b)
            local aMon = (a.key == trueMonsterKey) and 1 or 0
            local bMon = (b.key == trueMonsterKey) and 1 or 0
            if aMon ~= bMon then return aMon > bMon end
            return a.dist < b.dist
        end)

        local hlSlots = {}
        local hlCount = 0
        for _, item in ipairs(candidates) do
            if Settings.PlayersESP and hlCount < 20 then
                hlSlots[item.key] = true
                hlCount += 1
            end
        end

        local nextData = {}
        for _, item in ipairs(candidates) do
            local key = item.key
            local plr = item.plr
            local char = item.char
            local hum = item.hum

            if not Settings.PlayersESP then
                setHighlightSafe(char, "TB_PlayerHL", Color3.new(1, 1, 1), false)
            else
                local isMonster = (key == trueMonsterKey)
                local col = Color3.fromRGB(45, 220, 95)
                local prefix = "[CREW] "

                if isMonster then
                    col = Color3.fromRGB(255, 45, 45)
                    prefix = "[THE BLEAK] "
                elseif hum and isDowned(char, hum) then
                    col = Color3.fromRGB(255, 205, 55)
                    prefix = "[DOWNED] "
                end

                local labelName = plr and (plr.DisplayName or plr.Name) or char.Name
                setHighlightSafe(char, "TB_PlayerHL", col, hlSlots[key] == true)
                nextData[key] = {
                    char = char,
                    color = col,
                    text = prefix .. labelName
                }
            end
        end

        activeEspData = nextData

        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character and not knownChars[plr.Character] then
                setHighlightSafe(plr.Character, "TB_PlayerHL", Color3.new(1, 1, 1), false)
            end
        end

        task.wait(0.65)
    end
end)
