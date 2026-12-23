--[[ 
    LandHub (VaisHub Complete) v2.0 + Auto Ready (Instant Walk) + Auto Farm (Enemies/Toilets) + Aggro-Linked Auto Attack + Auto Reset/Godmode + Auto Button (Q, E, R, T, Y, U, F, G, H, Z, X, C, V, B)
]]

-- [ИЗОЛЯЦИЯ СЕССИИ И СБРОС СТАРЫХ ФУНКЦИЙ ПРИ ПЕРЕЗАПУСКЕ]
local env = (type(getgenv) == "function" and getgenv()) or _G
env.LandHubResetToken = (tonumber(env.LandHubResetToken) or 0) + 1
local currentSessionToken = env.LandHubResetToken

if type(env.LandHubSessionCleanup) == "function" then
    pcall(env.LandHubSessionCleanup)
end

local sessionConnections = {}
local function trackConnection(conn)
    if conn then
        table.insert(sessionConnections, conn)
    end
    return conn
end

env.AutoFarmTurn = false
env.AutoAttackTurn = false
env.AutoReadyTurn = false
env.AutoKeysMasterTurn = false
env.AutoVoteTurn = false
env.OthersEspActive = false
env.MobEspActive = false
env.MeEspActive = false
env.GodModeEnabled = false
env.NoClipEnabled = false
env.FlightEnabled = false
env.AntiLagEnabled = false
env.RemoveVFXEnabled = false

local antiLagEnabled = false
local removeVFXEnabled = false

if env.VaisAntiAfkConnection then
    pcall(function() env.VaisAntiAfkConnection:Disconnect() end)
    env.VaisAntiAfkConnection = nil
end

env.LandHubSessionCleanup = function()
    for _, conn in ipairs(sessionConnections) do
        pcall(function()
            if conn and conn.Connected then
                conn:Disconnect()
            end
        end)
    end
    table.clear(sessionConnections)
end

-- [СЕРВИСЫ]
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local ContentProvider = game:GetService("ContentProvider")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VIM = game:GetService("VirtualInputManager")

local player = Players.LocalPlayer
local guiName = "VaisHubComplete"

-- [ОЧИСТКА]
for _, oldGui in ipairs(CoreGui:GetChildren()) do
    if oldGui.Name == guiName or oldGui.Name == "ExactCenteredBar" or oldGui.Name == "CleanMiniBar" or oldGui.Name == "ExactBottomBar" or oldGui.Name == "VaisLoadingScreenTransparent" then
        oldGui:Destroy()
    end
end

-- ==========================================
-- [ЭКРАН ЗАГРУЗКИ]
-- ==========================================
local LoadingGui = Instance.new("ScreenGui")
LoadingGui.Name = "VaisLoadingScreenTransparent"
LoadingGui.Parent = CoreGui
LoadingGui.ResetOnSpawn = false
LoadingGui.IgnoreGuiInset = true
LoadingGui.DisplayOrder = 9999

local LoadBackground = Instance.new("Frame")
LoadBackground.Size = UDim2.new(1, 0, 1, 0)
LoadBackground.BackgroundTransparency = 1
LoadBackground.BorderSizePixel = 0
LoadBackground.Parent = LoadingGui

local LoadCard = Instance.new("Frame")
LoadCard.Size = UDim2.new(0, 360, 0, 130)
LoadCard.AnchorPoint = Vector2.new(0.5, 0.5)
LoadCard.Position = UDim2.new(0.5, 0, 0.5, 0)
LoadCard.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
LoadCard.BackgroundTransparency = 0.15
LoadCard.BorderSizePixel = 0
LoadCard.Parent = LoadBackground

local loadCardCorner = Instance.new("UICorner")
loadCardCorner.CornerRadius = UDim.new(0, 12)
loadCardCorner.Parent = LoadCard

local loadCardStroke = Instance.new("UIStroke")
loadCardStroke.Color = Color3.fromRGB(45, 45, 45)
loadCardStroke.Thickness = 1.2
loadCardStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
loadCardStroke.Parent = LoadCard

local LoadTitleLabel = Instance.new("TextLabel")
LoadTitleLabel.Size = UDim2.new(1, -32, 0, 24)
LoadTitleLabel.Position = UDim2.new(0, 16, 0, 16)
LoadTitleLabel.BackgroundTransparency = 1
LoadTitleLabel.Text = "LANDHUB INITIALIZATION"
LoadTitleLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
LoadTitleLabel.TextSize = 14
LoadTitleLabel.Font = Enum.Font.GothamBold
LoadTitleLabel.TextXAlignment = Enum.TextXAlignment.Left
LoadTitleLabel.Parent = LoadCard

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, -32, 0, 18)
StatusLabel.Position = UDim2.new(0, 16, 0, 42)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "Connecting..."
StatusLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
StatusLabel.TextSize = 12
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StatusLabel.Parent = LoadCard

local BarBg = Instance.new("Frame")
BarBg.Size = UDim2.new(1, -32, 0, 6)
BarBg.Position = UDim2.new(0, 16, 1, -26)
BarBg.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
BarBg.BorderSizePixel = 0
BarBg.Parent = LoadCard

local barBgCorner = Instance.new("UICorner")
barBgCorner.CornerRadius = UDim.new(1, 0)
barBgCorner.Parent = BarBg

local BarFill = Instance.new("Frame")
BarFill.Size = UDim2.new(0, 0, 1, 0)
BarFill.Position = UDim2.new(0, 0, 0, 0)
BarFill.BackgroundColor3 = Color3.fromRGB(0, 205, 185)
BarFill.BorderSizePixel = 0
BarFill.Parent = BarBg

local barFillCorner = Instance.new("UICorner")
barFillCorner.CornerRadius = UDim.new(1, 0)
barFillCorner.Parent = BarFill

local function setStage(progressVal, statusText)
    StatusLabel.Text = statusText
    TweenService:Create(BarFill, TweenInfo.new(0.35, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
        Size = UDim2.new(progressVal, 0, 1, 0)
    }):Play()
end

setStage(0.15, "Checking game services...")
pcall(function() local _ = Players.LocalPlayer end)
task.wait(0.25)

setStage(0.40, "Waiting for character...")
local char = player.Character or player.CharacterAdded:Wait()
local _ = char:WaitForChild("Humanoid", 5)
task.wait(0.25)

setStage(0.70, "Preloading assets...")
pcall(function()
    local assets = workspace:GetChildren()
    if #assets > 0 then
        ContentProvider:PreloadAsync({assets[1]})
    end
end)
task.wait(0.3)

setStage(0.90, "Initializing LandHub...")
task.wait(0.3)

setStage(1.00, "Loaded successfully!")
task.wait(0.4)

local fadeInfo = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
TweenService:Create(LoadCard, fadeInfo, {BackgroundTransparency = 1}):Play()
TweenService:Create(loadCardStroke, fadeInfo, {Transparency = 1}):Play()
TweenService:Create(LoadTitleLabel, fadeInfo, {TextTransparency = 1}):Play()
TweenService:Create(StatusLabel, fadeInfo, {TextTransparency = 1}):Play()
TweenService:Create(BarBg, fadeInfo, {BackgroundTransparency = 1}):Play()
TweenService:Create(BarFill, fadeInfo, {BackgroundTransparency = 1}):Play()
task.wait(0.5)
LoadingGui:Destroy()


-- ==========================================
-- [ГЛАВНЫЙ КОНТЕЙНЕР ЧИТА]
-- ==========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = guiName
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true

local function isSessionActive()
    return env.LandHubResetToken == currentSessionToken and ScreenGui.Parent ~= nil
end

local flying = false
local flightSpeed = 100
local currentWalkSpeed = 16
local currentJumpPower = 50
local currentFOV = 70
local keys = {W = false, S = false, A = false, D = false, Space = false, LeftControl = false}
local bv, bg
local sliderDraggingActive = false

_G.NoClipEnabled = false
_G.FlightEnabled = false

local noclipConnection
local flightStrokeRef, noclipStrokeRef

-- [СОСТОЯНИЯ SECOND CHANCE]
local godModeEnabled = false

-- Порог срабатывания в процентах HP.
-- Например, 30 означает срабатывание при 30% здоровья.
local secondChanceThreshold = 30

local spawnGraceUntil = 0
local healthConn = nil

local function armSpawnGrace(duration)
    spawnGraceUntil = os.clock() + (duration or 1.2)
end

local function triggerCharacterReset(hum)
    if not hum or hum.Health <= 0 then return end

    pcall(function()
        hum.Health = 0
    end)
end

local function bindHumanoidHealthWatch(character)
    if healthConn then
        healthConn:Disconnect()
        healthConn = nil
    end

    armSpawnGrace(1.2)

    local hum = character:FindFirstChildOfClass("Humanoid")
        or character:WaitForChild("Humanoid", 5)

    if not hum then return end

    local alreadyTriggered = false

    healthConn = trackConnection(hum.HealthChanged:Connect(function(newHealth)
        if not isSessionActive() or not godModeEnabled then return end
        if alreadyTriggered then return end
        if os.clock() < spawnGraceUntil then return end
        if hum.MaxHealth <= 0 then return end
        if newHealth <= 0 then return end

        local hpPercent = (newHealth / hum.MaxHealth) * 100

        if hpPercent <= secondChanceThreshold then
            alreadyTriggered = true
            triggerCharacterReset(hum)
        end
    end))
end

if player.Character then
    bindHumanoidHealthWatch(player.Character)
end

-- [ПЕРЕМЕННЫЕ ДЛЯ АВТОГОЛОСОВАНИЯ]
local autoVoteTurn = false
local selectedVoteMode = "Normal"
local voteModesList = {
    "Normal", "Hard", "Extreme", "Insane", "Nightmare", 
    "BossRush", "ThunderStorm", "Zombie", "ZombieV2", "Christmas", 
    "Hell", "DarkDimension", "Astro", "AstroV2", "BattleArmorAct1", 
    "Soundwave", "Halloween"
}

-- Цикл автоголосования (з кулдауном 0.7с — без спаму)
local lastVoteFire = 0
task.spawn(function()
    while isSessionActive() do
        task.wait(0.1)
        if autoVoteTurn and selectedVoteMode ~= "" and (os.clock() - lastVoteFire) >= 0.7 then
            pcall(function()
                local play = player.PlayerGui:FindFirstChild("Play")
                if play then
                    local voteScreen = play:FindFirstChild("VoteScreen")
                    if voteScreen and voteScreen.Visible then
                        local event = ReplicatedStorage:FindFirstChild("Vote")
                        if event then
                            lastVoteFire = os.clock()
                            event:FireServer(selectedVoteMode)
                        end
                    end
                end
            end)
        end
    end
end)


-- [ФУНКЦИИ АВТО-ФАРМА, АВТО-АТАКИ, АВТО-ГОТОВНОСТИ И АВТО-КНОПКИ]
local autoFarmTurn = false
local autoAttackTurn = false
local autoReadyTurn = false
local cachedReadyZone = nil
local farmDelay = 0.2
local enemyDetectedTime = 0
local waitingForFarm = false
local isAggroed = false
local attackDebounce = false
local attackCooldown = 0.22
local readyGoalPos = nil
local lastMoveIssueTime = 0
local prioritizeStrongEnemies = true
local lastEnemyScan = 0
local cachedTarget = nil


local autoKeysMasterTurn = false
local keyOrder = {"Q", "E", "R", "T", "Y", "U", "F", "G", "H", "Z", "X", "C", "V", "B"}
local keyConfigs = {
    Q = { keyCode = Enum.KeyCode.Q, enabled = false, delay = 1.0, lastPress = 0 },
    E = { keyCode = Enum.KeyCode.E, enabled = false, delay = 1.0, lastPress = 0 },
    R = { keyCode = Enum.KeyCode.R, enabled = false, delay = 1.0, lastPress = 0 },
    T = { keyCode = Enum.KeyCode.T, enabled = false, delay = 1.0, lastPress = 0 },
    Y = { keyCode = Enum.KeyCode.Y, enabled = false, delay = 1.0, lastPress = 0 },
    U = { keyCode = Enum.KeyCode.U, enabled = false, delay = 1.0, lastPress = 0 },
    F = { keyCode = Enum.KeyCode.F, enabled = false, delay = 1.0, lastPress = 0 },
    G = { keyCode = Enum.KeyCode.G, enabled = false, delay = 1.0, lastPress = 0 },
    H = { keyCode = Enum.KeyCode.H, enabled = false, delay = 1.0, lastPress = 0 },
    Z = { keyCode = Enum.KeyCode.Z, enabled = false, delay = 1.0, lastPress = 0 },
    X = { keyCode = Enum.KeyCode.X, enabled = false, delay = 1.0, lastPress = 0 },
    C = { keyCode = Enum.KeyCode.C, enabled = false, delay = 1.0, lastPress = 0 },
    V = { keyCode = Enum.KeyCode.V, enabled = false, delay = 1.0, lastPress = 0 },
    B = { keyCode = Enum.KeyCode.B, enabled = false, delay = 1.0, lastPress = 0 },
}

local function pressKeyCode(keyCode)
    pcall(function()
        VIM:SendKeyEvent(true, keyCode, false, game)
        task.wait(0.03)
        VIM:SendKeyEvent(false, keyCode, false, game)
    end)
end

task.spawn(function()
    while isSessionActive() do
        -- чуть реже проверяем (10 раз в секунду вместо 20)
        task.wait(0.1)
        if autoKeysMasterTurn then
            local now = os.clock()
            for _, kName in ipairs(keyOrder) do
                local cfg = keyConfigs[kName]
                if cfg and cfg.enabled and (now - cfg.lastPress) >= cfg.delay then
                    cfg.lastPress = now
                    -- без лишнего task.spawn: сразу жмём
                    pressKeyCode(cfg.keyCode)
                end
            end
        end
    end
end)

local function findReadyZone()
    local maps = workspace:FindFirstChild("Maps") or workspace:FindFirstChild("Map")
    if not maps then return nil end

    local exactNames = {
        readyzone = true,
        ready_zone = true,
        readycheckpoint = true,
        ready_checkpoint = true,
        readyarea = true,
        ready_area = true,
    }

    for _, v in ipairs(maps:GetDescendants()) do
        if v:IsA("BasePart") then
            local normalized = string.lower(v.Name):gsub("[%s%-]", "_")
            local compact = normalized:gsub("_", "")
            if exactNames[normalized] or exactNames[compact] then
                return v
            end
        end
    end
    return nil
end

local function pickReadyGoal(zonePart)
    if not zonePart then return nil end
    local angle = math.random() * math.pi * 2
    local offset = math.random() * 2.5
    return zonePart.Position + Vector3.new(math.cos(angle) * offset, 0, math.sin(angle) * offset)
end

-- Auto Ready: ждём завершения голосования, затем телепортируемся
-- только к явно названной ReadyZone/ReadyCheckpoint внутри Maps/Map.
local readySawVoteScreen = false
local readyTeleportedForVote = false
local lastReadyCheck = 0

local function getVoteScreen()
    local pg = player:FindFirstChildOfClass("PlayerGui")
    local play = pg and pg:FindFirstChild("Play")
    return play and play:FindFirstChild("VoteScreen") or nil
end

local function stepAutoReadyWalk()
    if not autoReadyTurn then
        readyGoalPos = nil
        readySawVoteScreen = false
        readyTeleportedForVote = false
        return
    end

    local now = os.clock()
    if now - lastReadyCheck < 0.5 then return end
    lastReadyCheck = now

    local voteScreen = getVoteScreen()
    if not voteScreen then
        -- Без подтверждённого VoteScreen не угадываем момент окончания голосования.
        return
    end

    if voteScreen.Visible then
        readySawVoteScreen = true
        readyTeleportedForVote = false
        return
    end

    if not readySawVoteScreen or readyTeleportedForVote then return end

    local zone = cachedReadyZone
    if not zone or not zone:IsDescendantOf(workspace) then
        zone = findReadyZone()
        cachedReadyZone = zone
    end
    if not zone then return end

    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hum or not hrp or hum.Health <= 0 then return end

    hrp.CFrame = zone.CFrame * CFrame.new(0, zone.Size.Y / 2 + 3, 0)
    readyTeleportedForVote = true
end

-- Auto Skip / Continue: event-driven, supports TextButton and ImageButton.
-- Watchers exist only while at least one toggle is enabled.
local autoSkipHeliTurn = false
local autoContinueTurn = false
local guiWatchConnections = {}
local watchedGuiObjects = setmetatable({}, {__mode = "k"})
local clickedGuiButtons = setmetatable({}, {__mode = "k"})
local failureLabels = setmetatable({}, {__mode = "k"})
local guiDescendantConnection = nil

local function disconnectGuiWatchers()
    if guiDescendantConnection then
        pcall(function() guiDescendantConnection:Disconnect() end)
        guiDescendantConnection = nil
    end
    for _, connection in ipairs(guiWatchConnections) do
        pcall(function() connection:Disconnect() end)
    end
    table.clear(guiWatchConnections)
    table.clear(watchedGuiObjects)
    table.clear(clickedGuiButtons)
    table.clear(failureLabels)
end

local function guiObjectIsVisible(obj, pg)
    local current = obj
    while current and current ~= pg do
        if current:IsA("GuiObject") and not current.Visible then return false end
        current = current.Parent
    end
    return current == pg
end

