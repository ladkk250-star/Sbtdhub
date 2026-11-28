-- [context: Roblox, Android x64, Luau runtime | Scale-based, mobile safe]
-- SB Hub v5.0 | Menu inside content + Wins display

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local lp = Players.LocalPlayer
local nick = lp.Name

-- wins берём из leaderstats
local wins = 0
local ls = lp:FindFirstChild("leaderstats")
if ls then
    local w = ls:FindFirstChild("Wins") or ls:FindFirstChild("wins") or ls:FindFirstChild("Victories")
    if w then wins = w.Value end
end

-- ══════════════════════════════════════
--  LOADER
-- ══════════════════════════════════════
local startmessage = Instance.new("ScreenGui")
startmessage.Name = "LoadingGui"
startmessage.ResetOnSpawn = false
startmessage.Parent = game:GetService("CoreGui")

local bar = Instance.new("Frame")
bar.Size = UDim2.new(0, 320, 0, 28)
bar.Position = UDim2.new(0.5, -160, 0, 0)
bar.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
bar.BorderSizePixel = 0
bar.Parent = startmessage
local bc = Instance.new("UICorner"); bc.CornerRadius = UDim.new(0,4); bc.Parent = bar

local msgLabel = Instance.new("TextLabel")
msgLabel.Size = UDim2.new(1, 0, 1, 0)
msgLabel.BackgroundTransparency = 1
msgLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
msgLabel.TextScaled = true
msgLabel.Font = Enum.Font.GothamBold
msgLabel.Text = "Loading SB Hub...(1/2)"
msgLabel.Parent = bar

task.wait(0.5)
msgLabel.Text = "Loading SB Hub...(2/2)"
task.wait(0.5)
startmessage:Destroy()

-- ══════════════════════════════════════
--  INJECT
-- ══════════════════════════════════════
local sg = Instance.new("ScreenGui")
sg.Name = "SB_Hub_v5"
sg.ResetOnSpawn = false
sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
sg.IgnoreGuiInset = true
sg.DisplayOrder = 999
local ok = pcall(function() sg.Parent = game:GetService("CoreGui") end)
if not ok then sg.Parent = lp:WaitForChild("PlayerGui") end

local TOPBAR_H = 44
local SIDEBAR_W = 60

-- ══════════════════════════════════════
--  ГЛАВНЫЙ ФРЕЙМ
-- ══════════════════════════════════════
local main = Instance.new("Frame")
main.Name = "MainFrame"
main.Size = UDim2.new(0, 0, 0, 0)
main.Position = UDim2.new(0.5, 0, 0.5, 0)
main.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.ClipsDescendants = true
main.Parent = sg
local mc = Instance.new("UICorner"); mc.CornerRadius = UDim.new(0,12); mc.Parent = main
local ms = Instance.new("UIStroke"); ms.Color = Color3.fromRGB(30,30,30); ms.Thickness = 1; ms.Parent = main

-- ══════════════════════════════════════
--  ТОПБАР
-- ══════════════════════════════════════
local topbar = Instance.new("Frame")
topbar.Name = "TopBar"
topbar.Size = UDim2.new(1, 0, 0, TOPBAR_H)
topbar.Position = UDim2.new(0, 0, 0, 0)
topbar.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
topbar.BorderSizePixel = 0
topbar.ZIndex = 2
topbar.Parent = main
local tc = Instance.new("UICorner"); tc.CornerRadius = UDim.new(0,12); tc.Parent = topbar
local tf = Instance.new("Frame")
tf.Size = UDim2.new(1,0,0,12)
tf.Position = UDim2.new(0,0,1,-12)
tf.BackgroundColor3 = Color3.fromRGB(15,15,15)
tf.BorderSizePixel = 0
tf.ZIndex = 2
tf.Parent = topbar

