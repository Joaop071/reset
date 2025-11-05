local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

-- Função Reset no mesmo lugar
local function resetNoLugar()
    local char = LocalPlayer.Character
    if not char then return end

    local hrp = char:FindFirstChild("HumanoidRootPart")
    local humanoid = char:FindFirstChild("Humanoid")
    if not hrp or not humanoid then return end

    local pos = hrp.Position
    humanoid.Health = 0

    LocalPlayer.CharacterAdded:Wait():WaitForChild("HumanoidRootPart").CFrame = CFrame.new(pos)
end

-- Criando GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.ResetOnSpawn = false
pcall(function() ScreenGui.Parent = game:GetService("CoreGui") end)
if not ScreenGui.Parent then
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 140, 0, 80) -- painel menor
Frame.Position = UDim2.new(0.5, -70, 0.5, -40) -- centralizado na tela
Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui

local Watermark = Instance.new("TextLabel")
Watermark.Size = UDim2.new(1, 0, 1, 0)
Watermark.Position = UDim2.new(0, 0, 0, 0)
Watermark.BackgroundTransparency = 1
Watermark.Text = "Chrono"
Watermark.Font = Enum.Font.SourceSansBold
Watermark.TextScaled = true
Watermark.TextColor3 = Color3.fromRGB(100, 100, 100)
Watermark.TextTransparency = 0.8 -- bem suave
Watermark.ZIndex = 0
Watermark.Parent = Frame

-- Barra superior para arrastar
local DragBar = Instance.new("Frame")
DragBar.Size = UDim2.new(1, 0, 0, 20)
DragBar.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
DragBar.ZIndex = 2
DragBar.Parent = Frame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -25, 1, 0)
Title.Position = UDim2.new(0, 5, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Chrono"
Title.Font = Enum.Font.SourceSansBold
Title.TextScaled = true
Title.TextColor3 = Color3.fromRGB(0, 200, 0)
Title.ZIndex = 2
Title.Parent = DragBar

-- Botão de fechar
local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 20, 0, 20)
CloseButton.Position = UDim2.new(1, -22, 0, 0)
CloseButton.Text = "X"
CloseButton.TextScaled = true
CloseButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseButton.TextColor3 = Color3.fromRGB(255,255,255)
CloseButton.ZIndex = 3
CloseButton.Parent = Frame
CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Função para criar botões
local function criarBotao(nome, posY, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0, 120, 0, 25) -- botão menor
    button.Position = UDim2.new(0, 10, 0, posY)
    button.Text = nome
    button.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.TextScaled = true
    button.ZIndex = 2
    button.Parent = Frame

    -- efeito de clique
    button.MouseButton1Down:Connect(function()
        button.BackgroundColor3 = Color3.fromRGB(100,100,100)
    end)
    button.MouseButton1Up:Connect(function()
        button.BackgroundColor3 = Color3.fromRGB(70,70,70)
    end)

    button.MouseButton1Click:Connect(callback)
end

-- Botão Reset
criarBotao("Reset no lugar", 25, resetNoLugar)
-- ===== Painel arrastável =====
local dragging = false
local dragInput, startPos, startMousePos

local function update(input)
    local viewport = workspace.CurrentCamera.ViewportSize
    local delta = input.Position - startMousePos
    local newX = math.clamp(startPos.X.Offset + delta.X, 0, viewport.X - Frame.AbsoluteSize.X)
    local newY = math.clamp(startPos.Y.Offset + delta.Y, 0, viewport.Y - Frame.AbsoluteSize.Y)
    Frame.Position = UDim2.new(0, newX, 0, newY)
end

DragBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        startMousePos = input.Position
        startPos = Frame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

DragBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)