local function normalizedGuiText(value)
    return string.lower((value or ""):gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function hasVisibleModeFailed(pg)
    if not autoContinueTurn then return false end
    for label in pairs(failureLabels) do
        if label.Parent and string.upper(label.Text or ""):find("MODE FAILED", 1, true)
            and guiObjectIsVisible(label, pg) then
            return true
        end
    end
    return false
end

-- Text can be on the button itself, on a child TextLabel, or in its name.
local function getButtonText(button)
    local pieces = {}
    if button:IsA("TextButton") then table.insert(pieces, button.Text or "") end
    table.insert(pieces, button.Name or "")
    for _, child in ipairs(button:GetDescendants()) do
        if child:IsA("TextLabel") or child:IsA("TextButton") then
            table.insert(pieces, child.Text or "")
        end
    end
    return normalizedGuiText(table.concat(pieces, " "))
end

local function isSkipHeliButton(button)
    local value = getButtonText(button)
    return value:find("skip heli", 1, true) ~= nil
        or value:find("skip helicopter", 1, true) ~= nil
end

local function isContinueButton(button)
    local value = getButtonText(button)
    -- Keep the match narrow so unrelated buttons containing 'continue' aren't clicked.
    return value == "continue" or value:find(" continue ", 1, true) ~= nil
        or value:match("^continue[%p%s]") ~= nil
end

local function checkButton(button, pg)
    if not button.Parent then return end
    if not guiObjectIsVisible(button, pg) then
        clickedGuiButtons[button] = nil
        return
    end

    local skipMatch = autoSkipHeliTurn and isSkipHeliButton(button)
    local continueMatch = autoContinueTurn and isContinueButton(button) and hasVisibleModeFailed(pg)
    if not skipMatch and not continueMatch then
        clickedGuiButtons[button] = nil
        return
    end
    if clickedGuiButtons[button] then return end

    clickedGuiButtons[button] = true
    task.defer(function()
        local stillMatches = button.Parent and guiObjectIsVisible(button, pg)
            and ((autoSkipHeliTurn and isSkipHeliButton(button))
                or (autoContinueTurn and isContinueButton(button) and hasVisibleModeFailed(pg)))
        if stillMatches then
            pcall(function() button:Activate() end)
        else
            clickedGuiButtons[button] = nil
        end
    end)
end

local function reevaluateContinueButtons(pg)
    if not autoContinueTurn then return end
    for button in pairs(watchedGuiObjects) do
        if button:IsA("GuiButton") then checkButton(button, pg) end
    end
end

local function watchGuiObject(obj, pg)
    if watchedGuiObjects[obj] then return end
    if obj:IsA("GuiButton") and (autoSkipHeliTurn or autoContinueTurn) then
        watchedGuiObjects[obj] = true
        local function refresh()
            if autoSkipHeliTurn or autoContinueTurn then checkButton(obj, pg) end
        end
        table.insert(guiWatchConnections, obj:GetPropertyChangedSignal("Visible"):Connect(function()
            if not obj.Visible then clickedGuiButtons[obj] = nil end
            refresh()
        end))
        if obj:IsA("TextButton") then
            table.insert(guiWatchConnections, obj:GetPropertyChangedSignal("Text"):Connect(function()
                clickedGuiButtons[obj] = nil
                refresh()
            end))
        end
        table.insert(guiWatchConnections, obj.DescendantAdded:Connect(function(child)
            if child:IsA("TextLabel") or child:IsA("TextButton") then
                table.insert(guiWatchConnections, child:GetPropertyChangedSignal("Text"):Connect(function()
                    clickedGuiButtons[obj] = nil
                    refresh()
                end))
            end
        end))
        refresh()
    elseif obj:IsA("TextLabel") and autoContinueTurn then
        watchedGuiObjects[obj] = true
        local function refreshFailure()
            if string.upper(obj.Text or ""):find("MODE FAILED", 1, true) then
                failureLabels[obj] = true
            else
                failureLabels[obj] = nil
            end
            reevaluateContinueButtons(pg)
        end
        refreshFailure()
        table.insert(guiWatchConnections, obj:GetPropertyChangedSignal("Visible"):Connect(refreshFailure))
        table.insert(guiWatchConnections, obj:GetPropertyChangedSignal("Text"):Connect(refreshFailure))
    end
end

local function startGuiWatchers()
    if guiDescendantConnection or (not autoSkipHeliTurn and not autoContinueTurn) then return end
    local pg = player:FindFirstChildOfClass("PlayerGui")
    if not pg then return end
    for _, obj in ipairs(pg:GetDescendants()) do watchGuiObject(obj, pg) end
    guiDescendantConnection = pg.DescendantAdded:Connect(function(obj)
        if autoSkipHeliTurn or autoContinueTurn then watchGuiObject(obj, pg) end
    end)
end

local function refreshGuiWatchers()
    if autoSkipHeliTurn or autoContinueTurn then
        if not guiDescendantConnection then startGuiWatchers() end
        local pg = player:FindFirstChildOfClass("PlayerGui")
        if pg then reevaluateContinueButtons(pg) end
    else
        disconnectGuiWatchers()
    end
end

-- Логика Авто-Фарма + Авто-Атака + лёгкий Auto Ready
trackConnection(RunService.Heartbeat:Connect(function()
    if not isSessionActive() then return end
    isAggroed = false

    local char = player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local charAlive = char and hrp and hum and hum.Health > 0

       if (autoFarmTurn or autoAttackTurn) and charAlive then
        -- Скан врагов раз в 0.25 с (оптимально)
        local now = os.clock()
        if now - lastEnemyScan >= 0.25 then
            lastEnemyScan = now
            cachedTarget = nil

            local liv = workspace:FindFirstChild("Living")
            if liv then
                local candidates = {}

                for _, m in ipairs(liv:GetChildren()) do
                    -- Игнорируем не-модели и игроков
                    if m:IsA("Model") and m ~= char and not Players:GetPlayerFromCharacter(m) then
                        local mHum = m:FindFirstChildOfClass("Humanoid")
                        local mHrp = m:FindFirstChild("HumanoidRootPart")

                        if mHum and mHum.Health > 0 and mHrp then
                            -- Явно враг: есть AI или имя типа skibidi/toilet/enemy/mob
                            local isMob = false
                            if m:FindFirstChild("AI") then
                                isMob = true
                            else
                                local lowerName = m.Name:lower()
                                if lowerName:find("skibidi") or lowerName:find("toilet") or lowerName:find("enemy") or lowerName:find("mob") then
                                    isMob = true
                                end
                            end

                            if isMob then
                                local dist = (mHrp.Position - hrp.Position).Magnitude
                                table.insert(candidates, {
                                    model = m,
                                    maxHp = mHum.MaxHealth or 0,
                                    curHp = mHum.Health or 0,
                                    dist = dist
                                })
                            end
                        end
                    end
                end

                if #candidates > 0 then
                    if prioritizeStrongEnemies then
                        -- Сначала самые "толстые" по MaxHealth, затем по текущему HP, потом по дистанции
                        table.sort(candidates, function(a, b)
                            if a.maxHp ~= b.maxHp then
                                return a.maxHp > b.maxHp
                            end
                            if a.curHp ~= b.curHp then
                                return a.curHp < b.curHp
                            end
                            return a.dist < b.dist
                        end)
                    else
                        -- Без приоритета: просто ближайший
                        table.sort(candidates, function(a, b)
                            return a.dist < b.dist
                        end)
                    end

                    cachedTarget = candidates[1].model
                end
            end
        end

        -- Валідація цілі (могла померти/зникнути)
        local t = cachedTarget
        local tValid = false
        if t and t.Parent then
            local tHum = t:FindFirstChildOfClass("Humanoid")
            local tHrp = t:FindFirstChild("HumanoidRootPart")
            if tHum and tHum.Health > 0 and tHrp then
                tValid = true
            end
        end

        if tValid then
            isAggroed = true
            if autoFarmTurn then
                if not waitingForFarm then
                    waitingForFarm = true
                    enemyDetectedTime = os.clock()
                end
                if os.clock() - enemyDetectedTime >= farmDelay then
                    hrp.CFrame = t.HumanoidRootPart.CFrame * CFrame.new(0, 0, 4)
                end
            end
        else
            waitingForFarm = false
            cachedTarget = nil
            lastEnemyScan = 0
        end
    else
        waitingForFarm = false
        cachedTarget = nil
    end

    -- Авто-атака — НЕ залежить від autoFarmTurn
    if autoAttackTurn and isAggroed and not attackDebounce then
        attackDebounce = true
        task.spawn(function()
            pcall(function()
                VIM:SendMouseButtonEvent(0, 0, 0, true, game, 0)
                task.wait(0.03)
                VIM:SendMouseButtonEvent(0, 0, 0, false, game, 0)
            end)
        end)
        task.delay(attackCooldown, function()
            attackDebounce = false
        end)
    end

    if autoReadyTurn then
        stepAutoReadyWalk()
    end
end))


-- [ОПТИМИЗИРОВАННЫЙ ESP БЕЗ ЛАГОВ]
local othersEspActive = false
local meEspActive = false
local mobEspActive = false
local otherHighlights = {}
local otherConnections = {}
local mobHighlights = {}
local myHighlight = nil

local function applyHighlight(target, outlineColor, fillColor, fillTransparency)
    if not target or not target.Parent then return nil end
    local existing = target:FindFirstChild("LandHubCustomHighlight")
    if existing and existing:IsA("Highlight") then
        existing.Adornee = target
        existing.OutlineColor = outlineColor
        existing.FillColor = fillColor or outlineColor
        existing.FillTransparency = fillTransparency or 1
        existing.OutlineTransparency = 0
        existing.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        return existing
    end

    local hl = Instance.new("Highlight")
    hl.Name = "LandHubCustomHighlight"
    hl.Adornee = target
    hl.OutlineColor = outlineColor
    hl.FillColor = fillColor or outlineColor
    hl.FillTransparency = fillTransparency or 1
    hl.OutlineTransparency = 0
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Parent = target
    return hl
end

local function clearMobEsp()
    for model, hl in pairs(mobHighlights) do
        if hl and hl.Parent then
            hl:Destroy()
        elseif model and model.Parent then
            local extra = model:FindFirstChild("LandHubCustomHighlight")
            if extra then extra:Destroy() end
        end
        mobHighlights[model] = nil
    end
end

local function isMobModel(obj)
    if not obj:IsA("Model") or obj == player.Character or Players:GetPlayerFromCharacter(obj) then
        return false
    end
    local hum = obj:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then
        return false
    end
    if obj:FindFirstChild("AI") then
        return true
    end
    local lowerName = obj.Name:lower()
    return lowerName:find("skibidi") or lowerName:find("mob") or lowerName:find("enemy") or lowerName:find("toilet")
end

local function refreshMobEsp()
    if not mobEspActive then
        clearMobEsp()
        return
    end

    local activeModels = {}
    local living = workspace:FindFirstChild("Living")
    local scanRoots = living and {living} or {workspace}

    for _, root in ipairs(scanRoots) do
        for _, obj in ipairs(root:GetDescendants()) do
            if isMobModel(obj) then
                activeModels[obj] = true
                if not mobHighlights[obj] or not mobHighlights[obj].Parent then
                    mobHighlights[obj] = applyHighlight(obj, Color3.fromRGB(255, 50, 50), Color3.fromRGB(255, 0, 0), 0.7)
                end
            end
        end
    end

    for model, hl in pairs(mobHighlights) do
        if not activeModels[model] or not model.Parent then
            if hl and hl.Parent then hl:Destroy() end
            mobHighlights[model] = nil
        end
    end
end

local function clearOthersEsp()
    for p, conn in pairs(otherConnections) do
        if conn then conn:Disconnect() end
        otherConnections[p] = nil
    end
    for p, h in pairs(otherHighlights) do
        if h and h.Parent then h:Destroy() end
        otherHighlights[p] = nil
    end
end

local function updateOthersEsp()
    clearOthersEsp()
    if not othersEspActive then return end

    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= player then
            if p.Character then
                otherHighlights[p] = applyHighlight(p.Character, Color3.fromRGB(0, 255, 220))
            end
            otherConnections[p] = trackConnection(p.CharacterAdded:Connect(function(newChar)
                if othersEspActive and isSessionActive() then
                    task.wait(0.2)
                    if othersEspActive and isSessionActive() and p.Character == newChar then
                        otherHighlights[p] = applyHighlight(newChar, Color3.fromRGB(0, 255, 220))
                    end
                end
            end))
        end
    end
end

trackConnection(Players.PlayerAdded:Connect(function(p)
    if p ~= player and othersEspActive and isSessionActive() then
        if otherConnections[p] then otherConnections[p]:Disconnect() end
        otherConnections[p] = trackConnection(p.CharacterAdded:Connect(function(newChar)
            if othersEspActive and isSessionActive() then
                task.wait(0.2)
                if othersEspActive and isSessionActive() and p.Character == newChar then
                    otherHighlights[p] = applyHighlight(newChar, Color3.fromRGB(0, 255, 220))
                end
            end
        end))
        if p.Character then
            otherHighlights[p] = applyHighlight(p.Character, Color3.fromRGB(0, 255, 220))
        end
    end
end))

trackConnection(Players.PlayerRemoving:Connect(function(p)
    if otherConnections[p] then
        otherConnections[p]:Disconnect()
        otherConnections[p] = nil
    end
    if otherHighlights[p] then
        if otherHighlights[p].Parent then otherHighlights[p]:Destroy() end
        otherHighlights[p] = nil
    end
end))

local function updateMeEsp(state)
    meEspActive = state
    local char = player.Character
    if meEspActive and char then
        myHighlight = applyHighlight(char, Color3.fromRGB(255, 100, 255))
    else
        if myHighlight and myHighlight.Parent then
            myHighlight:Destroy()
        end
        if char then
            local extra = char:FindFirstChild("LandHubCustomHighlight")
            if extra then extra:Destroy() end
        end
        myHighlight = nil
    end
end

task.spawn(function()
    while isSessionActive() do
        if mobEspActive then
            refreshMobEsp()
            task.wait(2)
        else
            clearMobEsp()
            task.wait(0.5)
        end
    end
end)

local function updateFlightState(enable, strokeObj, defaultColor)
    flying = enable
    _G.FlightEnabled = enable
    env.FlightEnabled = enable
    local char = player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if enable then
        if strokeObj then
            TweenService:Create(strokeObj, TweenInfo.new(0.2), {Thickness = 2.5, Color = Color3.fromRGB(255, 255, 255)}):Play()
        end
        if hrp and hum then
            hum.PlatformStand = true
            bv = Instance.new("BodyVelocity")
            bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            bv.Velocity = Vector3.new(0, 0, 0)
            bv.Parent = hrp
            
            bg = Instance.new("BodyGyro")
            bg.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
            bg.P = 9000
            bg.Parent = hrp
        end
    else
        if strokeObj then
            TweenService:Create(strokeObj, TweenInfo.new(0.2), {Thickness = 1.1, Color = defaultColor}):Play()
        end
        if hum then hum.PlatformStand = false end
        if bv then bv:Destroy() end
        if bg then bg:Destroy() end
    end
end

trackConnection(RunService.RenderStepped:Connect(function()
    if not isSessionActive() then return end
    if flying and player.Character then
        local char = player.Character
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local cam = workspace.CurrentCamera
        if hrp and cam then
            local moveDir = Vector3.new(0, 0, 0)
            if keys.W then moveDir = moveDir + cam.CFrame.LookVector end
            if keys.S then moveDir = moveDir - cam.CFrame.LookVector end
            if keys.A then moveDir = moveDir - cam.CFrame.RightVector end
            if keys.D then moveDir = moveDir + cam.CFrame.RightVector end
            if keys.Space then moveDir = moveDir + Vector3.new(0, 1, 0) end
            if keys.LeftControl then moveDir = moveDir - Vector3.new(0, 1, 0) end
            
            if moveDir.Magnitude > 0 then
                bv.Velocity = moveDir.Unit * flightSpeed
            else
                bv.Velocity = cam.CFrame.LookVector * (flightSpeed * 0.5) + Vector3.new(0, 0.1, 0)
            end
            bg.CFrame = cam.CFrame
        end
    end
end))

trackConnection(UserInputService.InputBegan:Connect(function(input, gp)
    if not isSessionActive() then return end
    if not gp then
        if input.KeyCode == Enum.KeyCode.W then keys.W = true end
        if input.KeyCode == Enum.KeyCode.S then keys.S = true end
        if input.KeyCode == Enum.KeyCode.A then keys.A = true end
        if input.KeyCode == Enum.KeyCode.D then keys.D = true end
        if input.KeyCode == Enum.KeyCode.Space then keys.Space = true end
        if input.KeyCode == Enum.KeyCode.LeftControl then keys.LeftControl = true end
    end
end))

trackConnection(UserInputService.InputEnded:Connect(function(input)
    if not isSessionActive() then return end
    if input.KeyCode == Enum.KeyCode.W then keys.W = false end
    if input.KeyCode == Enum.KeyCode.S then keys.S = false end
    if input.KeyCode == Enum.KeyCode.A then keys.A = false end
    if input.KeyCode == Enum.KeyCode.D then keys.D = false end
    if input.KeyCode == Enum.KeyCode.Space then keys.Space = false end
    if input.KeyCode == Enum.KeyCode.LeftControl then keys.LeftControl = false end
end))

trackConnection(Players.LocalPlayer.CharacterAdded:Connect(function(char)
    if not isSessionActive() then return end
    readyGoalPos = nil
    isAggroed = false
    bindHumanoidHealthWatch(char)

    task.wait(0.6)
    local hum = char:WaitForChild("Humanoid", 5)
    if hum then
        hum.WalkSpeed = currentWalkSpeed
        hum.UseJumpPower = true
        hum.JumpPower = currentJumpPower
    end

    if workspace.CurrentCamera then
        workspace.CurrentCamera.FieldOfView = currentFOV
    end

    if _G.NoClipEnabled then
        if noclipConnection then noclipConnection:Disconnect() end
        noclipConnection = trackConnection(RunService.Stepped:Connect(function()
            local c = player.Character
            if c then
                for _, part in ipairs(c:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end))
    end
    
    if _G.FlightEnabled then
        updateFlightState(true, flightStrokeRef, Color3.fromRGB(0, 170, 255))
    end

    if meEspActive then
        updateMeEsp(true)
    end
end))

local antiLagConn = nil
local antiLagOriginalQuality = nil
local disabledVFXObjects = {}

local function disableVFXObject(obj)
    if not obj or not obj.Parent then return end
    pcall(function()
        if obj:IsA("ParticleEmitter") or obj:IsA("Trail")
           or obj:IsA("Smoke") or obj:IsA("Fire") or obj:IsA("Sparkles") then
            if obj.Enabled then
                obj.Enabled = false
                disabledVFXObjects[obj] = true
            end
        elseif obj:IsA("PointLight") or obj:IsA("SpotLight") or obj:IsA("SurfaceLight") then
            if obj.Enabled then
                obj.Enabled = false
                disabledVFXObjects[obj] = true
            end
        elseif obj:IsA("Decal") or obj:IsA("Texture") then
            if obj.Transparency < 1 then
                obj.Transparency = 1
                disabledVFXObjects[obj] = true
            end
        end
    end)
end

local function restoreVFXObjects()
    for obj, _ in pairs(disabledVFXObjects) do
        pcall(function()
            if obj and obj.Parent then
                if obj:IsA("ParticleEmitter") or obj:IsA("Trail")
                   or obj:IsA("Smoke") or obj:IsA("Fire") or obj:IsA("Sparkles") then
                    obj.Enabled = true
                elseif obj:IsA("PointLight") or obj:IsA("SpotLight") or obj:IsA("SurfaceLight") then
                    obj.Enabled = true
                elseif obj:IsA("Decal") or obj:IsA("Texture") then
                    obj.Transparency = 0
                end
            end
        end)
    end
    table.clear(disabledVFXObjects)
end

local function refreshAntiLagState()
    local shouldDisableVFX = antiLagEnabled or removeVFXEnabled
    local shouldLowerQuality = antiLagEnabled

    if shouldDisableVFX then
        if not antiLagConn then
            for _, obj in ipairs(workspace:GetDescendants()) do
                disableVFXObject(obj)
            end
            antiLagConn = trackConnection(workspace.DescendantAdded:Connect(function(obj)
                if antiLagEnabled or removeVFXEnabled then
                    disableVFXObject(obj)
                end
            end))
        end
    else
        if antiLagConn then
            antiLagConn:Disconnect()
            antiLagConn = nil
        end
        restoreVFXObjects()
    end

    if shouldLowerQuality then
        if not antiLagOriginalQuality then
            pcall(function()
                antiLagOriginalQuality = settings().Rendering.QualityLevel
                settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
            end)
        end
    else
        if antiLagOriginalQuality then
            pcall(function()
                settings().Rendering.QualityLevel = antiLagOriginalQuality
            end)
            antiLagOriginalQuality = nil
        end
    end
end

trackConnection(RunService.Stepped:Connect(function()
    if not isSessionActive() then return end
    local char = player.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            if currentWalkSpeed > 16 and hum.WalkSpeed < currentWalkSpeed then
                hum.WalkSpeed = currentWalkSpeed
            end
            if currentJumpPower > 50 then
                hum.UseJumpPower = true
                if hum.JumpPower ~= currentJumpPower then
                    hum.JumpPower = currentJumpPower
                end
            end

        end
    end
    if workspace.CurrentCamera and workspace.CurrentCamera.FieldOfView ~= currentFOV then
        workspace.CurrentCamera.FieldOfView = currentFOV
    end
end))

ScreenGui.Destroying:Connect(function()
    flying = false
    _G.FlightEnabled = false
    _G.NoClipEnabled = false
    if bv then bv:Destroy() end
    if bg then bg:Destroy() end
    clearMobEsp()
    clearOthersEsp()
    updateMeEsp(false)
end)

local MainBar = Instance.new("Frame")
MainBar.Name = "MainBar"
MainBar.AnchorPoint = Vector2.new(0.5, 1)
MainBar.Size = UDim2.new(0, 420, 0, 46)
MainBar.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainBar.BorderSizePixel = 0
MainBar.Active = true
MainBar.Parent = ScreenGui

local isPanelHidden = false

local function updatePanelLayout()
    local cam = workspace.CurrentCamera
    local viewportSize = cam and cam.ViewportSize or Vector2.new(1920, 1080)
    
    if viewportSize.X < 450 then
        MainBar.Size = UDim2.new(0, math.min(viewportSize.X - 20, 420), 0, 46)
    else
        MainBar.Size = UDim2.new(0, 420, 0, 46)
    end

    local visPos = UDim2.new(0.5, 0, 1, -16)
    local hidPos = UDim2.new(0.5, 0, 1, 48)
    
    return visPos, hidPos
end

local visPos, hidPos = updatePanelLayout()
MainBar.Position = visPos

if workspace.CurrentCamera then
    trackConnection(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
        visPos, hidPos = updatePanelLayout()
        if not isPanelHidden then
            MainBar.Position = visPos
        else
            MainBar.Position = hidPos
        end
    end))
end

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = MainBar

local MainBarStroke = Instance.new("UIStroke")
MainBarStroke.Color = Color3.fromRGB(45, 45, 45)
MainBarStroke.Thickness = 1.2
MainBarStroke.Parent = MainBar

local ToggleButton = Instance.new("ImageButton")
ToggleButton.Name = "ToggleButton"
ToggleButton.Size = UDim2.new(0, 32, 0, 18)
ToggleButton.Position = UDim2.new(0.5, 0, 0, -14)
ToggleButton.AnchorPoint = Vector2.new(0.5, 1)
ToggleButton.BackgroundTransparency = 1
ToggleButton.Image = "rbxassetid://6034818372"
ToggleButton.ImageColor3 = Color3.fromRGB(220, 220, 220)
ToggleButton.Parent = MainBar

local BindButton = Instance.new("TextButton")
BindButton.Name = "BindButton"
BindButton.Size = UDim2.new(0, 26, 0, 26)
BindButton.Position = UDim2.new(1, -36, 0.5, -13)
BindButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
BindButton.Text = "⌨️"
BindButton.TextSize = 12
BindButton.TextColor3 = Color3.fromRGB(200, 200, 200)
BindButton.Parent = MainBar

local bindCorner = Instance.new("UICorner")
bindCorner.CornerRadius = UDim.new(0, 6)
bindCorner.Parent = BindButton

local bindStroke = Instance.new("UIStroke")
bindStroke.Color = Color3.fromRGB(60, 60, 60)
bindStroke.Thickness = 1.1
bindStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
bindStroke.Parent = BindButton

local customToggleKey = nil
local isWaitingForKey = false

local TimeLabel = Instance.new("TextLabel")
TimeLabel.Size = UDim2.new(0, 80, 1, 0)
TimeLabel.Position = UDim2.new(0, 16, 0, 0)
TimeLabel.BackgroundTransparency = 1
TimeLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
TimeLabel.TextSize = 15
TimeLabel.Font = Enum.Font.GothamBold
TimeLabel.TextXAlignment = Enum.TextXAlignment.Left
TimeLabel.Parent = MainBar

task.spawn(function()
    while ScreenGui.Parent and isSessionActive() do
        TimeLabel.Text = os.date("%H:%M")
        task.wait(1)
    end
end)

local ButtonsHolder = Instance.new("Frame")
ButtonsHolder.Size = UDim2.new(0, 80, 1, 0)
ButtonsHolder.Position = UDim2.new(0.5, -40, 0, 0)
ButtonsHolder.BackgroundTransparency = 1
ButtonsHolder.Parent = MainBar

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.FillDirection = Enum.FillDirection.Horizontal
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
UIListLayout.Padding = UDim.new(0, 8)
UIListLayout.Parent = ButtonsHolder

local function createButton(iconId, borderColor, gradColor, isThumbnail)
    local btn = Instance.new("ImageButton")
    btn.Size = UDim2.new(0, 34, 0, 34)
    btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    btn.Active = true
    btn.Parent = ButtonsHolder

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = btn

    local grad = Instance.new("UIGradient")
    grad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(35, 35, 35)),
        ColorSequenceKeypoint.new(1, gradColor)
    })
    grad.Rotation = 90
    grad.Parent = btn

    local stroke = Instance.new("UIStroke")
    stroke.Color = borderColor
    stroke.Thickness = 1.2
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    stroke.Parent = btn

    local icon = Instance.new("ImageLabel")
    icon.Size = UDim2.new(0, 22, 0, 22)
    icon.Position = UDim2.new(0.5, -11, 0.5, -11)
    icon.BackgroundTransparency = 1
    icon.Image = iconId
    icon.ImageColor3 = borderColor

    if isThumbnail then
        icon.Size = UDim2.new(0, 26, 0, 26)
        icon.Position = UDim2.new(0.5, -13, 0.5, -13)
        icon.ImageColor3 = Color3.fromRGB(255, 255, 255)
        local iconCorner = Instance.new("UICorner")
        iconCorner.CornerRadius = UDim.new(1, 0)
        iconCorner.Parent = icon
    end
    
    icon.Parent = btn

    return btn, stroke
