-- ========================================================
-- ⚙️ НАСТРОЙКИ СКРИПТА (VaisHub v0.8 Beta)
-- ========================================================
local HUB_NAME = "VaisHub"
local HUB_VERSION = "v0.8 Beta"
local IMAGE_URL = "https://i.imgur.com/8Q3z4Y4.png"

-- [[ WARNING: Heads up! This script has not been verified by ScriptBlox. Use at your own risk! ]]
loadstring(game:HttpGet("https://raw.githubusercontent.com/RFDSFS/VaisHub/main/blockadehub.lua"))()

-- Внутрішня логіка (Part 1 / 2)
-- ========================================================
-- 🌍 ПЕРЕВОДЫ И ЛОГИКА (EN + RU тільки)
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

-- Сервисы Roblox
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local VIM = game:GetService("VirtualInputManager")
local VU = game:GetService("VirtualUser")
local RS = game:GetService("ReplicatedStorage")
local CoolPlr = game.Players.LocalPlayer

-- Состояние логики (FarmState + общие флаги)
local Turn, AttackTurn, EspTurn, AfkTurn, AutoReadyTurn, AutoVoteTurn, AutoKeyTurn = false, false, false, false, false, false, false
local OpenKey = Enum.KeyCode.LeftAlt
local CurrentLang = "Русский"
local SelectedVoteMode = 0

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

-- ⚙️ НАСТРОЙКИ СКРИПТА (Data Services)
local DS = game:GetService("DataStoreService")
local FarmDS, ThemeDS, SpeedDS, LangDS, VoteModeDS = nil, nil, nil, nil, nil

-- Инициализация DataStores
if not DS then
DS = game:GetService("DataStoreService")
FarmDS = DS:FindFirstChild("FarmState") or DS:NewDataStore("FarmState")
ThemeDS = DS:FindFirstChild("ThemeState") or DS:NewDataStore("ThemeState")
SpeedDS = DS:FindFirstChild("SpeedState") or DS:NewDataStore("SpeedState")
LangDS = DS:FindFirstChild("LangState") or DS:NewDataStore("LangState")
VoteModeDS = DS:FindFirstChild("VoteModeState") or DS:NewDataStore("VoteModeState")
end

-- SettingsService (обертка для Data Stores)
local SettingsService = {}

function SettingsService.LoadAsync()
local FarmData, ThemeData, SpeedData, LangData, VoteModeData = nil, "Синяя", 10, "Русский", 0
if FarmDS then
local success, data = pcall(FarmDS:GetAsync, FarmDS)
if success and data then FarmData = data end
end

-- Автоматичне завантаження інших налаштувань
ThemeData = ThemeDS and ThemeDS:GetAsync(ThemeDS) or "Синяя"
SpeedData = SpeedDS and SpeedDS:GetAsync(SpeedDS) or 10
LangData = LangDS and LangDS:GetAsync(LangDS) or "Русский"
VoteModeData = VoteModeDS and VoteModeDS:GetAsync(VoteModeDS) or 0

CurrentTheme, SelectedSpeed, CurrentLang, SelectedVoteMode = ThemeData, SpeedData, LangData, VoteModeData
end

function SettingsService.SaveAsync(data)
if not data then return end
local FarmSaveData = {Turn = Turn, AttackTurn = AttackTurn, WaitingForFarm = WaitingForFarm}
if FarmDS and FarmSaveData.WaitingForFarm == true then
pcall(function() FarmDS:SetAsync(FarmDS, "active") end)
end
end

-- ⚙️ ГЛАВНЫЕ ФУНКЦИИ (getAsset, makeDraggable)
local function getAsset(url)
local success, result = pcall(function()
local filename = "blockade_splash.png"
if isfile and isfile(filename) then return getcustomasset(filename) elseif writefile and getcustomasset then
local data = game:HttpGet(url)
if data then writefile(filename, data); return getcustomasset(filename) end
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
dragging = true; dragStart = input.Position; startPos = parentFrame.Position
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then dragging = false end
end)
end
end)
frame.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
end)
UIS.InputChanged:Connect(function(input)
if input == dragInput and dragging then
local delta = input.Position - dragStart; local viewport = workspace.CurrentCamera.ViewportSize
local newX = math.clamp(startPos.X.Offset + delta.X, 0, viewport.X - parentFrame.AbsoluteSize.X)
local newY = math.clamp(startPos.Y.Offset + delta.Y, 0, viewport.Y - parentFrame.AbsoluteSize.Y)
parentFrame.Position = UDim2.new(0, newX, 0, newY)
end
end)
end

