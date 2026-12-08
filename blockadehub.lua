local HUB_NAME = "VaisHub"
local HUB_VERSION = "v0.8 Beta"
local IMAGE_URL = "https://i.imgur.com/8Q3z4Y4.png"

-- ========================================================
-- 🌍 ПЕРЕВОДЫ И ЛОГИКА
-- ========================================================
local VoteModesTranslated = {
["Normal"] = {["Русский"]="Обычный", ["English"]="Normal", ["Українська"]="Звичайний", ["Español"]="Normal", ["Deutsch"]="Normal", ["Français"]="Normal", ["Türkçe"]="Normal"},
["Hard"] = {["Русский"]="Сложный", ["English"]="Hard", ["Українська"]="Складний", ["Español"]="Difícil", ["Deutsch"]="Schwer", ["Français"]="Difficile", ["Türkçe"]="Zor"},
["VeryHard"] = {["Русский"]="Очень сложный", ["English"]="Very Hard", ["Українська"]="Дуже складний", ["Español"]="Muy Difícil", ["Deutsch"]="Sehr Schwer", ["Français"]="Très Difficile", ["Türkçe"]="Çok Zor"},
["Insane"] = {["Русский"]="Безумный", ["English"]="Insane", ["Українська"]="Божевільний", ["Español"]="Demencial", ["Deutsch"]="Verrückt", ["Français"]="Insensé", ["Türkçe"]="Deli"},
["Nightmare"] = {["Русский"]="Кошмар", ["English"]="Nightmare", ["Українська"]="Кошмар", ["Español"]="Pesadilla", ["Deutsch"]="Alptraum", ["Français"]="Cauchemar", ["Türkçe"]="Kabus"},
["BossRush"] = {["Русский"]="Босс Раш", ["English"]="Boss Rush", ["Українська"]="Бос Раш", ["Español"]="Boss Rush", ["Deutsch"]="Boss-Ansturm", ["Français"]="Boss Rush", ["Türkçe"]="Boss Akını"},
["ThunderStorm"] = {["Русский"]="Гроза", ["English"]="Thunderstorm", ["Українська"]="Гроза", ["Español"]="Tormenta", ["Deutsch"]="Gewitter", ["Français"]="Orage", ["Türkçe"]="Fırtına"},
["Zombie"] = {["Русский"]="Зомби", ["English"]="Zombie", ["Українська"]="Зомбі", ["Español"]="Zombi", ["Deutsch"]="Zombie", ["Français"]="Zombie", ["Türkçe"]="Zombie"},
["ZombieV2"] = {["Русский"]="Зомби V2", ["English"]="Zombie V2", ["Українська"]="Зомбі V2", ["Español"]="Zombi V2", ["Deutsch"]="Zombie V2", ["Français"]="Zombie V2", ["Türkçe"]="Zombie V2"},
["Christmas"] = {["Русский"]="Рождество", ["English"]="Christmas", ["Українська"]="Різдво", ["Español"]="Navidad", ["Deutsch"]="Weihnachten", ["Français"]="Noël", ["Türkçe"]="Noel"},
["Hell"] = {["Русский"]="Ад", ["English"]="Ад", ["Українська"]="Пекло", ["Español"]="Infierno", ["Deutsch"]="Hölle", ["Français"]="Enfer", ["Türkçe"]="Cehennem"},
["DarkDimension"] = {["Русский"]="Темное Измерение", ["English"]="Dark Dimension", ["Українська"]="Темний Вимір", ["Español"]="Dimensión Oscura", ["Deutsch"]="Dunkle Dimension", ["Français"]="Dimension Sombre", ["Türkçe"]="Karanlık Boyut"},
["Astro"] = {["Русский"]="Астро", ["English"]="Astro", ["Українська"]="Астро", ["Español"]="Astro", ["Deutsch"]="Astro", ["Français"]="Astro", ["Türkçe"]="Astro"},
["AstroV2"] = {["Русский"]="Астро V2", ["English"]="Astro V2", ["Українська"]="Астро V2", ["Español"]="Astro V2", ["Deutsch"]="Astro V2", ["Français"]="Astro V2", ["Türkçe"]="Astro V2"}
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
},
["ru"] = {
FarmT = "⚔️ Фарм", VisT = "👁️ Визуалы", SettT = "⚙️ Настройки", VoteT = "🗳️ Голосование",
AFarm = "АВТО ФАРМ", AAtk = "АВТО АТАКА", ESP = "ВКЛЮЧИТЬ ESP", Bind = "КЛАВИША", Lang = "ЯЗЫК",
AFK = "АНТИ-АФК", AReady = "АВТО ГОТОВНОСТЬ", AVote = "АВТО ГОЛОСОВАНИЕ", KeySelector = "ВЫБОР КНОПОК ▼", AutoKeyTrigger = "АВТО КНОПКА",
SpeedText = "СКОРОСТЬ", ThemeText = "ТЕМА МЕНЮ", AlphaText = "ПРОЗРАЧНОСТЬ",
KeyPrefix = "  Клавиша: [",
infoText = "⚡ " .. HUB_NAME .. " (" .. HUB_VERSION .. ")\n\n• Состояние: Работает 🟢\n• Было уменьшено кд фарма обновлен язык и добавлена клавиша C[cite: 2]\n\nСпасибо за использование!"
},
["en"] = {
FarmT = "⚔️ Farm", VisT = "👁️ Visuals", SettT = "⚙️ Settings", VoteT = "🗳️ Voting",
AFarm = "AUTO FARM", AAtk = "AUTO ATTACK", ESP = "ENABLE ESP", Bind = "KEYBIND", Lang = "LANGUAGE",
AFK = "ANTI-AFK", AReady = "AUTO READY", AVote = "AUTO VOTE", KeySelector = "KEY SELECTOR ▼", AutoKeyTrigger = "AUTO KEY",
SpeedText = "SPEED", ThemeText = "THEME", AlphaText = "TRANSPARENCY",
KeyPrefix = "  Key: [",
infoText = "⚡ " .. HUB_NAME .. " (" .. HUB_VERSION .. ")\n\n• Status: Working 🟢\n• Farm cooldown reduced, language updated, and C key added[cite: 2]\n\nThank you for using!"
}
}

