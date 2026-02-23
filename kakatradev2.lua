-- Servicios
local TweenService = game:GetService("TweenService")
local Player = game.Players.LocalPlayer

-- Crear GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = Player:WaitForChild("PlayerGui")

-- ==============================
-- PANTALLA NEGRA (SPLASH)
-- ==============================

local BlackScreen = Instance.new("Frame")
BlackScreen.Size = UDim2.new(1, 0, 1, 0)
BlackScreen.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
BlackScreen.BackgroundTransparency = 0.35 -- Negro transparente
BlackScreen.BorderSizePixel = 0
BlackScreen.Parent = ScreenGui
BlackScreen.ZIndex = 10

local SplashText = Instance.new("TextLabel")
SplashText.Size = UDim2.new(1, 0, 1, 0)
SplashText.BackgroundTransparency = 1
SplashText.Text = "Kaká Trade V2.4"
SplashText.Font = Enum.Font.GothamBold
SplashText.TextScaled = true
SplashText.TextColor3 = Color3.fromRGB(128, 0, 32)
SplashText.TextTransparency = 0
SplashText.Parent = BlackScreen
SplashText.ZIndex = 11

-- Esperar 1.5 segundos
task.wait(1.5)

-- Tween para desaparecer
local fadeInfo = TweenInfo.new(
	1, -- duración del fade
	Enum.EasingStyle.Quad,
	Enum.EasingDirection.Out
)

local fadeFrame = TweenService:Create(
	BlackScreen,
	fadeInfo,
	{BackgroundTransparency = 1}
)

local fadeText = TweenService:Create(
	SplashText,
	fadeInfo,
	{TextTransparency = 1}
)

fadeFrame:Play()
fadeText:Play()

fadeFrame.Completed:Wait()
BlackScreen:Destroy()

-- ==============================
-- PANEL PRINCIPAL
-- ==============================

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 260, 0, 180)
Frame.Position = UDim2.new(0.5, -130, 0.5, -90)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui
Frame.Active = true
Frame.Draggable = true

local UICorner = Instance.new("UICorner", Frame)
UICorner.CornerRadius = UDim.new(0, 12)

-- Título
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Title.Text = "Kaká Trade V2.4"
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.TextColor3 = Color3.fromRGB(128, 0, 32)
Title.Parent = Frame

local TitleCorner = Instance.new("UICorner", Title)
TitleCorner.CornerRadius = UDim.new(0, 10)

-- Botón Freeze Trade
local FreezeButton = Instance.new("TextButton")
FreezeButton.Size = UDim2.new(0.8, 0, 0, 35)
FreezeButton.Position = UDim2.new(0.1, 0, 0, 60)
FreezeButton.Text = "Freeze Trade"
FreezeButton.Font = Enum.Font.GothamBold
FreezeButton.TextSize = 14
FreezeButton.TextColor3 = Color3.new(1,1,1)
FreezeButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
FreezeButton.Parent = Frame

local FreezeCorner = Instance.new("UICorner", FreezeButton)
FreezeCorner.CornerRadius = UDim.new(0, 8)

FreezeButton.MouseButton1Click:Connect(function()
	-- No hace nada
end)

-- Botón Forzar Trade
local ForceButton = Instance.new("TextButton")
ForceButton.Size = UDim2.new(0.8, 0, 0, 35)
ForceButton.Position = UDim2.new(0.1, 0, 0, 110)
ForceButton.Text = "Forzar Trade"
ForceButton.Font = Enum.Font.GothamBold
ForceButton.TextSize = 14
ForceButton.TextColor3 = Color3.new(1,1,1)
ForceButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
ForceButton.Parent = Frame

local ForceCorner = Instance.new("UICorner", ForceButton)
ForceCorner.CornerRadius = UDim.new(0, 8)

ForceButton.MouseButton1Click:Connect(function()
	-- No hace nada
end)
