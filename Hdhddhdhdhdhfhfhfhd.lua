-- [context: Roblox, Android x64, Luau runtime | Rayfield UI]
-- SB Hub | Rayfield + AntiCheat bypass + toggle button

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local lp = Players.LocalPlayer
local nick = lp.Name

if game.PlaceId == 101960002094215 or game.PlaceId == 9431156611 then
    loadstring(game:HttpGet("https://raw.githubusercontent.com/NewNexer/NexerHub/refs/heads/main/SB/Modules/CleanClientAntiCheat.luau"))("Slap Royale")
else
    loadstring(game:HttpGet("https://raw.githubusercontent.com/NewNexer/NexerHub/refs/heads/main/SB/Modules/CleanClientAntiCheat.luau"))("Slap Battles")
end

local Rayfield = loadstring(game:HttpGet(
    "https://sirius.menu/rayfield"
))()

local Window = Rayfield:CreateWindow({
    Name = "Slap Battles Tower Defense",
    LoadingTitle = "SBTD",
    LoadingSubtitle = "Hello Slaper",
    ConfigurationSaving = { Enabled = false },
    KeySystem = false,
})

-- ══════════════════════════════════════
--  КНОПКА ОТКРЫТЬ/ЗАКРЫТЬ (RightShift)
-- ══════════════════════════════════════
local isOpen = true
UIS.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        isOpen = not isOpen
        if isOpen then
            Window:Show()
        else
            Window:Hide()
        end
    end
end)

-- для мобилы — кнопка на экране
local sg = Instance.new("ScreenGui")
sg.Name = "HubToggle"
sg.ResetOnSpawn = false
sg.DisplayOrder = 9999
local ok = pcall(function() sg.Parent = game:GetService("CoreGui") end)
if not ok then sg.Parent = lp:WaitForChild("PlayerGui") end

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 40, 0, 40)
toggleBtn.Position = UDim2.new(1, -50, 0, 10)
toggleBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Text = "✕"
toggleBtn.TextSize = 18
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.BorderSizePixel = 0
toggleBtn.Parent = sg
local tc = Instance.new("UICorner"); tc.CornerRadius = UDim.new(1,0); tc.Parent = toggleBtn
local ts = Instance.new("UIStroke"); ts.Color = Color3.fromRGB(50,50,50); ts.Thickness = 1; ts.Parent = toggleBtn

toggleBtn.MouseButton1Click:Connect(function()
    isOpen = not isOpen
    if isOpen then
        Window:Show()
        toggleBtn.Text = "✕"
    else
        Window:Hide()
        toggleBtn.Text = "☰"
    end
end)

-- ══════════════════════════════════════
--  MENU TAB
-- ══════════════════════════════════════
local MenuTab = Window:CreateTab("Menu", "home")

MenuTab:CreateSection("ello!")

MenuTab:CreateParagraph({
    Title = "Welcome!",
    Content = nick .. " (" .. nick .. ")"
})

local wins = 0
local stars = 0
local candies = 0

task.spawn(function()
    local ls = lp:WaitForChild("leaderstats", 10)
    if ls then
        local w = ls:FindFirstChild("Wins") or ls:FindFirstChild("wins")
        local s = ls:FindFirstChild("Stars") or ls:FindFirstChild("stars")
        local c = ls:FindFirstChild("Candies") or ls:FindFirstChild("candies")
        if w then wins = w.Value end
        if s then stars = s.Value end
        if c then candies = c.Value end
    end
end)

task.wait(1)

local ls = lp:FindFirstChild("leaderstats")
if ls then
    local w = ls:FindFirstChild("Wins") or ls:FindFirstChild("wins")
    local s = ls:FindFirstChild("Stars") or ls:FindFirstChild("stars")
    local c = ls:FindFirstChild("Candies") or ls:FindFirstChild("candies")
    if w then wins = w.Value end
    if s then stars = s.Value end
    if c then candies = c.Value end
end

MenuTab:CreateParagraph({ Title = "⭐ Stars: " .. tostring(stars), Content = "" })
MenuTab:CreateParagraph({ Title = "🍬 Candies: " .. tostring(candies), Content = "" })
MenuTab:CreateParagraph({ Title = "🏆 Wins: " .. tostring(wins), Content = "" })
