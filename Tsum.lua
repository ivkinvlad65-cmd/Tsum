-- TSUM [BETA] Limited Farm Hub
-- ESP + Teleport to Limited Items + Auto Buy

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local lp = Players.LocalPlayer

local espEnabled = true
local autoBuy = false
local autoTeleport = false

local limitedKeywords = {
    "Limited", "Rare", "Exclusive", "Drop", "Stone Island", "Bape", "Supreme", 
    "Nike", "Adidas", "Phone", "Hoodie", "Jacket", "Pant", "Cap", "Watch"
}

local highlights = {}

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = lp:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 320, 0, 400)
Frame.Position = UDim2.new(0.35, 0, 0.2, 0)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Draggable = true
Frame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
Title.Text = "TSUM Limited Hub"
Title.TextColor3 = Color3.fromRGB(0, 255, 200)
Title.TextSize = 24
Title.Font = Enum.Font.SourceSansBold
Title.Parent = Frame

local function CreateButton(text, y, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.9, 0, 0, 55)
    btn.Position = UDim2.new(0.05, 0, 0, y)
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    btn.Text = text
    btn.TextColor3 = Color3.new(1,1,1)
    btn.TextSize = 18
    btn.Font = Enum.Font.SourceSansBold
    btn.Parent = Frame
    btn.MouseButton1Click:Connect(callback)
    return btn
end

CreateButton("ESP: ON", 70, function(btn)
    espEnabled = not espEnabled
    btn.Text = "ESP: " .. (espEnabled and "ON" or "OFF")
    btn.BackgroundColor3 = espEnabled and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(40, 40, 40)
end)

CreateButton("Auto Buy: OFF", 135, function(btn)
    autoBuy = not autoBuy
    btn.Text = "Auto Buy: " .. (autoBuy and "ON" or "OFF")
    btn.BackgroundColor3 = autoBuy and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(40, 40, 40)
end)

CreateButton("Auto Teleport: OFF", 200, function(btn)
    autoTeleport = not autoTeleport
    btn.Text = "Auto Teleport: " .. (autoTeleport and "ON" or "OFF")
    btn.BackgroundColor3 = autoTeleport and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(40, 40, 40)
end)

-- Функция подсветки
local function AddHighlight(obj, color)
    if highlights[obj] then return end
    local hl = Instance.new("Highlight")
    hl.Adornee = obj
    hl.FillColor = color or Color3.fromRGB(0, 255, 100)
    hl.OutlineColor = Color3.fromRGB(255, 255, 0)
    hl.FillTransparency = 0.35
    hl.OutlineTransparency = 0
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Parent = obj
    highlights[obj] = hl
end

-- Основной цикл поиска
spawn(function()
    while true do
        RunService.Heartbeat:Wait()
        
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if obj:IsA("BasePart") or obj:IsA("Model") then
                local objName = obj.Name:lower()
                
                for _, keyword in ipairs(limitedKeywords) do
                    if objName:find(keyword:lower()) then
                        
                        -- ESP
                        if espEnabled then
                            AddHighlight(obj, Color3.fromRGB(0, 255, 150))
                        end
                        
                        -- Авто телепорт
                        if autoTeleport and lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then
                            local root = lp.Character.HumanoidRootPart
                            root.CFrame = obj:GetPivot() * CFrame.new(0, 5, 0)
                            wait(0.4)
                        end
                        
                        -- Авто покупка
                        if autoBuy then
                            local prompt = obj:FindFirstChildOfClass("ProximityPrompt")
                            if prompt then
                                fireproximityprompt(prompt, 0)
                                print("[TSUM] Покупка:", obj.Name)
                            end
                            
                            local click = obj:FindFirstChildOfClass("ClickDetector")
                            if click then
                                fireclickdetector(click)
                                print("[TSUM] ClickDetector:", obj.Name)
                            end
                        end
                    end
                end
            end
        end
    end
end)

print("TSUM Limited Hub загружен успешно!")
print("Включай функции в меню")