local titleLbl = Instance.new("TextLabel")
titleLbl.Text = "SB HUB"
titleLbl.Size = UDim2.new(1,-50,1,0)
titleLbl.Position = UDim2.new(0,14,0,0)
titleLbl.BackgroundTransparency = 1
titleLbl.TextColor3 = Color3.fromRGB(255,255,255)
titleLbl.TextSize = 15
titleLbl.Font = Enum.Font.GothamBold
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.ZIndex = 3
titleLbl.Parent = topbar

local closeBtn = Instance.new("TextButton")
closeBtn.Text = "✕"
closeBtn.Size = UDim2.new(0,28,0,28)
closeBtn.Position = UDim2.new(1,-36,0.5,-14)
closeBtn.BackgroundColor3 = Color3.fromRGB(28,28,28)
closeBtn.TextColor3 = Color3.fromRGB(110,110,110)
closeBtn.TextSize = 13
closeBtn.Font = Enum.Font.GothamBold
closeBtn.BorderSizePixel = 0
closeBtn.ZIndex = 3
closeBtn.Parent = topbar
local cc = Instance.new("UICorner"); cc.CornerRadius = UDim.new(1,0); cc.Parent = closeBtn

closeBtn.MouseButton1Click:Connect(function()
    TweenService:Create(main,
        TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.In),
        { Size = UDim2.new(0,0,0,0), Position = UDim2.new(0.5,0,0.5,0) }
    ):Play()
    task.wait(0.22)
    sg:Destroy()
end)

-- ══════════════════════════════════════
--  САЙДБАР
-- ══════════════════════════════════════
local sidebar = Instance.new("Frame")
sidebar.Name = "Sidebar"
sidebar.Size = UDim2.new(0, SIDEBAR_W, 1, -TOPBAR_H)
sidebar.Position = UDim2.new(0, 0, 0, TOPBAR_H)
sidebar.BackgroundColor3 = Color3.fromRGB(13, 13, 13)
sidebar.BorderSizePixel = 0
sidebar.ZIndex = 2
sidebar.Parent = main

local sbRightFix = Instance.new("Frame")
sbRightFix.Size = UDim2.new(0,12,1,0)
sbRightFix.Position = UDim2.new(1,-12,0,0)
sbRightFix.BackgroundColor3 = Color3.fromRGB(13,13,13)
sbRightFix.BorderSizePixel = 0
sbRightFix.ZIndex = 2
sbRightFix.Parent = sidebar

local sbBottomFix = Instance.new("Frame")
sbBottomFix.Size = UDim2.new(1,0,0,12)
sbBottomFix.Position = UDim2.new(0,0,1,-12)
sbBottomFix.BackgroundColor3 = Color3.fromRGB(13,13,13)
sbBottomFix.BorderSizePixel = 0
sbBottomFix.ZIndex = 2
sbBottomFix.Parent = sidebar

local sbc = Instance.new("UICorner"); sbc.CornerRadius = UDim.new(0,12); sbc.Parent = sidebar

local sbDiv = Instance.new("Frame")
sbDiv.Size = UDim2.new(0, 1, 1, -TOPBAR_H)
sbDiv.Position = UDim2.new(0, SIDEBAR_W, 0, TOPBAR_H)
sbDiv.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
sbDiv.BorderSizePixel = 0
sbDiv.ZIndex = 2
sbDiv.Parent = main

local sbPad = Instance.new("UIPadding")
sbPad.PaddingTop = UDim.new(0, 10)
sbPad.PaddingLeft = UDim.new(0, 6)
sbPad.PaddingRight = UDim.new(0, 6)
sbPad.Parent = sidebar

local sbLayout = Instance.new("UIListLayout")
sbLayout.SortOrder = Enum.SortOrder.LayoutOrder
sbLayout.Padding = UDim.new(0, 6)
sbLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
sbLayout.Parent = sidebar

-- кнопка Menu в сайдбаре
local menuBtn = Instance.new("TextButton")
menuBtn.Name = "MenuBtn"
menuBtn.Size = UDim2.new(1, 0, 0, 60)
menuBtn.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
menuBtn.BorderSizePixel = 0
menuBtn.Text = ""
menuBtn.LayoutOrder = 1
menuBtn.ZIndex = 3
menuBtn.Parent = sidebar
local mbc = Instance.new("UICorner"); mbc.CornerRadius = UDim.new(0,8); mbc.Parent = menuBtn
local mbStroke = Instance.new("UIStroke")
mbStroke.Color = Color3.fromRGB(80,80,80)
mbStroke.Thickness = 1
mbStroke.Parent = menuBtn

