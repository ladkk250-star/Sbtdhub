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