end

local success, thumbUrl = pcall(function()
    return Players:GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)
end)
local playerIcon = success and thumbUrl or "rbxassetid://6023426915"

local profileBaseColor = Color3.fromRGB(0, 205, 185)
local folderBaseColor = Color3.fromRGB(225, 125, 35)

local btnProfile, strokeProfile = createButton(playerIcon, profileBaseColor, Color3.fromRGB(0, 65, 60), true)
local btnFolder, strokeFolder = createButton("rbxassetid://6031302932", folderBaseColor, Color3.fromRGB(65, 30, 10), false)

local activeBinds = {}

-- [СИСТЕМА ТЕМ И ЯЗЫКОВ]
local currentTheme = "Fire" -- Default LandHub flame theme
local currentLang = "en" -- "en" | "ru"
local applyThemeAndLang = nil

local themeNames = {
    en = {
        Black = "Black",
        Purple = "Purple",
        Red = "Red",
        Green = "Green",
        Fire = "Fire",
    },
    ru = {
        Black = "Чёрная",
        Purple = "Фиолетовая",
        Red = "Красная",
        Green = "Зелёная",
        Fire = "Огненная",
    }
}

local langNames = {
    en = {
        en = "English",
        ru = "Русский",
    },
    ru = {
        en = "English",
        ru = "Русский",
    }
}

local langDict = {
    en = {
        welcome = "LANDHUB v2.0\nThank you for using LandHub!\nSecond Chance now has an adjustable HP threshold. Voting modes can be collapsed when not needed.\nAuto Key includes Q, E, R, T, Y, U, F, G, H, Z, X, C, V, B.",
        playerProps = "PLAYER PROPERTIES",
        playerActions = "PLAYER ACTIONS",
        speedFmt = "%d player speed",
        jumpFmt = "%d jump power",
        flightFmt = "%d flight speed",
        fovFmt = "%d field of view",
        rejoin = "REJOIN",
        smallServer = "SMALLSERVER",
        autoFarm = "Auto Farm",
        autoItemFarm = "Auto Item Farm (not working)",
        autoAttack = "Auto Attack",
        autoReady = "Auto Ready",
        autoSkipHeli = "Auto Skip Heli",
        autoContinue = "Auto Continue",
        prioritizeStrong = "Prioritize Strong Enemies",
        autoKey = "Auto Key",
        autoKeyMasterOff = "Auto Key: OFF",
        autoKeyMasterOn = "Auto Key: ON",
        keyOffSuffix = "OFF",
        keyOnSuffix = "ON",
        delayPrefix = "Delay: %.1fs (0.1-30)",
        playerEsp = "Player ESP",
        mobEsp = "Mob ESP",
        meEsp = "Me ESP",
        autoVoteOff = "AUTO VOTE: OFF",
        autoVoteOn = "AUTO VOTE: ON",
        antiAfk = "Anti-AFK",
        reset = "Reset",
        themeLabel = "Theme",
        langLabel = "Language",
        tabInfo = "Info",
        tabFarm = "Farm",
        tabVisuals = "Visuals",
        tabVoting = "Voting",
        tabSettings = "Settings",
         AntiLag = "Anti-Lag Optimizations",
        RemoveVFX = "Disable Visual Effects",
        NoRendering = "Disable 3D Rendering",
        GodMode = "Enable God Mode",

    },
    ru = {
        welcome = "LANDHUB v2.0\nСпасибо, что используете LandHub!\nДобавлен ползунок порога HP для Second Chance. Список режимов голосования теперь можно сворачивать.\nВ «Авто кнопке» доступны Q, E, R, T, Y, U, F, G, H, Z, X, C, V, B.",
        playerProps = "СВОЙСТВА ИГРОКА",
        playerActions = "ДЕЙСТВИЯ ИГРОКА",
        speedFmt = "%d скорость игрока",
        jumpFmt = "%d сила прыжка",
        flightFmt = "%d скорость полёта",
        fovFmt = "%d поле зрения",
        rejoin = "Перезайди",
        smallServer = "Маленький сервер",
        autoFarm = "Авто Фарм",
        autoItemFarm = "Авто Фарм Предметов (не работает)",
        autoAttack = "Авто Атака",
        autoReady = "Авто Готовность",
        autoSkipHeli = "Авто Skip Heli",
        autoContinue = "Авто Continue",
          prioritizeStrong = "Сначала сильные враги",
        autoKey = "Авто кнопка",
        autoKeyMasterOff = "Авто кнопка: ВЫКЛ",
        autoKeyMasterOn = "Авто кнопка: ВКЛ",
        keyOffSuffix = "ВЫКЛ",
        keyOnSuffix = "ВКЛ",
        delayPrefix = "Задержка: %.1fс (0.1-30)",
        playerEsp = "Отображение Игроков",
        mobEsp = "Отображение Мобов",
        meEsp = "Отображение Себя",
        autoVoteOff = "АВТО ГОЛОСОВАНИЕ: ВЫКЛ",
        autoVoteOn = "АВТО ГОЛОСОВАНИЕ: ВКЛ",
        antiAfk = "Анти-АФК",
        reset = "Бесмертие",
        themeLabel = "Тема",
        langLabel = "Язык",
        tabInfo = "Инфо",
        tabFarm = "Фарм",
        tabVisuals = "Отображение",
        tabVoting = "Выбор режимов",
        tabSettings = "Настройки",
        AntiLag = "Анти-лаг оптимизации",
        RemoveVFX = "Отключить эффекты",
        NoRendering = "Отключить 3D рендеринг",
        GodMode = "Годмод (по HP)",
    }
}

