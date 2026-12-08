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
IndicatorStroke.Transparency = 0.3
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

table.insert(allStyledButtons, b)

Instance.new("UICorner", b).CornerRadius = UDim.new(0, 10)
local str = Instance.new("UIStroke", b)
str.Color = Color3.fromRGB(35, 38, 52)
str.Thickness = 1
table.insert(allStyledStrokes, str)

Instance.new("UIPadding", b).PaddingLeft = UDim.new(0, 15)

b.MouseEnter:Connect(function()
TS:Create(str, TweenInfo.new(0.2), {Color = activeThemeCyan}):Play()
if not b:GetAttribute("IsActive") then
TS:Create(b, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(28, 31, 43)}):Play()
end
end)

b.MouseLeave:Connect(function()
TS:Create(str, TweenInfo.new(0.2), {Color = Color3.fromRGB(35, 38, 52)}):Play()
if not b:GetAttribute("IsActive") then
TS:Create(b, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(21, 23, 31)}):Play()
end
end)
return b
end

local AutoBtnSelectorMain = createStyledBtn(farmPage)
AutoBtnSelectorMain.LayoutOrder = 1

local AutoBtnScroll = Instance.new("ScrollingFrame", farmPage)
AutoBtnScroll.Size = UDim2.new(1, -6, 0, 0)
AutoBtnScroll.BackgroundColor3 = Color3.fromRGB(21, 23, 31)
AutoBtnScroll.Visible = false
AutoBtnScroll.ZIndex = 50
AutoBtnScroll.BorderSizePixel = 0
AutoBtnScroll.ScrollBarThickness = 3
AutoBtnScroll.ScrollBarImageColor3 = Color3.fromRGB(0, 180, 255)
AutoBtnScroll.CanvasSize = UDim2.new(0, 0, 0, 500)
AutoBtnScroll.LayoutOrder = 2
table.insert(allScrollFrames, AutoBtnScroll)

Instance.new("UICorner", AutoBtnScroll).CornerRadius = UDim.new(0, 10)
local scrollListLayout = Instance.new("UIListLayout", AutoBtnScroll)
scrollListLayout.Padding = UDim.new(0, 4)

local function createKeyToggle(keyName)
local btn = Instance.new("TextButton", AutoBtnScroll)
btn.Size = UDim2.new(1, -6, 0, 32)
btn.BackgroundColor3 = Color3.fromRGB(28, 31, 43)
btn.TextColor3 = Color3.fromRGB(200, 205, 220)
local L = Langs[CurrentLang] or Langs["English"]
btn.Text = (L.KeyPrefix or "  Клавиша: [") .. keyName:upper() .. "]"
btn.Font = Enum.Font.GothamSemibold
btn.TextSize = 12
btn.TextXAlignment = Enum.TextXAlignment.Left
btn.ZIndex = 51
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

keyButtonsMap[keyName] = btn

local function applyVisual()
btn.BackgroundColor3 = SelectedKeys[keyName] and activeThemeColor or Color3.fromRGB(28, 31, 43)
btn.TextColor3 = SelectedKeys[keyName] and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(200, 205, 220)
end
btn.MouseButton1Click:Connect(function()
SelectedKeys[keyName] = not SelectedKeys[keyName]
applyVisual()
end)
end

for _, k in ipairs({"X", "T", "F", "H", "Y", "G", "v", "B", "Z", "R", "E", "Q", "U", "C"}) do
createKeyToggle(k)
end

local autoBtnOpen = false
AutoBtnSelectorMain.MouseButton1Click:Connect(function()
autoBtnOpen = not autoBtnOpen
if autoBtnOpen then
AutoBtnScroll.Visible = true
TS:Create(AutoBtnScroll, TweenInfo.new(0.2), {Size = UDim2.new(1, -6, 0, 150)}):Play()
else
TS:Create(AutoBtnScroll, TweenInfo.new(0.2), {Size = UDim2.new(1, -6, 0, 0)}):Play()
task.wait(0.2)
if not autoBtnOpen then AutoBtnScroll.Visible = false end
end
end)

