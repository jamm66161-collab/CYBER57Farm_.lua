-- Cyber 57 Farm — Pastel Pink UI & Server Hop 🌸💕
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local isFarming = false
local endCFrame = nil

-- ===== متغیرهای Fly =====
local isFlying = false
local isGoingUp = false
local isGoingDown = false
local flyBV = nil
local flyBG = nil
local FLY_SPEED = 50

-- ===== ساخت پنل خوشگل (Pastel Pink) =====
local gui = Instance.new("ScreenGui")
gui.Name = "Cyber57FarmUI"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 240, 0, 240)
frame.Position = UDim2.new(0.5, -120, 0.5, -120)
frame.BackgroundColor3 = Color3.fromRGB(255, 228, 235)
frame.BorderSizePixel = 0
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 15)
corner.Parent = frame

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(255, 105, 180)
stroke.Thickness = 2
stroke.Parent = frame

local gradient = Instance.new("UIGradient")
gradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 182, 193)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 240, 245))
}
gradient.Rotation = 45
gradient.Parent = frame

-- هدر پنل (بدون پاپیون)
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.Text = "Cyber 57 Farm"
title.TextColor3 = Color3.fromRGB(199, 21, 133)
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.BackgroundTransparency = 1
title.Parent = frame

-- دکمه فارم
local startBtn = Instance.new("TextButton")
startBtn.Size = UDim2.new(1, -30, 0, 35)
startBtn.Position = UDim2.new(0, 15, 0, 45)
startBtn.Text = "🌸 شروع فارم سریع 🌸"
startBtn.BackgroundColor3 = Color3.fromRGB(255, 105, 180)
startBtn.TextColor3 = Color3.new(1,1,1)
startBtn.Font = Enum.Font.GothamBold
startBtn.TextSize = 14
startBtn.Parent = frame
local c1 = Instance.new("UICorner") c1.CornerRadius = UDim.new(1, 0) c1.Parent = startBtn

-- دکمه Fly
local flyBtn = Instance.new("TextButton")
flyBtn.Size = UDim2.new(1, -30, 0, 35)
flyBtn.Position = UDim2.new(0, 15, 0, 85)
flyBtn.Text = "🕊️ فعال‌سازی پرواز"
flyBtn.BackgroundColor3 = Color3.fromRGB(255, 160, 190)
flyBtn.TextColor3 = Color3.fromRGB(120, 0, 60)
flyBtn.Font = Enum.Font.GothamBold
flyBtn.TextSize = 14
flyBtn.Parent = frame
local c2 = Instance.new("UICorner") c2.CornerRadius = UDim.new(1, 0) c2.Parent = flyBtn

-- دکمه بالا (Up)
local upBtn = Instance.new("TextButton")
upBtn.Size = UDim2.new(0.5, -20, 0, 25)
upBtn.Position = UDim2.new(0, 15, 0, 125)
upBtn.Text = "⬆️ بالا"
upBtn.BackgroundColor3 = Color3.fromRGB(255, 192, 203)
upBtn.TextColor3 = Color3.fromRGB(150, 0, 70)
upBtn.Font = Enum.Font.GothamBold
upBtn.TextSize = 12
upBtn.Parent = frame
local c3 = Instance.new("UICorner") c3.CornerRadius = UDim.new(1, 0) c3.Parent = upBtn

-- دکمه پایین (Down)
local downBtn = Instance.new("TextButton")
downBtn.Size = UDim2.new(0.5, -20, 0, 25)
downBtn.Position = UDim2.new(0.5, 5, 0, 125)
downBtn.Text = "⬇️ پایین"
downBtn.BackgroundColor3 = Color3.fromRGB(255, 192, 203)
downBtn.TextColor3 = Color3.fromRGB(150, 0, 70)
downBtn.Font = Enum.Font.GothamBold
downBtn.TextSize = 12
downBtn.Parent = frame
local c4 = Instance.new("UICorner") c4.CornerRadius = UDim.new(1, 0) c4.Parent = downBtn

-- دکمه سرور خلوت
local serverBtn = Instance.new("TextButton")
serverBtn.Size = UDim2.new(1, -30, 0, 30)
serverBtn.Position = UDim2.new(0, 15, 0, 155)
serverBtn.Text = "🚀 رفتن به خلوت‌ترین سرور"
serverBtn.BackgroundColor3 = Color3.fromRGB(255, 140, 180)
serverBtn.TextColor3 = Color3.new(1,1,1)
serverBtn.Font = Enum.Font.GothamBold
serverBtn.TextSize = 13
serverBtn.Parent = frame
local c6 = Instance.new("UICorner") c6.CornerRadius = UDim.new(1, 0) c6.Parent = serverBtn

-- دکمه توقف
local stopBtn = Instance.new("TextButton")
stopBtn.Size = UDim2.new(1, -30, 0, 30)
stopBtn.Position = UDim2.new(0, 15, 0, 190)
stopBtn.Text = "⏹ توقف همه"
stopBtn.BackgroundColor3 = Color3.fromRGB(219, 112, 147)
stopBtn.TextColor3 = Color3.new(1,1,1)
stopBtn.Font = Enum.Font.GothamBold
stopBtn.TextSize = 13
stopBtn.Parent = frame
local c5 = Instance.new("UICorner") c5.CornerRadius = UDim.new(1, 0) c5.Parent = stopBtn

-- ===== منطق دکمه‌های بالا و پایین =====
upBtn.MouseButton1Down:Connect(function() isGoingUp = true end)
upBtn.MouseButton1Up:Connect(function() isGoingUp = false end)
upBtn.MouseLeave:Connect(function() isGoingUp = false end)