local function getThemePalette(themeName)
    if themeName == "Purple" then
        return {
            mainBg = Color3.fromRGB(24, 14, 38),
            mainStroke = Color3.fromRGB(255, 255, 255),
            mainStrokeThick = 1.6,
            useAccentGrad = true,
            gradC0 = Color3.fromRGB(165, 65, 255),
            gradC1 = Color3.fromRGB(115, 35, 215),
            gradC2 = Color3.fromRGB(165, 65, 255),
            menuBg = Color3.fromRGB(24, 14, 38),
            menuStroke = Color3.fromRGB(155, 70, 245),
            modalBg = Color3.fromRGB(22, 13, 36),
            modalStroke = Color3.fromRGB(155, 70, 245),
            dividerBg = Color3.fromRGB(255, 255, 255),
            activeBg = Color3.fromRGB(125, 45, 225),
            activeStroke = Color3.fromRGB(195, 115, 255),
            offBg = Color3.fromRGB(28, 18, 42),
            offStroke = Color3.fromRGB(70, 40, 105),
            drawerBg = Color3.fromRGB(20, 12, 32),
            drawerStroke = Color3.fromRGB(115, 45, 195),
            slotBg = Color3.fromRGB(28, 17, 42),
            slotStroke = Color3.fromRGB(75, 42, 112),
            sliderBg = Color3.fromRGB(18, 11, 28),
            accentFill = Color3.fromRGB(160, 65, 255),
            dropdownBg = Color3.fromRGB(34, 20, 52),
            dropdownStroke = Color3.fromRGB(155, 70, 245),
            dropdownListBg = Color3.fromRGB(25, 15, 39),
        }
    elseif themeName == "Red" then
        return {
            mainBg = Color3.fromRGB(32, 12, 14),
            mainStroke = Color3.fromRGB(255, 110, 110),
            mainStrokeThick = 1.5,
            useAccentGrad = true,
            gradC0 = Color3.fromRGB(235, 55, 55),
            gradC1 = Color3.fromRGB(150, 20, 25),
            gradC2 = Color3.fromRGB(235, 55, 55),
            menuBg = Color3.fromRGB(32, 12, 14),
            menuStroke = Color3.fromRGB(220, 60, 60),
            modalBg = Color3.fromRGB(28, 11, 13),
            modalStroke = Color3.fromRGB(220, 60, 60),
            dividerBg = Color3.fromRGB(255, 110, 110),
            activeBg = Color3.fromRGB(190, 35, 45),
            activeStroke = Color3.fromRGB(255, 115, 115),
            offBg = Color3.fromRGB(38, 16, 19),
            offStroke = Color3.fromRGB(105, 35, 40),
            drawerBg = Color3.fromRGB(26, 11, 13),
            drawerStroke = Color3.fromRGB(175, 40, 45),
            slotBg = Color3.fromRGB(36, 15, 18),
            slotStroke = Color3.fromRGB(110, 38, 42),
            sliderBg = Color3.fromRGB(22, 9, 11),
            accentFill = Color3.fromRGB(220, 55, 65),
            dropdownBg = Color3.fromRGB(44, 18, 22),
            dropdownStroke = Color3.fromRGB(220, 60, 60),
            dropdownListBg = Color3.fromRGB(33, 13, 16),
        }
    elseif themeName == "Green" then
        return {
            mainBg = Color3.fromRGB(12, 28, 18),
            mainStroke = Color3.fromRGB(95, 240, 140),
            mainStrokeThick = 1.5,
            useAccentGrad = true,
            gradC0 = Color3.fromRGB(45, 205, 105),
            gradC1 = Color3.fromRGB(20, 120, 60),
            gradC2 = Color3.fromRGB(45, 205, 105),
            menuBg = Color3.fromRGB(12, 28, 18),
            menuStroke = Color3.fromRGB(50, 195, 100),
            modalBg = Color3.fromRGB(11, 25, 16),
            modalStroke = Color3.fromRGB(50, 195, 100),
            dividerBg = Color3.fromRGB(95, 240, 140),
            activeBg = Color3.fromRGB(30, 155, 80),
            activeStroke = Color3.fromRGB(110, 250, 150),
            offBg = Color3.fromRGB(16, 36, 23),
            offStroke = Color3.fromRGB(38, 95, 58),
            drawerBg = Color3.fromRGB(11, 24, 15),
            drawerStroke = Color3.fromRGB(42, 150, 78),
            slotBg = Color3.fromRGB(15, 34, 21),
            slotStroke = Color3.fromRGB(40, 100, 60),
            sliderBg = Color3.fromRGB(9, 20, 13),
            accentFill = Color3.fromRGB(45, 195, 100),
            dropdownBg = Color3.fromRGB(18, 42, 27),
            dropdownStroke = Color3.fromRGB(50, 195, 100),
            dropdownListBg = Color3.fromRGB(13, 29, 19),
        }
    elseif themeName == "Fire" then
        return {
            mainBg = Color3.fromRGB(22, 9, 6),
            mainStroke = Color3.fromRGB(255, 145, 55),
            mainStrokeThick = 1.6,
            useAccentGrad = true,
            gradC0 = Color3.fromRGB(255, 180, 50),
            gradC1 = Color3.fromRGB(255, 80, 20),
            gradC2 = Color3.fromRGB(255, 180, 50),
            menuBg = Color3.fromRGB(28, 12, 8),
            menuStroke = Color3.fromRGB(255, 120, 40),
            modalBg = Color3.fromRGB(22, 9, 6),
            modalStroke = Color3.fromRGB(255, 120, 40),
            dividerBg = Color3.fromRGB(255, 140, 50),
            activeBg = Color3.fromRGB(170, 52, 16),
            activeStroke = Color3.fromRGB(255, 180, 80),
            offBg = Color3.fromRGB(36, 16, 11),
            offStroke = Color3.fromRGB(100, 45, 20),
            drawerBg = Color3.fromRGB(22, 10, 6),
            drawerStroke = Color3.fromRGB(200, 80, 25),
            slotBg = Color3.fromRGB(32, 14, 9),
            slotStroke = Color3.fromRGB(105, 48, 22),
            sliderBg = Color3.fromRGB(20, 9, 5),
            accentFill = Color3.fromRGB(255, 130, 40),
            dropdownBg = Color3.fromRGB(40, 17, 11),
            dropdownStroke = Color3.fromRGB(255, 120, 40),
            dropdownListBg = Color3.fromRGB(30, 13, 8),
        }
    else
        return {
            mainBg = Color3.fromRGB(15, 15, 15),
            mainStroke = Color3.fromRGB(45, 45, 45),
            mainStrokeThick = 1.2,
            useAccentGrad = false,
            gradC0 = Color3.fromRGB(165, 65, 255),
            gradC1 = Color3.fromRGB(115, 35, 215),
            gradC2 = Color3.fromRGB(165, 65, 255),
            menuBg = Color3.fromRGB(15, 15, 15),
            menuStroke = Color3.fromRGB(45, 45, 45),
            modalBg = Color3.fromRGB(15, 15, 15),
            modalStroke = Color3.fromRGB(45, 45, 45),
            dividerBg = Color3.fromRGB(45, 45, 45),
            activeBg = Color3.fromRGB(0, 120, 215),
            activeStroke = Color3.fromRGB(50, 200, 255),
            offBg = Color3.fromRGB(22, 22, 22),
            offStroke = Color3.fromRGB(40, 40, 40),
            drawerBg = Color3.fromRGB(18, 18, 18),
            drawerStroke = Color3.fromRGB(36, 36, 36),
            slotBg = Color3.fromRGB(22, 22, 22),
            slotStroke = Color3.fromRGB(38, 38, 38),
            sliderBg = Color3.fromRGB(14, 14, 14),
            accentFill = Color3.fromRGB(225, 125, 35),
            dropdownBg = Color3.fromRGB(22, 22, 22),
            dropdownStroke = Color3.fromRGB(60, 60, 60),
            dropdownListBg = Color3.fromRGB(19, 19, 19),
        }
    end
end

local function createWideMenu()
    local menu = Instance.new("Frame")
    menu.Name = "WideMenu"
    menu.Size = UDim2.new(0, 420, 0, 0)
    menu.Position = UDim2.new(0.5, 0, 0, -12)
    menu.AnchorPoint = Vector2.new(0.5, 1)
    menu.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    menu.BorderSizePixel = 0
    menu.ClipsDescendants = true
    menu.Visible = false
    menu.Parent = MainBar

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = menu

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(47, 63, 88)
    stroke.Thickness = 1.2
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    stroke.Parent = menu

    local titleHolder = Instance.new("Frame")
    titleHolder.Size = UDim2.new(1, -32, 0, 30)
    titleHolder.Position = UDim2.new(0, 16, 0, 14)
    titleHolder.BackgroundTransparency = 1
    titleHolder.Parent = menu

    local titleIcon = Instance.new("ImageLabel")
    titleIcon.Size = UDim2.new(0, 20, 0, 20)
    titleIcon.Position = UDim2.new(0, 0, 0.5, -10)
    titleIcon.BackgroundTransparency = 1
    titleIcon.Image = playerIcon
    titleIcon.ImageColor3 = Color3.fromRGB(240, 240, 240)
    titleIcon.Parent = titleHolder
    
    local iconCorner = Instance.new("UICorner")
    iconCorner.CornerRadius = UDim.new(1, 0)
    iconCorner.Parent = titleIcon

    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(1, -30, 1, 0)
    titleLabel.Position = UDim2.new(0, 30, 0, 0)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = player.DisplayName
    titleLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
    titleLabel.TextSize = 15
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Parent = titleHolder

    local leftCol = Instance.new("Frame")
    leftCol.Size = UDim2.new(0, 185, 0, 130)
    leftCol.Position = UDim2.new(0, 16, 0, 52)
    leftCol.BackgroundTransparency = 1
    leftCol.Parent = menu

    local propTitle = Instance.new("TextLabel")
    propTitle.Size = UDim2.new(1, 0, 0, 15)
    propTitle.BackgroundTransparency = 1
    propTitle.Text = langDict[currentLang].playerProps
    propTitle.TextColor3 = Color3.fromRGB(130, 130, 130)
    propTitle.TextSize = 10
    propTitle.Font = Enum.Font.GothamBold
    propTitle.TextXAlignment = Enum.TextXAlignment.Left
    propTitle.Parent = leftCol

    local propList = Instance.new("UIListLayout")
    propList.FillDirection = Enum.FillDirection.Vertical
    propList.Padding = UDim.new(0, 6)
    propList.Parent = leftCol

    local sliderUpdaters = {}

    local function createInteractiveSlider(fmtKey, minVal, maxVal, defaultVal, barColor, fillColor, strokeColor, callback)
        local item = Instance.new("Frame")
        item.Size = UDim2.new(1, 0, 0, 24)
        item.BackgroundColor3 = barColor
        item.BorderSizePixel = 0
        item.Active = true
        item.Parent = leftCol

        local cornerItem = Instance.new("UICorner")
        cornerItem.CornerRadius = UDim.new(0, 6)
        cornerItem.Parent = item

        local itemStroke = Instance.new("UIStroke")
        itemStroke.Color = strokeColor
        itemStroke.Thickness = 1.1
        itemStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
        itemStroke.Parent = item

        local fill = Instance.new("Frame")
        local initPercent = math.clamp((defaultVal - minVal) / (maxVal - minVal), 0, 1)
        fill.Size = UDim2.new(initPercent, 0, 1, 0)
        fill.BackgroundColor3 = fillColor
        fill.BorderSizePixel = 0
        fill.Parent = item

        local cornerFill = Instance.new("UICorner")
        cornerFill.CornerRadius = UDim.new(0, 6)
        cornerFill.Parent = fill

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.Position = UDim2.new(0, 10, 0, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = string.format(langDict[currentLang][fmtKey], defaultVal)
        lbl.TextColor3 = Color3.fromRGB(230, 230, 230)
        lbl.TextSize = 11
        lbl.Font = Enum.Font.GothamMedium
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.ZIndex = 2
        lbl.Parent = item

        local value = defaultVal
        local dragging = false

        local function refreshLabelText()
            lbl.Text = string.format(langDict[currentLang][fmtKey], value)
        end
        
        table.insert(sliderUpdaters, refreshLabelText)

        local function updateSlider(input)
            local sizeX = item.AbsoluteSize.X
            if sizeX <= 0 then return end
            local posRel = math.clamp((input.Position.X - item.AbsolutePosition.X) / sizeX, 0, 1)
            fill.Size = UDim2.new(posRel, 0, 1, 0)
            value = math.floor(minVal + (maxVal - minVal) * posRel)
            refreshLabelText()
            if callback then callback(value) end
        end

        item.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                sliderDraggingActive = true
                updateSlider(input)
            end
        end)

        trackConnection(UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                if dragging then
                    dragging = false
                    sliderDraggingActive = false
                end
            end
        end))

        trackConnection(UserInputService.InputChanged:Connect(function(input)
            if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                updateSlider(input)
            end
        end))
    end

    createInteractiveSlider("speedFmt", 16, 200, 16, Color3.fromRGB(25, 60, 35), Color3.fromRGB(40, 120, 60), Color3.fromRGB(45, 105, 60), function(val)
        currentWalkSpeed = val
        if player.Character and player.Character:FindFirstChildOfClass("Humanoid") then
            player.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = val
        end
    end)

    createInteractiveSlider("jumpFmt", 50, 300, 50, Color3.fromRGB(25, 50, 75), Color3.fromRGB(40, 90, 140), Color3.fromRGB(45, 85, 125), function(val)
        currentJumpPower = val
        if player.Character and player.Character:FindFirstChildOfClass("Humanoid") then
            local hum = player.Character:FindFirstChildOfClass("Humanoid")
            hum.UseJumpPower = true
            hum.JumpPower = val
        end
    end)

    createInteractiveSlider("flightFmt", 1, 200, 100, Color3.fromRGB(70, 30, 30), Color3.fromRGB(140, 50, 50), Color3.fromRGB(115, 50, 50), function(val)
        flightSpeed = val
    end)

    createInteractiveSlider("fovFmt", 70, 120, 70, Color3.fromRGB(65, 60, 25), Color3.fromRGB(130, 120, 40), Color3.fromRGB(105, 95, 40), function(val)
        currentFOV = val
        if workspace.CurrentCamera then
            workspace.CurrentCamera.FieldOfView = val
        end
    end)

    local rightCol = Instance.new("Frame")
    rightCol.Size = UDim2.new(0, 185, 0, 130)
    rightCol.Position = UDim2.new(1, -201, 0, 52)
    rightCol.BackgroundTransparency = 1
    rightCol.Parent = menu

    local actTitle = Instance.new("TextLabel")
    actTitle.Size = UDim2.new(1, 0, 0, 15)
    actTitle.BackgroundTransparency = 1
    actTitle.Text = langDict[currentLang].playerActions
    actTitle.TextColor3 = Color3.fromRGB(130, 130, 130)
    actTitle.TextSize = 10
    actTitle.Font = Enum.Font.GothamBold
    actTitle.TextXAlignment = Enum.TextXAlignment.Left
    actTitle.Parent = rightCol

    local gridHolder = Instance.new("Frame")
    gridHolder.Size = UDim2.new(1, 0, 0, 72)
    gridHolder.Position = UDim2.new(0, 0, 0, 20)
    gridHolder.BackgroundTransparency = 1
    gridHolder.Parent = rightCol

    local gridLayout = Instance.new("UIGridLayout")
    gridLayout.CellSize = UDim2.new(0, 34, 0, 30)
    gridLayout.CellPadding = UDim2.new(0, 6, 0, 6)
    gridLayout.FillDirection = Enum.FillDirection.Vertical
    gridLayout.SortOrder = Enum.SortOrder.LayoutOrder
    gridLayout.Parent = gridHolder

    local orderCounter = 1
    local function getNextOrder()
        local current = orderCounter
        orderCounter = orderCounter + 1
        return current
    end

    local function createActionEmoji(emojiText, strokeColor, iconColor, onClick)
        local btn = Instance.new("ImageButton")
        btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        btn.LayoutOrder = getNextOrder()
        btn.Parent = gridHolder

        local cornerBtn = Instance.new("UICorner")
        cornerBtn.CornerRadius = UDim.new(0, 6)
        cornerBtn.Parent = btn

        local grad = Instance.new("UIGradient")
        grad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(35, 35, 35)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 20, 20))
        })
        grad.Rotation = 90
        grad.Parent = btn

        local stroke = Instance.new("UIStroke")
        stroke.Color = strokeColor
        stroke.Thickness = 1.1
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
        stroke.Parent = btn

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = emojiText
        lbl.TextColor3 = iconColor
        lbl.TextSize = 18
        lbl.Font = Enum.Font.GothamBold
        lbl.Parent = btn

        if onClick then
            btn.MouseButton1Click:Connect(function() onClick(btn, stroke) end)
        end
        return btn, stroke
    end

    local function createActionBindButton(actionId, strokeColor, iconColor, onBindTriggered)
        local btn = Instance.new("ImageButton")
        btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        btn.LayoutOrder = getNextOrder()
        btn.Parent = gridHolder

        local cornerBtn = Instance.new("UICorner")
        cornerBtn.CornerRadius = UDim.new(0, 6)
        cornerBtn.Parent = btn

        local grad = Instance.new("UIGradient")
        grad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(35, 35, 35)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 20, 20))
        })
        grad.Rotation = 90
        grad.Parent = btn

        local stroke = Instance.new("UIStroke")
        stroke.Color = strokeColor
        stroke.Thickness = 1.1
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
        stroke.Parent = btn

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = "⌨️"
        lbl.TextColor3 = iconColor
        lbl.TextSize = 13
        lbl.Font = Enum.Font.GothamBold
        lbl.Parent = btn

        local isWaiting = false
        local currentAssignedKey = nil

        btn.MouseButton1Click:Connect(function()
            isWaiting = true
            lbl.Text = "..."
            stroke.Color = Color3.fromRGB(255, 200, 50)
            
            task.spawn(function()
                local startTime = tick()
                while isWaiting and (tick() - startTime < 5) do
                    task.wait(0.1)
                end
                if isWaiting then
                    isWaiting = false
                    lbl.Text = currentAssignedKey and currentAssignedKey.Name:sub(1, 3) or "⌨️"
                    stroke.Color = strokeColor
                end
            end)
        end)

        trackConnection(UserInputService.InputBegan:Connect(function(input, gp)
            if not isSessionActive() then return end
            if isWaiting and input.UserInputType == Enum.UserInputType.Keyboard then
                isWaiting = false
                
                if actionId == "flight" and flying then
                    updateFlightState(false, flightStrokeRef, Color3.fromRGB(0, 170, 255))
                end

                for key, callback in pairs(activeBinds) do
                    if callback == onBindTriggered then
                        activeBinds[key] = nil
                    end
                end

                currentAssignedKey = input.KeyCode
                activeBinds[currentAssignedKey] = onBindTriggered

                local shortName = input.KeyCode.Name:sub(1, 3)
                lbl.Text = shortName
                stroke.Color = strokeColor
                return
            end
        end))

        return btn, stroke
    end

    local function createSoonButton(strokeColor)
        local btn = Instance.new("Frame")
        btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        btn.LayoutOrder = getNextOrder()
        btn.Parent = gridHolder

        local cornerBtn = Instance.new("UICorner")
        cornerBtn.CornerRadius = UDim.new(0, 6)
        cornerBtn.Parent = btn

        local grad = Instance.new("UIGradient")
        grad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 30, 30)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 15, 15))
        })
        grad.Rotation = 90
        grad.Parent = btn

        local stroke = Instance.new("UIStroke")
        stroke.Color = strokeColor
        stroke.Thickness = 1.1
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
        stroke.Parent = btn

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = "SOON"
        lbl.TextColor3 = Color3.fromRGB(120, 120, 120)
        lbl.TextSize = 9
        lbl.Font = Enum.Font.GothamBold
        lbl.Parent = btn

        return btn, stroke
    end

    local function toggleNoclip(strokeObj)
        _G.NoClipEnabled = not _G.NoClipEnabled
        env.NoClipEnabled = _G.NoClipEnabled
        if _G.NoClipEnabled then
            if strokeObj then
                TweenService:Create(strokeObj, TweenInfo.new(0.2), {Thickness = 2.5, Color = Color3.fromRGB(255, 255, 255)}):Play()
            end
            noclipConnection = trackConnection(RunService.Stepped:Connect(function()
                if not isSessionActive() then return end
                local char = player.Character
                if char then
                    for _, part in ipairs(char:GetDescendants()) do
                        if part:IsA("BasePart") then
                            part.CanCollide = false
                        end
                    end
                end
            end))
        else
            if strokeObj then
                TweenService:Create(strokeObj, TweenInfo.new(0.2), {Thickness = 1.1, Color = Color3.fromRGB(50, 180, 80)}):Play()
            end
            if noclipConnection then
                noclipConnection:Disconnect()
                noclipConnection = nil
            end
            
            local char = player.Character
            if char then
                for _, part in ipairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then
                        if part.Name == "UpperTorso" or part.Name == "LowerTorso" or part.Name == "Torso" then
                            part.CanCollide = true
                        else
                            part.CanCollide = false
                        end
                    end
                end
            end
        end
    end

    trackConnection(UserInputService.InputBegan:Connect(function(input, gp)
        if not isSessionActive() then return end
        if not gp and activeBinds[input.KeyCode] then
            activeBinds[input.KeyCode]()
        end
    end))

    flightStrokeRef = select(2, createActionEmoji("✈️", Color3.fromRGB(0, 170, 255), Color3.fromRGB(0, 170, 255), function(_, stroke) 
        updateFlightState(not flying, stroke, Color3.fromRGB(0, 170, 255))
        flightStrokeRef = stroke
    end))
    
    createActionBindButton("flight", Color3.fromRGB(0, 170, 255), Color3.fromRGB(0, 170, 255), function()
        updateFlightState(not flying, flightStrokeRef, Color3.fromRGB(0, 170, 255))
    end)

    noclipStrokeRef = select(2, createActionEmoji("🌀", Color3.fromRGB(50, 180, 80), Color3.fromRGB(50, 180, 80), function(_, stroke)
        toggleNoclip(stroke)
        noclipStrokeRef = stroke
    end))
    
    createActionBindButton("noclip", Color3.fromRGB(50, 180, 80), Color3.fromRGB(50, 180, 80), function()
        toggleNoclip(noclipStrokeRef)
    end)

    createSoonButton(Color3.fromRGB(70, 70, 70))
    createSoonButton(Color3.fromRGB(70, 70, 70))
    createSoonButton(Color3.fromRGB(70, 70, 70))
    createSoonButton(Color3.fromRGB(70, 70, 70))

    local bottomActions = Instance.new("Frame")
    bottomActions.Size = UDim2.new(1, 0, 0, 28)
    bottomActions.Position = UDim2.new(0, 0, 1, -28)
    bottomActions.BackgroundTransparency = 1
    bottomActions.Parent = rightCol

    local function createBottomButton(textKey, posXScale, strokeColor, onClick)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0.48, 0, 1, 0)
        btn.Position = UDim2.new(posXScale, 0, 0, 0)
        btn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        btn.Text = langDict[currentLang][textKey]
        btn.TextColor3 = Color3.fromRGB(220, 220, 220)
        btn.TextSize = 10
        btn.Font = Enum.Font.GothamBold
        btn.TextWrapped = true
        btn.Parent = bottomActions

        local cornerBtn = Instance.new("UICorner")
        cornerBtn.CornerRadius = UDim.new(0, 6)
        cornerBtn.Parent = btn

        local stroke = Instance.new("UIStroke")
        stroke.Color = strokeColor
        stroke.Thickness = 1.1
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
        stroke.Parent = btn

        btn.MouseButton1Click:Connect(function()
            if onClick then onClick() end
        end)

        return btn, function()
            btn.Text = langDict[currentLang][textKey]
        end
    end

    local _, refreshRejoinText = createBottomButton("rejoin", 0, Color3.fromRGB(200, 50, 50), function()
        local ts = game:GetService("TeleportService")
        ts:TeleportToPlaceInstance(game.PlaceId, game.JobId, player)
    end)

    local _, refreshSmallServerText = createBottomButton("smallServer", 0.52, Color3.fromRGB(180, 130, 30), function()
        task.spawn(function()
            local success, result = pcall(function()
                local url = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"
                return HttpService:JSONDecode(game:HttpGet(url))
            end)

            if success and result and result.data then
                for _, server in ipairs(result.data) do
                    if server.playing and server.maxPlayers and server.playing < server.maxPlayers and server.id ~= game.JobId then
                        TeleportService:TeleportToPlaceInstance(game.PlaceId, server.id, player)
                        break
                    end
                end
            else
                TeleportService:Teleport(game.PlaceId, player)
            end
        end)
    end)

    local function refreshWideMenuLang()
        propTitle.Text = langDict[currentLang].playerProps
        actTitle.Text = langDict[currentLang].playerActions
        for _, fn in ipairs(sliderUpdaters) do
            fn()
        end
        refreshRejoinText()
        refreshSmallServerText()
    end

    return menu, stroke, refreshWideMenuLang
