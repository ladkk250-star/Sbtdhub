-- [context: Roblox, Android x64, Luau runtime | Rayfield UI]
-- SB Hub | Rayfield + Menu tab only

local Players = game:GetService("Players")
local lp = Players.LocalPlayer
local nick = lp.Name

-- загружаем Rayfield
local Rayfield = loadstring(game:HttpGet(
    "https://sirius.menu/rayfield"
))()

-- создаём окно
local Window = Rayfield:CreateWindow({
    Name = "Slap Battles Tower Defense",
    LoadingTitle = "SB Hub",
    LoadingSubtitle = "Loading 0-o",
    ConfigurationSaving = {
        Enabled = false,
    },
    KeySystem = false,
})

-- вкладка Menu (Home)
local MenuTab = Window:CreateTab("Menu", "home")

-- приветствие
MenuTab:CreateSection("ello!")

-- текст приветствия
MenuTab:CreateParagraph({
    Title = "Welcome!",
    Content = nick .. " (" .. nick .. ") Thank you for using my script! :)"
})

-- wins из leaderstats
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
