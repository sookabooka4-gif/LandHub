-- ========================================================
-- 🎯 ETAP 4.3 — ЧИСТЕ ОБ'ЄДНАННЯ (Part 1 + Part 2)
-- ========================================================

local HUB_NAME = "VaisHub"
local HUB_VERSION = "v0.8 Beta"
local IMAGE_URL = "https://i.imgur.com/8Q3z4Y4.png"

-- ========================================================
-- 🌍 ПЕРЕВОДЫ (Тільки English & Русский)
-- ========================================================
local VoteModesTranslated = {
["Normal"] = {["Русский"]="Обычный", ["English"]="Normal"},
["Hard"] = {["Русский"]="Сложный", ["English"]="Hard"},
["VeryHard"] = {["Русский"]="Очень сложный", ["English"]="Very Hard"},
["Insane"] = {["Русский"]="Безумный", ["English"]="Insane"},
["Nightmare"] = {["Русский"]="Кошмар", ["English"]="Nightmare"},
["BossRush"] = {["Русский"]="Босс Раш", ["English"]="Boss Rush"},
["ThunderStorm"] = {["Русский"]="Гроза", ["English"]="Thunderstorm"},
["Zombie"] = {["Русский"]="Зомби", ["English"]="Zombie"},
["ZombieV2"] = {["Русский"]="Зомби V2", ["English"]="Zombie V2"},
["Christmas"] = {["Русский"]="Рождество", ["English"]="Christmas"},
["Hell"] = {["Русский"]="Ад", ["English"]="Ад"},
["DarkDimension"] = {["Русский"]="Темное Измерение", ["English"]="Dark Dimension"},
["Astro"] = {["Русский"]="Астро", ["English"]="Astro"},
["AstroV2"] = {["Русский"]="Астро V2", ["English"]="Astro V2"}
}

local Langs = {
["Русский"] = {
FarmT = "⚔️ Фарм", VisT = "👁️ Визуалы", SettT = "⚙️ Настройки", VoteT = "🗳️ Голосование",
AFarm = "АВТО ФАРМ", AAtk = "АВТО АТАКА", ESP = "ВКЛЮЧИТЬ ESP", Bind = "КЛАВИША", Lang = "ЯЗЫК",
AFK = "АНТИ-АФК", AReady = "АВТО ГОТОВНОСТЬ", AVote = "АВТО ГОЛОСОВАНИЕ", KeySelector = "ВЫБОР КНОПОК ▼", AutoKeyTrigger = "АВТО КНОПКА",
SpeedText = "СКОРОСТЬ", ThemeText = "ТЕМА МЕНЮ", AlphaText = "ПРОЗРАЧНОСТЬ",
KeyPrefix = "  Клавиша: [",
infoText = "⚡ " .. HUB_NAME .. " (" .. HUB_VERSION .. ")\n\n• Состояние: Работает 🟢\n• Было уменьшено кд фарма обновлен язык и добавлена клавиша C[cite: 2]\n\nСпасибо за использование!"
},
["English"] = {
FarmT = "⚔️ Farm", VisT = "👁️ Visuals", SettT = "⚙️ Settings", VoteT = "🗳️ Voting",
AFarm = "AUTO FARM", AAtk = "AUTO ATTACK", ESP = "ENABLE ESP", Bind = "KEYBIND", Lang = "LANGUAGE",
AFK = "ANTI-AFK", AReady = "AUTO READY", AVote = "AUTO VOTE", KeySelector = "KEY SELECTOR ▼", AutoKeyTrigger = "AUTO KEY",
SpeedText = "SPEED", ThemeText = "THEME", AlphaText = "TRANSPARENCY",
KeyPrefix = "  Key: [",
infoText = "⚡ " .. HUB_NAME .. " (" .. HUB_VERSION .. ")\n\n• Status: Working 🟢\n• Farm cooldown reduced, language updated, and C key added[cite: 2]\n\nThank you for using!"
}
}

-- ========================================================
-- 🛠️ ROBLOX SERVICES
-- ========================================================
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local VIM = game:GetService("VirtualInputManager")
local VU = game:GetService("VirtualUser")
local RS = game:GetService("ReplicatedStorage")
local CoolPlr = game.Players.LocalPlayer

-- ========================================================
-- 🔄 STATE MANAGEMENT (FarmState + Toggles)
-- ========================================================
local FarmState = {
Turn = false,
AttackTurn = false,
EspTurn = false,
AfkTurn = false,
AutoReadyTurn = false,
AutoVoteTurn = false,
AutoKeyTurn = false
}

local Turn = false
local AttackTurn = false
local EspTurn = false
local AfkTurn = false
local AutoReadyTurn = false
local AutoVoteTurn = false
local AutoKeyTurn = false

-- Автофарм (КД 0.2 сек)
local FarmDelay = 0.2
local EnemyDetectedTime = 0
local WaitingForFarm = false
local AttackDebounce = false

local SelectedKeys = {
X = false, T = false, F = false, H = false, Y = false,
G = false, v = false, B = false, Z = false, R = false,
E = false, Q = false, U = false, C = false
}

local keyButtonsMap = {}

