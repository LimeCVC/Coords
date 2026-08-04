local player = game.Players.LocalPlayer
local pgui = player:WaitForChild("PlayerGui")

-- Создание UI элементов прямо в игре
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "CoordTracker"
screenGui.ResetOnSpawn = false
screenGui.Parent = pgui

local textLabel = Instance.new("TextLabel")
textLabel.Size = UDim2.new(0, 250, 0, 50)
textLabel.Position = UDim2.new(0, 10, 0, 10) -- Позиция в левом верхнем углу
textLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
textLabel.BackgroundTransparency = 0.5
textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
textLabel.TextSize = 16
textLabel.Font = Enum.Font.SourceSansBold
textLabel.Parent = screenGui

-- Создание кнопки-крестика для закрытия
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 30, 0, 30) -- Размер кнопки
closeButton.Position = UDim2.new(1, -35, 0, 10) -- Позиция внутри textLabel (справа вверху)
closeButton.BackgroundColor3 = Color3.fromRGB(150, 0, 0) -- Красный фон
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.Text = "X"
closeButton.TextSize = 14
closeButton.Font = Enum.Font.SourceSansBold
closeButton.Parent = textLabel

task.spawn(function()
    while task.wait(0.1) do -- Быстрое обновление для точности при ходьбе
        if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local pos = player.Character.HumanoidRootPart.Position
            textLabel.Text = string.format("X: %.1f  Y: %.1f  Z: %.1f", pos.X, pos.Y, pos.Z)
        else
            textLabel.Text = "Персонаж не найден"
        end
    end
end)