downBtn.MouseButton1Down:Connect(function() isGoingDown = true end)
downBtn.MouseButton1Up:Connect(function() isGoingDown = false end)
downBtn.MouseLeave:Connect(function() isGoingDown = false end)

-- ===== منطق پرواز =====
flyBtn.MouseButton1Click:Connect(function()
    local char = player.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    
    isFlying = not isFlying
    
    if isFlying then
        flyBtn.Text = "🕊️ پرواز روشن (جوی‌استیک)"
        flyBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 127)
        flyBtn.TextColor3 = Color3.new(1,1,1)
        
        local hrp = char.HumanoidRootPart
        local humanoid = char.Humanoid
        
        humanoid.PlatformStand = true
        
        flyBV = Instance.new("BodyVelocity")
        flyBV.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        flyBV.Velocity = Vector3.new(0,0,0)
        flyBV.Parent = hrp
        
        flyBG = Instance.new("BodyGyro")
        flyBG.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
        flyBG.P = 1000
        flyBG.D = 50
        flyBG.CFrame = hrp.CFrame
        flyBG.Parent = hrp
        
        task.spawn(function()
            while isFlying and flyBV and flyBV.Parent do
                local cam = workspace.CurrentCamera
                local moveDir = humanoid.MoveDirection
                local finalVelocity = Vector3.new(0,0,0)
                
                if moveDir.Magnitude > 0 then
                    finalVelocity = moveDir * FLY_SPEED
                end
                
                if isGoingUp then
                    finalVelocity = finalVelocity + Vector3.new(0, FLY_SPEED, 0)
                elseif isGoingDown then
                    finalVelocity = finalVelocity + Vector3.new(0, -FLY_SPEED, 0)
                end
                
                flyBV.Velocity = finalVelocity
                flyBG.CFrame = cam.CFrame
                task.wait()
            end
        end)
    else
        flyBtn.Text = "🕊️ فعال‌سازی پرواز"
        flyBtn.BackgroundColor3 = Color3.fromRGB(255, 160, 190)
        flyBtn.TextColor3 = Color3.fromRGB(120, 0, 60)
        
        if flyBV then flyBV:Destroy() end
        if flyBG then flyBG:Destroy() end
        
        if char and char:FindFirstChild("Humanoid") then
            char.Humanoid.PlatformStand = false
        end
    end
end)

-- ===== منطق فارم سریع =====
startBtn.MouseButton1Click:Connect(function()
    if not player.Character or not player.Character:FindFirstChild("HumanoidRootPart") then return end
    
    endCFrame = player.Character.HumanoidRootPart.CFrame
    isFarming = true
    
    startBtn.Text = "⏳ در حال فارم..."
    startBtn.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
    
    task.spawn(function()
        while isFarming do
            local char = player.Character
            if char and char:FindFirstChild("HumanoidRootPart") and char:FindFirstChild("Humanoid") and char.Humanoid.Health > 0 then
                
                local spawnLoc = workspace:FindFirstChildOfClass("SpawnLocation")
                local lobbyCFrame = spawnLoc and spawnLoc.CFrame or CFrame.new(0, 10, 0)
                
                char.HumanoidRootPart.CFrame = lobbyCFrame
                task.wait(0.8)
                
                if isFarming and char and char:FindFirstChild("HumanoidRootPart") then
                    char.HumanoidRootPart.CFrame = endCFrame
                end
                task.wait(1.5)
            else
                task.wait(1)
            end
        end
    end)
end)

-- ===== منطق رفتن به خلوت‌ترین سرور =====
serverBtn.MouseButton1Click:Connect(function()
    serverBtn.Text = "⏳ در حال جستجو..."
    local placeId = game.PlaceId
    local url = "https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=Asc&limit=100"
    
    local success, response = pcall(function()
        return game:HttpGet(url)
    end)
    
    if success and response then
        local data = HttpService:JSONDecode(response)
        local bestServer = nil
        local minPlayers = 999
        
        for _, server in pairs(data.data) do
            if server.playing < minPlayers and server.id ~= game.JobId then
                minPlayers = server.playing
                bestServer = server.id
            end
        end
        
        if bestServer then
            TeleportService:TeleportToPlaceInstance(placeId, bestServer, player)
        else
            serverBtn.Text = "❌ سروری پیدا نشد"
            task.wait(2)
            serverBtn.Text = "🚀 رفتن به خلوت‌ترین سرور"
        end
    else
        serverBtn.Text = "❌ خطا در اتصال"
        task.wait(2)
        serverBtn.Text = "🚀 رفتن به خلوت‌ترین سرور"
    end
end)

stopBtn.MouseButton1Click:Connect(function()
    isFarming = false
    isFlying = false
    isGoingUp = false
    isGoingDown = false
    startBtn.Text = "🌸 شروع فارم سریع 🌸"
    startBtn.BackgroundColor3 = Color3.fromRGB(255, 105, 180)
    flyBtn.Text = "🕊️ فعال‌سازی پرواز"
    flyBtn.BackgroundColor3 = Color3.fromRGB(255, 160, 190)
    flyBtn.TextColor3 = Color3.fromRGB(120, 0, 60)
    
    if flyBV then flyBV:Destroy() end
    if flyBG then flyBG:Destroy() end
    
    local char = player.Character
    if char and char:FindFirstChild("Humanoid") then
        char.Humanoid.PlatformStand = false
    end
end)

-- ===== جابجایی پنل =====
local dragging, dragStart, startPos
title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
    end
end)
title.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
