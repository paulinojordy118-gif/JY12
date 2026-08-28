-- JW CODE SNIPER - Interfaz actualizada

local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local UIStroke = Instance.new("UIStroke")
local Title = Instance.new("TextLabel")
local TopBar = Instance.new("Frame")
local CloseButton = Instance.new("TextButton")

-- Pestañas
local TabMain = Instance.new("TextButton")
local TabConfig = Instance.new("TextButton")
local ContainerMain = Instance.new("ScrollingFrame")
local ContainerConfig = Instance.new("ScrollingFrame")

-- Estilo base (Bordes rojos y diseño oscuro)
ScreenGui.Name = "JWCodeSniper"
ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false

MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
MainFrame.Position = UDim2.new(0.35, 0, 0.25, 0)
MainFrame.Size = UDim2.new(0, 320, 0, 400)
MainFrame.Active = true
MainFrame.Draggable = true

UIStroke.Parent = MainFrame
UIStroke.Color = Color3.fromRGB(255, 60, 60)
UIStroke.Thickness = 2

Title.Name = "Title"
Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Title.Size = UDim2.new(1, 0, 0, 35)
Title.Font = Enum.Font.SourceSansBold
Title.Text = "  JW CODE SNIPER"
Title.TextColor3 = Color3.fromRGB(255, 255, 25)
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left

CloseButton.Name = "CloseButton"
CloseButton.Parent = Title
CloseButton.BackgroundColor3 = Color3.fromRGB(230, 50, 50)
CloseButton.Position = UDim2.new(1, -30, 0.15, 0)
CloseButton.Size = UDim2.new(0, 24, 0, 24)
CloseButton.Font = Enum.Font.SourceSansBold
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 25)
CloseButton.TextSize = 14
CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Botones de Pestañas (MAIN / CONFIGURACIÓN)
TabMain.Name = "TabMain"
TabMain.Parent = MainFrame
TabMain.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
TabMain.Position = UDim2.new(0.05, 0, 0, 45)
TabMain.Size = UDim2.new(0, 130, 0, 28)
TabMain.Font = Enum.Font.SourceSansBold
TabMain.Text = "MAIN"
TabMain.TextColor3 = Color3.fromRGB(255, 255, 25)
TabMain.TextSize = 14

TabConfig.Name = "TabConfig"
TabConfig.Parent = MainFrame
TabConfig.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
TabConfig.Position = UDim2.new(0.52, 0, 0, 45)
TabConfig.Size = UDim2.new(0, 130, 0, 28)
TabConfig.Font = Enum.Font.SourceSansBold
TabConfig.Text = "CONFIGURACIÓN"
TabConfig.TextColor3 = Color3.fromRGB(180, 180, 180)
TabConfig.TextSize = 14

-- Contenedor MAIN
ContainerMain.Name = "ContainerMain"
ContainerMain.Parent = MainFrame
ContainerMain.BackgroundTransparency = 1
ContainerMain.Position = UDim2.new(0, 0, 0, 85)
ContainerMain.Size = UDim2.new(1, 0, 1, -90)
ContainerMain.CanvasSize = UDim2.new(0, 0, 0, 300)
ContainerMain.Visible = true

-- Contenedor CONFIGURACIÓN (Con Rejoin, Veces de envío, Delay y Nota)
ContainerConfig.Name = "ContainerConfig"
ContainerConfig.Parent = MainFrame
ContainerConfig.BackgroundTransparency = 1
ContainerConfig.Position = UDim2.new(0, 0, 0, 85)
ContainerConfig.Size = UDim2.new(1, 0, 1, -90)
ContainerConfig.CanvasSize = UDim2.new(0, 0, 0, 350)
ContainerConfig.Visible = false

-- Elementos de Configuración: Rejoin
local RejoinBtn = Instance.new("TextButton")
RejoinBtn.Parent = ContainerConfig
RejoinBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
RejoinBtn.Position = UDim2.new(0.1, 0, 0.05, 0)
RejoinBtn.Size = UDim2.new(0.8, 0, 0, 35)
RejoinBtn.Font = Enum.Font.SourceSansBold
RejoinBtn.Text = "Rejoin (Reiniciar Servidor)"
RejoinBtn.TextColor3 = Color3.fromRGB(100, 200, 255)
RejoinBtn.TextSize = 14
RejoinBtn.MouseButton1Click:Connect(function()
    local TeleportService = game:GetService("TeleportService")
    local Player = game:GetService("Players").LocalPlayer
    TeleportService:Teleport(game.PlaceId, Player)
end)