-- Сервисы Roblox
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local VIM = game:GetService("VirtualInputManager")
local VU = game:GetService("VirtualUser")
local RS = game:GetService("ReplicatedStorage")
local CoolPlr = game.Players.LocalPlayer

-- Состояние логики
local Turn, AttackTurn, EspTurn, AfkTurn, AutoReadyTurn, AutoVoteTurn, AutoKeyTurn = false, false, false, false, false, false, false
local OpenKey = Enum.KeyCode.LeftAlt
local CurrentLang = "Русский"
local SelectedVoteMode = 0
local SelectedSpeed = 16

-- Переменные автофарма (КД 0.2 секунды)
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

if CoolPlr.PlayerGui:FindFirstChild("BlockadeHub_Final") then
CoolPlr.PlayerGui.BlockadeHub_Final:Destroy()
end

local Gui = Instance.new("ScreenGui", CoolPlr.PlayerGui)
Gui.Name = "BlockadeHub_Final"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
Gui.DisplayOrder = 999999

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
end)

local function makeDraggable(frame, parentFrame)
local dragging = false
local dragInput, dragStart, startPos

codeblock
frame.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
dragStart = input.Position
startPos = parentFrame.Position

codeblock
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

codeblock
local newX = startPos.X.Offset + delta.X
local newY = startPos.Y.Offset + delta.Y

codeblock
local maxX = viewport.X - parentFrame.AbsoluteSize.X
local maxY = viewport.Y - parentFrame.AbsoluteSize.Y

newX = math.clamp(newX, 0, maxX)
newY = math.clamp(newY, 0, maxY)

parentFrame.Position = UDim2.new(0, newX, 0, newY)
end
end)
end)

for _, v in pairs(getconnections(CoolPlr.Idled)) do v:Disable() end

task.spawn(function()
while task.wait(25) do
if AfkTurn then
pcall(function()
local hrp = CoolPlr.Character and CoolPlr.Character:FindFirstChild("HumanoidRootPart")
local cam = workspace.CurrentCamera
VU:CaptureController()
VU:MouseMoveEvent(Vector2.new(200, 200), cam.CFrame)
if hrp then
local oldCF = hrp.CFrame
hrp.CFrame = oldCF * CFrame.new(0.1, 0, 0.1)
task.wait(0.1)
hrp.CFrame = oldCF
end
VU:Button1Down(Vector2.new(0,0), cam.CFrame); task.wait(0.1); VU:Button1Up(Vector2.new(0,0), cam.CFrame)
end)
end
end
end
end)

