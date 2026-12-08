-- Z3OR Rights Popup for Roblox Delta
-- Run this script from Delta while inside a Roblox experience.

local CoreGui = game:GetService("CoreGui")

-- Remove an older copy if the script is executed again.
pcall(function()
    local old = CoreGui:FindFirstChild("Z3OR_Rights")
    if old then
        old:Destroy()
    end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "Z3OR_Rights"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = CoreGui

local frame = Instance.new("Frame")
frame.Name = "Main"
frame.Size = UDim2.fromOffset(340, 220)
frame.Position = UDim2.new(0.5, -170, 0.5, -110)
frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
frame.BorderSizePixel = 0
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 18)
corner.Parent = frame

local outline = Instance.new("UIStroke")
outline.Color = Color3.fromRGB(210, 25, 40)
outline.Thickness = 2
outline.Parent = frame

local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, -24, 0, 55)
title.Position = UDim2.fromOffset(12, 12)
title.BackgroundTransparency = 1
title.Text = "Z3OR"
title.TextColor3 = Color3.fromRGB(210, 25, 40)
title.TextSize = 32
title.Font = Enum.Font.GothamBold
title.Parent = frame

local message = Instance.new("TextLabel")
message.Name = "Message"
message.Size = UDim2.new(1, -28, 0, 76)
message.Position = UDim2.fromOffset(14, 70)
message.BackgroundTransparency = 1
message.Text = "جميع الحقوق محفوظة © Z3OR\nDiscord: discord.gg/z-ro"
message.TextColor3 = Color3.fromRGB(35, 35, 35)
message.TextSize = 17
message.Font = Enum.Font.GothamBold
message.TextWrapped = true
message.Parent = frame

local button = Instance.new("TextButton")
button.Name = "OK"
button.Size = UDim2.new(1, -30, 0, 40)
button.Position = UDim2.new(0, 15, 1, -52)
button.BackgroundColor3 = Color3.fromRGB(210, 25, 40)
button.BorderSizePixel = 0
button.Text = "OK"
button.TextColor3 = Color3.fromRGB(255, 255, 255)
button.TextSize = 19
button.Font = Enum.Font.GothamBold
button.Parent = frame

local buttonCorner = Instance.new("UICorner")
buttonCorner.CornerRadius = UDim.new(0, 12)
buttonCorner.Parent = button

button.Activated:Connect(function()
    gui:Destroy()
end)