end

-- [ЦЕНТРАЛЬНОЕ МОДАЛЬНОЕ ОКНО СО ВКЛАДКАМИ]
local getModalTargetSize = function() return UDim2.new(0, 640, 0, 430) end
local applySidebarVisualState = nil

local function createCenterModal()
    local isSidebarExpanded = false

    getModalTargetSize = function()
        return isSidebarExpanded and UDim2.new(0, 700, 0, 430) or UDim2.new(0, 640, 0, 430)
    end

    local modal = Instance.new("Frame")
    modal.Name = "CenterModal"
    modal.Size = UDim2.new(0, 0, 0, 0)
    modal.Position = UDim2.new(0.5, 0, 0.5, 0)
    modal.AnchorPoint = Vector2.new(0.5, 0.5)
    modal.BackgroundColor3 = Color3.fromRGB(12, 16, 27)
    modal.BorderSizePixel = 0
    modal.ClipsDescendants = true
    modal.Visible = false
    modal.Active = true
    modal.Parent = ScreenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 16)
    corner.Parent = modal

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(45, 45, 45)
    stroke.Thickness = 1.6
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    stroke.Parent = modal

    local shellGradient = Instance.new("UIGradient")
    shellGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 170, 65)),
        ColorSequenceKeypoint.new(0.48, Color3.fromRGB(255, 75, 25)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(115, 30, 12))
    })
    shellGradient.Rotation = 0
    shellGradient.Parent = stroke

    local topBar = Instance.new("Frame")
    topBar.Size = UDim2.new(1, 0, 0, 48)
    topBar.BackgroundColor3 = Color3.fromRGB(38, 16, 9)
    topBar.BackgroundTransparency = 0.08
    topBar.Parent = modal

    local topBarCorner = Instance.new("UICorner")
    topBarCorner.CornerRadius = UDim.new(0, 14)
    topBarCorner.Parent = topBar

    local topAccent = Instance.new("Frame")
    topAccent.Name = "FireAccent"
    topAccent.Size = UDim2.new(1, -28, 0, 2)
    topAccent.Position = UDim2.new(0, 14, 1, -2)
    topAccent.BorderSizePixel = 0
    topAccent.BackgroundColor3 = Color3.fromRGB(255, 105, 30)
    topAccent.Parent = topBar
    local topAccentGradient = Instance.new("UIGradient")
    topAccentGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 190, 75)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 70, 20)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 190, 75))
    })
    topAccentGradient.Parent = topAccent

    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(1, -105, 1, 0)
    titleLabel.Position = UDim2.new(0, 16, 0, 0)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = "LANDHUB  /  CONTROL CENTER"
    titleLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
    titleLabel.TextSize = 15
    titleLabel.Font = Enum.Font.GothamBlack
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Parent = topBar

    local versionLabel = Instance.new("TextLabel")
    versionLabel.Size = UDim2.new(0, 64, 1, 0)
    versionLabel.Position = UDim2.new(1, -78, 0, 1)
    versionLabel.BackgroundTransparency = 1
    versionLabel.Text = "v2.6 FIRE"
    versionLabel.TextColor3 = Color3.fromRGB(145, 145, 145)
    versionLabel.TextSize = 12
    versionLabel.Font = Enum.Font.GothamBold
    versionLabel.TextXAlignment = Enum.TextXAlignment.Right
    versionLabel.Parent = topBar

    local divider = Instance.new("Frame")
    divider.Size = UDim2.new(1, -32, 0, 2)
    divider.Position = UDim2.new(0, 16, 0, 48)
    divider.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    divider.BorderSizePixel = 0
    divider.Parent = modal

    local dividerGrad = Instance.new("UIGradient")
    dividerGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(165, 65, 255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(115, 35, 215)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(165, 65, 255))
    })
    dividerGrad.Enabled = false
    dividerGrad.Parent = divider

    local sideMenu = Instance.new("Frame")
    sideMenu.Name = "SideMenu"
    sideMenu.Size = UDim2.new(0, 42, 1, -66)
    sideMenu.Position = UDim2.new(0, 16, 0, 60)
    sideMenu.BackgroundColor3 = Color3.fromRGB(31, 14, 9)
    sideMenu.BackgroundTransparency = 0.12
    sideMenu.ClipsDescendants = true
    sideMenu.Parent = modal
    local sideCorner = Instance.new("UICorner")
    sideCorner.CornerRadius = UDim.new(0, 12)
    sideCorner.Parent = sideMenu
    local sideStroke = Instance.new("UIStroke")
    sideStroke.Color = Color3.fromRGB(105, 42, 20)
    sideStroke.Thickness = 1
    sideStroke.Parent = sideMenu

    local sideLayout = Instance.new("UIListLayout")
    sideLayout.FillDirection = Enum.FillDirection.Vertical
    sideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
    sideLayout.VerticalAlignment = Enum.VerticalAlignment.Top
    sideLayout.Padding = UDim.new(0, 8)
    sideLayout.Parent = sideMenu
    local sidePadding = Instance.new("UIPadding")
    sidePadding.PaddingTop = UDim.new(0, 8)
    sidePadding.PaddingLeft = UDim.new(0, 5)
    sidePadding.PaddingRight = UDim.new(0, 5)
    sidePadding.Parent = sideMenu

    local contentContainer = Instance.new("Frame")
    contentContainer.Name = "ContentContainer"
    contentContainer.Size = UDim2.new(1, -82, 1, -66)
    contentContainer.Position = UDim2.new(0, 70, 0, 60)
    contentContainer.BackgroundTransparency = 1
    contentContainer.Parent = modal

    local tabs = {}
    local activeTabName = "Info"

    local function createTabContent(name)
        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(1, 0, 1, 0)
        frame.BackgroundTransparency = 1
        frame.BorderSizePixel = 0
        frame.Visible = false
        frame.Parent = contentContainer
        
        tabs[name] = frame
        return frame
    end

    local tabInfo = createTabContent("Info")
    local infoText = Instance.new("TextLabel")
    infoText.Size = UDim2.new(1, 0, 1, 0)
    infoText.Position = UDim2.new(0, 0, 0, 0)
    infoText.BackgroundTransparency = 1
    infoText.Text = langDict[currentLang].welcome
    infoText.TextColor3 = Color3.fromRGB(200, 200, 200)
    infoText.TextSize = 13
    infoText.Font = Enum.Font.GothamMedium
    infoText.TextWrapped = true
    infoText.TextXAlignment = Enum.TextXAlignment.Left
    infoText.TextYAlignment = Enum.TextYAlignment.Top
    infoText.Parent = tabInfo

    local tabFarm = createTabContent("Farm")
    local farmScroll = Instance.new("ScrollingFrame")
    farmScroll.Size = UDim2.new(1, 0, 1, 0)
    farmScroll.BackgroundTransparency = 1
    farmScroll.BorderSizePixel = 0
    farmScroll.ScrollBarThickness = 4
    farmScroll.ScrollingDirection = Enum.ScrollingDirection.Y
    farmScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    farmScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    farmScroll.Parent = tabFarm

    local farmList = Instance.new("UIListLayout")
    farmList.FillDirection = Enum.FillDirection.Vertical
    farmList.SortOrder = Enum.SortOrder.LayoutOrder
    farmList.Padding = UDim.new(0, 8)
    farmList.Parent = farmScroll

    local farmPad = Instance.new("UIPadding")
    farmPad.PaddingBottom = UDim.new(0, 10)
    farmPad.Parent = farmScroll
    
    local farmOrder = 0
    local function nextFarmOrder()
        farmOrder += 1
        return farmOrder
    end

    local toggleRefs = {}

    local function createToggle(parent, titleKey, callback, initialState, customOrder)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, -4, 0, 42)
        btn.BackgroundColor3 = Color3.fromRGB(34, 17, 11)
        btn.Text = ""
        btn.AutoButtonColor = false
        btn.LayoutOrder = customOrder or nextFarmOrder()
        btn.Parent = parent

        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, 9)
        c.Parent = btn

        local s = Instance.new("UIStroke")
        s.Color = Color3.fromRGB(100, 43, 22)
        s.Thickness = 1
        s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        s.Parent = btn

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, -88, 1, 0)
        lbl.Position = UDim2.new(0, 14, 0, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = langDict[currentLang][titleKey] or titleKey
        lbl.TextColor3 = Color3.fromRGB(220, 230, 245)
        lbl.TextSize = 12
        lbl.Font = Enum.Font.GothamSemibold
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.Parent = btn

        local track = Instance.new("Frame")
        track.Name = "SwitchTrack"
        track.Size = UDim2.new(0, 42, 0, 23)
        track.Position = UDim2.new(1, -56, 0.5, -11)
        track.BackgroundColor3 = Color3.fromRGB(53, 63, 80)
        track.BorderSizePixel = 0
        track.Parent = btn
        local trackCorner = Instance.new("UICorner")
        trackCorner.CornerRadius = UDim.new(1, 0)
        trackCorner.Parent = track

        local knob = Instance.new("Frame")
        knob.Name = "SwitchKnob"
        knob.Size = UDim2.new(0, 17, 0, 17)
        knob.Position = UDim2.new(0, 3, 0.5, -8)
        knob.BackgroundColor3 = Color3.fromRGB(235, 240, 248)
        knob.BorderSizePixel = 0
        knob.Parent = track
        local knobCorner = Instance.new("UICorner")
        knobCorner.CornerRadius = UDim.new(1, 0)
        knobCorner.Parent = knob

        local state = initialState == true
        local function applyVisualState(isOn, instant)
            local pal = getThemePalette(currentTheme)
            local dur = instant and 0 or 0.16
            local trackColor = isOn and (pal.accentFill or pal.mainStroke or Color3.fromRGB(255, 120, 35))
                or Color3.fromRGB(70, 43, 32)
            local knobPos = isOn and UDim2.new(1, -20, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
            TweenService:Create(btn, TweenInfo.new(dur), {
                BackgroundColor3 = isOn and pal.activeBg or pal.offBg
            }):Play()
            TweenService:Create(s, TweenInfo.new(dur), {
                Color = isOn and trackColor or pal.offStroke,
                Thickness = isOn and 1.4 or 1
            }):Play()
            TweenService:Create(track, TweenInfo.new(dur), {BackgroundColor3 = trackColor}):Play()
            TweenService:Create(knob, TweenInfo.new(dur, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Position = knobPos
            }):Play()
            lbl.TextColor3 = isOn and Color3.fromRGB(255, 238, 220) or Color3.fromRGB(205, 185, 174)
        end

        applyVisualState(state, true)
        btn.MouseButton1Click:Connect(function()
            state = not state
            applyVisualState(state, false)
            if callback then callback(state, lbl) end
        end)

        table.insert(toggleRefs, {
            Button = btn,
            Stroke = s,
            Label = lbl,
            TitleKey = titleKey,
            GetState = function() return state end,
            RefreshVisual = function() applyVisualState(state, true) end
        })
        return btn, s, lbl
    end

    createToggle(farmScroll, "autoFarm", function(v)
        autoFarmTurn = v
        env.AutoFarmTurn = v
        if not v then
            waitingForFarm = false
            isAggroed = false
        end
    end)

    createToggle(farmScroll, "autoItemFarm", function(_)
    end)

    createToggle(farmScroll, "autoAttack", function(v)
        autoAttackTurn = v
        env.AutoAttackTurn = v
    end)

    createToggle(farmScroll, "autoReady", function(v)
        autoReadyTurn = v
        env.AutoReadyTurn = v
        readyGoalPos = nil
        readySawVoteScreen = false
        readyTeleportedForVote = false
        if v then
            cachedReadyZone = nil
            stepAutoReadyWalk()
        end
    end)

    createToggle(farmScroll, "autoSkipHeli", function(v)
        autoSkipHeliTurn = v
        refreshGuiWatchers()
    end)

    createToggle(farmScroll, "autoContinue", function(v)
        autoContinueTurn = v
        refreshGuiWatchers()
    end)

    createToggle(farmScroll, "prioritizeStrong", function(v)
    prioritizeStrongEnemies = v
end, true)


    -- [РАСКРЫВАЕМЫЙ БЛОК AUTO KEY / АВТО КНОПКА ПРЯМО ПОД КНОПКОЙ ВНУТРИ FARM]
    local keysExpandOrder = nextFarmOrder()
    local keysDrawerOrder = nextFarmOrder()

    local keysDropdownOpen = false
    local keysExpandBtn = Instance.new("TextButton")
    keysExpandBtn.Size = UDim2.new(1, 0, 0, 32)
    keysExpandBtn.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
    keysExpandBtn.Text = ""
    keysExpandBtn.AutoButtonColor = false
    keysExpandBtn.LayoutOrder = keysExpandOrder
    keysExpandBtn.Parent = farmScroll

    local keysExpandCorner = Instance.new("UICorner")
    keysExpandCorner.CornerRadius = UDim.new(0, 6)
    keysExpandCorner.Parent = keysExpandBtn

    local keysExpandStroke = Instance.new("UIStroke")
    keysExpandStroke.Color = Color3.fromRGB(40, 40, 40)
    keysExpandStroke.Thickness = 1.1
    keysExpandStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    keysExpandStroke.Parent = keysExpandBtn

    local keysExpandLbl = Instance.new("TextLabel")
    keysExpandLbl.Size = UDim2.new(1, -36, 1, 0)
    keysExpandLbl.Position = UDim2.new(0, 12, 0, 0)
    keysExpandLbl.BackgroundTransparency = 1
    keysExpandLbl.Text = langDict[currentLang].autoKey
    keysExpandLbl.TextColor3 = Color3.fromRGB(200, 200, 200)
    keysExpandLbl.TextSize = 12
    keysExpandLbl.Font = Enum.Font.GothamMedium
    keysExpandLbl.TextXAlignment = Enum.TextXAlignment.Left
    keysExpandLbl.Parent = keysExpandBtn

    local keysArrowLbl = Instance.new("TextLabel")
    keysArrowLbl.Size = UDim2.new(0, 24, 1, 0)
    keysArrowLbl.Position = UDim2.new(1, -28, 0, 0)
    keysArrowLbl.BackgroundTransparency = 1
    keysArrowLbl.Text = "▼"
    keysArrowLbl.TextColor3 = Color3.fromRGB(160, 160, 160)
    keysArrowLbl.TextSize = 10
    keysArrowLbl.Font = Enum.Font.GothamBold
    keysArrowLbl.Parent = keysExpandBtn

    local keysDrawer = Instance.new("Frame")
    keysDrawer.Size = UDim2.new(1, 0, 0, 0)
    keysDrawer.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    keysDrawer.BorderSizePixel = 0
    keysDrawer.ClipsDescendants = true
    keysDrawer.Visible = false
    keysDrawer.LayoutOrder = keysDrawerOrder
    keysDrawer.Parent = farmScroll

    local keysDrawerCorner = Instance.new("UICorner")
    keysDrawerCorner.CornerRadius = UDim.new(0, 6)
    keysDrawerCorner.Parent = keysDrawer

    local keysDrawerStroke = Instance.new("UIStroke")
    keysDrawerStroke.Color = Color3.fromRGB(36, 36, 36)
    keysDrawerStroke.Thickness = 1
    keysDrawerStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    keysDrawerStroke.Parent = keysDrawer

    local keysDrawerPad = Instance.new("UIPadding")
    keysDrawerPad.PaddingTop = UDim.new(0, 8)
    keysDrawerPad.PaddingBottom = UDim.new(0, 8)
    keysDrawerPad.PaddingLeft = UDim.new(0, 8)
    keysDrawerPad.PaddingRight = UDim.new(0, 8)
    keysDrawerPad.Parent = keysDrawer

    local keysDrawerList = Instance.new("UIListLayout")
    keysDrawerList.FillDirection = Enum.FillDirection.Vertical
    keysDrawerList.SortOrder = Enum.SortOrder.LayoutOrder
    keysDrawerList.Padding = UDim.new(0, 6)
    keysDrawerList.Parent = keysDrawer

    local drawerExpandedHeight = 32 + (#keyOrder * 78) + (#keyOrder * 6) + 16

    local function refreshKeysExpandVisual(instant)
        local pal = getThemePalette(currentTheme)
        local dur = instant and 0 or 0.2
        if keysDropdownOpen then
            keysArrowLbl.Text = "▲"
            TweenService:Create(keysExpandBtn, TweenInfo.new(dur), {BackgroundColor3 = pal.activeBg}):Play()
            TweenService:Create(keysExpandStroke, TweenInfo.new(dur), {Thickness = 1.4, Color = pal.activeStroke}):Play()
            TweenService:Create(keysExpandLbl, TweenInfo.new(dur), {TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
        else
            keysArrowLbl.Text = "▼"
            TweenService:Create(keysExpandBtn, TweenInfo.new(dur), {BackgroundColor3 = pal.offBg}):Play()
            TweenService:Create(keysExpandStroke, TweenInfo.new(dur), {Thickness = 1.1, Color = pal.offStroke}):Play()
            TweenService:Create(keysExpandLbl, TweenInfo.new(dur), {TextColor3 = Color3.fromRGB(200, 200, 200)}):Play()
        end
    end

    local masterKeyBtn = Instance.new("TextButton")
    masterKeyBtn.Size = UDim2.new(1, 0, 0, 32)
    masterKeyBtn.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
    masterKeyBtn.Text = ""
    masterKeyBtn.AutoButtonColor = false
    masterKeyBtn.LayoutOrder = 1
    masterKeyBtn.Parent = keysDrawer

    local masterKeyCorner = Instance.new("UICorner")
    masterKeyCorner.CornerRadius = UDim.new(0, 6)
    masterKeyCorner.Parent = masterKeyBtn

    local masterKeyStroke = Instance.new("UIStroke")
    masterKeyStroke.Color = Color3.fromRGB(45, 45, 45)
    masterKeyStroke.Thickness = 1.1
    masterKeyStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    masterKeyStroke.Parent = masterKeyBtn

    local masterKeyLbl = Instance.new("TextLabel")
    masterKeyLbl.Size = UDim2.new(1, -12, 1, 0)
    masterKeyLbl.Position = UDim2.new(0, 12, 0, 0)
    masterKeyLbl.BackgroundTransparency = 1
    masterKeyLbl.Text = langDict[currentLang].autoKeyMasterOff
    masterKeyLbl.TextColor3 = Color3.fromRGB(210, 210, 210)
    masterKeyLbl.TextSize = 12
    masterKeyLbl.Font = Enum.Font.GothamBold
    masterKeyLbl.TextXAlignment = Enum.TextXAlignment.Left
    masterKeyLbl.Parent = masterKeyBtn

    local function updateMasterKeyVisual(isOn)
        local pal = getThemePalette(currentTheme)
        local dict = langDict[currentLang]
        if isOn then
            masterKeyBtn.BackgroundColor3 = Color3.fromRGB(0, 145, 110)
            masterKeyStroke.Color = Color3.fromRGB(40, 220, 165)
            masterKeyLbl.Text = dict.autoKeyMasterOn
            masterKeyLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
        else
            masterKeyBtn.BackgroundColor3 = pal.offBg
            masterKeyStroke.Color = pal.offStroke
            masterKeyLbl.Text = dict.autoKeyMasterOff
            masterKeyLbl.TextColor3 = Color3.fromRGB(210, 210, 210)
        end
    end

    masterKeyBtn.MouseButton1Click:Connect(function()
        autoKeysMasterTurn = not autoKeysMasterTurn
        env.AutoKeysMasterTurn = autoKeysMasterTurn
        if autoKeysMasterTurn then
            local now = os.clock()
            for _, kName in ipairs(keyOrder) do
                keyConfigs[kName].lastPress = now - keyConfigs[kName].delay
            end
        end
        updateMasterKeyVisual(autoKeysMasterTurn)
    end)

    local presetValues = {1, 5, 10, 20, 30}
    local minDelay, maxDelay, stepDelay = 0.1, 30.0, 0.1
    local slotVisualUpdaters = {}

    for idx, kName in ipairs(keyOrder) do
        local cfg = keyConfigs[kName]

        local slotFrame = Instance.new("Frame")
        slotFrame.Size = UDim2.new(1, 0, 0, 78)
        slotFrame.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
        slotFrame.BorderSizePixel = 0
        slotFrame.Active = true
        slotFrame.LayoutOrder = idx + 1
        slotFrame.Parent = keysDrawer

        local slotCorner = Instance.new("UICorner")
        slotCorner.CornerRadius = UDim.new(0, 6)
        slotCorner.Parent = slotFrame

        local slotStroke = Instance.new("UIStroke")
        slotStroke.Color = Color3.fromRGB(38, 38, 38)
        slotStroke.Thickness = 1
        slotStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        slotStroke.Parent = slotFrame

        local kBtn = Instance.new("TextButton")
        kBtn.Size = UDim2.new(1, -12, 0, 22)
        kBtn.Position = UDim2.new(0, 6, 0, 5)
        kBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        kBtn.Text = kName .. " : OFF"
        kBtn.TextColor3 = Color3.fromRGB(205, 205, 205)
        kBtn.TextSize = 11
        kBtn.Font = Enum.Font.GothamBold
        kBtn.AutoButtonColor = false
        kBtn.Parent = slotFrame

        local kBtnCorner = Instance.new("UICorner")
        kBtnCorner.CornerRadius = UDim.new(0, 5)
        kBtnCorner.Parent = kBtn

        local kBtnStroke = Instance.new("UIStroke")
        kBtnStroke.Color = Color3.fromRGB(50, 50, 50)
        kBtnStroke.Thickness = 1
        kBtnStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        kBtnStroke.Parent = kBtn

        local function refreshKeyBtnState()
            local pal = getThemePalette(currentTheme)
            local dict = langDict[currentLang]
            local suffix = cfg.enabled and dict.keyOnSuffix or dict.keyOffSuffix
            if cfg.enabled then
                kBtn.BackgroundColor3 = pal.activeBg
                kBtnStroke.Color = pal.activeStroke
                kBtn.Text = kName .. " : " .. suffix
                kBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            else
                kBtn.BackgroundColor3 = pal.offBg
                kBtnStroke.Color = pal.offStroke
                kBtn.Text = kName .. " : " .. suffix
                kBtn.TextColor3 = Color3.fromRGB(205, 205, 205)
            end
        end

        kBtn.MouseButton1Click:Connect(function()
            cfg.enabled = not cfg.enabled
            if cfg.enabled then
                cfg.lastPress = os.clock() - cfg.delay
            end
            refreshKeyBtnState()
        end)

        local sliderBg = Instance.new("Frame")
        sliderBg.Size = UDim2.new(1, -12, 0, 18)
        sliderBg.Position = UDim2.new(0, 6, 0, 31)
        sliderBg.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
        sliderBg.BorderSizePixel = 0
        sliderBg.Active = true
        sliderBg.Parent = slotFrame

        local sliderBgCorner = Instance.new("UICorner")
        sliderBgCorner.CornerRadius = UDim.new(0, 5)
        sliderBgCorner.Parent = sliderBg

        local sliderBgStroke = Instance.new("UIStroke")
        sliderBgStroke.Color = Color3.fromRGB(42, 42, 42)
        sliderBgStroke.Thickness = 1
        sliderBgStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        sliderBgStroke.Parent = sliderBg

        local sliderFill = Instance.new("Frame")
        sliderFill.BackgroundColor3 = Color3.fromRGB(225, 125, 35)
        sliderFill.BorderSizePixel = 0
        sliderFill.Parent = sliderBg

        local sliderFillCorner = Instance.new("UICorner")
        sliderFillCorner.CornerRadius = UDim.new(0, 5)
        sliderFillCorner.Parent = sliderFill

        local sliderLbl = Instance.new("TextLabel")
        sliderLbl.Size = UDim2.new(1, -12, 1, 0)
        sliderLbl.Position = UDim2.new(0, 6, 0, 0)
        sliderLbl.BackgroundTransparency = 1
        sliderLbl.TextColor3 = Color3.fromRGB(235, 235, 235)
        sliderLbl.TextSize = 10
        sliderLbl.Font = Enum.Font.GothamMedium
        sliderLbl.TextXAlignment = Enum.TextXAlignment.Left
        sliderLbl.ZIndex = 2
        sliderLbl.Parent = sliderBg

        local presetRow = Instance.new("Frame")
        presetRow.Size = UDim2.new(1, -12, 0, 18)
        presetRow.Position = UDim2.new(0, 6, 0, 53)
        presetRow.BackgroundTransparency = 1
        presetRow.Parent = slotFrame

        local presetLayout = Instance.new("UIListLayout")
        presetLayout.FillDirection = Enum.FillDirection.Horizontal
        presetLayout.Padding = UDim.new(0, 4)
        presetLayout.Parent = presetRow

        local presetBtns = {}

        local function setDelayValue(newVal)
            local pal = getThemePalette(currentTheme)
            local snapped = math.clamp(math.floor((newVal / stepDelay) + 0.5) * stepDelay, minDelay, maxDelay)
            cfg.delay = snapped
            local ratio = (snapped - minDelay) / (maxDelay - minDelay)
            sliderFill.Size = UDim2.new(ratio, 0, 1, 0)
            sliderLbl.Text = string.format(langDict[currentLang].delayPrefix, snapped)

            for pVal, pBtn in pairs(presetBtns) do
                if math.abs(snapped - pVal) < 0.01 then
                    pBtn.BackgroundColor3 = pal.accentFill
                    pBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
                else
                    pBtn.BackgroundColor3 = pal.offBg
                    pBtn.TextColor3 = Color3.fromRGB(190, 190, 190)
                end
            end
        end

        for _, pVal in ipairs(presetValues) do
            local pBtn = Instance.new("TextButton")
            pBtn.Size = UDim2.new(0.2, -3.2, 1, 0)
            pBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
            pBtn.Text = tostring(pVal)
            pBtn.TextColor3 = Color3.fromRGB(190, 190, 190)
            pBtn.TextSize = 10
            pBtn.Font = Enum.Font.GothamBold
            pBtn.AutoButtonColor = false
            pBtn.Parent = presetRow

            local pCorner = Instance.new("UICorner")
            pCorner.CornerRadius = UDim.new(0, 4)
            pCorner.Parent = pBtn

            presetBtns[pVal] = pBtn

            pBtn.MouseButton1Click:Connect(function()
                setDelayValue(pVal)
            end)
        end

        setDelayValue(cfg.delay)

        table.insert(slotVisualUpdaters, function()
            local pal = getThemePalette(currentTheme)
            slotFrame.BackgroundColor3 = pal.slotBg
            slotStroke.Color = pal.slotStroke
            sliderBg.BackgroundColor3 = pal.sliderBg
            sliderFill.BackgroundColor3 = pal.accentFill
            refreshKeyBtnState()
            setDelayValue(cfg.delay)
        end)

        local draggingDelay = false
        local function applyDelayFromInput(input)
            if sliderBg.AbsoluteSize.X <= 0 then return end
            local rel = math.clamp((input.Position.X - sliderBg.AbsolutePosition.X) / sliderBg.AbsoluteSize.X, 0, 1)
            local rawVal = minDelay + (maxDelay - minDelay) * rel
            setDelayValue(rawVal)
        end

        sliderBg.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                draggingDelay = true
                sliderDraggingActive = true
                applyDelayFromInput(input)
            end
        end)

        trackConnection(UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                if draggingDelay then
                    draggingDelay = false
                    sliderDraggingActive = false
                end
            end
        end))

        trackConnection(UserInputService.InputChanged:Connect(function(input)
            if draggingDelay and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                applyDelayFromInput(input)
            end
        end))
    end

    keysExpandBtn.MouseButton1Click:Connect(function()
        keysDropdownOpen = not keysDropdownOpen
        refreshKeysExpandVisual(false)
        if keysDropdownOpen then
            keysDrawer.Visible = true
            TweenService:Create(keysDrawer, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.new(1, 0, 0, drawerExpandedHeight)
            }):Play()
        else
            local closeTween = TweenService:Create(keysDrawer, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Size = UDim2.new(1, 0, 0, 0)
            })
            closeTween:Play()
            closeTween.Completed:Connect(function()
                if not keysDropdownOpen then
                    keysDrawer.Visible = false
                end
            end)
        end
    end)

    local tabVisuals = createTabContent("Visuals")
    local visualsScroll = Instance.new("ScrollingFrame")
    visualsScroll.Size = UDim2.new(1, 0, 1, 0)
    visualsScroll.BackgroundTransparency = 1
    visualsScroll.BorderSizePixel = 0
    visualsScroll.ScrollBarThickness = 4
    visualsScroll.CanvasSize = UDim2.new(0, 0, 0, 120)
    visualsScroll.Parent = tabVisuals

    local visualsList = Instance.new("UIListLayout")
    visualsList.FillDirection = Enum.FillDirection.Vertical
    visualsList.Padding = UDim.new(0, 6)
    visualsList.Parent = visualsScroll
    
    createToggle(visualsScroll, "playerEsp", function(v)
        othersEspActive = v
        env.OthersEspActive = v
        updateOthersEsp()
    end)

    createToggle(visualsScroll, "mobEsp", function(v)
        mobEspActive = v
        env.MobEspActive = v
        refreshMobEsp()
    end)

    createToggle(visualsScroll, "meEsp", function(v)
        env.MeEspActive = v
        updateMeEsp(v)
    end)

    -- [ВКЛАДКА VOTING / ВЫБОР РЕЖИМОВ]
    local tabVoting = createTabContent("Voting")
    
    local voteToggleBtn, _, voteToggleLbl = createToggle(tabVoting, "autoVoteOff", function(v, lblObj)
        autoVoteTurn = v
        env.AutoVoteTurn = v
        local targetLbl = lblObj or voteToggleLbl
        if targetLbl then
            targetLbl.Text = autoVoteTurn and langDict[currentLang].autoVoteOn or langDict[currentLang].autoVoteOff
        end
    end)
    voteToggleBtn.Size = UDim2.new(1, 0, 0, 32)
    voteToggleBtn.Position = UDim2.new(0, 0, 0, 0)

    local modesCollapseBtn = Instance.new("TextButton")
    modesCollapseBtn.Size = UDim2.new(1, 0, 0, 30)
    modesCollapseBtn.Position = UDim2.new(0, 0, 0, 40)
    modesCollapseBtn.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
    modesCollapseBtn.Text = "Режимы голосования  ▼"
    modesCollapseBtn.TextColor3 = Color3.fromRGB(220, 220, 220)
    modesCollapseBtn.TextSize = 11
    modesCollapseBtn.Font = Enum.Font.GothamBold
    modesCollapseBtn.AutoButtonColor = false
    modesCollapseBtn.Parent = tabVoting
    local modesCollapseCorner = Instance.new("UICorner")
    modesCollapseCorner.CornerRadius = UDim.new(0, 6)
    modesCollapseCorner.Parent = modesCollapseBtn
    local modesCollapseStroke = Instance.new("UIStroke")
    modesCollapseStroke.Color = Color3.fromRGB(55, 55, 55)
    modesCollapseStroke.Parent = modesCollapseBtn

    local modesExpanded = true
    local modesScroll = Instance.new("ScrollingFrame")
    modesScroll.Size = UDim2.new(1, 0, 1, -78)
    modesScroll.Position = UDim2.new(0, 0, 0, 78)
    modesScroll.BackgroundTransparency = 1
    modesScroll.BorderSizePixel = 0
    modesScroll.ScrollBarThickness = 4
    modesScroll.CanvasSize = UDim2.new(0, 0, 0, #voteModesList * 36)
    modesScroll.Parent = tabVoting

    modesCollapseBtn.MouseButton1Click:Connect(function()
        modesExpanded = not modesExpanded
        if modesExpanded then
            modesCollapseBtn.Text = "Режимы голосования  ▼"
            modesScroll.Visible = true
            modesScroll.Size = UDim2.new(1, 0, 1, -78)
        else
            modesCollapseBtn.Text = "Режимы голосования  ▲"
            modesScroll.Visible = false
            modesScroll.Size = UDim2.new(1, 0, 0, 0)
        end
    end)

    local modesListLayout = Instance.new("UIListLayout")
    modesListLayout.FillDirection = Enum.FillDirection.Vertical
    modesListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    modesListLayout.Padding = UDim.new(0, 6)
    modesListLayout.Parent = modesScroll

    local voteButtonsMap = {}

    local function refreshVoteButtonsVisual()
        local pal = getThemePalette(currentTheme)
        for mName, data in pairs(voteButtonsMap) do
            local isSel = (mName == selectedVoteMode)
            data.Button.BackgroundColor3 = isSel and pal.activeBg or pal.offBg
            data.Button.TextColor3 = isSel and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(200, 200, 200)
            data.Stroke.Color = isSel and pal.activeStroke or pal.offStroke
        end
    end

    for i, mode in ipairs(voteModesList) do
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(1, 0, 0, 30)
        b.BackgroundColor3 = (selectedVoteMode == mode) and Color3.fromRGB(0, 120, 215) or Color3.fromRGB(22, 22, 22)
        b.Text = "🗳️ " .. mode
        b.TextColor3 = (selectedVoteMode == mode) and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(200, 200, 200)
        b.Font = Enum.Font.GothamMedium
        b.TextSize = 12
        b.TextXAlignment = Enum.TextXAlignment.Left
        b.LayoutOrder = i
        b.Parent = modesScroll

        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, 6)
        c.Parent = b

        local s = Instance.new("UIStroke")
        s.Color = (selectedVoteMode == mode) and Color3.fromRGB(50, 200, 255) or Color3.fromRGB(40, 40, 40)
        s.Thickness = 1.1
        s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        s.Parent = b

        voteButtonsMap[mode] = {Button = b, Stroke = s}

        b.MouseButton1Click:Connect(function()
            selectedVoteMode = mode
            refreshVoteButtonsVisual()
        end)
    end

    -- [ВКЛАДКА SETTINGS: ВЫПАДАЮЩИЕ МЕНЮ ТЕМЫ И ЯЗЫКА]
    local tabSettings = createTabContent("Settings")
    local settingsScroll = Instance.new("ScrollingFrame")
    settingsScroll.Size = UDim2.new(1, 0, 1, 0)
    settingsScroll.BackgroundTransparency = 1
    settingsScroll.BorderSizePixel = 0
    settingsScroll.ScrollBarThickness = 4
    settingsScroll.ScrollingDirection = Enum.ScrollingDirection.Y
    settingsScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    settingsScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    settingsScroll.Parent = tabSettings

    local settingsList = Instance.new("UIListLayout")
    settingsList.FillDirection = Enum.FillDirection.Vertical
    settingsList.SortOrder = Enum.SortOrder.LayoutOrder
    settingsList.Padding = UDim.new(0, 8)
    settingsList.Parent = settingsScroll

    local settingsPad = Instance.new("UIPadding")
    settingsPad.PaddingBottom = UDim.new(0, 12)
    settingsPad.Parent = settingsScroll

    createToggle(settingsScroll, "antiAfk", function(v)
        if v then
            if env.VaisAntiAfkConnection then
                env.VaisAntiAfkConnection:Disconnect()
            end
            local vu = game:GetService("VirtualUser")
            env.VaisAntiAfkConnection = trackConnection(player.Idled:Connect(function()
                if not isSessionActive() then return end
                vu:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                task.wait(1)
                vu:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
            end))
        else
            if env.VaisAntiAfkConnection then
                env.VaisAntiAfkConnection:Disconnect()
                env.VaisAntiAfkConnection = nil
            end
        end
    end, false, 1)

       createToggle(settingsScroll, "AntiLag", function(v)
        antiLagEnabled = v
        env.AntiLagEnabled = v
        refreshAntiLagState()
    end, false, 3)

    createToggle(settingsScroll, "RemoveVFX", function(v)
        removeVFXEnabled = v
        env.RemoveVFXEnabled = v
        refreshAntiLagState()
    end, false, 4)

    createToggle(settingsScroll, "GodMode", function(v)
        godModeEnabled = v
        env.GodModeEnabled = v

        if v then
            armSpawnGrace(1.2)

            local char = player.Character
            if char then
                bindHumanoidHealthWatch(char)
            end
        end
    end, false, 2)
  
    -- Adjustable Second Chance HP threshold.
    local thresholdFrame = Instance.new("Frame")
    thresholdFrame.Name = "SecondChanceThreshold"
    thresholdFrame.Size = UDim2.new(1, 0, 0, 58)
    thresholdFrame.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
    thresholdFrame.BorderSizePixel = 0
    thresholdFrame.LayoutOrder = 5
    thresholdFrame.Parent = settingsScroll
    local thresholdCorner = Instance.new("UICorner")
    thresholdCorner.CornerRadius = UDim.new(0, 6)
    thresholdCorner.Parent = thresholdFrame
    local thresholdStroke = Instance.new("UIStroke")
    thresholdStroke.Color = Color3.fromRGB(45, 45, 45)
    thresholdStroke.Parent = thresholdFrame

    local thresholdLabel = Instance.new("TextLabel")
    thresholdLabel.Size = UDim2.new(1, -20, 0, 22)
    thresholdLabel.Position = UDim2.new(0, 10, 0, 4)
    thresholdLabel.BackgroundTransparency = 1
    thresholdLabel.TextColor3 = Color3.fromRGB(230, 230, 230)
    thresholdLabel.TextSize = 11
    thresholdLabel.Font = Enum.Font.GothamMedium
    thresholdLabel.TextXAlignment = Enum.TextXAlignment.Left
    thresholdLabel.Parent = thresholdFrame

    local thresholdTrack = Instance.new("TextButton")
    thresholdTrack.Size = UDim2.new(1, -20, 0, 12)
    thresholdTrack.Position = UDim2.new(0, 10, 0, 34)
    thresholdTrack.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
    thresholdTrack.Text = ""
    thresholdTrack.AutoButtonColor = false
    thresholdTrack.Parent = thresholdFrame
    local thresholdTrackCorner = Instance.new("UICorner")
    thresholdTrackCorner.CornerRadius = UDim.new(1, 0)
    thresholdTrackCorner.Parent = thresholdTrack

    local thresholdFill = Instance.new("Frame")
    thresholdFill.BackgroundColor3 = Color3.fromRGB(0, 190, 170)
    thresholdFill.BorderSizePixel = 0
    thresholdFill.Parent = thresholdTrack
    local thresholdFillCorner = Instance.new("UICorner")
    thresholdFillCorner.CornerRadius = UDim.new(1, 0)
    thresholdFillCorner.Parent = thresholdFill

    local thresholdKnob = Instance.new("Frame")
    thresholdKnob.Size = UDim2.new(0, 14, 0, 14)
    thresholdKnob.AnchorPoint = Vector2.new(0.5, 0.5)
    thresholdKnob.BackgroundColor3 = Color3.fromRGB(245, 245, 245)
    thresholdKnob.BorderSizePixel = 0
    thresholdKnob.Parent = thresholdTrack
    local thresholdKnobCorner = Instance.new("UICorner")
    thresholdKnobCorner.CornerRadius = UDim.new(1, 0)
    thresholdKnobCorner.Parent = thresholdKnob

    local function refreshThresholdLabel()
        thresholdLabel.Text = (currentLang == "ru" and "Порог Second Chance: " or "Second Chance HP threshold: ") .. tostring(secondChanceThreshold) .. "%"
    end
    local function setSecondChanceThresholdFromX(x)
        local width = thresholdTrack.AbsoluteSize.X
        if width <= 0 then return end
        local ratio = math.clamp((x - thresholdTrack.AbsolutePosition.X) / width, 0, 1)
        local value = math.clamp(math.floor((5 + ratio * 85) / 5 + 0.5) * 5, 5, 90)
        secondChanceThreshold = value
        local fillRatio = (value - 5) / 85
        thresholdFill.Size = UDim2.new(fillRatio, 0, 1, 0)
        thresholdKnob.Position = UDim2.new(fillRatio, 0, 0.5, 0)
        refreshThresholdLabel()
    end
    local function refreshThresholdSlider()
        local ratio = (secondChanceThreshold - 5) / 85
        thresholdFill.Size = UDim2.new(ratio, 0, 1, 0)
        thresholdKnob.Position = UDim2.new(ratio, 0, 0.5, 0)
        refreshThresholdLabel()
    end
    local thresholdDragging = false
    thresholdTrack.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            thresholdDragging = true
            sliderDraggingActive = true
            setSecondChanceThresholdFromX(input.Position.X)
        end
    end)
    trackConnection(UserInputService.InputChanged:Connect(function(input)
        if thresholdDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            setSecondChanceThresholdFromX(input.Position.X)
        end
    end))
    trackConnection(UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            thresholdDragging = false
            sliderDraggingActive = false
        end
    end))
    refreshThresholdSlider()

    local function createDropdownMenu(optionsList, getCurrentId, getOptionLabel, getHeaderLabel, onSelectOption, orderIdx)
        local isOpen = false
        local rowHeight = 28
        local expandedHeight = 32 + (#optionsList * (rowHeight + 4)) + 10

        local container = Instance.new("Frame")
        container.Size = UDim2.new(1, 0, 0, 32)
        container.BackgroundTransparency = 1
        container.ClipsDescendants = false
        container.LayoutOrder = orderIdx
        container.Parent = settingsScroll

        local headerBtn = Instance.new("TextButton")
        headerBtn.Size = UDim2.new(1, 0, 0, 32)
        headerBtn.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
        headerBtn.Text = ""
        headerBtn.AutoButtonColor = false
        headerBtn.Parent = container

        local hCorner = Instance.new("UICorner")
        hCorner.CornerRadius = UDim.new(0, 6)
        hCorner.Parent = headerBtn

        local hStroke = Instance.new("UIStroke")
        hStroke.Color = Color3.fromRGB(60, 60, 60)
        hStroke.Thickness = 1.1
        hStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        hStroke.Parent = headerBtn

        local hLbl = Instance.new("TextLabel")
        hLbl.Size = UDim2.new(1, -34, 1, 0)
        hLbl.Position = UDim2.new(0, 12, 0, 0)
        hLbl.BackgroundTransparency = 1
        hLbl.Text = ""
        hLbl.TextColor3 = Color3.fromRGB(235, 235, 235)
        hLbl.TextSize = 12
        hLbl.Font = Enum.Font.GothamBold
        hLbl.TextXAlignment = Enum.TextXAlignment.Left
        hLbl.Parent = headerBtn

        local arrowLbl = Instance.new("TextLabel")
        arrowLbl.Size = UDim2.new(0, 24, 1, 0)
        arrowLbl.Position = UDim2.new(1, -28, 0, 0)
        arrowLbl.BackgroundTransparency = 1
        arrowLbl.Text = "▼"
        arrowLbl.TextColor3 = Color3.fromRGB(180, 180, 180)
        arrowLbl.TextSize = 10
        arrowLbl.Font = Enum.Font.GothamBold
        arrowLbl.Parent = headerBtn

        local listFrame = Instance.new("Frame")
        listFrame.Size = UDim2.new(1, 0, 0, 0)
        listFrame.Position = UDim2.new(0, 0, 0, 36)
        listFrame.BackgroundColor3 = Color3.fromRGB(19, 19, 19)
        listFrame.BorderSizePixel = 0
        listFrame.ClipsDescendants = true
        listFrame.Visible = false
        listFrame.ZIndex = 5
        listFrame.Parent = container

        local lCorner = Instance.new("UICorner")
        lCorner.CornerRadius = UDim.new(0, 6)
        lCorner.Parent = listFrame

        local lStroke = Instance.new("UIStroke")
        lStroke.Color = Color3.fromRGB(60, 60, 60)
        lStroke.Thickness = 1
        lStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        lStroke.Parent = listFrame

        local lPad = Instance.new("UIPadding")
        lPad.PaddingTop = UDim.new(0, 5)
        lPad.PaddingBottom = UDim.new(0, 5)
        lPad.PaddingLeft = UDim.new(0, 6)
        lPad.PaddingRight = UDim.new(0, 6)
        lPad.Parent = listFrame

        local lLayout = Instance.new("UIListLayout")
        lLayout.FillDirection = Enum.FillDirection.Vertical
        lLayout.Padding = UDim.new(0, 4)
        lLayout.Parent = listFrame

        local optionButtons = {}

        for _, optId in ipairs(optionsList) do
            local optBtn = Instance.new("TextButton")
            optBtn.Size = UDim2.new(1, 0, 0, rowHeight)
            optBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
            optBtn.Text = ""
            optBtn.TextColor3 = Color3.fromRGB(220, 220, 220)
            optBtn.TextSize = 11
            optBtn.Font = Enum.Font.GothamBold
            optBtn.AutoButtonColor = false
            optBtn.ZIndex = 6
            optBtn.Parent = listFrame

            local oCorner = Instance.new("UICorner")
            oCorner.CornerRadius = UDim.new(0, 5)
            oCorner.Parent = optBtn

            local oStroke = Instance.new("UIStroke")
            oStroke.Color = Color3.fromRGB(50, 50, 50)
            oStroke.Thickness = 1
            oStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            oStroke.Parent = optBtn

            optionButtons[optId] = {Btn = optBtn, Stroke = oStroke}

            optBtn.MouseButton1Click:Connect(function()
                onSelectOption(optId)
                isOpen = false
                arrowLbl.Text = "▼"
                listFrame.Visible = false
                listFrame.Size = UDim2.new(1, 0, 0, 0)
                container.Size = UDim2.new(1, 0, 0, 32)
            end)
        end

        headerBtn.MouseButton1Click:Connect(function()
            isOpen = not isOpen
            if isOpen then
                arrowLbl.Text = "▲"
                listFrame.Visible = true
                container.Size = UDim2.new(1, 0, 0, expandedHeight)
                TweenService:Create(listFrame, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Size = UDim2.new(1, 0, 0, expandedHeight - 36)
                }):Play()
            else
                arrowLbl.Text = "▼"
                container.Size = UDim2.new(1, 0, 0, 32)
                local tw = TweenService:Create(listFrame, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    Size = UDim2.new(1, 0, 0, 0)
                })
                tw:Play()
                tw.Completed:Connect(function()
                    if not isOpen then
                        listFrame.Visible = false
                    end
                end)
            end
        end)

        local function refreshVisual()
            local pal = getThemePalette(currentTheme)
            local activeId = getCurrentId()
            hLbl.Text = getHeaderLabel() .. ": " .. getOptionLabel(activeId)
            headerBtn.BackgroundColor3 = pal.dropdownBg
            hStroke.Color = pal.dropdownStroke
            listFrame.BackgroundColor3 = pal.dropdownListBg
            lStroke.Color = pal.dropdownStroke

            for optId, data in pairs(optionButtons) do
                local isSel = (optId == activeId)
                data.Btn.Text = getOptionLabel(optId)
                data.Btn.BackgroundColor3 = isSel and pal.activeBg or pal.offBg
                data.Btn.TextColor3 = isSel and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(215, 215, 215)
                data.Stroke.Color = isSel and pal.activeStroke or pal.offStroke
            end
        end

        return refreshVisual
    end

    local refreshThemeDropdown = createDropdownMenu(
        {"Fire", "Black", "Purple", "Red", "Green"},
        function() return currentTheme end,
        function(optId) return themeNames[currentLang][optId] or optId end,
        function() return langDict[currentLang].themeLabel end,
        function(optId)
            currentTheme = optId
            if applyThemeAndLang then
                applyThemeAndLang()
            end
        end,
        3
    )

    local refreshLangDropdown = createDropdownMenu(
        {"en", "ru"},
        function() return currentLang end,
        function(optId) return langNames[currentLang][optId] or optId end,
        function() return langDict[currentLang].langLabel end,
        function(optId)
            currentLang = optId
            if applyThemeAndLang then
                applyThemeAndLang()
            end
        end,
        4
    )

    local allSideButtons = {}

    local function refreshSideButtonsVisual()
        local pal = getThemePalette(currentTheme)
        for _, item in ipairs(allSideButtons) do
            local isAct = (item.TabName == activeTabName)
            item.Button.BackgroundColor3 = isAct and pal.activeBg or pal.offBg
            item.IconLabel.TextColor3 = isAct and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(190, 190, 190)
            item.TitleLabel.TextColor3 = isAct and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(190, 190, 190)
            item.Stroke.Color = isAct and pal.activeStroke or pal.offStroke
            if item.LabelKey and langDict[currentLang][item.LabelKey] then
                item.TitleLabel.Text = langDict[currentLang][item.LabelKey]
            end
        end
    end

    local function createSideTab(iconSymbol, isHighlighted, targetTabName, labelKey)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 32, 0, 34)
        btn.BackgroundColor3 = isHighlighted and Color3.fromRGB(210, 72, 20) or Color3.fromRGB(39, 18, 12)
        btn.Text = ""
        btn.AutoButtonColor = false
        btn.ClipsDescendants = true
        btn.Parent = sideMenu

        local btnCorner = Instance.new("UICorner")
        btnCorner.CornerRadius = UDim.new(0, 9)
        btnCorner.Parent = btn

        local btnStroke = Instance.new("UIStroke")
        btnStroke.Color = isHighlighted and Color3.fromRGB(50, 200, 255) or Color3.fromRGB(35, 35, 35)
        btnStroke.Thickness = 1.1
        btnStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
        btnStroke.Parent = btn

        local iconLbl = Instance.new("TextLabel")
        iconLbl.Size = UDim2.new(0, 32, 1, 0)
        iconLbl.Position = UDim2.new(0, 0, 0, 0)
        iconLbl.BackgroundTransparency = 1
        iconLbl.Text = iconSymbol
        iconLbl.TextColor3 = isHighlighted and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(190, 190, 190)
        iconLbl.TextSize = 14
        iconLbl.Font = Enum.Font.GothamBold
        iconLbl.Parent = btn

        local titleLbl = Instance.new("TextLabel")
        titleLbl.Size = UDim2.new(0, 95, 1, 0)
        titleLbl.Position = UDim2.new(0, 34, 0, 0)
        titleLbl.BackgroundTransparency = 1
        titleLbl.Text = langDict[currentLang][labelKey] or targetTabName
        titleLbl.TextColor3 = isHighlighted and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(190, 190, 190)
        titleLbl.TextSize = 11
        titleLbl.Font = Enum.Font.GothamBold
        titleLbl.TextXAlignment = Enum.TextXAlignment.Left
        titleLbl.TextTransparency = 1
        titleLbl.Parent = btn

        table.insert(allSideButtons, {
            Button = btn, 
            Stroke = btnStroke, 
            IconLabel = iconLbl, 
            TitleLabel = titleLbl, 
            TabName = targetTabName,
            LabelKey = labelKey
        })

        btn.MouseButton1Click:Connect(function()
            activeTabName = targetTabName
            refreshSideButtonsVisual()
            for name, frame in pairs(tabs) do
                frame.Visible = (name == targetTabName)
            end
        end)

        return btn
    end

    createSideTab("ℹ️", true, "Info", "tabInfo")
    createSideTab("⚔️", false, "Farm", "tabFarm")
    createSideTab("👁️", false, "Visuals", "tabVisuals")
    createSideTab("🗳️", false, "Voting", "tabVoting")
    createSideTab("⚙️", false, "Settings", "tabSettings")

    local expandBtn = Instance.new("TextButton")
    expandBtn.Name = "ExpandButton"
    expandBtn.Size = UDim2.new(0, 32, 0, 32)
    expandBtn.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
    expandBtn.Text = "▶"
    expandBtn.TextColor3 = Color3.fromRGB(150, 150, 150)
    expandBtn.TextSize = 12
    expandBtn.Font = Enum.Font.GothamBold
    expandBtn.AutoButtonColor = false
    expandBtn.Parent = sideMenu

    local expandCorner = Instance.new("UICorner")
    expandCorner.CornerRadius = UDim.new(0, 6)
    expandCorner.Parent = expandBtn

    local expandStroke = Instance.new("UIStroke")
    expandStroke.Color = Color3.fromRGB(35, 35, 35)
    expandStroke.Thickness = 1.1
    expandStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    expandStroke.Parent = expandBtn

    applySidebarVisualState = function(instant)
        local tweenInfo = instant and TweenInfo.new(0) or TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)

        if isSidebarExpanded then
            expandBtn.Text = "◀"
            if modal.Visible then
                TweenService:Create(modal, tweenInfo, {Size = UDim2.new(0, 700, 0, 430)}):Play()
            end
            TweenService:Create(sideMenu, tweenInfo, {Size = UDim2.new(0, 132, 1, -66)}):Play()
            TweenService:Create(contentContainer, tweenInfo, {
                Size = UDim2.new(1, -157, 1, -66),
                Position = UDim2.new(0, 150, 0, 60)
            }):Play()

            for _, item in ipairs(allSideButtons) do
                TweenService:Create(item.Button, tweenInfo, {Size = UDim2.new(1, 0, 0, 32)}):Play()
                TweenService:Create(item.TitleLabel, tweenInfo, {TextTransparency = 0}):Play()
            end
            TweenService:Create(expandBtn, tweenInfo, {Size = UDim2.new(1, 0, 0, 32)}):Play()
        else
            expandBtn.Text = "▶"
            if modal.Visible then
                TweenService:Create(modal, tweenInfo, {Size = UDim2.new(0, 640, 0, 430)}):Play()
            end
            TweenService:Create(sideMenu, tweenInfo, {Size = UDim2.new(0, 42, 1, -66)}):Play()
            TweenService:Create(contentContainer, tweenInfo, {
                Size = UDim2.new(1, -82, 1, -66),
                Position = UDim2.new(0, 70, 0, 60)
            }):Play()

            for _, item in ipairs(allSideButtons) do
                TweenService:Create(item.Button, tweenInfo, {Size = UDim2.new(0, 32, 0, 32)}):Play()
                TweenService:Create(item.TitleLabel, tweenInfo, {TextTransparency = 1}):Play()
            end
            TweenService:Create(expandBtn, tweenInfo, {Size = UDim2.new(0, 32, 0, 32)}):Play()
        end
    end

    expandBtn.MouseButton1Click:Connect(function()
        isSidebarExpanded = not isSidebarExpanded
        applySidebarVisualState(false)
    end)

    tabs["Info"].Visible = true

    local dragging, dragInput, dragStart, startPos

    modal.InputBegan:Connect(function(input)
        if sliderDraggingActive then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = modal.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    modal.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    trackConnection(UserInputService.InputChanged:Connect(function(input)
        if sliderDraggingActive then
            dragging = false
            return
        end
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            modal.AnchorPoint = Vector2.new(0.5, 0.5)
            modal.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end))

    return modal, stroke, {
        divider = divider,
        dividerGrad = dividerGrad,
        sideMenu = sideMenu,
        sideStroke = sideStroke,
        topAccent = topAccent,
        infoText = infoText,
        keysExpandLbl = keysExpandLbl,
        keysDrawer = keysDrawer,
        keysDrawerStroke = keysDrawerStroke,
        refreshKeysExpandVisual = refreshKeysExpandVisual,
        refreshThemeDropdown = refreshThemeDropdown,
        refreshLangDropdown = refreshLangDropdown,
        toggleRefs = toggleRefs,
        voteToggleLbl = voteToggleLbl,
        thresholdLabel = thresholdLabel,
        refreshVoteButtonsVisual = refreshVoteButtonsVisual,
        refreshSideButtonsVisual = refreshSideButtonsVisual,
        slotVisualUpdaters = slotVisualUpdaters,
        updateMasterKeyVisual = updateMasterKeyVisual,
        expandBtn = expandBtn,
        expandStroke = expandStroke
    }
end

local profileMenu, profileStroke, refreshWideMenuLang = createWideMenu()
local folderModal, folderStroke, uiRefs = createCenterModal()

local bottomBarAccentGrad = Instance.new("UIGradient")
bottomBarAccentGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(165, 65, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(115, 35, 215)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(165, 65, 255))
})
bottomBarAccentGrad.Enabled = false
bottomBarAccentGrad.Parent = MainBarStroke

