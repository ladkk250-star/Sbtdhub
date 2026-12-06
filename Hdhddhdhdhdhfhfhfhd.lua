-- ============================================================
--  Dead-End Firm AUTO COLLECT v2.2 + AntiCheat
-- ============================================================

repeat task.wait(.5) until game:GetService("Players").LocalPlayer and game:IsLoaded()

pcall(function()
    local NETWORK = (game:GetService("ReplicatedStorage"):FindFirstChild("_NETWORK") and game:GetService("ReplicatedStorage")._NETWORK)
        or (game:GetService("ReplicatedStorage"):FindFirstChild("CMDRGetGloveIDs", true) and game:GetService("ReplicatedStorage"):FindFirstChild("CMDRGetGloveIDs", true).Parent)
    local EncodedRemotesFound = false
    if NETWORK then
        for i,v in next, NETWORK:GetChildren() do
            if v and v.Name:find("{") then EncodedRemotesFound = true end
        end
    end
    if EncodedRemotesFound then
        local flagPath = game:GetService("ReplicatedStorage"):FindFirstChild("BACKEND")
        if flagPath and flagPath:FindFirstChild("Shared") and flagPath.Shared:FindFirstChild("Flags") and flagPath.Shared.Flags:FindFirstChild("FlagService") then
            local flags = require(flagPath.Shared.Flags.FlagService)
            local original = flags.IsEnabled
            flags.IsEnabled = function(flag, ...)
                if flag == "IgnoreSafety" then return true end
                return original(flag, ...)
            end
        end
    end
end)

pcall(function()
    if game.PlaceId == 101960002094215 or game.PlaceId == 9431156611 then
        loadstring(game:HttpGet("https://raw.githubusercontent.com/NewNexer/NexerHub/refs/heads/main/SB/Modules/CleanClientAntiCheat.luau"))("Slap Royale")
    else
        loadstring(game:HttpGet("https://raw.githubusercontent.com/NewNexer/NexerHub/refs/heads/main/SB/Modules/CleanClientAntiCheat.luau"))("Slap Battles")
    end
end)

print("[AntiCheat] 💀 bypassed")

local lp      = game:GetService("Players").LocalPlayer
local RS      = game:GetService("ReplicatedStorage")
local Remotes = RS:WaitForChild("Remotes")

local PickupRemote = Remotes:WaitForChild("RequestItemPickup")
local DropRemote   = Remotes:WaitForChild("RequestItemDrop")
local LiftRemote   = Remotes:WaitForChild("GameOverChoice")

print("[AutoCollect] ✅ Remotes найдены")

local ITEM_KEYWORDS = {
    "Globe", "Raven", "Canopic", "Taxidermy", "Telephone",
    "Bottle", "MusicPlayer", "Pitcher", "Cheburashka",
    "Ebussteaker", "Walkie", "Loudspeaker", "Geiger",
    "Indicator", "Camera", "Candelabra", "Wolf",
    "Gramophone", "Stuffed", "Polaroid", "Mounted",
}

local IGNORE_KEYWORDS = {
    "Shelf", "Wall", "Floor", "Ceiling", "Door", "Window",
    "Junction", "Hallway", "Deadend", "Normal", "Left",
    "Right", "Model", "Cap", "Shutter", "Doorway",
    "Interior", "Bunker", "Border", "Keypad", "Button",
    "Heavy Duty", "Filing", "Cabinet"
}

local function shouldIgnore(name)
    for _, kw in ipairs(IGNORE_KEYWORDS) do
        if name:find(kw, 1, true) then return true end
    end
    return false
end

local function isItem(name)
    if shouldIgnore(name) then return false end
    for _, kw in ipairs(ITEM_KEYWORDS) do
        if name:find(kw, 1, true) then return true end
    end
    return false
end

local function getRoot()
    local c = lp.Character
    return c and c:FindFirstChild("HumanoidRootPart")
end

local function getScrap()
    for _, v in ipairs(lp.PlayerGui:GetDescendants()) do
        if v:IsA("TextLabel") and v.Text:find("/750") then
            local num = tonumber(v.Text:match("(%d+)/750"))
            if num then return num end
        end
    end
    return 0
end

local function getInvCount()
    local count = 0
    for _, v in ipairs(lp.PlayerGui:GetDescendants()) do
        if v:IsA("TextLabel") and v.Text:match("^%$%d+$") then
            count = count + 1
        end
    end
    return count
end

-- ============================================================
-- ФИКС 2: получаем предметы которые игрок держит в руках
-- ============================================================
local function getHeldItems()
    local held = {}
    for _, v in ipairs(lp.PlayerGui:GetDescendants()) do
        if v:IsA("TextLabel") and v.Text:match("^%$%d+$") then
            -- имя предмета обычно в соседнем лейбле
            local parent = v.Parent
            if parent then
                for _, child in ipairs(parent:GetDescendants()) do
                    if child:IsA("TextLabel") and child ~= v then
                        held[child.Text] = true
                    end
                end
            end
        end
    end
    return held
end

local function teleportTo(part)
    local root = getRoot()
    if not root or not part then return end
    for i = 1, 8 do
        root.CFrame = CFrame.new(part.Position + Vector3.new(0, 2, 0))
        task.wait(0.05)
    end