task.spawn(function()
while true do
task.wait(0.01)
if AutoVoteTurn and SelectedVoteMode ~= 0 then
pcall(function()
local play = CoolPlr.PlayerGui:FindFirstChild("Play")
if play and play.Main.Visible then
local event = RS:FindFirstChild("Vote")
if event then event:FireServer(SelectedVoteMode) end
end
end)
end
end
end)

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
end
end)

task.spawn(function()
while true do
task.wait(0.1)
if AutoKeyTurn then
for keyName, isEnabled in pairs(SelectedKeys) do
if isEnabled then
pcall(function()
local keyCode = Enum.KeyCode[keyName:upper()]
VIM:SendKeyEvent(true, keyCode, false, game)
task.wait(0.02)
VIM:SendKeyEvent(false, keyCode, false, game)
end)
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
while task.wait(1) do
if EspTurn then
for _, obj in pairs(workspace:GetDescendants()) do
if obj:IsA("Model") and obj.Name:lower():find("skibidi") then
applyESP(obj)
end
end
else
for _, obj in pairs(workspace:GetDescendants()) do
local hl = obj:FindFirstChild("EspHighlight")
if hl then hl:Destroy() end
end
end
end
end)

-- Экран выбора языка с эпичной анимацией взрыва/раширения
local SplashOverlay = Instance.new("Frame", Gui)
SplashOverlay.Size = UDim2.new(1, 0, 1, 0)
SplashOverlay.BackgroundColor3 = Color3.fromRGB(5, 5, 8)
SplashOverlay.BackgroundTransparency = 0.1
SplashOverlay.ZIndex = 100

local ImageFrame = Instance.new("ImageLabel", SplashOverlay)
ImageFrame.Size = UDim2.new(0, 420, 0, 310)
ImageFrame.Position = UDim2.new(0.5, -210, 0.5, -155)
ImageFrame.BackgroundTransparency = 1
ImageFrame.Image = getAsset(IMAGE_URL)
ImageFrame.ScaleType = Enum.ScaleType.Fit
ImageFrame.ZIndex = 101

local QuestionText = Instance.new("TextLabel", ImageFrame)
QuestionText.Size = UDim2.new(1, 0, 0, 60)
QuestionText.Position = UDim2.new(0, 0, 0, 0)
QuestionText.BackgroundTransparency = 1
QuestionText.Text = "WHICH ONE WILL YOU CHOOSE?\nWHO ARE YOU, WARRIOR?"
QuestionText.TextColor3 = Color3.fromRGB(245, 245, 255)
QuestionText.Font = Enum.Font.GothamBold
QuestionText.TextSize = 13
QuestionText.ZIndex = 102

local BlueBtn = Instance.new("TextButton", SplashOverlay)
BlueBtn.Size = UDim2.new(0, 150, 0, 70)
BlueBtn.Position = UDim2.new(0.5, -230, 0.5, 40)
BlueBtn.BackgroundColor3 = Color3.fromRGB(0, 140, 220)
BlueBtn.BackgroundTransparency = 0.2
BlueBtn.Text = "🇷🇺 РУССКИЙ"
BlueBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
BlueBtn.Font = Enum.Font.GothamBold
BlueBtn.TextSize = 14
BlueBtn.ZIndex = 103
Instance.new("UICorner", BlueBtn).CornerRadius = UDim.new(0, 12)
local BlueStroke = Instance.new("UIStroke", BlueBtn)
BlueStroke.Color = Color3.fromRGB(0, 210, 255)
BlueStroke.Thickness = 1.5

local RedBtn = Instance.new("TextButton", SplashOverlay)
RedBtn.Size = UDim2.new(0, 150, 0, 70)
RedBtn.Position = UDim2.new(0.5, 80, 0.5, 40)
RedBtn.BackgroundColor3 = Color3.fromRGB(220, 40, 60)
RedBtn.BackgroundTransparency = 0.2
RedBtn.Text = "🇬🇧 ENGLISH"
RedBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
RedBtn.Font = Enum.Font.GothamBold
RedBtn.TextSize = 14
RedBtn.ZIndex = 103
Instance.new("UICorner", RedBtn).CornerRadius = UDim.new(0, 12)
local RedStroke = Instance.new("UIStroke", RedBtn)
RedStroke.Color = Color3.fromRGB(255, 100, 120)
RedStroke.Thickness = 1.5

