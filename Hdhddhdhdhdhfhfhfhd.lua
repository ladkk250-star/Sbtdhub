-- [context: Roblox, Android x64, Luau runtime | Rayfield UI]
-- SB Hub | Rayfield + AntiCheat bypass

local Players = game:GetService("Players")
local lp = Players.LocalPlayer
local nick = lp.Name

-- ══════════════════════════════════════
--  АНТИЧИТ БАЙПАСС
-- ══════════════════════════════════════
if game.PlaceId == 101960002094215 or game.PlaceId == 9431156611 then
    loadstring(game:HttpGet("https://raw.githubusercontent.com/NewNexer/NexerHub/refs/heads/main/SB/Modules/CleanClientAntiCheat.luau"))("Slap Royale")
else
    loadstring(game:HttpGet("https://raw.githubusercontent.com/NewNexer/NexerHub/refs/heads/main/SB/Modules/CleanClientAntiCheat.luau"))("Slap Battles")
end

-- ══════════════════════════════════════
--  RAYFIELD
-- ══════════════════════════════════════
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
