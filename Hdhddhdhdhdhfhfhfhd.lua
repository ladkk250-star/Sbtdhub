-- [context: Roblox, Windows x64, Luau runtime | UI: ScreenGui > Frame > TextLabels]
-- Slap Battles Hub v1.0 | Main Menu Screen
-- Entry: LocalScript → Players.LocalPlayer
-- Privileges: LocalPlayer only, no server calls
-- Side effects: injects ScreenGui into CoreGui (bypasses FilteringEnabled)

local Players     = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS         = game:GetService("UserInputService")
local RunService  = game:GetService("RunService")

local lp     = Players.LocalPlayer
local nick   = lp.Name  -- *получаем ник прямо из LocalPlayer*

-- ══════════════════════════════════════
--  ИНЖЕКТ SCREENGUI В COREGUI
-- ══════════════════════════════════════
local screenGui = Instance.new("ScreenGui")
screenGui.Name             = "SB_Hub"
screenGui.ResetOnSpawn     = false
screenGui.ZIndexBehavior   = Enum.ZIndexBehavior.Sibling
screenGui.IgnoreGuiInset   = true

-- безопасный инжект: пробуем CoreGui, фолбэк на PlayerGui
local ok = pcall(function()
    screenGui.Parent = game:GetService("CoreGui")
end)
if not ok then
    screenGui.Parent = lp:WaitForChild("PlayerGui")
end

-- ══════════════════════════════════════
--  ГЛАВНЫЙ ФРЕЙМ
-- ══════════════════════════════════════
local main = Instance.new("Frame")
main.Name            = "MainFrame"
main.Size            = UDim2.new(0, 300, 0, 230)
main.Position        = UDim2.new(0.5, -150, 0.5, -115)
main.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
main.BorderSizePixel = 0
main.Active          = true
main.Draggable       = true  -- *двигаем окошко мышкой*
main.Parent          = screenGui

-- скруглённые углы
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent       = main

-- тонкая обводка
local stroke = Instance.new("UIStroke")
stroke.Color     = Color3.fromRGB(35, 35, 35)
stroke.Thickness = 1
stroke.Parent    = main

-- ══════════════════════════════════════
--  ТОПБАР (DRAG + ЗАКРЫТЬ)
-- ══════════════════════════════════════
local topbar = Instance.new("Frame")
topbar.Name              = "TopBar"
topbar.Size              = UDim2.new(1, 0, 0, 36)
topbar.BackgroundColor3  = Color3.fromRGB(15, 15, 15)
topbar.BorderSizePixel   = 0
topbar.Parent            = main

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 10)
topCorner.Parent       = topbar

-- исправляем нижние углы топбара (делаем прямыми)
local topFix = Instance.new("Frame")
topFix.Size             = UDim2.new(1, 0, 0, 10)
topFix.Position         = UDim2.new(0, 0, 1, -10)
topFix.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
topFix.BorderSizePixel  = 0
topFix.Parent           = topbar