end

-- ============================================================
-- ФИКС 5: предметы внутри лифта не подбираем
-- ============================================================
local function isInsideLift(obj)
    local parent = obj.Parent
    while parent do
        if parent.Name == "Lift" then return true end
        parent = parent.Parent
    end
    return false
end

local function findLift()
    for _, v in ipairs(workspace:GetDescendants()) do
        if v:IsA("Model") and v.Name == "Lift" then
            local primary = v.PrimaryPart or v:FindFirstChildWhichIsA("BasePart")
            if primary then return v, primary end
        end
    end
    return nil, nil
end

-- ============================================================
-- ФИКС 1: радиус вся карта — убрали ограничение дистанции
-- ============================================================
local function findItems()
    local items = {}
    local root = getRoot()
    if not root then return items end

    for _, v in ipairs(workspace:GetDescendants()) do
        if v:IsA("Model") and isItem(v.Name) then
            if isInsideLift(v) then continue end -- ФИКС 5

            local primary = v.PrimaryPart or v:FindFirstChildWhichIsA("BasePart")
            if primary then
                local dist = (primary.Position - root.Position).Magnitude
                table.insert(items, { model=v, primary=primary, dist=dist })
            end
        end
    end

    table.sort(items, function(a, b) return a.dist < b.dist end)
    return items
end

local function tryPickup(item)
    teleportTo(item.primary)
    task.wait(0.4)
    pcall(function() PickupRemote:FireServer(item.model) end)
    task.wait(0.2)
    pcall(function() PickupRemote:FireServer(item.primary) end)
    task.wait(0.3)
end

-- ============================================================
-- ФИКС 3: выбрасываем предметы в лифте
-- ============================================================
local function dropAllItems()
    print("[AutoCollect] 📤 Выбрасываем предметы")
    for i = 1, 3 do
        pcall(function() DropRemote:FireServer(i) end)
        task.wait(0.2)
        pcall(function() DropRemote:FireServer(i-1) end)
        task.wait(0.2)
    end
    pcall(function() DropRemote:FireServer() end)
    task.wait(0.5)
end

local function goToLift()
    local liftModel, liftPart = findLift()
    if not liftPart then
        print("[AutoCollect] ❌ Лифт не найден")
        return false
    end
    print("[AutoCollect] 🚪 Идём к лифту")
    local root = getRoot()
    if not root then return false end
    for i = 1, 15 do
        root.CFrame = CFrame.new(liftPart.Position + Vector3.new(0, 2, 0))
        task.wait(0.1)
    end
    task.wait(1)
    return true
end

local function pressLeave()
    print("[AutoCollect] 🚪 Нажимаем Leave")
    pcall(function() LiftRemote:FireServer() end)
    task.wait(0.2)
    pcall(function() LiftRemote:FireServer(true) end)
    task.wait(0.2)
    pcall(function() LiftRemote:FireServer(1) end)
    task.wait(0.2)
    pcall(function() LiftRemote:FireServer("leave") end)
end

-- ============================================================
-- MAIN LOOP
-- ============================================================
local RUNNING = true
print("[AutoCollect] 💀 запущен | P = пауза")

task.spawn(function()
    while true do
        task.wait(0.5)
        if not RUNNING then continue end

        local root = getRoot()
        if not root then task.wait(1) continue end

        local scrap = getScrap()
        local inv   = getInvCount()

        print("[AutoCollect] 📊 Scrap:", scrap.."/750 | Инвентарь:", inv.."/3")

        -- ============================================================
        -- ФИКС 4: сначала 750 scrap потом leave
        -- ============================================================
        if scrap >= 750 then
            print("[AutoCollect] ✅ 750 набрано! Идём к лифту и нажимаем Leave")
            if goToLift() then
                task.wait(1)
                pressLeave()
                task.wait(8)
            end
            continue
        end

        -- ============================================================
        -- ФИКС 3: инвентарь полный — идём к лифту и выбрасываем
        -- ============================================================
        if inv >= 3 then
            print("[AutoCollect] 🎒 Инвентарь полный — идём к лифту сдавать")
            if goToLift() then
                dropAllItems()
                task.wait(2)
            end
            continue
        end

        -- ============================================================
        -- ФИКС 2: не подбираем если предмет уже в руках
        -- ============================================================
        local items = findItems()

        if #items == 0 then
            print("[AutoCollect] 😭 Предметов нет — ждём")
            task.wait(2)
            continue
        end

        -- берём только предметы которых нет в инвентаре
        local target = nil
        for _, item in ipairs(items) do
            -- если предмет существует в workspace значит он не подобран
            if item.model.Parent and item.model.Parent ~= lp.Character and item.model.Parent ~= lp.Backpack then
                target = item
                break
            end
        end

        if not target then
            print("[AutoCollect] 😭 Все предметы уже подобраны")
            task.wait(1)
            continue
        end

        print("[AutoCollect] 🎯 Подбираем:", target.model.Name, "| dist:", math.floor(target.dist))
        tryPickup(target)
    end
end)

game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.P then
        RUNNING = not RUNNING
        print("[AutoCollect]", RUNNING and "▶️ запущен" or "⏸️ остановлен")
    end
end)
