-- [context: Roblox, Android/Windows x64, Luau runtime | Portrait safe]
-- Slap Battles Hub v2.0 | Loading Screen + bigger size
-- Entry: LocalScript via executor
-- Privileges: LocalPlayer, CoreGui inject

local Players      = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local lp   = Players.LocalPlayer
local nick = lp.Name

-- ══════════════════════════════════════
--  INJECT
-- ══════════════════════════════════════
local sg = Instance.new("ScreenGui")
sg.Name           = "SB_Hub_v2"
sg.ResetOnSpawn   = false
sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
sg.IgnoreGuiInset = true
sg.DisplayOrder   = 999

local ok = pcall(function() sg.Parent = game:GetService("CoreGui") end)
if not ok then sg.Parent = lp:WaitForChild("PlayerGui") end

-- ══════════════════════════════════════
--  LOADING SCREEN
-- ══════════════════════════════════════
local loadBg = Instance.new("Frame")
loadBg.Name             = "LoadBg"
loadBg.Size             = UDim2.new(1, 0, 1, 0)
loadBg.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
loadBg.BorderSizePixel  = 0
loadBg.ZIndex           = 100
loadBg.Parent           = sg

local loadLogo = Instance.new("TextLabel")
loadLogo.Text           = "SB HUB"
loadLogo.Size           = UDim2.new(0, 300, 0, 60)
loadLogo.Position       = UDim2.new(0.5, -150, 0.5, -80)
loadLogo.BackgroundTransparency = 1
loadLogo.TextColor3     = Color3.fromRGB(255, 255, 255)
loadLogo.TextSize       = 42
loadLogo.Font           = Enum.Font.GothamBold
loadLogo.TextXAlignment = Enum.TextXAlignment.Center
loadLogo.ZIndex         = 101
loadLogo.Parent         = loadBg

local loadSub = Instance.new("TextLabel")
loadSub.Text           = "Slap Battles Tower Defense"
loadSub.Size           = UDim2.new(0, 300, 0, 24)
loadSub.Position       = UDim2.new(0.5, -150, 0.5, -18)
loadSub.BackgroundTransparency = 1
loadSub.TextColor3     = Color3.fromRGB(70, 70, 70)
loadSub.TextSize       = 13
loadSub.Font           = Enum.Font.Gotham
loadSub.TextXAlignment = Enum.TextXAlignment.Center
loadSub.ZIndex         = 101
loadSub.Parent         = loadBg

-- прогресс бар фон
local barBg = Instance.new("Frame")
barBg.Size             = UDim2.new(0, 280, 0, 4)
barBg.Position         = UDim2.new(0.5, -140, 0.5, 40)
barBg.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
barBg.BorderSizePixel  = 0
barBg.ZIndex           = 101
barBg.Parent           = loadBg
local bc = Instance.new("UICorner"); bc.CornerRadius = UDim.new(0,4); bc.Parent = barBg

local barFill = Instance.new("Frame")
barFill.Size             = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(210, 210, 210)
barFill.BorderSizePixel  = 0
barFill.ZIndex           = 102
barFill.Parent           = barBg
local bf = Instance.new("UICorner"); bf.CornerRadius = UDim.new(0,4); bf.Parent = barFill

local statusTxt = Instance.new("TextLabel")
statusTxt.Size           = UDim2.new(0, 280, 0, 20)
statusTxt.Position       = UDim2.new(0.5, -140, 0.5, 52)
statusTxt.BackgroundTransparency = 1
statusTxt.TextColor3     = Color3.fromRGB(55, 55, 55)
statusTxt.TextSize       = 11
statusTxt.Font           = Enum.Font.Gotham
statusTxt.TextXAlignment = Enum.TextXAlignment.Center
statusTxt.ZIndex         = 101
statusTxt.Parent         = loadBg

