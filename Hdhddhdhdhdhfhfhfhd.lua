-- ============================================================
--  Dead-End Firm ESP v3 + AntiCheat Bypass
--  Target: Slap Battles / Dead-End Firm dimension
--  Executor: Arceus X Mobile
-- ============================================================

-- ============================================================
-- STEP 1: WAIT FOR GAME LOAD
-- ============================================================
repeat task.wait(.5) until game:GetService("Players").LocalPlayer and game:IsLoaded()

-- ============================================================
-- STEP 2: FLAGSERVICE BYPASS (из NexerHub)
-- ============================================================
local DisabledFlagService = false
local EncodedRemotesFound = false

local NETWORK = (game:GetService("ReplicatedStorage"):FindFirstChild("_NETWORK") and game:GetService("ReplicatedStorage")._NETWORK)
    or game:GetService("ReplicatedStorage"):FindFirstChild("CMDRGetGloveIDs", true) and game:GetService("ReplicatedStorage"):FindFirstChild("CMDRGetGloveIDs", true).Parent

if NETWORK then
    for i,v in next, NETWORK:GetChildren() do
        if v and v.Name:find("{") then
            EncodedRemotesFound = true
        end
    end
end

pcall(function()
    if require and EncodedRemotesFound == true then
        local flagPath = game:GetService("ReplicatedStorage"):FindFirstChild("BACKEND")
        if flagPath and flagPath:FindFirstChild("Shared") and flagPath.Shared:FindFirstChild("Flags") and flagPath.Shared.Flags:FindFirstChild("FlagService") then
            local flags = require(flagPath.Shared.Flags.FlagService)
            local original = flags.IsEnabled
            flags.IsEnabled = function(flag, ...)
                if flag == "IgnoreSafety" then
                    return true
                end
                return original(flag, ...)
            end
            DisabledFlagService = true

            -- ждём STUDIO флаг если нужно
            if NETWORK then
                local Processed = false
                task.spawn(function()
                    while task.wait(.5) do
                        for i,v in next, NETWORK:GetChildren() do
                            if v and v.Name:find("%[STUDIO%]") then
                                Processed = true
                                break
                            end
                        end
                    end
                end)
                local timeout = tick()
                repeat task.wait() until Processed or (tick() - timeout) > 5
            end
        end
    end
end)

-- ============================================================
-- STEP 3: CLIENT ANTICHEAT BYPASS (CleanClientAntiCheat)
-- ============================================================
pcall(function()
    if game.PlaceId == 101960002094215 or game.PlaceId == 9431156611 then
        loadstring(game:HttpGet("https://raw.githubusercontent.com/NewNexer/NexerHub/refs/heads/main/SB/Modules/CleanClientAntiCheat.luau"))("Slap Royale")
    else
        loadstring(game:HttpGet("https://raw.githubusercontent.com/NewNexer/NexerHub/refs/heads/main/SB/Modules/CleanClientAntiCheat.luau"))("Slap Battles")
    end
end)

print("[AntiCheat] bypass applied — FlagService: " .. tostring(DisabledFlagService))

-- ============================================================
-- STEP 4: ESP CORE
-- ============================================================
local RunService = game:GetService("RunService")
local Players   = game:GetService("Players")
local lp        = Players.LocalPlayer

local CFG = {
    ENABLED  = true,
    MAX_DIST = 300,

    MONSTER_KEYS = {
        "monster","enemy","npc","creature","entity","hostile",
        "ghost","demon","zombie","boss","shadow","crawler",
        "lurker","stalker","skull","seal","knife","skeleton",
        "bird","angry","blue","chaser","killer","nerpa"
    },

    ITEM_KEYS = {
        "scrap","скрап","item","pickup","loot","drop","coin",
        "token","collectible","orb","gem","key","reward",
        "part","metal","junk","resource","chest","crate"
    },

    IGNORE = {
        "baseplate","base","terrain","skybox","camera",
        "humanoidrootpart","rootpart","handle","union",
        "wedge","truss","seat","spawn","forcefield"
    },

    COLORS = {
        monster = {
            fill    = Color3.fromRGB(200, 0, 0),
            outline = Color3.fromRGB(255, 80, 80),
            trans   = 0.55,
            prefix  = "👾 "
        },
        item = {
            fill    = Color3.fromRGB(0, 180, 80),
            outline = Color3.fromRGB(80, 255, 150),
            trans   = 0.6,
            prefix  = "📦 "
        },
        unknown = {
            fill    = Color3.fromRGB(0, 60, 180),
            outline = Color3.fromRGB(80, 150, 255),
            trans   = 0.75,
            prefix  = "❓ "
        }
    }
}

local function strContains(str, keywords)
    local low = str:lower()
    for _, k in ipairs(keywords) do
        if low:find(k, 1, true) then return true end
    end
    return false
end

local function shouldIgnore(name)
    return strContains(name, CFG.IGNORE)
end

local function classifyObject(name)
    if strContains(name, CFG.MONSTER_KEYS) then return "monster"
    elseif strContains(name, CFG.ITEM_KEYS)  then return "item"
    end
    return "unknown"
end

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

local function makeESP(obj, kind)
    if pool[obj] then return end
    local primary = getPrimary(obj)
    if not primary then return end

    local c = CFG.COLORS[kind]

    local hl = Instance.new("Highlight")
    hl.FillColor              = c.fill
    hl.OutlineColor           = c.outline
    hl.FillTransparency       = c.trans
    hl.OutlineTransparency    = 0
    hl.DepthMode              = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Adornee                = obj
    hl.Parent                 = obj

    local bb = Instance.new("BillboardGui")
    bb.AlwaysOnTop  = true
    bb.Size         = UDim2.new(0, 130, 0, 44)
    bb.StudsOffset  = Vector3.new(0, 4, 0)
    bb.Adornee      = primary
    bb.Parent       = obj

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

local function scan()
    local seen = {}
    for _, v in ipairs(workspace:GetDescendants()) do
        if v:IsA("Model") and not shouldIgnore(v.Name) then
            local isPlayer = false
            for _, p in ipairs(Players:GetPlayers()) do
                if p.Character == v then isPlayer = true break end
            end
            if not isPlayer then
                local kind = classifyObject(v.Name)
                seen[v] = true
                makeESP(v, kind)
            end
        end
    end
    for obj in pairs(pool) do
        if not seen[obj] or not obj.Parent then
            removeESP(obj)
        end
    end
end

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

lp.CharacterRemoving:Connect(function()
    for obj in pairs(pool) do removeESP(obj) end
end)

pcall(scan)
print("[DeadEnd-ESP v3] 💀 loaded with AntiCheat bypass")