local AutoKeyTriggerB = createStyledBtn(farmPage); AutoKeyTriggerB.LayoutOrder = 3
local TpB = createStyledBtn(farmPage); TpB.LayoutOrder = 4
local AtkB = createStyledBtn(farmPage); AtkB.LayoutOrder = 5
local ReadyB = createStyledBtn(farmPage); ReadyB.LayoutOrder = 6

local EspB = createStyledBtn(visualPage); EspB.LayoutOrder = 1
local VoteBtn = createStyledBtn(votePage); VoteBtn.LayoutOrder = 1

-- АНТИ-АФК ТЕПЕРЬ В НАСТРОЙКАХ (внизу кнопок настроек)
local AfkBBtn = createStyledBtn(settingsPage); AfkBBtn.LayoutOrder = 10

local VoteModeContainer = Instance.new("ScrollingFrame", votePage)
VoteModeContainer.Size = UDim2.new(1, -6, 0, 240)
VoteModeContainer.BackgroundTransparency = 1
VoteModeContainer.ScrollBarThickness = 4
VoteModeContainer.ScrollBarImageColor3 = Color3.fromRGB(0, 180, 255)
VoteModeContainer.ZIndex = 8
VoteModeContainer.CanvasSize = UDim2.new(0, 0, 0, 650)
VoteModeContainer.LayoutOrder = 2
table.insert(allScrollFrames, VoteModeContainer)

local voteListLayout = Instance.new("UIListLayout", VoteModeContainer)
voteListLayout.Padding = UDim.new(0, 6)

local voteButtonsMap = {}
local rawVoteModes = {"Normal", "Hard", "VeryHard", "Insane", "Nightmare", "BossRush", "ThunderStorm", "Zombie", "ZombieV2", "Christmas", "Hell", "DarkDimension", "Astro", "AstroV2"}

for _, mode in pairs(rawVoteModes) do
local b = createStyledBtn(VoteModeContainer)
voteButtonsMap[mode] = b
local localizedName = (VoteModesTranslated[mode] and VoteModesTranslated[mode][CurrentLang]) or mode
b.Text = "🗳️ " .. localizedName