local verLoad = Instance.new("TextLabel")
verLoad.Text           = "v2.0"
verLoad.Size           = UDim2.new(1, 0, 0, 20)
verLoad.Position       = UDim2.new(0, 0, 1, -28)
verLoad.BackgroundTransparency = 1
verLoad.TextColor3     = Color3.fromRGB(30, 30, 30)
verLoad.TextSize       = 11
verLoad.Font           = Enum.Font.Gotham
verLoad.TextXAlignment = Enum.TextXAlignment.Center
verLoad.ZIndex         = 101
verLoad.Parent         = loadBg

-- шаги загрузки
local steps = {
    { pct = 0.15, txt = "Инициализация...",      t = 0.3  },
    { pct = 0.35, txt = "Загрузка UI...",         t = 0.4  },
    { pct = 0.60, txt = "Подключение к игре...",  t = 0.45 },
    { pct = 0.80, txt = "Загрузка модулей...",    t = 0.35 },
    { pct = 1.00, txt = "Готово!",                t = 0.25 },
}

for _, step in ipairs(steps) do
    TweenService:Create(barFill,
        TweenInfo.new(step.t, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        { Size = UDim2.new(step.pct, 0, 1, 0) }
    ):Play()
    statusTxt.Text = step.txt
    task.wait(step.t + 0.15)
end

task.wait(0.35)

-- фейд-аут лоадинга
TweenService:Create(loadBg,
    TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    { BackgroundTransparency = 1 }
):Play()
for _, c in ipairs(loadBg:GetDescendants()) do
    if c:IsA("TextLabel") then
        TweenService:Create(c, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            { TextTransparency = 1 }):Play()
    elseif c:IsA("Frame") then
        TweenService:Create(c, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            { BackgroundTransparency = 1 }):Play()
    end
end
task.wait(0.5)
loadBg:Destroy()

-- ══════════════════════════════════════
--  ГЛАВНЫЙ ФРЕЙМ (УВЕЛИЧЕН)
-- ══════════════════════════════════════
-- было 300x230 → стало 420x300
local main = Instance.new("Frame")
main.Name             = "MainFrame"
main.Size             = UDim2.new(0, 0, 0, 0)
main.Position         = UDim2.new(0.5, 0, 0.5, 0)
main.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
main.BorderSizePixel  = 0
main.Active           = true
main.Draggable        = true
main.Parent           = sg

local mc = Instance.new("UICorner"); mc.CornerRadius = UDim.new(0,10); mc.Parent = main
local ms = Instance.new("UIStroke")
ms.Color = Color3.fromRGB(35,35,35); ms.Thickness = 1; ms.Parent = main

-- ══════════════════════════════════════
--  ТОПБАР
-- ══════════════════════════════════════
local topbar = Instance.new("Frame")
topbar.Name             = "TopBar"
topbar.Size             = UDim2.new(1, 0, 0, 40)
topbar.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
topbar.BorderSizePixel  = 0
topbar.Parent           = main
local tc = Instance.new("UICorner"); tc.CornerRadius = UDim.new(0,10); tc.Parent = topbar
local tf = Instance.new("Frame")
tf.Size = UDim2.new(1,0,0,10); tf.Position = UDim2.new(0,0,1,-10)
tf.BackgroundColor3 = Color3.fromRGB(15,15,15); tf.BorderSizePixel = 0; tf.Parent = topbar

local titleLbl = Instance.new("TextLabel")
titleLbl.Text           = "SB HUB"
titleLbl.Size           = UDim2.new(1, -50, 1, 0)
titleLbl.Position       = UDim2.new(0, 14, 0, 0)
titleLbl.BackgroundTransparency = 1
titleLbl.TextColor3     = Color3.fromRGB(255, 255, 255)
titleLbl.TextSize       = 14
titleLbl.Font           = Enum.Font.GothamBold
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.Parent         = topbar

local closeBtn = Instance.new("TextButton")
closeBtn.Text           = "✕"
closeBtn.Size           = UDim2.new(0, 26, 0, 26)
closeBtn.Position       = UDim2.new(1, -34, 0.5, -13)
closeBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
closeBtn.TextColor3     = Color3.fromRGB(110, 110, 110)
closeBtn.TextSize       = 12
closeBtn.Font           = Enum.Font.GothamBold
closeBtn.BorderSizePixel = 0
closeBtn.Parent         = topbar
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
--  BODY
-- ══════════════════════════════════════
local body = Instance.new("Frame")
body.Name                = "Body"
body.Size                = UDim2.new(1, 0, 1, -40)
body.Position            = UDim2.new(0, 0, 0, 40)
body.BackgroundTransparency = 1
body.Parent              = main

local pad = Instance.new("UIPadding")
pad.PaddingTop    = UDim.new(0, 22)
pad.PaddingLeft   = UDim.new(0, 22)
pad.PaddingRight  = UDim.new(0, 22)
pad.PaddingBottom = UDim.new(0, 16)
pad.Parent        = body

local layout = Instance.new("UIListLayout")
layout.SortOrder           = Enum.SortOrder.LayoutOrder
layout.Padding             = UDim.new(0, 12)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.Parent              = body

-- Hello, [ник]
local helloLbl = Instance.new("TextLabel")
helloLbl.Text           = "Hello, " .. nick
helloLbl.Size           = UDim2.new(1, 0, 0, 34)
helloLbl.BackgroundTransparency = 1
helloLbl.TextColor3     = Color3.fromRGB(255, 255, 255)
helloLbl.TextSize       = 24
helloLbl.Font           = Enum.Font.GothamBold
helloLbl.TextXAlignment = Enum.TextXAlignment.Center
helloLbl.LayoutOrder    = 1
helloLbl.Parent         = body

local subLbl = Instance.new("TextLabel")
subLbl.Text           = "Добро пожаловать в хаб"
subLbl.Size           = UDim2.new(1, 0, 0, 20)
subLbl.BackgroundTransparency = 1
subLbl.TextColor3     = Color3.fromRGB(75, 75, 75)
subLbl.TextSize       = 13
subLbl.Font           = Enum.Font.Gotham
subLbl.TextXAlignment = Enum.TextXAlignment.Center
subLbl.LayoutOrder    = 2
subLbl.Parent         = body

local divider = Instance.new("Frame")
divider.Size             = UDim2.new(1, 0, 0, 1)
divider.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
divider.BorderSizePixel  = 0
divider.LayoutOrder      = 3
divider.Parent           = body

local comingSoon = Instance.new("TextLabel")
comingSoon.Text           = "— Добавь сюда свои модули —"
comingSoon.Size           = UDim2.new(1, 0, 0, 22)
comingSoon.BackgroundTransparency = 1
comingSoon.TextColor3     = Color3.fromRGB(45, 45, 45)
comingSoon.TextSize       = 12
comingSoon.Font           = Enum.Font.Gotham
comingSoon.TextXAlignment = Enum.TextXAlignment.Center
comingSoon.LayoutOrder    = 4
comingSoon.Parent         = body

-- ══════════════════════════════════════
--  БОКОВАЯ ПАНЕЛЬ (SIDEBAR)
-- добавь это ПОСЛЕ создания main фрейма
-- ══════════════════════════════════════

-- сайдбар — прикреплён к левой стороне main
local sidebar = Instance.new("Frame")
sidebar.Name             = "Sidebar"
sidebar.Size             = UDim2.new(0, 44, 1, -40)
sidebar.Position         = UDim2.new(0, 0, 0, 40)
sidebar.BackgroundColor3 = Color3.fromRGB(13, 13, 13)
sidebar.BorderSizePixel  = 0
sidebar.Parent           = main

-- скруглённый низ-лево угол
local sbc = Instance.new("UICorner")
sbc.CornerRadius = UDim.new(0, 10)
sbc.Parent       = sidebar

-- фикс правых углов (прямые)
local sbFix = Instance.new("Frame")
sbFix.Size             = UDim2.new(0, 10, 1, 0)
sbFix.Position         = UDim2.new(1, -10, 0, 0)
sbFix.BackgroundColor3 = Color3.fromRGB(13, 13, 13)
sbFix.BorderSizePixel  = 0
sbFix.Parent           = sidebar

-- разделитель между сайдбаром и контентом
local sbDiv = Instance.new("Frame")
sbDiv.Size             = UDim2.new(0, 1, 1, -40)
sbDiv.Position         = UDim2.new(0, 44, 0, 40)
sbDiv.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
sbDiv.BorderSizePixel  = 0
sbDiv.Parent           = main

-- лэйаут кнопок в сайдбаре
local sbLayout = Instance.new("UIListLayout")
sbLayout.SortOrder           = Enum.SortOrder.LayoutOrder
sbLayout.Padding             = UDim.new(0, 6)
sbLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
sbLayout.VerticalAlignment   = Enum.VerticalAlignment.Top
sbLayout.Parent              = sidebar

local sbPad = Instance.new("UIPadding")
sbPad.PaddingTop  = UDim.new(0, 10)
sbPad.PaddingLeft = UDim.new(0, 6)
sbPad.PaddingRight = UDim.new(0, 6)
sbPad.Parent      = sidebar

-- ══════════════════════════════════════
--  КНОПКА MENU (единственная пока что)
-- ══════════════════════════════════════
local menuBtn = Instance.new("TextButton")
menuBtn.Name             = "MenuBtn"
menuBtn.Size             = UDim2.new(1, 0, 0, 56)
menuBtn.BackgroundColor3 = Color3.fromRGB(22, 22, 22)  -- активная
menuBtn.BorderSizePixel  = 0
menuBtn.Text             = ""
menuBtn.LayoutOrder      = 1
menuBtn.Parent           = sidebar

local mbCorner = Instance.new("UICorner")
mbCorner.CornerRadius = UDim.new(0, 8)
mbCorner.Parent       = menuBtn

-- иконка (домик-стиль из скрина)
local menuIcon = Instance.new("TextLabel")
menuIcon.Text              = "☰"
menuIcon.Size              = UDim2.new(1, 0, 0, 22)
menuIcon.Position          = UDim2.new(0, 0, 0, 8)
menuIcon.BackgroundTransparency = 1
menuIcon.TextColor3        = Color3.fromRGB(255, 255, 255)
menuIcon.TextSize          = 18
menuIcon.Font              = Enum.Font.GothamBold
menuIcon.TextXAlignment    = Enum.TextXAlignment.Center
menuIcon.Parent            = menuBtn

-- текст под иконкой
local menuTxt = Instance.new("TextLabel")
menuTxt.Text              = "Menu"
menuTxt.Size              = UDim2.new(1, 0, 0, 16)
menuTxt.Position          = UDim2.new(0, 0, 0, 32)
menuTxt.BackgroundTransparency = 1
menuTxt.TextColor3        = Color3.fromRGB(200, 200, 200)
menuTxt.TextSize          = 10
menuTxt.Font              = Enum.Font.Gotham
menuTxt.TextXAlignment    = Enum.TextXAlignment.Center
menuTxt.Parent            = menuBtn

-- ══════════════════════════════════════
--  КОНТЕНТ ФРЕЙМ (сдвигаем body вправо)
-- ══════════════════════════════════════
-- body теперь начинается после сайдбара
body.Size     = UDim2.new(1, -45, 1, -40)
body.Position = UDim2.new(0, 45, 0, 40)
-- ══════════════════════════════════════
--  АНИМАЦИЯ ПОЯВЛЕНИЯ ХАБА
-- ══════════════════════════════════════
-- *пружинка pop-in после лоадинга*
TweenService:Create(main,
    TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
    {
        Size     = UDim2.new(0, 420, 0, 300),
        Position = UDim2.new(0.5, -210, 0.5, -150)
    }
):Play()
