-- SB Hub Loader
local startmessage = Instance.new("ScreenGui")
startmessage.Name = "LoadingGui"
startmessage.ResetOnSpawn = false
startmessage.Parent = game:GetService("CoreGui")

local bar = Instance.new("Frame")
bar.Size = UDim2.new(0, 320, 0, 28)
bar.Position = UDim2.new(0.5, -160, 0, 0)
bar.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
bar.BorderSizePixel = 0
bar.Parent = startmessage

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 4)
corner.Parent = bar

local msgLabel = Instance.new("TextLabel")
msgLabel.Size = UDim2.new(1, 0, 1, 0)
msgLabel.BackgroundTransparency = 1
msgLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
msgLabel.TextScaled = true
msgLabel.Font = Enum.Font.GothamBold
msgLabel.Text = "Loading SB Hub...(1/2)"
msgLabel.Parent = bar

task.wait(0.5)

msgLabel.Text = "Loading SB Hub...(2/2)"
task.wait(0.5)

startmessage:Destroy()

loadstring(game:HttpGet("https://raw.githubusercontent.com/ladkk250-star/Sbtdhub/refs/heads/main/Hdhddhdhdhdhfhfhfhd.lua"))()