applyThemeAndLang = function()
    local pal = getThemePalette(currentTheme)
    local dict = langDict[currentLang]

    MainBar.BackgroundColor3 = pal.mainBg
    MainBarStroke.Color = pal.mainStroke
    MainBarStroke.Thickness = pal.mainStrokeThick

    bottomBarAccentGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, pal.gradC0),
        ColorSequenceKeypoint.new(0.5, pal.gradC1),
        ColorSequenceKeypoint.new(1, pal.gradC2)
    })
    bottomBarAccentGrad.Enabled = pal.useAccentGrad

    profileMenu.BackgroundColor3 = pal.menuBg
    profileStroke.Color = pal.menuStroke

    folderModal.BackgroundColor3 = pal.modalBg
    folderStroke.Color = pal.modalStroke

    uiRefs.divider.BackgroundColor3 = pal.dividerBg
    uiRefs.sideMenu.BackgroundColor3 = pal.drawerBg
    uiRefs.sideStroke.Color = pal.drawerStroke
    uiRefs.topAccent.BackgroundColor3 = pal.accentFill
    uiRefs.dividerGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, pal.gradC0),
        ColorSequenceKeypoint.new(0.5, pal.gradC1),
        ColorSequenceKeypoint.new(1, pal.gradC2)
    })
    uiRefs.dividerGrad.Enabled = pal.useAccentGrad

    uiRefs.keysDrawer.BackgroundColor3 = pal.drawerBg
    uiRefs.keysDrawerStroke.Color = pal.drawerStroke
    uiRefs.expandBtn.BackgroundColor3 = pal.offBg
    uiRefs.expandStroke.Color = pal.offStroke

    uiRefs.infoText.Text = dict.welcome
    if uiRefs.thresholdLabel then
        uiRefs.thresholdLabel.Text = (currentLang == "ru" and "Порог Second Chance: " or "Second Chance HP threshold: ") .. tostring(secondChanceThreshold) .. "%"
    end
    uiRefs.keysExpandLbl.Text = dict.autoKey
    uiRefs.refreshKeysExpandVisual(true)

    for _, tRef in ipairs(uiRefs.toggleRefs) do
        if tRef.TitleKey == "autoVoteOff" then
            tRef.Label.Text = autoVoteTurn and dict.autoVoteOn or dict.autoVoteOff
        else
            tRef.Label.Text = dict[tRef.TitleKey] or tRef.Label.Text
        end
        tRef.RefreshVisual()
    end

    uiRefs.refreshThemeDropdown()
    uiRefs.refreshLangDropdown()
    uiRefs.refreshVoteButtonsVisual()
    uiRefs.refreshSideButtonsVisual()
    uiRefs.updateMasterKeyVisual(autoKeysMasterTurn)
    for _, fn in ipairs(uiRefs.slotVisualUpdaters) do
        fn()
    end

    if refreshWideMenuLang then
        refreshWideMenuLang()
    end
