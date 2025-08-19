-- MainScript.lua - Prospecting Menu Script by ChatGPT
-- Menú simple con AutoFarm, WalkSpeed y JumpPower

-- Services
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

-- Crear GUI
local ScreenGui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0, 250, 0, 180)
Frame.Position = UDim2.new(0.5, -125, 0.5, -90)
Frame.BackgroundColor3 = Color3.fromRGB(30,30,30)
Frame.Active = true
Frame.Draggable = true

-- Título
local Title = Instance.new("TextLabel", Frame)
Title.Size = UDim2.new(1,0,0,30)
Title.Text = "Prospecting Menu"
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.BackgroundColor3 = Color3.fromRGB(50,50,50)

-- Función para crear botones
local function createButton(name, yPos, callback)
    local btn = Instance.new("TextButton", Frame)
    btn.Size = UDim2.new(1,-20,0,30)
    btn.Position = UDim2.new(0,10,0,yPos)
    btn.Text = name
    btn.BackgroundColor3 = Color3.fromRGB(70,70,70)
    btn.TextColor3 = Color3.fromRGB(255,255,255)
    btn.MouseButton1Click:Connect(callback)
end

-- AUTO FARM
local autofarmEnabled = false
createButton("Auto Farm", 40, function()
    autofarmEnabled = not autofarmEnabled
    if autofarmEnabled then
        Title.Text = "Auto Farm: ON"
        task.spawn(function()
            while autofarmEnabled do
                task.wait(0.5)
                for _, v in pairs(workspace:GetDescendants()) do
                    if v:IsA("Part") and v.Name == "Ore" then
                        humanoid:MoveTo(v.Position)
                        task.wait(0.5)
                        local tool = character:FindFirstChildOfClass("Tool")
                        if tool then tool:Activate() end
                    end
                end
            end
        end)
    else
        Title.Text = "Auto Farm: OFF"
    end
end)

-- WalkSpeed
createButton("Set WalkSpeed 50", 80, function()
    humanoid.WalkSpeed = 50
end)

-- JumpPower
createButton("Set JumpPower 120", 120, function()
    humanoid.JumpPower = 120
end)
