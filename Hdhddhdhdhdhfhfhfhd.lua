-- [context: Roblox, Android x64, Luau runtime | Portrait safe]
-- Slap Battles Hub v3.0 | Loading + Sidebar + Menu
-- Entry: LocalScript via executor

local Players      = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local lp   = Players.LocalPlayer
local nick = lp.Name

-- ══════════════════════════════════════
--  INJECT
-- ══════════════════════════════════════
local sg = Instance.new("ScreenGui")
sg.Name           = "SB_Hub_v3"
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

local steps = {
    { pct = 0.15, txt = "Инициализация...",     t = 0.3  },
    { pct = 0.40, txt = "Загрузка UI...",        t = 0.4  },
    { pct = 0.65, txt = "Подключение...",        t = 0.4  },
    { pct = 0.85, txt = "Загрузка модулей...",   t = 0.35 },
    { pct = 1.00, txt = "Готово!",               t = 0.25 },
}

for _, step in ipairs(steps) do
    TweenService:Create(barFill,
        TweenInfo.new(step.t, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        { Size = UDim2.new(step.pct, 0, 1, 0) }
    ):Play()
    statusTxt.Text = step.txt
    task.wait(step.t + 0.15)
end

task.wait(0.3)

TweenService:Create(loadBg,
    TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    { BackgroundTransparency = 1 }
):Play()
for _, c in ipairs(loadBg:GetDescendants()) do
    if c:IsA("TextLabel") then
        TweenService:Create(c, TweenInfo.new(0.3), { TextTransparency = 1 }):Play()
    elseif c:IsA("Frame") then
        TweenService:Create(c, TweenInfo.new(0.3), { BackgroundTransparency = 1 }):Play()
    end
end
task.wait(0.45)
loadBg:Destroy()

-- ══════════════════════════════════════
--  ГЛАВНЫЙ ФРЕЙМ  420 x 300
-- ══════════════════════════════════════
local WIDE = 420
local TALL = 300
local TOPBAR_H = 40
local SIDEBAR_W = 54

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
local ms = Instance.new("UIStroke"); ms.Color = Color3.fromRGB(30,30,30); ms.Thickness = 1; ms.Parent = main

-- ══════════════════════════════════════
--  ТОПБАР
-- ══════════════════════════════════════
local topbar = Instance.new("Frame")
topbar.Name             = "TopBar"
topbar.Size             = UDim2.new(1, 0, 0, TOPBAR_H)
topbar.Position         = UDim2.new(0, 0, 0, 0)
topbar.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
topbar.BorderSizePixel  = 0
topbar.ZIndex           = 2
topbar.Parent           = main
local tc = Instance.new("UICorner"); tc.CornerRadius = UDim.new(0,10); tc.Parent = topbar
-- фикс нижних углов топбара
local tf = Instance.new("Frame")
tf.Size = UDim2.new(1,0,0,10); tf.Position = UDim2.new(0,0,1,-10)
tf.BackgroundColor3 = Color3.fromRGB(15,15,15); tf.BorderSizePixel = 0; tf.ZIndex = 2; tf.Parent = topbar

local titleLbl = Instance.new("TextLabel")
titleLbl.Text           = "SB HUB"
titleLbl.Size           = UDim2.new(1,-50,1,0)
titleLbl.Position       = UDim2.new(0,14,0,0)
titleLbl.BackgroundTransparency = 1
titleLbl.TextColor3     = Color3.fromRGB(255,255,255)
titleLbl.TextSize       = 14
titleLbl.Font           = Enum.Font.GothamBold
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.ZIndex         = 3
titleLbl.Parent         = topbar

local closeBtn = Instance.new("TextButton")
closeBtn.Text           = "✕"
closeBtn.Size           = UDim2.new(0,26,0,26)
closeBtn.Position       = UDim2.new(1,-34,0.5,-13)
closeBtn.BackgroundColor3 = Color3.fromRGB(28,28,28)
closeBtn.TextColor3     = Color3.fromRGB(110,110,110)
closeBtn.TextSize       = 12
closeBtn.Font           = Enum.Font.GothamBold
closeBtn.BorderSizePixel = 0
closeBtn.ZIndex         = 3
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
--  САЙДБАР
-- ══════════════════════════════════════
local sidebar = Instance.new("Frame")
sidebar.Name             = "Sidebar"
sidebar.Size             = UDim2.new(0, SIDEBAR_W, 0, TALL - TOPBAR_H)
sidebar.Position         = UDim2.new(0, 0, 0, TOPBAR_H)
sidebar.BackgroundColor3 = Color3.fromRGB(13, 13, 13)
sidebar.BorderSizePixel  = 0
sidebar.ZIndex           = 2
sidebar.Parent           = main

local sbc = Instance.new("UICorner"); sbc.CornerRadius = UDim.new(0,10); sbc.Parent = sidebar
-- фикс правых углов сайдбара (прямые)
local sbFix = Instance.new("Frame")
sbFix.Size = UDim2.new(0,10,1,0); sbFix.Position = UDim2.new(1,-10,0,0)
sbFix.BackgroundColor3 = Color3.fromRGB(13,13,13); sbFix.BorderSizePixel = 0; sbFix.ZIndex = 2; sbFix.Parent = sidebar
-- фикс верхних углов сайдбара (прямые)
local sbFixTop = Instance.new("Frame")
sbFixTop.Size = UDim2.new(1,0,0,10); sbFixTop.Position = UDim2.new(0,0,0,0)
sbFixTop.BackgroundColor3 = Color3.fromRGB(13,13,13); sbFixTop.BorderSizePixel = 0; sbFixTop.ZIndex = 2; sbFixTop.Parent = sidebar

-- разделитель сайдбар | контент
local sbDiv = Instance.new("Frame")
sbDiv.Size             = UDim2.new(0, 1, 0, TALL - TOPBAR_H)
sbDiv.Position         = UDim2.new(0, SIDEBAR_W, 0, TOPBAR_H)
sbDiv.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
sbDiv.BorderSizePixel  = 0
sbDiv.ZIndex           = 2
sbDiv.Parent           = main

local sbPad = Instance.new("UIPadding")
sbPad.PaddingTop   = UDim.new(0, 10)
sbPad.PaddingLeft  = UDim.new(0, 6)
sbPad.PaddingRight = UDim.new(0, 6)
sbPad.Parent       = sidebar

local sbLayout = Instance.new("UIListLayout")
sbLayout.SortOrder           = Enum.SortOrder.LayoutOrder
sbLayout.Padding             = UDim.new(0, 6)
sbLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
sbLayout.Parent              = sidebar

-- кнопка Menu
local menuBtn = Instance.new("TextButton")
menuBtn.Name             = "MenuBtn"
menuBtn.Size             = UDim2.new(1, 0, 0, 56)
menuBtn.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
menuBtn.BorderSizePixel  = 0
menuBtn.Text             = ""
menuBtn.LayoutOrder      = 1
menuBtn.ZIndex           = 3
menuBtn.Parent           = sidebar
local mbc = Instance.new("UICorner"); mbc.CornerRadius = UDim.new(0,8); mbc.Parent = menuBtn

-- обводка активной кнопки
local mbStroke = Instance.new("UIStroke")
mbStroke.Color     = Color3.fromRGB(80, 80, 80)
mbStroke.Thickness = 1
mbStroke.Parent    = menuBtn

local menuIcon = Instance.new("TextLabel")
menuIcon.Text              = "☰"
menuIcon.Size              = UDim2.new(1, 0, 0, 22)
menuIcon.Position          = UDim2.new(0, 0, 0, 7)
menuIcon.BackgroundTransparency = 1
menuIcon.TextColor3        = Color3.fromRGB(255, 255, 255)
menuIcon.TextSize          = 18
menuIcon.Font              = Enum.Font.GothamBold
menuIcon.TextXAlignment    = Enum.TextXAlignment.Center
menuIcon.ZIndex            = 4
menuIcon.Parent            = menuBtn

local menuTxt = Instance.new("TextLabel")
menuTxt.Text              = "Menu"
menuTxt.Size              = UDim2.new(1, 0, 0, 16)
menuTxt.Position          = UDim2.new(0, 0, 0, 31)
menuTxt.BackgroundTransparency = 1
menuTxt.TextColor3        = Color3.fromRGB(200, 200, 200)
menuTxt.TextSize          = 10
menuTxt.Font              = Enum.Font.Gotham
menuTxt.TextXAlignment    = Enum.TextXAlignment.Center
menuTxt.ZIndex            = 4
menuTxt.Parent            = menuBtn

-- ══════════════════════════════════════
--  КОНТЕНТ (справа от сайдбара)
-- ══════════════════════════════════════
local content = Instance.new("Frame")
content.Name                = "Content"
content.Size                = UDim2.new(0, WIDE - SIDEBAR_W - 1, 0, TALL - TOPBAR_H)
content.Position            = UDim2.new(0, SIDEBAR_W + 1, 0, TOPBAR_H)
content.BackgroundTransparency = 1
content.Parent              = main

local pad = Instance.new("UIPadding")
pad.PaddingTop    = UDim.new(0, 20)
pad.PaddingLeft   = UDim.new(0, 18)
pad.PaddingRight  = UDim.new(0, 18)
pad.PaddingBottom = UDim.new(0, 14)
pad.Parent        = content

local bodyLayout = Instance.new("UIListLayout")
bodyLayout.SortOrder           = Enum.SortOrder.LayoutOrder
bodyLayout.Padding             = UDim.new(0, 10)
bodyLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
bodyLayout.Parent              = content

local helloLbl = Instance.new("TextLabel")
helloLbl.Text           = "Hello, " .. nick
helloLbl.Size           = UDim2.new(1, 0, 0, 32)
helloLbl.BackgroundTransparency = 1
helloLbl.TextColor3     = Color3.fromRGB(255, 255, 255)
helloLbl.TextSize       = 22
helloLbl.Font           = Enum.Font.GothamBold
helloLbl.TextXAlignment = Enum.TextXAlignment.Center
helloLbl.LayoutOrder    = 1
helloLbl.Parent         = content

local subLbl = Instance.new("TextLabel")
subLbl.Text           = "Добро пожаловать в хаб"
subLbl.Size           = UDim2.new(1, 0, 0, 18)
subLbl.BackgroundTransparency = 1
subLbl.TextColor3     = Color3.fromRGB(70, 70, 70)
subLbl.TextSize       = 12
subLbl.Font           = Enum.Font.Gotham
subLbl.TextXAlignment = Enum.TextXAlignment.Center
subLbl.LayoutOrder    = 2
subLbl.Parent         = content

local divider = Instance.new("Frame")
divider.Size             = UDim2.new(1, 0, 0, 1)
divider.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
divider.BorderSizePixel  = 0
divider.LayoutOrder      = 3
divider.Parent           = content

local placeholder = Instance.new("TextLabel")
placeholder.Text           = "— Добавь сюда свои модули —"
placeholder.Size           = UDim2.new(1, 0, 0, 20)
placeholder.BackgroundTransparency = 1
placeholder.TextColor3     = Color3.fromRGB(40, 40, 40)
placeholder.TextSize       = 11
placeholder.Font           = Enum.Font.Gotham
placeholder.TextXAlignment = Enum.TextXAlignment.Center
placeholder.LayoutOrder    = 4
placeholder.Parent         = content

-- ══════════════════════════════════════
--  POP-IN АНИМАЦИЯ
-- ══════════════════════════════════════
TweenService:Create(main,
    TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
    {
        Size     = UDim2.new(0, WIDE, 0, TALL),
        Position = UDim2.new(0.5, -WIDE/2, 0.5, -TALL/2)
    }
):Play()