local menuIcon = Instance.new("TextLabel")
menuIcon.Text = "☰"
menuIcon.Size = UDim2.new(1, 0, 0, 24)
menuIcon.Position = UDim2.new(0, 0, 0, 8)
menuIcon.BackgroundTransparency = 1
menuIcon.TextColor3 = Color3.fromRGB(255,255,255)
menuIcon.TextSize = 20
menuIcon.Font = Enum.Font.GothamBold
menuIcon.TextXAlignment = Enum.TextXAlignment.Center
menuIcon.ZIndex = 4
menuIcon.Parent = menuBtn

local menuTxt = Instance.new("TextLabel")
menuTxt.Text = "Menu"
menuTxt.Size = UDim2.new(1, 0, 0, 16)
menuTxt.Position = UDim2.new(0, 0, 0, 36)
menuTxt.BackgroundTransparency = 1
menuTxt.TextColor3 = Color3.fromRGB(200,200,200)
menuTxt.TextSize = 11
menuTxt.Font = Enum.Font.Gotham
menuTxt.TextXAlignment = Enum.TextXAlignment.Center
menuTxt.ZIndex = 4
menuTxt.Parent = menuBtn

-- ══════════════════════════════════════
--  КОНТЕНТ (справа от сайдбара)
-- ══════════════════════════════════════
local content = Instance.new("Frame")
content.Name = "Content"
content.Size = UDim2.new(1, -SIDEBAR_W - 1, 1, -TOPBAR_H)
content.Position = UDim2.new(0, SIDEBAR_W + 1, 0, TOPBAR_H)
content.BackgroundTransparency = 1
content.Parent = main

local pad = Instance.new("UIPadding")
pad.PaddingTop = UDim.new(0, 18)
pad.PaddingLeft = UDim.new(0, 16)
pad.PaddingRight = UDim.new(0, 16)
pad.PaddingBottom = UDim.new(0, 14)
pad.Parent = content

local bodyLayout = Instance.new("UIListLayout")
bodyLayout.SortOrder = Enum.SortOrder.LayoutOrder
bodyLayout.Padding = UDim.new(0, 10)
bodyLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
bodyLayout.Parent = content

-- Hello + ник
local helloLbl = Instance.new("TextLabel")
helloLbl.Text = "Hello, " .. nick
helloLbl.Size = UDim2.new(1, 0, 0, 30)
helloLbl.BackgroundTransparency = 1
helloLbl.TextColor3 = Color3.fromRGB(255,255,255)
helloLbl.TextSize = 20
helloLbl.Font = Enum.Font.GothamBold
helloLbl.TextXAlignment = Enum.TextXAlignment.Center
helloLbl.LayoutOrder = 1
helloLbl.Parent = content

-- подпись
local subLbl = Instance.new("TextLabel")
subLbl.Text = "Добро пожаловать в хаб"
subLbl.Size = UDim2.new(1, 0, 0, 16)
subLbl.BackgroundTransparency = 1
subLbl.TextColor3 = Color3.fromRGB(65,65,65)
subLbl.TextSize = 11
subLbl.Font = Enum.Font.Gotham
subLbl.TextXAlignment = Enum.TextXAlignment.Center
subLbl.LayoutOrder = 2
subLbl.Parent = content

-- разделитель 1
local div1 = Instance.new("Frame")
div1.Size = UDim2.new(1, 0, 0, 1)
div1.BackgroundColor3 = Color3.fromRGB(22,22,22)
div1.BorderSizePixel = 0
div1.LayoutOrder = 3
div1.Parent = content