b.MouseButton1Click:Connect(function()
SelectedVoteMode = mode
for _, obj in pairs(VoteModeContainer:GetChildren()) do
if obj:IsA("TextButton") then
obj:SetAttribute("IsActive", false)
TS:Create(obj, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(21, 23, 31), TextColor3 = Color3.fromRGB(190, 195, 210)}):Play()
end
end
b:SetAttribute("IsActive", true)
TS:Create(b, TweenInfo.new(0.15), {BackgroundColor3 = activeThemeColor, TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
end)
end

local speedDropdownRef, themeDropdownRef, alphaDropdownRef, langDropdownRef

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
lab.TextColor3 = Color3.fromRGB(190, 195, 210)
lab.Font = Enum.Font.GothamSemibold
lab.TextSize = 13
lab.ZIndex = 9
lab.TextXAlignment = Enum.TextXAlignment.Left
lab.Text = "  " .. titleText

local btn = Instance.new("TextButton", cont)
btn.Size = UDim2.new(0.55, 0, 0, 36)
btn.Position = UDim2.new(0.45, 0, 0, 2)
btn.BackgroundColor3 = Color3.fromRGB(21, 23, 31)
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
btn.Font = Enum.Font.GothamSemibold
btn.TextSize = 13
btn.ZIndex = 50
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
local stroke = Instance.new("UIStroke", btn)
stroke.Color = Color3.fromRGB(35, 38, 52)

local scroll = Instance.new("ScrollingFrame", btn)
scroll.Size = UDim2.new(1, 0, 0, 0)
scroll.Position = UDim2.new(0, 0, 1, 5)
scroll.BackgroundColor3 = Color3.fromRGB(21, 23, 31)
scroll.Visible = false
scroll.ZIndex = 60
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 3
scroll.ScrollBarImageColor3 = Color3.fromRGB(0, 180, 255)
table.insert(allScrollFrames, scroll)
scroll.CanvasSize = UDim2.new(0, 0, 0, #optionsArray * 36)
Instance.new("UICorner", scroll).CornerRadius = UDim.new(0, 8)
Instance.new("UIListLayout", scroll).Padding = UDim.new(0, 4)

for _, optData in ipairs(optionsArray) do
local optBtn = Instance.new("TextButton", scroll)
optBtn.Size = UDim2.new(1, -4, 0, 32)
optBtn.BackgroundColor3 = Color3.fromRGB(28, 31, 43)
optBtn.TextColor3 = Color3.fromRGB(210, 215, 230)
optBtn.Text = optData.name
optBtn.Font = Enum.Font.GothamSemibold
optBtn.TextSize = 12
optBtn.ZIndex = 61
Instance.new("UICorner", optBtn).CornerRadius = UDim.new(0, 6)

optBtn.MouseButton1Click:Connect(function()
TS:Create(scroll, TweenInfo.new(0.2), {Size = UDim2.new(1, 0, 0, 0)}):Play()
task.wait(0.2)
scroll.Visible = false
onSelectCallback(optData)
end)
end

local isOpenDropdown = false
btn.MouseButton1Click:Connect(function()
isOpenDropdown = not isOpenDropdown
if isOpenDropdown then
scroll.Visible = true
local targetH = math.clamp(#optionsArray * 36, 0, 130)
TS:Create(scroll, TweenInfo.new(0.2), {Size = UDim2.new(1, 0, 0, targetH)}):Play()
else
TS:Create(scroll, TweenInfo.new(0.2), {Size = UDim2.new(1, 0, 0, 0)}):Play()
task.wait(0.2)
if not isOpenDropdown then scroll.Visible = false end
end
end)

return {Button = btn, Label = lab}
end

local speedOptions = {}
for i = 10, 100, 10 do table.insert(speedOptions, {name = tostring(i), value = i}) end

local themeOptions = {
{name = "Синяя 🔵", value = "Синяя"},
{name = "Зеленая 🟢", value = "Зеленая"},
{name = "Фиолетовая 🟣", value = "Фиолетовая"}
}

local alphaOptions = {
{name = "1. Непрозрачный", value = 0},
{name = "2. Чуть виден", value = 0.15},
{name = "3. Средне", value = 0.3},
{name = "4. Сильно", value = 0.45},
{name = "5. Максимум", value = 0.6}
}

local langOptions = {
{name = "Русский", value = "Русский"},
{name = "English", value = "English"},
{name = "Українська", value = "Українська"},
{name = "Español", value = "Español"},
{name = "Deutsch", value = "Deutsch"},
{name = "Français", value = "Français"},
{name = "Türkçe", value = "Türkçe"}
}

speedDropdownRef = createFixedDropdownSetting(settingsPage, 1, "СКОРОСТЬ", speedOptions, function(opt)
SelectedSpeed = opt.value
speedDropdownRef.Button.Text = tostring(opt.value)
pcall(function()
if CoolPlr.Character then
local hum = CoolPlr.Character:FindFirstChildOfClass("Humanoid")
if hum then hum.WalkSpeed = SelectedSpeed end
end
end)
end)
speedDropdownRef.Button.Text = tostring(SelectedSpeed)

themeDropdownRef = createFixedDropdownSetting(settingsPage, 2, "ТЕМА МЕНЮ", themeOptions, function(opt)
CurrentTheme = opt.value
themeDropdownRef.Button.Text = opt.name
updateThemeColors()
updateUI()
end)
themeDropdownRef.Button.Text = "Синяя 🔵"

alphaDropdownRef = createFixedDropdownSetting(settingsPage, 3, "ПРОЗРАЧНОСТЬ", alphaOptions, function(opt)
alphaDropdownRef.Button.Text = opt.name
TS:Create(Main, TweenInfo.new(0.3), {BackgroundTransparency = opt.value}):Play()
end)
alphaDropdownRef.Button.Text = "1. Непрозрачный"

langDropdownRef = createFixedDropdownSetting(settingsPage, 4, "ЯЗЫК", langOptions, function(opt)
CurrentLang = opt.value
langDropdownRef.Button.Text = opt.name
updateUI()
end)
langDropdownRef.Button.Text = "Русский"

function updateUI()
local L = Langs[CurrentLang] or Langs["English"]

tabButtonsList["tabInfo"].Text = "ℹ️ " .. (CurrentLang == "English" and "Info" or "Инфо")
tabButtonsList["tabFarm"].Text = L.FarmT
tabButtonsList["tabVisuals"].Text = L.VisT
tabButtonsList["tabVote"].Text = L.VoteT
tabButtonsList["tabSettings"].Text = L.SettT

HubTitle.Text = HUB_NAME .. " (" .. HUB_VERSION .. ")"
InfoTextLabel.Text = L.infoText

TpB.Text = L.AFarm .. ": " .. (Turn and "ON" or "OFF")
AtkB.Text = L.AAtk .. ": " .. (AttackTurn and "ON" or "OFF")
AutoBtnSelectorMain.Text = L.KeySelector
AutoKeyTriggerB.Text = L.AutoKeyTrigger .. ": " .. (AutoKeyTurn and "ON" or "OFF")
ReadyB.Text = L.AReady .. ": " .. (AutoReadyTurn and "ON" or "OFF")
EspB.Text = L.ESP .. ": " .. (EspTurn and "ON" or "OFF")
AfkBBtn.Text = L.AFK .. ": " .. (AfkTurn and "ON" or "OFF")
VoteBtn.Text = L.AVote .. ": " .. (AutoVoteTurn and "ON" or "OFF")

speedDropdownRef.Label.Text = "  " .. L.SpeedText
themeDropdownRef.Label.Text = "  " .. L.ThemeText
alphaDropdownRef.Label.Text = "  " .. L.AlphaText
langDropdownRef.Label.Text = "  " .. L.Lang

for kName, btnObj in pairs(keyButtonsMap) do
if btnObj then
btnObj.Text = (L.KeyPrefix or "  Клавиша: [") .. kName:upper() .. "]"
end
end

for _, mode in pairs(rawVoteModes) do
local btn = voteButtonsMap[mode]
if btn then
local localizedName = (VoteModesTranslated[mode] and VoteModesTranslated[mode][CurrentLang]) or mode
local isSelected = (SelectedVoteMode == mode)
btn.Text = "🗳️ " .. localizedName
btn:SetAttribute("IsActive", isSelected)
if isSelected then
btn.BackgroundColor3 = activeThemeColor
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
else
btn.BackgroundColor3 = Color3.fromRGB(21, 23, 31)
btn.TextColor3 = Color3.fromRGB(190, 195, 210)
end
end
end

local function applyColor(btn, state)
btn:SetAttribute("IsActive", state)
if state then
TS:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = activeThemeColor, TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
else
TS:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(21, 23, 31), TextColor3 = Color3.fromRGB(190, 195, 210)}):Play()
end
end
applyColor(TpB, Turn)
applyColor(AtkB, AttackTurn)
applyColor(ReadyB, AutoReadyTurn)
applyColor(AutoKeyTriggerB, AutoKeyTurn)
applyColor(EspB, EspTurn)
applyColor(AfkBBtn, AfkTurn)
applyColor(VoteBtn, AutoVoteTurn)
end

TpB.MouseButton1Click:Connect(function() Turn = not Turn; updateUI() end)
AtkB.MouseButton1Click:Connect(function() AttackTurn = not AttackTurn; updateUI() end)
ReadyB.MouseButton1Click:Connect(function() AutoReadyTurn = not AutoReadyTurn; updateUI() end)
AutoKeyTriggerB.MouseButton1Click:Connect(function() AutoKeyTurn = not AutoKeyTurn; updateUI() end)
AfkBBtn.MouseButton1Click:Connect(function() AfkTurn = not AfkTurn; updateUI() end)
EspB.MouseButton1Click:Connect(function() EspTurn = not EspTurn; updateUI() end)
VoteBtn.MouseButton1Click:Connect(function() AutoVoteTurn = not AutoVoteTurn; updateUI() end)

-- Эпичная логика выбора языка с анимацией взрыва невыбранного и полетом выбранного в центр меню
local function selectLanguageAndStart(lang, chosenBtn, otherBtn)
CurrentLang = lang
langDropdownRef.Button.Text = lang
updateUI()

-- Невыбранный язык «взрывается» (быстро увеличивается и исчезает)
TS:Create(otherBtn, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
Size = UDim2.new(0, 0, 0, 0),
Position = otherBtn.Position + UDim2.new(0, 75, 0, 35),
BackgroundTransparency = 1
}):Play()
TS:Create(QuestionText, TweenInfo.new(0.2), {TextTransparency = 1}):Play()