end

applyThemeAndLang()

local wasProfileOpenedBeforeHide = false
local wasFolderOpenedBeforeHide = false

local function openWideMenu(instant)
    wasProfileOpenedBeforeHide = true
    profileMenu.Visible = true
    if instant then
        profileMenu.Size = UDim2.new(0, 420, 0, 200)
        strokeProfile.Thickness = 2.5
        strokeProfile.Color = Color3.fromRGB(255, 255, 255)
    else
        profileMenu.Size = UDim2.new(0, 420, 0, 0)
        TweenService:Create(strokeProfile, TweenInfo.new(0.2), {Thickness = 2.5, Color = Color3.fromRGB(255, 255, 255)}):Play()
        TweenService:Create(profileMenu, TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Size = UDim2.new(0, 420, 0, 200)}):Play()
    end
end

local function closeWideMenu(instant, keepState)
    if not keepState then
        wasProfileOpenedBeforeHide = false
    end
    if instant then
        profileMenu.Size = UDim2.new(0, 420, 0, 0)
        profileMenu.Visible = false
        strokeProfile.Thickness = 1.2
        strokeProfile.Color = profileBaseColor
    else
        TweenService:Create(strokeProfile, TweenInfo.new(0.2), {Thickness = 1.2, Color = profileBaseColor}):Play()
        TweenService:Create(profileMenu, TweenInfo.new(0.25, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Size = UDim2.new(0, 420, 0, 0)}):Play()
        task.wait(0.25)
        profileMenu.Visible = false
    end