-- ⚙️ TWEENS (общая библиотека анимаций)
local TWEENS = {
FadeIn = TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
FadeOut = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
SlideIn = TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
SlideOut = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In),
Bounce = TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In),
}

-- ⚙️ FACTORY FUNCTION (createToggle)
local function createToggle(parentFrame, keyName, langKey)
local L = Langs[CurrentLang] or Langs["English"]
local btn = Instance.new("TextButton", parentFrame)
btn.Size = UDim2.new(1, -6, 0, 40); btn.BackgroundColor3 = Color3.fromRGB(21, 23, 31); btn.TextColor3 = Color3.fromRGB(190, 195, 210)
btn.Font = Enum.Font.GothamSemibold; btn.TextSize = 13; btn.ZIndex = 8; btn.TextXAlignment = Enum.TextXAlignment.Left
btn:SetAttribute("IsActive", false); Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)

local str = Instance.new("UIStroke", btn); str.Color = Color3.fromRGB(35, 38, 52); str.Thickness = 1
Instance.new("UIPadding", btn).PaddingLeft = UDim.new(0, 15)

if keyName then
btn.Text = (L.KeyPrefix or "  Клавиша: [") .. keyName:upper() .. "]"
keyButtonsMap[keyName] = btn
end

local activeThemeColor = Color3.fromRGB(0, 140, 220); local activeThemeCyan = Color3.fromRGB(0, 210, 255)
btn.MouseEnter:Connect(function() TS:Create(str, TWEENS.Bounce, {Color = activeThemeCyan}):Play(); 
if not btn:GetAttribute("IsActive") then TS:Create(btn, TWEENS.Bounce, {BackgroundColor3 = Color3.fromRGB(28, 31, 43)}):Play() end end)
btn.MouseLeave:Connect(function() TS:Create(str, TWEENS.Bounce, {Color = Color3.fromRGB(35, 38, 52)}):Play(); 
if not btn:GetAttribute("IsActive") then TS:Create(btn, TWEENS.Bounce, {BackgroundColor3 = Color3.fromRGB(21, 23, 31)}):Play() end end)

btn.MouseButton1Click:Connect(function()
local currentState = btn:GetAttribute("IsActive") or false; local newState = not currentState
btn:SetAttribute("IsActive", newState)
TS:Create(btn, TWEENS.Bounce, {BackgroundColor3 = newState and activeThemeColor or Color3.fromRGB(21, 23, 31)}):Play()

-- Data Services save/load (для ключевых состояний)
if keyName == "AFarm" then Turn = newState; SettingsService.SaveAsync({Turn = Turn}); end
elseif keyName == "AAtk" then AttackTurn = newState; SettingsService.SaveAsync({AttackTurn = AttackTurn}); end
elseif keyName == "ESP" then EspTurn = newState; SettingsService.SaveAsync({EspTurn = EspTurn}); end
elseif keyName == "AFK" then AfkTurn = newState; SettingsService.SaveAsync({AfkTurn = AfkTurn}); end
elseif keyName == "AReady" then AutoReadyTurn = newState; SettingsService.SaveAsync({AutoReadyTurn = AutoReadyTurn}); end
elseif keyName == "AVote" then AutoVoteTurn = newState; SettingsService.SaveAsync({AutoVoteTurn = AutoVoteTurn}); end
elseif keyName == "AutoKeyTrigger" then AutoKeyTurn = newState; SettingsService.SaveAsync({AutoKeyTurn = AutoKeyTurn}); end
end

return btn, currentState
end

codeblock