-- Главный интерфейс
local Main = Instance.new("Frame", Gui)
Main.Size = UDim2.new(0, 530, 0, 380)
Main.Position = UDim2.new(0.5, -265, 0.5, -190)
Main.BackgroundColor3 = Color3.fromRGB(13, 14, 18)
Main.BackgroundTransparency = 0
Main.ClipsDescendants = false
Main.Visible = false
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 16)

local MainStroke = Instance.new("UIStroke", Main)
MainStroke.Color = Color3.fromRGB(35, 38, 52)
MainStroke.Thickness = 1.5

makeDraggable(Main, Main)

local MainGradient = Instance.new("UIGradient", Main)
MainGradient.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 22, 32)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(14, 15, 20)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 11, 14))
})
MainGradient.Rotation = 60

local OpenBtn = Instance.new("TextButton", Gui)
OpenBtn.Size = UDim2.new(0, 220, 0, 32)
OpenBtn.Position = UDim2.new(0.5, -110, 0, 12)
OpenBtn.BackgroundColor3 = Color3.fromRGB(15, 17, 24)
OpenBtn.BackgroundTransparency = 0.15
OpenBtn.Text = "⚡ " .. HUB_NAME .. " (" .. HUB_VERSION .. ")"
OpenBtn.TextColor3 = Color3.fromRGB(235, 240, 255)
OpenBtn.Font = Enum.Font.GothamBold
OpenBtn.TextSize = 13
OpenBtn.Visible = false
Instance.new("UICorner", OpenBtn).CornerRadius = UDim.new(1, 0)

local OpenStroke = Instance.new("UIStroke", OpenBtn)
OpenStroke.Color = Color3.fromRGB(0, 180, 255)
OpenStroke.Thickness = 1.5
OpenStroke.Transparency = 0.3

makeDraggable(OpenBtn, OpenBtn)

local TopBar = Instance.new("Frame", Main)
TopBar.Size = UDim2.new(1, 0, 0, 48)
TopBar.BackgroundTransparency = 1

local Logo = Instance.new("TextLabel", TopBar)
Logo.Size = UDim2.new(0, 32, 0, 32)
Logo.Position = UDim2.new(0, 14, 0, 8)
Logo.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
Logo.Text = "⚡"
Logo.TextColor3 = Color3.fromRGB(255, 255, 255)
Logo.Font = Enum.Font.GothamBold
Logo.TextSize = 16
Instance.new("UICorner", Logo).CornerRadius = UDim.new(0, 8)

local HubTitle = Instance.new("TextLabel", TopBar)
HubTitle.Size = UDim2.new(0, 300, 1, 0)
HubTitle.Position = UDim2.new(0, 54, 0, 0)
HubTitle.BackgroundTransparency = 1
HubTitle.Text = HUB_NAME .. " (" .. HUB_VERSION .. ")"
HubTitle.TextColor3 = Color3.fromRGB(245, 245, 255)
HubTitle.Font = Enum.Font.GothamBold
HubTitle.TextSize = 13
HubTitle.TextXAlignment = Enum.TextXAlignment.Left

local CloseBtn = Instance.new("TextButton", TopBar)
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -38, 0, 10)
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 55, 75)
CloseBtn.BackgroundTransparency = 0.85
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 90, 105)
CloseBtn.Font = Enum.Font.SourceSansBold
CloseBtn.TextSize = 15
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 8)

local Sep = Instance.new("Frame", Main)
Sep.Size = UDim2.new(1, -28, 0, 2)
Sep.Position = UDim2.new(0, 14, 0, 52)
Sep.BackgroundColor3 = Color3.fromRGB(0, 80, 255)
Sep.BorderSizePixel = 0
Instance.new("UICorner", Sep).CornerRadius = UDim.new(1, 0)

-- Система тем
local CurrentTheme = "Синяя"
local activeThemeColor = Color3.fromRGB(0, 140, 220)
local activeThemeCyan = Color3.fromRGB(0, 210, 255)

local InfoStrokeGlobalRef = nil
local ActiveTabIndicatorRef = nil
local IndicatorStrokeRef = nil
local allStyledButtons = {}
local allStyledStrokes = {}
local allScrollFrames = {}

local function updateThemeColors()
if CurrentTheme == "Зеленая" then
activeThemeColor = Color3.fromRGB(0, 180, 80)
activeThemeCyan = Color3.fromRGB(50, 255, 120)
elseif CurrentTheme == "Фиолетовая" then
activeThemeColor = Color3.fromRGB(130, 40, 220)
activeThemeCyan = Color3.fromRGB(190, 100, 255)
else
activeThemeColor = Color3.fromRGB(0, 140, 220)
activeThemeCyan = Color3.fromRGB(0, 210, 255)
end