end

local function openCenterModal(instant)
    wasFolderOpenedBeforeHide = true
    folderModal.AnchorPoint = Vector2.new(0.5, 0.5)
    folderModal.Position = UDim2.new(0.5, 0, 0.5, 0)
    folderModal.Visible = true
    if applySidebarVisualState then
        applySidebarVisualState(true)
    end
    local targetSize = getModalTargetSize()
    if instant then
        folderModal.Size = targetSize
        strokeFolder.Thickness = 2.5
        strokeFolder.Color = Color3.fromRGB(255, 255, 255)
    else
        folderModal.Size = UDim2.new(0, 0, 0, 0)
        TweenService:Create(strokeFolder, TweenInfo.new(0.2), {Thickness = 2.5, Color = Color3.fromRGB(255, 255, 255)}):Play()
        TweenService:Create(folderModal, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = targetSize}):Play()
    end
end

local function closeCenterModal(instant, keepState)
    if not keepState then
        wasFolderOpenedBeforeHide = false
    end
    if instant then
        folderModal.Size = UDim2.new(0, 0, 0, 0)
        folderModal.Visible = false
        strokeFolder.Thickness = 1.2
        strokeFolder.Color = folderBaseColor
    else
        TweenService:Create(strokeFolder, TweenInfo.new(0.2), {Thickness = 1.2, Color = folderBaseColor}):Play()
        TweenService:Create(folderModal, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)}):Play()
        task.wait(0.25)
        folderModal.Visible = false
    end
end

btnProfile.MouseButton1Click:Connect(function()
    if profileMenu.Visible then
        closeWideMenu(false, false)
    else
        openWideMenu(false)
    end
end)

btnFolder.MouseButton1Click:Connect(function()
    if folderModal.Visible then
        closeCenterModal(false, false)
    else
        openCenterModal(false)
    end
end)

local function executeToggleAction()
    isPanelHidden = not isPanelHidden
    visPos, hidPos = updatePanelLayout()
    local targetPos = isPanelHidden and hidPos or visPos
    local targetRotation = isPanelHidden and 180 or 0
    local tweenInfo = TweenInfo.new(0.4, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
    
    TweenService:Create(MainBar, tweenInfo, {Position = targetPos}):Play()
    TweenService:Create(ToggleButton, tweenInfo, {Rotation = targetRotation}):Play()
    
    if isPanelHidden then
        if profileMenu.Visible then closeWideMenu(true, true) end
        if folderModal.Visible then closeCenterModal(true, true) end
    else
        task.wait(0.05)
        if wasProfileOpenedBeforeHide then openWideMenu(false) end
        if wasFolderOpenedBeforeHide then openCenterModal(false) end
    end
end

ToggleButton.MouseButton1Click:Connect(executeToggleAction)

BindButton.MouseButton1Click:Connect(function()
    isWaitingForKey = true
    BindButton.Text = "..."
    bindStroke.Color = Color3.fromRGB(255, 200, 50)
    
    task.spawn(function()
        local startTime = tick()
        while isWaitingForKey and (tick() - startTime < 5) do
            task.wait(0.1)
        end
        if isWaitingForKey then
            isWaitingForKey = false
            BindButton.Text = customToggleKey and customToggleKey.Name:sub(1, 3) or "⌨️"
            bindStroke.Color = Color3.fromRGB(60, 60, 60)
        end
    end)
end)

trackConnection(UserInputService.InputBegan:Connect(function(input, gp)
    if not isSessionActive() then return end
    if isWaitingForKey and input.UserInputType == Enum.UserInputType.Keyboard then
        customToggleKey = input.KeyCode
        isWaitingForKey = false
        BindButton.Text = customToggleKey.Name:sub(1, 3)
        bindStroke.Color = Color3.fromRGB(50, 200, 100)
        return
    end
    
    if not gp and customToggleKey and input.KeyCode == customToggleKey then
        executeToggleAction()
    end
end))
