-- [context: Roblox, Android/Windows x64, Luau runtime | WindUI framework]
-- Slap Battles Hub v4.0 | WindUI + Menu tab
-- Entry: LocalScript via executor

local Players = game:GetService("Players")
local lp = Players.LocalPlayer
local nick = lp.Name

-- загружаем WindUI
local WindUI = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/Footagesus/WindUI/main/source.lua"
))()

-- создаём окно
local Window = WindUI:CreateWindow({
    Title = "SB HUB",
    Icon = "menu",
    Author = nick,
    Folder = "SBHub",
    Size = UDim2.fromOffset(420, 300),
    Transparent = true,
    Theme = "Dark",
})

-- вкладка Menu
local MenuTab = Window:Tab({
    Title = "Menu",
    Icon = "layout-grid",
})

-- пока пусто, добавим позже
MenuTab:Section({ Title = "Главное меню" })