local titleLabel = Instance.new("TextLabel")
titleLabel.Text              = "SB HUB"
titleLabel.Size              = UDim2.new(1, -50, 1, 0)
titleLabel.Position          = UDim2.new(0, 14, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.TextColor3        = Color3.fromRGB(255, 255, 255)
titleLabel.TextSize          = 13
titleLabel.Font               = Enum.Font.GothamBold
titleLabel.TextXAlignment     = Enum.TextXAlignment.Left
titleLabel.Parent             = topbar

-- кнопка закрыть
local closeBtn = Instance.new("TextButton")
closeBtn.Text              = "✕"
closeBtn.Size              = UDim2.new(0, 24, 0, 24)
closeBtn.Position          = UDim2.new(1, -32, 0.5, -12)
closeBtn.BackgroundColor3  = Color3.fromRGB(30, 30, 30)
closeBtn.TextColor3        = Color3.fromRGB(120, 120, 120)
closeBtn.TextSize          = 12
closeBtn.Font               = Enum.Font.GothamBold
closeBtn.BorderSizePixel   = 0
closeBtn.Parent             = topbar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(1, 0)
closeCorner.Parent       = closeBtn

closeBtn.MouseButton1Click:Connect(function()
    -- *плавно исчезаем перед удалением*
    local tween = TweenService:Create(main,
        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        { Size = UDim2.new(0, 0, 0, 0), Position = UDim2.new(0.5, 0, 0.5, 0) }
    )
    tween:Play()
    tween.Completed:Wait()
    screenGui:Destroy()
end)

-- ══════════════════════════════════════
--  BODY — HELLO + НИК
-- ══════════════════════════════════════
local bodyFrame = Instance.new("Frame")
bodyFrame.Name               = "Body"
bodyFrame.Size               = UDim2.new(1, 0, 1, -36)
bodyFrame.Position           = UDim2.new(0, 0, 0, 36)
bodyFrame.BackgroundTransparency = 1
bodyFrame.Parent             = main

-- паддинг контента
local pad = Instance.new("UIPadding")
pad.PaddingTop    = UDim.new(0, 18)
pad.PaddingLeft   = UDim.new(0, 18)
pad.PaddingRight  = UDim.new(0, 18)
pad.PaddingBottom = UDim.new(0, 14)
pad.Parent        = bodyFrame

local layout = Instance.new("UIListLayout")
layout.SortOrder       = Enum.SortOrder.LayoutOrder
layout.Padding         = UDim.new(0, 10)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.Parent          = bodyFrame

-- строка Hello, [ник]
local helloLabel = Instance.new("TextLabel")
helloLabel.Name               = "HelloLabel"
helloLabel.Text               = "Hello, " .. nick  -- *ник игрока тут*
helloLabel.Size               = UDim2.new(1, 0, 0, 28)
helloLabel.BackgroundTransparency = 1
helloLabel.TextColor3         = Color3.fromRGB(255, 255, 255)
helloLabel.TextSize           = 20
helloLabel.Font                = Enum.Font.GothamBold
helloLabel.TextXAlignment      = Enum.TextXAlignment.Center
helloLabel.LayoutOrder         = 1
helloLabel.Parent              = bodyFrame

-- подпись
local subLabel = Instance.new("TextLabel")
subLabel.Text               = "Добро пожаловать в хаб"
subLabel.Size               = UDim2.new(1, 0, 0, 18)
subLabel.BackgroundTransparency = 1
subLabel.TextColor3         = Color3.fromRGB(80, 80, 80)
subLabel.TextSize           = 12
subLabel.Font                = Enum.Font.Gotham
subLabel.TextXAlignment      = Enum.TextXAlignment.Center
subLabel.LayoutOrder         = 2
subLabel.Parent              = bodyFrame

-- разделитель
local divider = Instance.new("Frame")
divider.Size             = UDim2.new(1, 0, 0, 1)
divider.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
divider.BorderSizePixel  = 0
divider.LayoutOrder      = 3
divider.Parent           = bodyFrame

-- плейсхолдер для будущих кнопок
local comingSoon = Instance.new("TextLabel")
comingSoon.Text               = "— Добавь сюда свои модули —"
comingSoon.Size               = UDim2.new(1, 0, 0, 20)
comingSoon.BackgroundTransparency = 1
comingSoon.TextColor3         = Color3.fromRGB(55, 55, 55)
comingSoon.TextSize           = 11
comingSoon.Font                = Enum.Font.Gotham
comingSoon.TextXAlignment      = Enum.TextXAlignment.Center
comingSoon.LayoutOrder         = 4
comingSoon.Parent              = bodyFrame

-- ══════════════════════════════════════
--  АНИМАЦИЯ ПОЯВЛЕНИЯ
-- ══════════════════════════════════════
main.Size     = UDim2.new(0, 0, 0, 0)
main.Position = UDim2.new(0.5, 0, 0.5, 0)

TweenService:Create(main,
    TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
    {
        Size     = UDim2.new(0, 300, 0, 230),
        Position = UDim2.new(0.5, -150, 0.5, -115)
    }
):Play()
