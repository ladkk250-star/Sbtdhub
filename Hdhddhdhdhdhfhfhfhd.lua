-- ============================================================
--  Dead-End Firm ESP v6.1 FINAL + AntiCheat
--  👾 Монстры: Thumper, Bracken, BlindMan
--  📦 Предметы: все ProximityPrompt объекты
--  🚪 Выход: Metal Door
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

local RunService = game:GetService("RunService")
local Players    = game:GetService("Players")
local lp         = Players.LocalPlayer

local MONSTERS = {
    ["Thumper"]  = true,
    ["Bracken"]  = true,
    ["BlindMan"] = true,
}

local EXITS = {
    ["Metal Door"] = true,
}

-- объекты которые НЕ надо подсвечивать даже если у них есть промпт
local IGNORE_PROMPTS = {
    ["Lift"]           = true,
    ["Vote to leave"]  = true,
    ["Sell"]           = true,
    ["Use"]            = true,
    ["Open"]           = true,
    ["Close"]          = true,
    ["Enter"]          = true,
}

local CFG = {
    MAX_DIST = 400,
    COLORS = {
        monster = {
            fill    = Color3.fromRGB(220, 0, 0),
            outline = Color3.fromRGB(255, 80, 80),
            trans   = 0.5,
            prefix  = "👾 "
        },
        item = {
            fill    = Color3.fromRGB(0, 180, 80),
            outline = Color3.fromRGB(80, 255, 150),
            trans   = 0.6,
            prefix  = "📦 "
        },
        exit = {
            fill    = Color3.fromRGB(220, 180, 0),
            outline = Color3.fromRGB(255, 230, 0),
            trans   = 0.5,
            prefix  = "🚪 EXIT "
        },
    }
}

local function getRoot()
    local c = lp.Character
    return c and c:FindFirstChild("HumanoidRootPart")
end

local function getDist(part)
    local r = getRoot()
    if not r then return 9999 end
    return (part.Position - r.Position).Magnitude
end

local function getPrimary(obj)
    if obj:IsA("Model") then
        return obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
    elseif obj:IsA("BasePart") then
        return obj
    end
    return nil
end

local pool = {}

local function makeESP(obj, kind, labelName)
    if pool[obj] then return end
    local primary = getPrimary(obj)
    if not primary then return end
    local c = CFG.COLORS[kind]

    local hl = Instance.new("Highlight")
    hl.FillColor           = c.fill
    hl.OutlineColor        = c.outline
    hl.FillTransparency    = c.trans
    hl.OutlineTransparency = 0
    hl.DepthMode           = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Adornee             = obj
    hl.Parent              = obj

    local bb = Instance.new("BillboardGui")
    bb.AlwaysOnTop = true
    bb.Size        = UDim2.new(0, 160, 0, 55)
    bb.StudsOffset = Vector3.new(0, 4, 0)
    bb.Adornee     = primary
    bb.Parent      = obj

    local lbl = Instance.new("TextLabel")
    lbl.BackgroundTransparency = 1
    lbl.Size                   = UDim2.new(1,0,1,0)
    lbl.TextColor3             = c.outline
    lbl.TextStrokeColor3       = Color3.new(0,0,0)
    lbl.TextStrokeTransparency = 0.3
    lbl.Font                   = Enum.Font.GothamBold
    lbl.TextScaled             = true
    lbl.Text                   = c.prefix .. (labelName or obj.Name)
    lbl.Parent                 = bb

    pool[obj] = { hl=hl, bb=bb, label=lbl, kind=kind, primary=primary, labelName=labelName or obj.Name }
end

local function removeESP(obj)
    local d = pool[obj]
    if not d then return end
    pcall(function() d.hl:Destroy() end)
    pcall(function() d.bb:Destroy() end)
    pool[obj] = nil
end

-- ============================================================
-- PROXIMITY PROMPT — ловим ВСЕ промпты кроме игнора
-- ============================================================
local function tryAddPrompt(prompt)
    if not prompt:IsA("ProximityPrompt") then return end

    -- игнорируем служебные промпты
    if IGNORE_PROMPTS[prompt.ActionText] then return end

    -- поднимаемся к родительской модели
    local obj = prompt.Parent
    while obj and not obj:IsA("Model") do
        obj = obj.Parent
    end
    if not obj or not obj.Parent then return end
    if obj == workspace then return end

    -- не игрок
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Character == obj then return end
    end

    -- проверяем не монстр и не выход
    if MONSTERS[obj.Name] then return end
    if EXITS[obj.Name] then return end

    makeESP(obj, "item", obj.Name)
end

-- ============================================================
-- ПО ИМЕНИ — монстры и выходы
-- ============================================================
local function tryAddByName(v)
    if not (v:IsA("Model") or v:IsA("BasePart") or v:IsA("MeshPart") or v:IsA("UnionOperation")) then return end

    local kind = nil
    local name = v.Name

    if MONSTERS[name] then
        kind = "monster"
    else
        for k in pairs(MONSTERS) do
            if name:find(k, 1, true) then kind = "monster" break end
        end
    end

    if not kind then
        if EXITS[name] then
            kind = "exit"
        else
            for k in pairs(EXITS) do
                if name:find(k, 1, true) then kind = "exit" break end
            end
        end
    end

    if not kind then return end

    local isPlayer = false
    if v:IsA("Model") then
        for _, p in ipairs(Players:GetPlayers()) do
            if p.Character == v then isPlayer = true break end
        end
    end
    if not isPlayer then
        makeESP(v, kind, v.Name)
    end
end

local function scanAll()
    for _, v in ipairs(workspace:GetDescendants()) do
        pcall(function()
            if v:IsA("ProximityPrompt") then
                tryAddPrompt(v)
            else
                tryAddByName(v)
            end
        end)
    end
end

-- ============================================================
-- DESCENDANTADDED
-- ============================================================
workspace.DescendantAdded:Connect(function(v)
    task.wait(0.5)
    pcall(function()
        if v:IsA("ProximityPrompt") then
            tryAddPrompt(v)
        else
            tryAddByName(v)
        end
    end)
end)

-- повторный скан каждые 3 сек
task.spawn(function()
    while true do
        task.wait(3)
        scanAll()
    end
end)

-- первый скан
scanAll()

-- ============================================================
-- RENDER LOOP
-- ============================================================
local timer = 0
RunService.RenderStepped:Connect(function(dt)
    timer += dt
    if timer >= 0.5 then
        timer = 0
        for obj in pairs(pool) do
            if not obj.Parent then removeESP(obj) end
        end
    end

    for obj, data in pairs(pool) do
        if obj.Parent and data.primary and data.primary.Parent then
            local dist = getDist(data.primary)
            local vis  = dist <= CFG.MAX_DIST
            data.hl.Enabled = vis
            data.bb.Enabled = vis
            if vis then
                local c = CFG.COLORS[data.kind]
                data.label.Text = c.prefix .. data.labelName .. "\n" .. math.floor(dist) .. " st"
            end
        else
            removeESP(obj)
        end
    end
end)

lp.CharacterRemoving:Connect(function()
    for obj in pairs(pool) do removeESP(obj) end
end)

print("[DeadEnd-ESP v6.1] 💀 loaded")