-- ========================================================
-- 🎨 UI CONSTANTS (Одноразові об'єкти)
-- ========================================================
local UI_CONSTANTS = {
BorderRadius = 12,
StrokeColor = Color3.fromRGB(35, 38, 52),
PrimaryColor = Color3.fromRGB(0, 140, 220),
CyanColor = Color3.fromRGB(0, 210, 255),
SecondaryBg = Color3.fromRGB(21, 23, 31),
HoverBg = Color3.fromRGB(28, 31, 43),
TextPrimary = Color3.fromRGB(255, 255, 255),
TextSecondary = Color3.fromRGB(190, 195, 210)
}

local TWEENS = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local TWEEN_SLOW = TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

-- ========================================================
-- 🎨 UI FACTORY FUNCTIONS (Одноразові функції)
-- ========================================================
local function getAsset(url)
local success, result = pcall(function()
local filename = "blockade_splash.png"
if isfile and isfile(filename) then
return getcustomasset(filename)
elseif writefile and getcustomasset then
local data = game:HttpGet(url)
if data then
writefile(filename, data)
return getcustomasset(filename)
end
end
return "rbxassetid://13861514339"
end)
if success and result then return result end
return "rbxassetid://13861514339"
end

local function makeDraggable(frame, parentFrame)
local dragging = false
local dragInput, dragStart, startPos
frame.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
dragStart = input.Position
startPos = parentFrame.Position
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
dragging = false
end
end)
end
end)
frame.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
dragInput = input
end
end)
UIS.InputChanged:Connect(function(input)
if input == dragInput and dragging then
local delta = input.Position - dragStart
local viewport = workspace.CurrentCamera.ViewportSize
local newX = math.clamp(startPos.X.Offset + delta.X, 0, viewport.X - parentFrame.AbsoluteSize.X)
local newY = math.clamp(startPos.Y.Offset + delta.Y, 0, viewport.Y - parentFrame.AbsoluteSize.Y)
parentFrame.Position = UDim2.new(0, newX, 0, newY)
end
end)
end

-- ========================================================
-- 🔄 ASYNC LOOPS (AFK, AutoVote, AutoReady, AutoKey, ESP)
-- ========================================================
for _, v in pairs(getconnections(CoolPlr.Idled)) do v:Disable() end

local cachedZone = nil
task.spawn(function()
while true do
task.wait(2)
if AutoReadyTurn and (not cachedZone or not cachedZone:IsDescendantOf(workspace)) then
cachedZone = nil
local maps = workspace:FindFirstChild("Maps") or workspace:FindFirstChild("Map")
local targetFolder = maps or workspace
for _, v in pairs(targetFolder:GetChildren()) do
if v:IsA("BasePart") and (v.Name:lower():find("ready") or v.Name:lower():find("zone")) then
cachedZone = v; break
end
end
if not cachedZone then
for _, v in pairs(workspace:GetDescendants()) do
if v:IsA("BasePart") and (v.Name:lower():find("ready") or v.Name:lower():find("zone")) then
cachedZone = v; break
end
end
end
end
end
end)

local function applyESP(model)
if not model:FindFirstChild("EspHighlight") then
local hl = Instance.new("Highlight")
hl.Name = "EspHighlight"; hl.Parent = model
hl.FillColor = Color3.fromRGB(255, 0, 0); hl.OutlineColor = Color3.new(1, 1, 1)
hl.FillTransparency = 0.5; hl.OutlineTransparency = 0; hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
end
end

task.spawn(function()
while true do
if EspTurn then
for _, obj in pairs(workspace:GetDescendants()) do
if obj:IsA("Model") and (obj.Name:lower():find("skibidi") or obj.Name:lower():find("enemy")) then
applyESP(obj)
end
end
else
for _, obj in pairs(workspace:GetDescendants()) do
local hl = obj:FindFirstChild("EspHighlight")
if hl then hl:Destroy() end
end
end
task.wait(1)
end
end)

task.spawn(function()
while true do
task.wait(0.3)
if AutoReadyTurn and cachedZone and cachedZone:IsDescendantOf(workspace) then
local hrp = CoolPlr.Character and CoolPlr.Character:FindFirstChild("HumanoidRootPart")
if hrp then
if (cachedZone.Position - hrp.Position).Magnitude <= 150 then
task.wait(5)
if AutoReadyTurn and cachedZone and cachedZone:IsDescendantOf(workspace) and CoolPlr.Character and CoolPlr.Character:FindFirstChild("HumanoidRootPart") then
local currentHrp = CoolPlr.Character.HumanoidRootPart
local angle = math.random() * math.pi * 2
local offset = math.random() * 3
currentHrp.CFrame = CFrame.new(cachedZone.Position + Vector3.new(math.cos(angle)*offset, 3, math.sin(angle)*offset))
task.wait(4)
end
end
end
end
task.wait(0.1)
end
end)