task.wait(0.2)

-- Выбранный летит в самый центр экрана (где появится меню) и расширяется
local centerPos = UDim2.new(0.5, -75, 0.5, -35)
local moveTween = TS:Create(chosenBtn, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
Position = centerPos,
Size = UDim2.new(0, 530, 0, 380)
})
moveTween:Play()

TS:Create(chosenBtn, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
TS:Create(ImageFrame, TweenInfo.new(0.3), {ImageTransparency = 1}):Play()

moveTween.Completed:Wait()

-- Плавное появление главного меню
SplashOverlay:Destroy()
Main.Visible = true
Main.Size = UDim2.new(0, 0, 0, 0)
Main.Position = UDim2.new(0.5, 0, 0.5, 0)

TS:Create(Main, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
Size = UDim2.new(0, 530, 0, 380),
Position = UDim2.new(0.5, -265, 0.5, -190)
}):Play()
end

BlueBtn.MouseButton1Click:Connect(function() selectLanguageAndStart("Русский", BlueBtn, RedBtn) end)
RedBtn.MouseButton1Click:Connect(function() selectLanguageAndStart("English", RedBtn, BlueBtn) end)

local isOpen = true
local lastPosition = Main.Position
local isToggling = false

local function toggleMain()
if isToggling then return end
isToggling = true
isOpen = not isOpen

if isOpen then
Main.Visible = true
OpenBtn.Visible = false

local targetPos = lastPosition
Main.Position = targetPos + UDim2.new(0, 0, 0, -250)
Main.Size = UDim2.new(0, 10, 0, 10)

TS:Create(Main, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
Position = targetPos,
Size = UDim2.new(0, 530, 0, 380)
}):Play()

task.wait(0.35)
isToggling = false
else
lastPosition = Main.Position
local centerPos = lastPosition + UDim2.new(0, 265, 0, 190)

local closeTween = TS:Create(Main, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
Position = centerPos,
Size = UDim2.new(0, 0, 0, 0)
})
closeTween:Play()
closeTween.Completed:Wait()

Main.Visible = false
Main.Size = UDim2.new(0, 530, 0, 380)
Main.Position = lastPosition
OpenBtn.Visible = true
isToggling = false
end
end

CloseBtn.MouseButton1Click:Connect(toggleMain)
OpenBtn.MouseButton1Click:Connect(toggleMain)

UIS.InputBegan:Connect(function(i, p)
if not p and i.KeyCode == OpenKey then
toggleMain()
end
end)

updateUI()