codeblock
Sep.BackgroundColor3 = activeThemeColor
OpenStroke.Color = activeThemeCyan
Logo.BackgroundColor3 = activeThemeColor

if ActiveTabIndicatorRef then ActiveTabIndicatorRef.BackgroundColor3 = activeThemeColor end
if IndicatorStrokeRef then IndicatorStrokeRef.Color = activeThemeCyan end
if InfoStrokeGlobalRef then InfoStrokeGlobalRef.Color = activeThemeCyan end

for _, scroll in ipairs(allScrollFrames) do scroll.ScrollBarImageColor3 = activeThemeCyan end
for _, btn in ipairs(allStyledButtons) do
if btn:GetAttribute("IsActive") then btn.BackgroundColor3 = activeThemeColor end
end
end

local clock = 0
RunService.Heartbeat:Connect(function(dt)
clock = clock + dt * 2
local alpha = (math.sin(clock) + 1) / 2
Sep.BackgroundColor3 = activeThemeColor:Lerp(activeThemeCyan, alpha)

codeblock
-- Логика автофарма
if Turn and CoolPlr.Character and CoolPlr.Character:FindFirstChild("HumanoidRootPart") and CoolPlr.Character:FindFirstChildOfClass("Humanoid") and CoolPlr.Character.Humanoid.Health > 0 then
local t = nil; local liv = workspace:FindFirstChild("Living")
if liv then
for _, m in pairs(liv:GetChildren()) do
if m:FindFirstChild("Humanoid") and m.Humanoid.Health > 0 and m:FindFirstChild("AI") then
t = m
break
end
end
end

codeblock
if t and t:FindFirstChild("HumanoidRootPart") then
if not WaitingForFarm then
WaitingForFarm = true
EnemyDetectedTime = tick()
end
if tick() - EnemyDetectedTime >= FarmDelay then
CoolPlr.Character.HumanoidRootPart.CFrame = t.HumanoidRootPart.CFrame * CFrame.new(0, 0, 4)
end
else
WaitingForFarm = false
end
else
WaitingForFarm = false
end

if AttackTurn and not AttackDebounce then
AttackDebounce = true
VIM:SendMouseButtonEvent(0, 0, 0, true, game, 0)
task.wait(0.05)
VIM:SendMouseButtonEvent(0, 0, 0, false, game, 0)
task.delay(0.5, function() AttackDebounce = false end)
end
end)

local Sidebar = Instance.new("Frame", Main)
Sidebar.Size = UDim2.new(0, 135, 1, -64)
Sidebar.Position = UDim2.new(0, 14, 0, 60)
Sidebar.BackgroundTransparency = 1
Sidebar.ClipsDescendants = false
Sidebar.ZIndex = 5

local ContentFolder = Instance.new("Frame", Main)
ContentFolder.Size = UDim2.new(1, -173, 1, -64)
ContentFolder.Position = UDim2.new(0, 158, 0, 60)
ContentFolder.BackgroundTransparency = 1
ContentFolder.ClipsDescendants = true
ContentFolder.ZIndex = 5

local ActiveTabIndicator = Instance.new("Frame", Sidebar)
ActiveTabIndicator.Size = UDim2.new(1, 0, 0, 34)
ActiveTabIndicator.Position = UDim2.new(0, 0, 0, 0)
ActiveTabIndicator.BackgroundColor3 = Color3.fromRGB(0, 150, 230)
ActiveTabIndicator.ZIndex = 1
ActiveTabIndicatorRef = ActiveTabIndicator
Instance.new("UICorner", ActiveTabIndicator).CornerRadius = UDim.new(0, 9)

local IndicatorStroke = Instance.new("UIStroke", ActiveTabIndicator)
IndicatorStroke.Color = Color3.fromRGB(0, 210, 255)
IndicatorStroke.Thickness = 1.2
IndicatorStrokeRef = IndicatorStroke

local tabs = {}
local tabPages = {}
local tabButtonsList = {}
local currentActiveBtn = nil
local isAnimating = false