-- Nota debajo del Rejoin
local NotaLabel = Instance.new("TextLabel")
NotaLabel.Parent = ContainerConfig
NotaLabel.BackgroundTransparency = 1
NotaLabel.Position = UDim2.new(0.1, 0, 0.18, 0)
NotaLabel.Size = UDim2.new(0.8, 0, 0, 60)
NotaLabel.Font = Enum.Font.SourceSans
NotaLabel.Text = "NOTA: El Rejóin sirve, porque al poner el código, la barra de código se cacha por la velocidad. Por favor reiniciar después de usar para que le funcione. Muchas gracias."
NotaLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
NotaLabel.TextSize = 11
NotaLabel.TextWrapped = true

-- Veces de envío (Loop)
local LoopText = Instance.new("TextLabel")
LoopText.Parent = ContainerConfig
LoopText.BackgroundTransparency = 1
LoopText.Position = UDim2.new(0.1, 0, 0.38, 0)
LoopText.Size = UDim2.new(0.5, 0, 0, 30)
LoopText.Font = Enum.Font.SourceSansBold
LoopText.Text = "Veces de envío (Loop)"
LoopText.TextColor3 = Color3.fromRGB(255, 255, 255)
LoopText.TextSize = 13
LoopText.TextXAlignment = Enum.TextXAlignment.Left

local LoopVal = Instance.new("TextLabel")
LoopVal.Parent = ContainerConfig
LoopVal.BackgroundTransparency = 1
LoopVal.Position = UDim2.new(0.7, 0, 0.38, 0)
LoopVal.Size = UDim2.new(0.2, 0, 0, 30)
LoopVal.Font = Enum.Font.SourceSansBold
LoopVal.Text = "1"
LoopVal.TextColor3 = Color3.fromRGB(255, 255, 255)
LoopVal.TextSize = 14

-- Velocidad de ejecución (Delay en s)
local DelayText = Instance.new("TextLabel")
DelayText.Parent = ContainerConfig
DelayText.BackgroundTransparency = 1
DelayText.Position = UDim2.new(0.1, 0, 0.52, 0)
DelayText.Size = UDim2.new(0.8, 0, 0, 30)
DelayText.Font = Enum.Font.SourceSansBold
DelayText.Text = "Velocidad de ejecución (Delay en s):"
DelayText.TextColor3 = Color3.fromRGB(255, 255, 255)
DelayText.TextSize:eq = 13
DelayText.TextSize = 13
DelayText.TextXAlignment = Enum.TextXAlignment.Left

local DelayVal = Instance.new("TextLabel")
DelayVal.Parent = ContainerConfig
DelayVal.BackgroundTransparency = 1
DelayVal.Position = UDim2.new(0.1, 0, 0.62, 0)
DelayVal.Size = UDim2.new(0.8, 0, 0, 30)
DelayVal.Font = Enum.Font.SourceSansBold
DelayVal.Text = "0.3"
DelayVal.TextColor3 = Color3.fromRGB(255, 255, 255)
DelayVal.TextSize = 15

-- Lógica para cambiar entre pestañas
TabMain.MouseButton1Click:Connect(function()
    ContainerMain.Visible = true
    ContainerConfig.Visible = false
    TabMain.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    TabMain.TextColor3 = Color3.fromRGB(255, 255, 255)
    TabConfig.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    TabConfig.TextColor3 = Color3.fromRGB(180, 180, 180)
end)

TabConfig.MouseButton1Click:Connect(function()
    ContainerMain.Visible = false
    ContainerConfig.Visible = true
    TabConfig.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    TabConfig.TextColor3 = Color3.fromRGB(255, 255, 255)
    TabMain.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    TabMain.TextColor3 = Color3.fromRGB(180, 180, 180)
end)
