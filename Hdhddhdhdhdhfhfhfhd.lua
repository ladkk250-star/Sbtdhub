-- ============================================================
--  Dead-End Firm ESP v5 FINAL + AntiCheat
--  👾 Монстры: Thumper, Bracken, BlindMan
--  📦 Предметы: IndicatorPanel, MusicPlayer, Pitcher,
--               Cheburashka, Ebussteaker, Walkie Talkie,
--               Loudspeaker, Geiger Counter, Indicator Light,
--               Bottle, Telephone, Mounted Fish,
--               Polaroid Camera, Wolf skull
--  🚪 Выход: Metal Door
-- ============================================================

repeat task.wait(.5) until game:GetService("Players").LocalPlayer and game:IsLoaded()

-- ============================================================
-- ANTICHEAT BYPASS
-- ============================================================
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
            if NETWORK then
                local Processed = false
                task.spawn(function()
                    while task.wait(.5) do
                        for i,v in next, NETWORK:GetChildren() do
                            if v and v.Name:find("%[STUDIO%]") then
                                Processed = true break
                            end
                        end
                    end
                end)
                local timeout = tick()
                repeat task.wait() until Processed or (tick()-timeout) > 5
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

-- ============================================================
-- ESP CORE
-- ============================================================
local RunService = game:GetService("RunService")
local Players    = game:GetService("Players")
local lp         = Players.LocalPlayer

-- ============================================================
-- ТОЧНЫЕ ИМЕНА
-- ============================================================
local MONSTERS = {
    ["Thumper"]  = true,
    ["Bracken"]  = true,
    ["BlindMan"] = true,
}

local ITEMS = {
    ["IndicatorPanel"]  = true,
    ["MusicPlayer"]     = true,
    ["Pitcher"]         = true,
    ["Cheburashka"]     = true,
    ["Ebussteaker"]     = true,
    ["Walkie Talkie"]   = true,
    ["Loudspeaker"]     = true,
    ["Geiger Counter"]  = true,
    ["Indicator Light"] = true,
    ["Bottle"]          = true,
    ["Telephone"]       = true,
    ["Mounted Fish"]    = true,
    ["Polaroid Camera"] = true,
    ["Wolf skull"]      = true,
}

local EXITS = {
    ["Metal Door"] = true,
}

-- ============================================================
-- CONFIG
-- ============================================================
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

-- ============================================================
-- UTILS
-- ============================================================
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

local function classify(name)
    if MONSTERS[name] then return "monster" end
    if ITEMS[name]    then return "item" end
    if EXITS[name]    then return "exit" end
    -- частичное совпадение
    for k in pairs(MONSTERS) do
        if name:find(k, 1, true) then return "monster" end
    end
    for k in pairs(ITEMS) do
        if name:find(k, 1, true) then return "item" end
    end
    for k in pairs(EXITS) do
        if name:find(k, 1, true) then return "exit" end
    end
    return nil
end

-- ============================================================
-- ESP POOL
-- ============================================================
local pool = {}

local function makeESP(obj, kind)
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
    lbl.Text                   = c.prefix .. obj.Name
    lbl.Parent                 = bb

    pool[obj] = { hl=hl, bb=bb, label=lbl, kind=kind, primary=primary }
end

local function removeESP(obj)
    local d = pool[obj]
    if not d then return end
    pcall(function() d.hl:Destroy() end)
    pcall(function() d.bb:Destroy() end)
    pool[obj] = nil
end

-- ============================================================
-- SCAN
-- ============================================================
local function scan()
    local seen = {}
    for _, v in ipairs(workspace:GetDescendants()) do
        if v:IsA("Model") or v:IsA("BasePart") then
            local kind = classify(v.Name)
            if kind then
                local isPlayer = false
                if v:IsA("Model") then
                    for _, p in ipairs(Players:GetPlayers()) do
                        if p.Character == v then isPlayer = true break end
                    end
                end
                if not isPlayer then
                    seen[v] = true
                    makeESP(v, kind)
                end
            end
        end
    end
    for obj in pairs(pool) do
        if not seen[obj] or not obj.Parent then
            removeESP(obj)
        end
    end
end

-- ============================================================
-- RENDER LOOP
-- ============================================================
local timer = 0
RunService.RenderStepped:Connect(function(dt)
    timer += dt
    if timer >= 0.15 then
        timer = 0
        pcall(scan)
    end
    for obj, data in pairs(pool) do
        if obj.Parent and data.primary and data.primary.Parent then
            local dist = getDist(data.primary)
            local vis  = dist <= CFG.MAX_DIST
            data.hl.Enabled = vis
            data.bb.Enabled = vis
            if vis then
                local c = CFG.COLORS[data.kind]
                data.label.Text = c.prefix .. obj.Name .. "\n" .. math.floor(dist) .. " st"
            end
        else
            removeESP(obj)
        end
    end
end)

-- ============================================================
-- CLEANUP
-- ============================================================
lp.CharacterRemoving:Connect(function()
    for obj in pairs(pool) do removeESP(obj) end
end)

pcall(scan)
print("[DeadEnd-ESP v5] 💀 loaded")