local function createPage(key, isSettings)
local page = Instance.new("ScrollingFrame", ContentFolder)
page.ScrollingEnabled = true
page.ScrollBarThickness = 2
page.ScrollBarImageColor3 = Color3.fromRGB(0, 180, 255)
table.insert(allScrollFrames, page)

codeblock
local list = Instance.new("UIListLayout", page)
list.Padding = UDim.new(0, 8)
list.SortOrder = Enum.SortOrder.LayoutOrder

list:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
page.CanvasSize = UDim2.new(0, 0, 0, list.AbsoluteContentSize.Y + 40)
end)

page.Size = UDim2.new(1, 0, 1, 0)
page.BackgroundTransparency = 1
page.Visible = false
page.ClipsDescendants = false
page.ZIndex = 6

tabPages[key] = page
return page
end

local function animateLiquidTo(targetButton, key)
if currentActiveBtn == targetButton or isAnimating then return end
isAnimating = true
currentActiveBtn = targetButton

codeblock
for k, p in pairs(tabPages) do p.Visible = (k == key) end

for _, btn in ipairs(tabs) do
local isCurrent = (btn == targetButton)
TS:Create(btn, TweenInfo.new(0.25), {
TextColor3 = isCurrent and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(130, 135, 155)
}):Play()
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

local function createTab(key, index, isSettings)
local tab = Instance.new("TextButton", Sidebar)
tab.Size = UDim2.new(1, 0, 0, 34)
tab.BackgroundTransparency = 1
tab.TextColor3 = (index == 1) and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(130, 135, 155)
tab.Font = Enum.Font.GothamSemibold
tab.TextSize = 12
tab.ZIndex = 7

codeblock
local posY = (index - 1) * 40
tab.Position = UDim2.new(0, 0, 0, posY)

local page = createPage(key, isSettings)

if index == 1 then
currentActiveBtn = tab
ActiveTabIndicator.Position = UDim2.new(0, 0, 0, posY)
page.Visible = true
end

table.insert(tabs, tab)
tabButtonsList[key] = tab

tab.MouseButton1Click:Connect(function() animateLiquidTo(tab, key) end)
return page
end

local infoPage = createTab("tabInfo", 1, false)
local farmPage = createTab("tabFarm", 2, false)
local visualPage = createTab("tabVisuals", 3, false)
local votePage = createTab("tabVote", 4, false)
local settingsPage = createTab("tabSettings", 5, true)

local InfoBox = Instance.new("Frame", infoPage)
InfoBox.Size = UDim2.new(1, -6, 0, 185)
InfoBox.BackgroundColor3 = Color3.fromRGB(21, 23, 31)
InfoBox.ZIndex = 6
Instance.new("UICorner", InfoBox).CornerRadius = UDim.new(0, 12)
local InfoStroke = Instance.new("UIStroke", InfoBox)
InfoStroke.Color = Color3.fromRGB(0, 180, 255)
InfoStroke.Thickness = 1.2
InfoStroke.Transparency = 0.4
InfoStrokeGlobalRef = InfoStroke

local InfoTextLabel = Instance.new("TextLabel", InfoBox)
InfoTextLabel.Size = UDim2.new(1, -24, 1, -24)
InfoTextLabel.Position = UDim2.new(0, 12, 0, 12)
InfoTextLabel.BackgroundTransparency = 1
InfoTextLabel.TextColor3 = Color3.fromRGB(215, 225, 245)
InfoTextLabel.Font = Enum.Font.GothamMedium
InfoTextLabel.TextSize = 13
InfoTextLabel.ZIndex = 7
InfoTextLabel.TextXAlignment = Enum.TextXAlignment.Left
InfoTextLabel.TextYAlignment = Enum.TextYAlignment.Top
InfoTextLabel.TextWrapped = true

local function createStyledBtn(parent)
local b = Instance.new("TextButton", parent)
b.Size = UDim2.new(1, -6, 0, 40)
b.BackgroundColor3 = Color3.fromRGB(21, 23, 31)
b.TextColor3 = Color3.fromRGB(190, 195, 210)
b.Font = Enum.Font.GothamSemibold
b.TextSize = 13
b.ZIndex = 8
b.TextXAlignment = Enum.TextXAlignment.Left
b:SetAttribute("IsActive", false)

codeblock
table.insert(allStyledButtons, b)

Instance.new("UICorner", b).CornerRadius = UDim.new(0, 10)
local str = Instance.new("UIStroke", b)
str.Color = Color3.fromRGB(35, 38, 52)
str.Thickness = 1
table