local function createToggle(parent, keyName, langKey)
if not parent:FindFirstChild(keyName) then
local b = Instance.new("TextButton", parent)
b.Size = UDim2.new(1, -6, 0, 40)
b.BackgroundColor3 = UI_CONSTANTS.SecondaryBg
b.TextColor3 = UI_CONSTANTS.TextSecondary
b.Font = Enum.Font.GothamSemibold
b.TextSize = 13
b.ZIndex = 8
b.TextXAlignment = Enum.TextXAlignment.Left
b:SetAttribute("IsActive", false)
local L = Langs["English"] or {}
if Langs[CurrentLang] then L = Langs[CurrentLang] end
b.Text = (L.KeyPrefix or "  Клавиша: [") .. keyName:upper() .. "]"
Instance.new("UICorner", b).CornerRadius = UDim.new(0, 10)
local str = Instance.new("UIStroke", b)
str.Color = UI_CONSTANTS.StrokeColor
str.Thickness = 1
table.insert(allStyledButtons, b)
Instance.new("UIPadding", b).PaddingLeft = UDim.new(0, 15)
b.MouseEnter:Connect(function()
TS:Create(str, TWEEN_SLOW, {Color = UI_CONSTANTS.CyanColor}):Play()
if not b:GetAttribute("IsActive") then
TS:Create(b, TWEEN_SLOW, {BackgroundColor3 = UI_CONSTANTS.HoverBg}):Play()
end
end)
b.MouseLeave:Connect(function()
TS:Create(str, TWEEN_SLOW, {Color = UI_CONSTANTS.StrokeColor}):Play()
if not b:GetAttribute("IsActive") then
TS:Create(b, TWEEN_SLOW, {BackgroundColor3 = UI_CONSTANTS.SecondaryBg}):Play()
end
end)
keyButtonsMap[keyName] = b
local function applyVisual()
b.BackgroundColor3 = (SelectedKeys and SelectedKeys[keyName]) and UI_CONSTANTS.PrimaryColor or UI_CONSTANTS.HoverBg
b.TextColor3 = (SelectedKeys and SelectedKeys[keyName]) and UI_CONSTANTS.TextPrimary or UI_CONSTANTS.TextSecondary
end
applyVisual()
b.MouseButton1Click:Connect(function()
if not SelectedKeys then return end
SelectedKeys[keyName] = not SelectedKeys[keyName]
applyVisual()
end)
local L2 = Langs["English"] or {}
if Langs[CurrentLang] then L2 = Langs[CurrentLang] end
local toggleTextKey = "A" .. keyName:gsub("[%W%p]", "") -- E.g., "AAtk", "AEsp"
local activeState = (SelectedKeys and SelectedKeys[keyName]) and 1 or 0
if L2[toggleTextKey] then b.Text = L2[toggleTextKey] .. ": " .. tostring(activeState) end
b:SetAttribute("IsActive", not activeState)
end
return b
end

local function animateLiquidTo(targetButton, key)
if currentActiveBtn == targetButton or isAnimating then return end
isAnimating = true
currentActiveBtn = targetButton
for k, p in pairs(tabPages) do p.Visible = (k == key) end
for _, btn in ipairs(tabs) do
local isCurrent = (btn == targetButton)
TS:Create(btn, TWEEN_SLOW, {TextColor3 = isCurrent and UI_CONSTANTS.TextPrimary or Color3.fromRGB(130, 135, 155)}):Play()
end
local targetY = targetButton.Position.Y.Offset
TS:Create(ActiveTabIndicator, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
Size = UDim2.new(0.65, 0, 0, 38),
Position = UDim2.new(0.175, 0, 0, ActiveTabIndicator.Position.Y.Offset - 2)
}):Play()
task.wait(0.08)
TS:Create(ActiveTabIndicator, TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
Position = UDim2.new(0.175, 0, 0, targetY - 2)
}):Play()
task.wait(0.12)
local expandTween = TS:Create(ActiveTabIndicator, TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
Size = UDim2.new(1, 0, 0, 34),
Position = UDim2.new(0, 0, 0, targetY)
})
expandTween:Play()
expandTween.Completed:Connect(function() isAnimating = false end)
end

local function createFixedDropdownSetting(parent, orderIndex, titleText, optionsArray, onSelectCallback)
local cont = Instance.new("Frame", parent)
cont.Size = UDim2.new(1, -6, 0, 40)
cont.BackgroundTransparency = 1
cont.ZIndex = 8
cont.LayoutOrder = orderIndex
local lab = Instance.new("TextLabel", cont)
lab.Size = UDim2.new(0.4, 0, 1, 0)
lab.Position = UDim2.new(0, 12, 0, 0)
lab.BackgroundTransparency = 1
lab.TextColor3 = UI_CONSTANTS.TextSecondary
lab.Font = Enum.Font.GothamSemibold
lab.TextSize = 13
lab.ZIndex = 9
lab.TextXAlignment = Enum.TextXAlignment.Left
lab.Text = "  " .. titleText
local btn = Instance.new("TextButton", cont)
btn.Size = UDim2.new(0.55, 0, 0, 36)
btn.Position = UDim2.new(0.45, 0, 0, 2)
btn.BackgroundColor3 = UI_CONSTANTS.SecondaryBg
btn.TextColor3 = UI_CONSTANTS.TextPrimary
btn.Font = Enum.Font.GothamSemibold
btn.TextSize = 13
