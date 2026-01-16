-- Guardar posición y teletransportarse (MÓVIL FIX)
-- ThiagoHub
-- Funciona en Delta / Mobile / Juegos que bloquean CoreGui

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local player = Players.LocalPlayer

-- Obtener HRP
local function getHRP()
    local char = player.Character or player.CharacterAdded:Wait()
    return char:WaitForChild("HumanoidRootPart")
end

local hrp = getHRP()

player.CharacterAdded:Connect(function()
    hrp = getHRP()
end)

-- Variable global
getgenv().SavedCFrame = getgenv().SavedCFrame or nil

-- Limpiar GUI previa
if CoreGui:FindFirstChild("SaveTeleportGUI") then
    CoreGui.SaveTeleportGUI:Destroy()
end

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "SaveTeleportGUI"
gui.ResetOnSpawn = false
gui.Parent = CoreGui

local frame = Instance.new("Frame")
frame.Parent = gui
frame.Size = UDim2.new(0, 300, 0, 170)
frame.Position = UDim2.new(0.5, -150, 0.6, -85)
frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true

Instance.new("UICorner", frame).CornerRadius = UDim.new(0,12)

-- Título
local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1,0,0,30)
title.BackgroundTransparency = 1
title.Text = "📌 Guardar Posición"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 16

-- ThiagoHub rojo
local hub = Instance.new("TextLabel", frame)
hub.Size = UDim2.new(1,0,0,20)
hub.Position = UDim2.new(0,0,0,28)
hub.BackgroundTransparency = 1
hub.Text = "ThiagoHub"
hub.TextColor3 = Color3.fromRGB(255,60,60)
hub.Font = Enum.Font.GothamBold
hub.TextSize = 14

-- Botón Guardar
local saveBtn = Instance.new("TextButton", frame)
saveBtn.Size = UDim2.new(0.9,0,0,40)
saveBtn.Position = UDim2.new(0.05,0,0.42,0)
saveBtn.Text = "📍 Guardar posición"
saveBtn.TextColor3 = Color3.new(1,1,1)
saveBtn.BackgroundColor3 = Color3.fromRGB(70,130,180)
saveBtn.Font = Enum.Font.Gotham
saveBtn.TextSize = 14
Instance.new("UICorner", saveBtn)

-- Botón Ir
local goBtn = Instance.new("TextButton", frame)
goBtn.Size = UDim2.new(0.9,0,0,40)
goBtn.Position = UDim2.new(0.05,0,0.70,0)
goBtn.Text = "🚀 Ir a la posición"
goBtn.TextColor3 = Color3.new(1,1,1)
goBtn.BackgroundColor3 = Color3.fromRGB(60,180,120)
goBtn.Font = Enum.Font.Gotham
goBtn.TextSize = 14
Instance.new("UICorner", goBtn)

-- Guardar posición
saveBtn.MouseButton1Click:Connect(function()
    if hrp then
        getgenv().SavedCFrame = hrp.CFrame
        saveBtn.Text = "✅ Guardado"
        task.wait(1)
        saveBtn.Text = "📍 Guardar posición"
    end
end)

-- Teletransportar
goBtn.MouseButton1Click:Connect(function()
    if getgenv().SavedCFrame and hrp then
        hrp.CFrame = getgenv().SavedCFrame
    else
        goBtn.Text = "❌ No guardado"
        task.wait(1)
        goBtn.Text = "🚀 Ir a la posición"
    end
end)