-- ══════════════════════════════════════
--  ПОЛОСКА WINS
-- ══════════════════════════════════════
local winsFrame = Instance.new("Frame")
winsFrame.Name = "WinsFrame"
winsFrame.Size = UDim2.new(1, 0, 0, 36)
winsFrame.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
winsFrame.BorderSizePixel = 0
winsFrame.LayoutOrder = 4
winsFrame.Parent = content
local wfc = Instance.new("UICorner"); wfc.CornerRadius = UDim.new(0,8); wfc.Parent = winsFrame
local wfs = Instance.new("UIStroke"); wfs.Color = Color3.fromRGB(28,28,28); wfs.Thickness = 1; wfs.Parent = winsFrame

-- иконка трофея
local trophyLbl = Instance.new("TextLabel")
trophyLbl.Text = "🏆"
trophyLbl.Size = UDim2.new(0, 30, 1, 0)
trophyLbl.Position = UDim2.new(0, 8, 0, 0)
trophyLbl.BackgroundTransparency = 1
trophyLbl.TextColor3 = Color3.fromRGB(255,255,255)
trophyLbl.TextSize = 16
trophyLbl.Font = Enum.Font.Gotham
trophyLbl.TextXAlignment = Enum.TextXAlignment.Left
trophyLbl.ZIndex = 2
trophyLbl.Parent = winsFrame

-- текст Wins
local winsLabel = Instance.new("TextLabel")
winsLabel.Text = "Wins:"
winsLabel.Size = UDim2.new(0, 50, 1, 0)
winsLabel.Position = UDim2.new(0, 36, 0, 0)
winsLabel.BackgroundTransparency = 1
winsLabel.TextColor3 = Color3.fromRGB(160,160,160)
winsLabel.TextSize = 13
winsLabel.Font = Enum.Font.Gotham
winsLabel.TextXAlignment = Enum.TextXAlignment.Left
winsLabel.ZIndex = 2
winsLabel.Parent = winsFrame

-- значение побед
local winsValue = Instance.new("TextLabel")
winsValue.Text = tostring(wins)
winsValue.Size = UDim2.new(1, -100, 1, 0)
winsValue.Position = UDim2.new(0, 86, 0, 0)
winsValue.BackgroundTransparency = 1
winsValue.TextColor3 = Color3.fromRGB(255,255,255)
winsValue.TextSize = 14
winsValue.Font = Enum.Font.GothamBold
winsValue.TextXAlignment = Enum.TextXAlignment.Left
winsValue.ZIndex = 2
winsValue.Parent = winsFrame

-- обновляем wins в реальном времени
task.spawn(function()
    while sg.Parent do
        local ls2 = lp:FindFirstChild("leaderstats")
        if ls2 then
            local w2 = ls2:FindFirstChild("Wins") or ls2:FindFirstChild("wins") or ls2:FindFirstChild("Victories")
            if w2 then winsValue.Text = tostring(w2.Value) end
        end
        task.wait(1)
    end
end)

-- разделитель 2
local div2 = Instance.new("Frame")
div2.Size = UDim2.new(1, 0, 0, 1)
div2.BackgroundColor3 = Color3.fromRGB(22,22,22)
div2.BorderSizePixel = 0
div2.LayoutOrder = 5
div2.Parent = content

local placeholder = Instance.new("TextLabel")
placeholder.Text = "— Добавь сюда свои модули —"
placeholder.Size = UDim2.new(1, 0, 0, 18)
placeholder.BackgroundTransparency = 1
placeholder.TextColor3 = Color3.fromRGB(38,38,38)
placeholder.TextSize = 11
placeholder.Font = Enum.Font.Gotham
placeholder.TextXAlignment = Enum.TextXAlignment.Center
placeholder.LayoutOrder = 6
placeholder.Parent = content

-- ══════════════════════════════════════
--  POP-IN АНИМАЦИЯ
-- ══════════════════════════════════════
TweenService:Create(main,
    TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
    {
        Size = UDim2.new(0.82, 0, 0.52, 0),
        Position = UDim2.new(0.09, 0, 0.22, 0)
    }
):Play()
