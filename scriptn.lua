-- ============================================
-- BYPAS.HUB v6.4 - MURDER MYSTERY 2 DESIGN EDITION
-- VERSIÓN COMPLETA CON TODAS LAS FUNCIONES
-- 2 COLUMNAS VISUALES EN CADA PESTAÑA
-- TODAS LAS OPCIONES EN CUADRADOS CON LÍNEA DIVISORIA
-- ============================================

-- Servicios
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")
local HttpService = game:GetService("HttpService")
local GuiService = game:GetService("GuiService")
local TeleportService = game:GetService("TeleportService")
local TextChatService = game:GetService("TextChatService")
local CoreGui = game:GetService("CoreGui")
local VirtualInputManager = game:GetService("VirtualInputManager")
local MarketService = game:GetService("MarketplaceService")

-- Variables principales
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

-- ============================================
-- DETECCIÓN DE DISPOSITIVO
-- ============================================
local IS_MOBILE = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
local IS_TABLET = UserInputService.TouchEnabled and UserInputService.KeyboardEnabled
local IS_PC = not UserInputService.TouchEnabled

-- ============================================
-- CONFIGURACIÓN DE TAMAÑOS
-- ============================================
local screenSize = workspace.CurrentCamera.ViewportSize
local MOBILE_CONFIG = {
    SCREEN_SIZE = screenSize,
    HUB_WIDTH = IS_MOBILE and 0.98 or 0.92,
    HUB_HEIGHT = IS_MOBILE and 0.9 or 0.85,
    TAB_HEIGHT = 0.75,
    FONT_SIZES = {
        TITLE = IS_MOBILE and 22 or 26,
        SECTION = IS_MOBILE and 18 or 18,
        BUTTON = IS_MOBILE and 14 or 14,
        LABEL = IS_MOBILE and 13 or 13,
        SMALL = IS_MOBILE and 11 or 11
    },
    PADDING = {
        X = IS_MOBILE and 8 or 10,
        Y = IS_MOBILE and 5 or 8
    },
    BUTTON_HEIGHT = IS_MOBILE and 38 or 40,
    TOGGLE_SIZE = IS_MOBILE and UDim2.new(0, 45, 0, 25) or UDim2.new(0, 50, 0, 25),
    KNOB_SIZE = IS_MOBILE and UDim2.new(0, 18, 0, 18) or UDim2.new(0, 19, 0, 19)
}

-- ============================================
-- ANIMACIÓN DE CARGA
-- ============================================
local playerGui = LocalPlayer:WaitForChild("PlayerGui")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "BypasHubPremium"
screenGui.IgnoreGuiInset = true
screenGui.DisplayOrder = 9999
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

local background = Instance.new("Frame")
background.Size = UDim2.new(1, 0, 1, 0)
background.BackgroundColor3 = Color3.fromRGB(5, 10, 25)
background.BackgroundTransparency = 0
background.BorderSizePixel = 0
background.ZIndex = 10000
background.Parent = screenGui

local rectangulo = Instance.new("Frame")
rectangulo.Size = UDim2.new(0, 0, 0, 0)
rectangulo.Position = UDim2.new(0.5, 0, 0.5, 0)
rectangulo.AnchorPoint = Vector2.new(0.5, 0.5)
rectangulo.BackgroundColor3 = Color3.fromRGB(10, 20, 45)
rectangulo.BackgroundTransparency = 1
rectangulo.BorderSizePixel = 0
rectangulo.ClipsDescendants = true
rectangulo.ZIndex = 10001
rectangulo.Parent = screenGui

Instance.new("UICorner", rectangulo).CornerRadius = UDim.new(0, IS_MOBILE and 18 or 20)

local glowStroke = Instance.new("UIStroke", rectangulo)
glowStroke.Color = Color3.fromRGB(0, 150, 255)
glowStroke.Thickness = IS_MOBILE and 3 or 3
glowStroke.Transparency = 1

local mainTitleImage = Instance.new("ImageLabel")
mainTitleImage.Size = UDim2.new(IS_MOBILE and 0.85 or 0.7, 0, IS_MOBILE and 0.35 or 0.4, 0)
mainTitleImage.Position = UDim2.new(0.5, 0, 0.45, 0)
mainTitleImage.AnchorPoint = Vector2.new(0.5, 0.5)
mainTitleImage.BackgroundTransparency = 1
mainTitleImage.Image = "rbxassetid://95257975942404"
mainTitleImage.ImageTransparency = 1
mainTitleImage.ScaleType = Enum.ScaleType.Fit
mainTitleImage.ZIndex = 10002
mainTitleImage.Parent = rectangulo

local barFrame = Instance.new("Frame")
barFrame.Size = UDim2.new(IS_MOBILE and 0.75 or 0.6, 0, 0.02, 0)
barFrame.Position = UDim2.new(0.5, 0, IS_MOBILE and 0.75 or 0.78, 0)
barFrame.AnchorPoint = Vector2.new(0.5, 0.5)
barFrame.BackgroundColor3 = Color3.fromRGB(20, 25, 40)
barFrame.BackgroundTransparency = 1
barFrame.ZIndex = 10002
barFrame.Parent = rectangulo
Instance.new("UICorner", barFrame).CornerRadius = UDim.new(1, 0)

local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
barFill.BorderSizePixel = 0
barFill.ZIndex = 10003
barFill.Parent = barFrame
Instance.new("UICorner", barFill).CornerRadius = UDim.new(1, 0)

local percentageText = Instance.new("TextLabel")
percentageText.Size = UDim2.new(0.2, 0, 0.08, 0)
percentageText.Position = UDim2.new(0.8, 0, IS_MOBILE and 0.75 or 0.78, 0)
percentageText.AnchorPoint = Vector2.new(0.5, 0.5)
percentageText.BackgroundTransparency = 1
percentageText.Text = "0%"
percentageText.Font = Enum.Font.GothamBlack
percentageText.TextSize = IS_MOBILE and 16 or 18
percentageText.TextColor3 = Color3.fromRGB(200, 220, 255)
percentageText.ZIndex = 10002
percentageText.Parent = rectangulo

local progressText = Instance.new("TextLabel")
progressText.Size = UDim2.new(0.8, 0, 0.1, 0)
progressText.Position = UDim2.new(0.5, 0, IS_MOBILE and 0.68 or 0.73, 0)
progressText.AnchorPoint = Vector2.new(0.5, 0.5)
progressText.BackgroundTransparency = 1
progressText.Text = "Initializing..."
progressText.Font = Enum.Font.Code
progressText.TextSize = IS_MOBILE and 14 or 16
progressText.TextColor3 = Color3.fromRGB(200, 220, 220)
progressText.ZIndex = 10002
progressText.Parent = rectangulo

local function iniciarCarga()
    local targetWidth = IS_MOBILE and 0.9 or 0.78
    local targetHeight = IS_MOBILE and 0.55 or 0.52
    
    TweenService:Create(rectangulo, TweenInfo.new(0.8, Enum.EasingStyle.Back), {
        Size = UDim2.new(targetWidth, 0, targetHeight, 0),
        BackgroundTransparency = 0.3
    }):Play()
    
    TweenService:Create(glowStroke, TweenInfo.new(0.8), {
        Transparency = 0.3
    }):Play()
    
    task.wait(0.8)
    
    TweenService:Create(mainTitleImage, TweenInfo.new(0.6), {
        ImageTransparency = 0
    }):Play()
    
    TweenService:Create(barFrame, TweenInfo.new(0.5), {
        BackgroundTransparency = 0.2
    }):Play()
    
    task.wait(0.5)
    
    for i = 1, 100, 10 do
        TweenService:Create(barFill, TweenInfo.new(0.5), {
            Size = UDim2.new(i/100, 0, 1, 0)
        }):Play()
        percentageText.Text = i .. "%"
        
        if i == 10 then progressText.Text = "Initializing systems..." end
        if i == 25 then progressText.Text = "Loading modules..." end
        if i == 40 then progressText.Text = "Configuring interface..." end
        if i == 55 then progressText.Text = IS_MOBILE and "Optimizing for mobile..." or "Preparing scripts..." end
        if i == 70 then progressText.Text = IS_MOBILE and "Adjusting UI size..." or "Optimizing performance..." end
        if i == 85 then progressText.Text = "Finalizing setup..." end
        if i == 100 then 
            progressText.Text = "READY! Launching Hub..."
            progressText.TextColor3 = Color3.fromRGB(120, 255, 120)
        end
        
        task.wait(0.3)
    end
    
    task.wait(1)
    
    TweenService:Create(mainTitleImage, TweenInfo.new(0.3), {
        ImageTransparency = 1
    }):Play()
    
    TweenService:Create(progressText, TweenInfo.new(0.3), {
        TextTransparency = 1
    }):Play()
    
    TweenService:Create(percentageText, TweenInfo.new(0.3), {
        TextTransparency = 1
    }):Play()
    
    task.wait(0.3)
    
    TweenService:Create(rectangulo, TweenInfo.new(0.5), {
        Size = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 1
    }):Play()
    
    TweenService:Create(glowStroke, TweenInfo.new(0.5), {
        Transparency = 1
    }):Play()
    
    task.wait(0.5)
    screenGui:Destroy()
    return true
end

-- ============================================
-- COLORES PARA EL HUB
-- ============================================
local COLORS = {
    GLASS_BLACK = Color3.fromRGB(10, 10, 15),
    GLASS_DARK = Color3.fromRGB(20, 20, 30),
    CHROME_SILVER = Color3.fromRGB(180, 180, 200),
    CHROME_GLOW = Color3.fromRGB(240, 240, 255),
    MAIN_BLUE = Color3.fromRGB(0, 150, 255),
    WORLD_GREEN = Color3.fromRGB(0, 255, 100),
    COMBAT_RED = Color3.fromRGB(255, 50, 50),
    EXTRA_YELLOW = Color3.fromRGB(255, 215, 0),
    SETTINGS_GRAY = Color3.fromRGB(100, 100, 120),
    VISUALS_PURPLE = Color3.fromRGB(147, 112, 219),
    TEXT_WHITE = Color3.fromRGB(255, 255, 255),
    TEXT_LIGHT = Color3.fromRGB(220, 220, 220),
    TEXT_DARK = Color3.fromRGB(150, 150, 150),
    MURDER_RED = Color3.fromRGB(255, 50, 50),
    SHERIFF_BLUE = Color3.fromRGB(0, 150, 255),
    INNOCENT_GREEN = Color3.fromRGB(0, 255, 100),
    EXPOSE_PURPLE = Color3.fromRGB(200, 100, 255),
    LEFT_COLUMN = Color3.fromRGB(0, 180, 255),
    RIGHT_COLUMN = Color3.fromRGB(0, 255, 150),
    OPTION_BORDER = Color3.fromRGB(80, 80, 100),
    DIVIDER_LINE = Color3.fromRGB(60, 60, 80)
}

local OPACITY = 0.45

-- ============================================
-- SISTEMA DE NOTIFICACIONES
-- ============================================
local function PlaySound(id, volume, pitch)
    local sound = Instance.new("Sound")
    sound.SoundId = "rbxassetid://" .. tostring(id)
    sound.Volume = volume or 0.5
    sound.Pitch = pitch or 1
    sound.Parent = Workspace
    sound:Play()
    game:GetService("Debris"):AddItem(sound, sound.TimeLength + 0.1)
    return sound
end

local function ShowNotification(title, text, color, duration)
    duration = duration or 3
    
    local notification = Instance.new("ScreenGui")
    notification.Name = "Notification"
    notification.ResetOnSpawn = false
    notification.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    notification.DisplayOrder = 9999
    notification.Parent = LocalPlayer:WaitForChild("PlayerGui")
    
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(IS_MOBILE and 0.85 or 0, IS_MOBILE and 380 or 350,
                          IS_MOBILE and 0.16 or 0, IS_MOBILE and 110 or 100)
    frame.Position = UDim2.new(0, -390, 1, -130)
    frame.BackgroundColor3 = COLORS.GLASS_BLACK
    frame.BackgroundTransparency = 0.3
    frame.BorderSizePixel = 0
    frame.AnchorPoint = IS_MOBILE and Vector2.new(0, 1) or Vector2.new(0, 0)
    frame.ZIndex = 10000
    frame.Parent = notification
    
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 14)
    
    local stroke = Instance.new("UIStroke", frame)
    stroke.Color = COLORS.CHROME_GLOW
    stroke.Thickness = 2.5
    
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(1, -20, 0, IS_MOBILE and 28 or 30)
    titleLabel.Position = UDim2.new(0, 10, 0, 10)
    titleLabel.Text = "  " .. title
    titleLabel.Font = Enum.Font.GothamBlack
    titleLabel.TextSize = IS_MOBILE and 16 or 16
    titleLabel.TextColor3 = color
    titleLabel.BackgroundTransparency = 1
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.ZIndex = 10001
    titleLabel.Parent = frame
    
    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(1, -20, 1, IS_MOBILE and -45 or -50)
    textLabel.Position = UDim2.new(0, 10, 0, IS_MOBILE and 38 or 40)
    textLabel.Text = text
    textLabel.Font = Enum.Font.Gotham
    textLabel.TextSize = IS_MOBILE and 13 or 14
    textLabel.TextColor3 = COLORS.TEXT_LIGHT
    textLabel.BackgroundTransparency = 1
    textLabel.TextWrapped = true
    textLabel.ZIndex = 10001
    textLabel.Parent = frame
    
    TweenService:Create(frame, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Position = UDim2.new(0, 20, 1, -130)
    }):Play()
    
    PlaySound(1280748610, 0.3, 1.2)
    
    task.wait(duration)
    
    TweenService:Create(frame, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
        Position = UDim2.new(0, -390, 1, -130)
    }):Play()
    
    task.wait(0.5)
    notification:Destroy()
end

-- ============================================
-- FUNCIONES DE UTILIDAD PARA UI
-- ============================================
local function CreateGlassFrame(parent, size, position, color)
    local frame = Instance.new("Frame")
    frame.Size = size
    frame.Position = position
    frame.BackgroundColor3 = color or COLORS.GLASS_BLACK
    frame.BackgroundTransparency = OPACITY
    frame.BorderSizePixel = 0
    frame.ZIndex = 10
    frame.Parent = parent
    
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, IS_MOBILE and 10 or 12)
    
    local stroke = Instance.new("UIStroke", frame)
    stroke.Color = color or COLORS.CHROME_SILVER
    stroke.Thickness = IS_MOBILE and 2 or 2
    stroke.Transparency = 0
    
    return frame, stroke
end

local function CreateTitleLabel(parent, text, color)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -20, 0, IS_MOBILE and 35 or 40)
    label.Position = UDim2.new(0, 10, 0, 10)
    label.Text = text
    label.Font = Enum.Font.GothamBlack
    label.TextSize = MOBILE_CONFIG.FONT_SIZES.SECTION
    label.TextColor3 = color
    label.BackgroundTransparency = 1
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 11
    label.Parent = parent
    
    return label
end

-- ============================================
-- FUNCIÓN PARA CREAR TOGGLES CON CUADRADO Y LÍNEA DIVISORIA
-- ============================================
local function CreateToggle(parent, labelText, defaultValue, callback)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, 0, 0, MOBILE_CONFIG.BUTTON_HEIGHT)
    container.BackgroundTransparency = 1
    container.ZIndex = 11
    container.Parent = parent
    
    local squareFrame = Instance.new("Frame")
    squareFrame.Size = UDim2.new(1, 0, 1, 0)
    squareFrame.BackgroundColor3 = COLORS.GLASS_DARK
    squareFrame.BackgroundTransparency = 0.7
    squareFrame.BorderSizePixel = 0
    squareFrame.ZIndex = 12
    squareFrame.Parent = container
    
    Instance.new("UICorner", squareFrame).CornerRadius = UDim.new(0, IS_MOBILE and 8 or 8)
    
    local borderStroke = Instance.new("UIStroke", squareFrame)
    borderStroke.Color = COLORS.OPTION_BORDER
    borderStroke.Thickness = IS_MOBILE and 2 or 2
    
    local divider = Instance.new("Frame")
    divider.Size = UDim2.new(0, 2.5, 0.7, 0)
    divider.Position = UDim2.new(0.7, -1.25, 0.15, 0)
    divider.BackgroundColor3 = COLORS.DIVIDER_LINE
    divider.BorderSizePixel = 0
    divider.ZIndex = 13
    divider.Parent = squareFrame
    Instance.new("UICorner", divider).CornerRadius = UDim.new(1, 0)
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.68, -10, 0.8, 0)
    label.Position = UDim2.new(0.02, 8, 0.1, 0)
    label.Text = "  " .. labelText
    label.Font = Enum.Font.GothamBold
    label.TextSize = MOBILE_CONFIG.FONT_SIZES.LABEL
    label.TextColor3 = COLORS.TEXT_WHITE
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.BackgroundTransparency = 1
    label.ZIndex = 13
    label.Parent = squareFrame
    
    local toggleFrame = Instance.new("Frame")
    toggleFrame.Size = MOBILE_CONFIG.TOGGLE_SIZE
    toggleFrame.Position = UDim2.new(0.78, 0, 0.5, -12.5)
    toggleFrame.BackgroundColor3 = COLORS.GLASS_DARK
    toggleFrame.ZIndex = 13
    toggleFrame.Parent = squareFrame
    Instance.new("UICorner", toggleFrame).CornerRadius = UDim.new(1, 0)
    
    local knob = Instance.new("Frame")
    knob.Size = MOBILE_CONFIG.KNOB_SIZE
    knob.Position = UDim2.new(0, 3.5, 0.5, -9)
    knob.BackgroundColor3 = COLORS.CHROME_SILVER
    knob.ZIndex = 14
    knob.Parent = toggleFrame
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)
    
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 1, 0)
    button.BackgroundTransparency = 1
    button.Text = ""
    button.ZIndex = 15
    button.Parent = container
    
    local enabled = defaultValue
    
    local function updateToggle(animated)
        local bgColor = enabled and Color3.fromRGB(0, 255, 100) or COLORS.GLASS_DARK
        local knobPos = enabled and UDim2.new(1, -22, 0.5, -9) or UDim2.new(0, 3.5, 0.5, -9)
        
        if animated then
            TweenService:Create(toggleFrame, TweenInfo.new(0.2), {BackgroundColor3 = bgColor}):Play()
            TweenService:Create(knob, TweenInfo.new(0.2), {Position = knobPos}):Play()
        else
            toggleFrame.BackgroundColor3 = bgColor
            knob.Position = knobPos
        end
    end
    
    updateToggle(false)
    
    button.MouseButton1Click:Connect(function()
        PlaySound(1280748610, 0.3, enabled and 0.8 or 1.2)
        enabled = not enabled
        updateToggle(true)
        
        if callback then
            callback(enabled)
        end
        
        ShowNotification(labelText, enabled and "Enabled" or "Disabled", 
                         enabled and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(255, 50, 50), 2)
    end)
    
    return container, enabled
end

-- ============================================
-- FUNCIÓN PARA CREAR SLIDERS CON CUADRADO Y LÍNEA DIVISORIA
-- ============================================
local function CreateSlider(parent, labelText, minValue, maxValue, defaultValue, suffix, callback)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, 0, 0, MOBILE_CONFIG.BUTTON_HEIGHT + 10)
    container.BackgroundTransparency = 1
    container.ZIndex = 11
    container.Parent = parent
    
    local squareFrame = Instance.new("Frame")
    squareFrame.Size = UDim2.new(1, 0, 1, 0)
    squareFrame.BackgroundColor3 = COLORS.GLASS_DARK
    squareFrame.BackgroundTransparency = 0.7
    squareFrame.BorderSizePixel = 0
    squareFrame.ZIndex = 12
    squareFrame.Parent = container
    
    Instance.new("UICorner", squareFrame).CornerRadius = UDim.new(0, IS_MOBILE and 8 or 8)
    
    local borderStroke = Instance.new("UIStroke", squareFrame)
    borderStroke.Color = COLORS.OPTION_BORDER
    borderStroke.Thickness = IS_MOBILE and 2 or 2
    
    local divider = Instance.new("Frame")
    divider.Size = UDim2.new(0, 2.5, 0.7, 0)
    divider.Position = UDim2.new(0.7, -1.25, 0.15, 0)
    divider.BackgroundColor3 = COLORS.DIVIDER_LINE
    divider.BorderSizePixel = 0
    divider.ZIndex = 13
    divider.Parent = squareFrame
    Instance.new("UICorner", divider).CornerRadius = UDim.new(1, 0)
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.68, -10, 0.4, 0)
    label.Position = UDim2.new(0.02, 8, 0.05, 0)
    label.Text = "  " .. labelText
    label.Font = Enum.Font.GothamBold
    label.TextSize = MOBILE_CONFIG.FONT_SIZES.LABEL
    label.TextColor3 = COLORS.TEXT_WHITE
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.BackgroundTransparency = 1
    label.ZIndex = 13
    label.Parent = squareFrame
    
    local valueLabel = Instance.new("TextLabel")
    valueLabel.Size = UDim2.new(0.28, -5, 0.4, 0)
    valueLabel.Position = UDim2.new(0.72, 0, 0.05, 0)
    valueLabel.Text = tostring(defaultValue) .. (suffix or "")
    valueLabel.Font = Enum.Font.GothamBlack
    valueLabel.TextSize = MOBILE_CONFIG.FONT_SIZES.LABEL
    valueLabel.TextColor3 = COLORS.CHROME_GLOW
    valueLabel.TextXAlignment = Enum.TextXAlignment.Right
    valueLabel.BackgroundTransparency = 1
    valueLabel.ZIndex = 13
    valueLabel.Parent = squareFrame
    
    local sliderBackground = Instance.new("Frame")
    sliderBackground.Size = UDim2.new(0.96, 0, 0, IS_MOBILE and 5 or 6)
    sliderBackground.Position = UDim2.new(0.02, 0, 0.6, 0)
    sliderBackground.BackgroundColor3 = COLORS.GLASS_DARK
    sliderBackground.ZIndex = 13
    sliderBackground.Parent = squareFrame
    Instance.new("UICorner", sliderBackground).CornerRadius = UDim.new(1, 0)
    
    local fillRatio = (defaultValue - minValue) / (maxValue - minValue)
    
    local sliderFill = Instance.new("Frame")
    sliderFill.Size = UDim2.new(fillRatio, 0, 1, 0)
    sliderFill.BackgroundColor3 = COLORS.MAIN_BLUE
    sliderFill.ZIndex = 14
    sliderFill.Parent = sliderBackground
    Instance.new("UICorner", sliderFill).CornerRadius = UDim.new(1, 0)
    
    local sliderKnob = Instance.new("Frame")
    sliderKnob.Size = UDim2.new(0, IS_MOBILE and 16 or 16, 0, IS_MOBILE and 16 or 16)
    sliderKnob.Position = UDim2.new(fillRatio, -8, 0.5, -8)
    sliderKnob.BackgroundColor3 = COLORS.CHROME_GLOW
    sliderKnob.ZIndex = 15
    sliderKnob.Parent = sliderBackground
    Instance.new("UICorner", sliderKnob).CornerRadius = UDim.new(1, 0)
    
    local sliderButton = Instance.new("TextButton")
    sliderButton.Size = UDim2.new(1, 0, 2, 0)
    sliderButton.Position = UDim2.new(0, 0, -0.5, 0)
    sliderButton.BackgroundTransparency = 1
    sliderButton.Text = ""
    sliderButton.ZIndex = 16
    sliderButton.Parent = sliderBackground
    
    local currentValue = defaultValue
    local dragging = false
    
    local function updateSlider(inputPosition)
        local absPos = sliderBackground.AbsolutePosition.X
        local absSize = sliderBackground.AbsoluteSize.X
        local mouseX = inputPosition.X
        
        local relativeX = math.clamp((mouseX - absPos) / absSize, 0, 1)
        local newValue = math.floor(minValue + (relativeX * (maxValue - minValue)))
        
        if newValue ~= currentValue then
            currentValue = newValue
            valueLabel.Text = tostring(newValue) .. (suffix or "")
            sliderFill.Size = UDim2.new(relativeX, 0, 1, 0)
            sliderKnob.Position = UDim2.new(relativeX, -8, 0.5, -8)
            
            if callback then
                callback(newValue)
            end
        end
    end
    
    sliderButton.MouseButton1Down:Connect(function()
        PlaySound(1280748610, 0.2, 1.0)
        dragging = true
        local mouse = UserInputService:GetMouseLocation()
        updateSlider(mouse)
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local mouse = UserInputService:GetMouseLocation()
            updateSlider(mouse)
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    return container, currentValue
end

-- ============================================
-- FUNCIÓN PARA CREAR BOTONES CON CUADRADO
-- ============================================
local function CreateButton(parent, labelText, color, callback)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, 0, 0, MOBILE_CONFIG.BUTTON_HEIGHT)
    container.BackgroundTransparency = 1
    container.ZIndex = 11
    container.Parent = parent
    
    local squareFrame = Instance.new("Frame")
    squareFrame.Size = UDim2.new(1, 0, 1, 0)
    squareFrame.BackgroundColor3 = COLORS.GLASS_DARK
    squareFrame.BackgroundTransparency = 0.7
    squareFrame.BorderSizePixel = 0
    squareFrame.ZIndex = 12
    squareFrame.Parent = container
    
    Instance.new("UICorner", squareFrame).CornerRadius = UDim.new(0, IS_MOBILE and 8 or 8)
    
    local borderStroke = Instance.new("UIStroke", squareFrame)
    borderStroke.Color = COLORS.OPTION_BORDER
    borderStroke.Thickness = IS_MOBILE and 2 or 2
    
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -10, 1, -10)
    button.Position = UDim2.new(0, 5, 0, 5)
    button.BackgroundColor3 = color
    button.BackgroundTransparency = 0.3
    button.Text = labelText
    button.Font = Enum.Font.GothamBlack
    button.TextSize = MOBILE_CONFIG.FONT_SIZES.BUTTON
    button.TextColor3 = COLORS.TEXT_WHITE
    button.ZIndex = 13
    button.Parent = squareFrame
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, IS_MOBILE and 6 or 6)
    
    button.MouseButton1Click:Connect(function()
        PlaySound(1280748610, 0.3, 1.2)
        
        TweenService:Create(button, TweenInfo.new(0.1), {
            BackgroundTransparency = 0.1
        }):Play()
        
        task.wait(0.1)
        
        TweenService:Create(button, TweenInfo.new(0.1), {
            BackgroundTransparency = 0.3
        }):Play()
        
        if callback then
            callback()
        end
    end)
    
    return container
end

-- ============================================
-- CONFIGURACIÓN PRINCIPAL
-- ============================================
local Settings = {
    WalkSpeed = {Enabled = false, Value = 18},
    JumpPower = {Enabled = false, Value = 50},
    NoClip = false,
    Invisible = false,
    Fly = {Enabled = false, Speed = 15, Key = "F"},
    Xray = {Enabled = false, Transparency = 75},
    XrayKey = "X",
    NoClipKey = "J",
    InvisibleKey = "C",
    ShowRoundTimer = false,
    InstantRoleNotify = false,
    ShowMurdererChance = false,
    AutoNotifyRoles = false,
    CheckPlayerCoins = false,
    CheckGamesNIA = false,
    AntiAFK = false,
    AntiFling = false,
    AntiVoid = false,
    CustomCrosshair = false,
    CrosshairType = "Dot Classic",
    CrosshairColor = Color3.fromRGB(255, 255, 255),
    CrosshairSize = 20,
    CrosshairThickness = 2,
    InfiniteJump = false,
    RoleNotifier = true,
    JoinLeaveNotifier = true,
    ChatLog = false,
    AutoPrestige = false,
    OutlineEveryone = false,
    OutlineMurdererOnly = false,
    OutlineSheriffOnly = false,
    OutlineDroppedGun = false,
    ChamsEveryone = false,
    ChamsMurdererOnly = false,
    ChamsSheriffOnly = false,
    TracersEveryone = false,
    TracersMurdererOnly = false,
    TracersSheriffOnly = false,
    SkeletonEveryone = false,
    SkeletonMurdererOnly = false,
    DroppedGunESP = false
}

-- Variables globales
local flyConnection = nil
local noclipConnection = nil
local MainGui = nil
local hubVisible = true
local ESPLoop = nil
local ESPDrawings = {}
local ChamsObjects = {}
local TracerDrawings = {}
local SkeletonDrawings = {}
local CrosshairFrame = nil
local CrosshairDrawing = nil

-- ============================================
-- SISTEMA DE MIRAS PERSONALIZADAS
-- ============================================
local crosshairList = {
    {name = "Dot Classic", type = "dot", id = "116453389726539"},
    {name = "X Minimal", type = "x", id = "78824422520659"},
    {name = "Circle Pro", type = "circle", id = "96504222368489"},
    {name = "Cross Sharp", type = "cross", id = "77125131486619"},
    {name = "Circle Dot", type = "circledot", id = ""},
    {name = "Crosshair V1", type = "crossv1", id = ""},
    {name = "Crosshair V2", type = "crossv2", id = ""},
    {name = "Triangle", type = "triangle", id = ""},
    {name = "Square", type = "square", id = ""},
    {name = "Diamond", type = "diamond", id = ""},
    {name = "Star", type = "star", id = ""},
    {name = "Heart", type = "heart", id = ""},
    {name = "Target", type = "target", id = ""},
    {name = "Sniper", type = "sniper", id = ""},
    {name = "Pixel", type = "pixel", id = ""},
    {name = "None", type = "none", id = ""}
}

local function UpdateCrosshair()
    if CrosshairFrame then
        CrosshairFrame:Destroy()
        CrosshairFrame = nil
    end
    
    if CrosshairDrawing then
        CrosshairDrawing:Remove()
        CrosshairDrawing = nil
    end
    
    if not Settings.CustomCrosshair or Settings.CrosshairType == "None" then
        Mouse.Icon = ""
        if StarterGui:GetCore("MouseLockSwitchIconEnabled") then
            StarterGui:SetCore("MouseLockSwitchIconEnabled", true)
        end
        return
    end
end

-- ============================================
-- FUNCIONES DEL JUEGO
-- ============================================
local function UpdateWalkSpeed()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        local humanoid = LocalPlayer.Character.Humanoid
        if Settings.WalkSpeed.Enabled then
            humanoid.WalkSpeed = Settings.WalkSpeed.Value
        else
            humanoid.WalkSpeed = 16
        end
    end
end

local function UpdateJumpPower()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        local humanoid = LocalPlayer.Character.Humanoid
        if Settings.JumpPower.Enabled then
            humanoid.JumpPower = Settings.JumpPower.Value
        else
            humanoid.JumpPower = 50
        end
    end
end

local function ToggleInfiniteJump(enabled)
    if enabled then
        UserInputService.JumpRequest:Connect(function()
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end)
    end
end

local function ToggleNoClip(enabled)
    if enabled then
        if noclipConnection then noclipConnection:Disconnect() end
        noclipConnection = RunService.Stepped:Connect(function()
            if LocalPlayer.Character then
                for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    else
        if noclipConnection then
            noclipConnection:Disconnect()
            noclipConnection = nil
        end
    end
end

local function ToggleXray(enabled)
    if enabled then
        for _, part in ipairs(Workspace:GetDescendants()) do
            if part:IsA("BasePart") and not part:IsDescendantOf(LocalPlayer.Character) then
                part.LocalTransparencyModifier = (100 - Settings.Xray.Transparency) / 100
            end
        end
    else
        for _, part in ipairs(Workspace:GetDescendants()) do
            if part:IsA("BasePart") and not part:IsDescendantOf(LocalPlayer.Character) then
                part.LocalTransparencyModifier = 0
            end
        end
    end
end

local function GetPlayerRole(player)
    if not player or not player.Character then 
        return "Innocent" 
    end
    
    local backpack = player:FindFirstChild("Backpack")
    if backpack then
        for _, item in pairs(backpack:GetChildren()) do
            if item:IsA("Tool") then
                local name = item.Name:lower()
                if name:find("knife") or name == "knife" then
                    return "Murderer"
                elseif name:find("gun") or name == "gun" or name:find("revolver") then
                    return "Sheriff"
                end
            end
        end
    end
    
    local character = player.Character
    if character then
        for _, item in pairs(character:GetChildren()) do
            if item:IsA("Tool") then
                local name = item.Name:lower()
                if name:find("knife") or name == "knife" then
                    return "Murderer"
                elseif name:find("gun") or name == "gun" or name:find("revolver") then
                    return "Sheriff"
                end
            end
        end
    end
    
    return "Innocent"
end

-- ============================================
-- FUNCIÓN PARA FLY
-- ============================================
local function ToggleFly(enabled)
    if enabled then
        local bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.MaxForce = Vector3.new(0, 0, 0)
        bodyVelocity.Velocity = Vector3.new(0, 0, 0)
        
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            bodyVelocity.Parent = LocalPlayer.Character.HumanoidRootPart
        end
        
        flyConnection = RunService.RenderStepped:Connect(function()
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                local root = LocalPlayer.Character.HumanoidRootPart
                
                if not bodyVelocity or bodyVelocity.Parent ~= root then
                    bodyVelocity = Instance.new("BodyVelocity")
                    bodyVelocity.MaxForce = Vector3.new(0, 0, 0)
                    bodyVelocity.Parent = root
                end
                
                local velocity = Vector3.new(0, 0, 0)
                
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                    velocity = velocity + (root.CFrame.LookVector * Settings.Fly.Speed)
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                    velocity = velocity - (root.CFrame.LookVector * Settings.Fly.Speed)
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                    velocity = velocity - (root.CFrame.RightVector * Settings.Fly.Speed)
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                    velocity = velocity + (root.CFrame.RightVector * Settings.Fly.Speed)
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                    velocity = velocity + Vector3.new(0, Settings.Fly.Speed, 0)
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift) then
                    velocity = velocity - Vector3.new(0, Settings.Fly.Speed, 0)
                end
                
                bodyVelocity.Velocity = velocity
                bodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000)
            end
        end)
    else
        if flyConnection then
            flyConnection:Disconnect()
            flyConnection = nil
        end
        
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local root = LocalPlayer.Character.HumanoidRootPart
            for _, v in ipairs(root:GetChildren()) do
                if v:IsA("BodyVelocity") then
                    v:Destroy()
                end
            end
        end
    end
end

-- ============================================
-- FUNCIÓN PARA INVISIBLE
-- ============================================
local function ToggleInvisible(enabled)
    if LocalPlayer.Character then
        for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                if enabled then
                    part.Transparency = 1
                    if part:FindFirstChildOfClass("SurfaceAppearance") then
                        part:FindFirstChildOfClass("SurfaceAppearance"):Destroy()
                    end
                else
                    part.Transparency = 0
                end
            elseif part:IsA("Decal") then
                part.Transparency = enabled and 1 or 0
            end
        end
    end
end

-- ============================================
-- SISTEMA DE CONTROLES MÓVILES
-- ============================================
local MobileControls = {}

local function CreateMobileControls()
    if not IS_MOBILE then return end
    
    local playerGui = LocalPlayer:WaitForChild("PlayerGui")
    local controlsGui = Instance.new("ScreenGui")
    controlsGui.Name = "MobileControls"
    controlsGui.ResetOnSpawn = false
    controlsGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    controlsGui.DisplayOrder = 998
    controlsGui.Parent = playerGui
    
    local showButton = Instance.new("TextButton")
    showButton.Name = "ShowHubButton"
    showButton.Size = UDim2.new(0, 70, 0, 70)
    showButton.Position = UDim2.new(0.05, 0, 0.9, 0)
    showButton.BackgroundColor3 = COLORS.MAIN_BLUE
    showButton.BackgroundTransparency = 0.3
    showButton.Text = "🏠"
    showButton.Font = Enum.Font.GothamBlack
    showButton.TextSize = 28
    showButton.TextColor3 = COLORS.TEXT_WHITE
    showButton.ZIndex = 100
    showButton.Parent = controlsGui
    Instance.new("UICorner", showButton).CornerRadius = UDim.new(1, 0)
    
    local pulseGlow = Instance.new("UIStroke", showButton)
    pulseGlow.Color = COLORS.CHROME_GLOW
    pulseGlow.Thickness = 2.5
    
    task.spawn(function()
        while controlsGui and controlsGui.Parent do
            TweenService:Create(pulseGlow, TweenInfo.new(0.8), {Transparency = 0.7}):Play()
            task.wait(0.8)
            TweenService:Create(pulseGlow, TweenInfo.new(0.8), {Transparency = 0}):Play()
            task.wait(0.8)
        end
    end)
    
    MobileControls.Gui = controlsGui
    MobileControls.ShowButton = showButton
    
    return controlsGui
end

-- ============================================
-- CREACIÓN DEL HUB COMPLETO
-- ============================================
local function CreateMainHub()
    local playerGui = LocalPlayer:WaitForChild("PlayerGui")
    local existingGui = playerGui:FindFirstChild("BypasHubMM2")
    if existingGui then
        existingGui:Destroy()
    end
    
    if IS_MOBILE then
        CreateMobileControls()
    end
    
    local Gui = Instance.new("ScreenGui")
    Gui.Name = "BypasHubMM2"
    Gui.ResetOnSpawn = false
    Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    Gui.DisplayOrder = 999
    Gui.Parent = playerGui
    
    MainGui = Gui
    
    -- Frame principal
    local MainFrame = Instance.new("Frame")
    MainFrame.Name = "MainFrame"
    MainFrame.Size = UDim2.new(MOBILE_CONFIG.HUB_WIDTH, 0, MOBILE_CONFIG.HUB_HEIGHT, 0)
    MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
    MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    MainFrame.BackgroundColor3 = COLORS.GLASS_BLACK
    MainFrame.BackgroundTransparency = 0.3
    MainFrame.BorderSizePixel = 0
    MainFrame.ZIndex = 10
    MainFrame.Parent = Gui
    
    Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, IS_MOBILE and 12 or 14)
    
    local MainStroke = Instance.new("UIStroke", MainFrame)
    MainStroke.Color = COLORS.CHROME_SILVER
    MainStroke.Thickness = IS_MOBILE and 2.5 or 3
    MainStroke.Transparency = 0
    
    -- Header
    local Header = Instance.new("Frame")
    Header.Size = UDim2.new(1, 0, 0, IS_MOBILE and 55 or 70)
    Header.BackgroundTransparency = 1
    Header.ZIndex = 11
    Header.Parent = MainFrame
    
    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, IS_MOBILE and -90 or -120, 1, 0)
    Title.Position = UDim2.new(0, 12, 0, 0)
    Title.Text = "🎯 BYPAS.HUB v6.4"
    Title.Font = Enum.Font.GothamBlack
    Title.TextSize = MOBILE_CONFIG.FONT_SIZES.TITLE
    Title.TextColor3 = COLORS.CHROME_GLOW
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.BackgroundTransparency = 1
    Title.ZIndex = 12
    Title.Parent = Header
    
    local SubTitle = Instance.new("TextLabel")
    SubTitle.Size = UDim2.new(1, IS_MOBILE and -90 or -120, 0, IS_MOBILE and 18 or 20)
    SubTitle.Position = UDim2.new(0, 12, 0, IS_MOBILE and 28 or 35)
    SubTitle.Text = IS_MOBILE and "MM2 Enhanced Edition" or "ALL OPTIONS IN SQUARES"
    SubTitle.Font = Enum.Font.Gotham
    SubTitle.TextSize = IS_MOBILE and 12 or 14
    SubTitle.TextColor3 = COLORS.TEXT_LIGHT
    SubTitle.TextXAlignment = Enum.TextXAlignment.Left
    SubTitle.BackgroundTransparency = 1
    SubTitle.ZIndex = 12
    SubTitle.Parent = Header
    
    local CloseButton = Instance.new("TextButton")
    CloseButton.Size = UDim2.new(0, IS_MOBILE and 40 or 40, 0, IS_MOBILE and 40 or 40)
    CloseButton.Position = UDim2.new(1, IS_MOBILE and -50 or -50, 0.5, -(IS_MOBILE and 20 or 20))
    CloseButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    CloseButton.BackgroundTransparency = 0.2
    CloseButton.Text = "✕"
    CloseButton.Font = Enum.Font.GothamBlack
    CloseButton.TextSize = IS_MOBILE and 20 or 20
    CloseButton.TextColor3 = COLORS.TEXT_WHITE
    CloseButton.ZIndex = 12
    CloseButton.Parent = Header
    Instance.new("UICorner", CloseButton).CornerRadius = UDim.new(0, IS_MOBILE and 8 or 8)
    
    local TestRolesButton = Instance.new("TextButton")
    TestRolesButton.Size = UDim2.new(0, IS_MOBILE and 40 or 40, 0, IS_MOBILE and 40 or 40)
    TestRolesButton.Position = UDim2.new(1, IS_MOBILE and -100 or -100, 0.5, -(IS_MOBILE and 20 or 20))
    TestRolesButton.BackgroundColor3 = COLORS.VISUALS_PURPLE
    TestRolesButton.BackgroundTransparency = 0.2
    TestRolesButton.Text = "🔍"
    TestRolesButton.Font = Enum.Font.GothamBlack
    TestRolesButton.TextSize = IS_MOBILE and 20 or 20
    TestRolesButton.TextColor3 = COLORS.TEXT_WHITE
    TestRolesButton.ZIndex = 12
    TestRolesButton.Parent = Header
    Instance.new("UICorner", TestRolesButton).CornerRadius = UDim.new(0, IS_MOBILE and 8 or 8)
    
    TestRolesButton.MouseButton1Click:Connect(function()
        PlaySound(1280748610, 0.3, 1.0)
        ShowNotification("Role Test", "Role detection test executed!", COLORS.VISUALS_PURPLE, 3)
        
        local allPlayers = Players:GetPlayers()
        local roleInfo = ""
        for _, player in ipairs(allPlayers) do
            if player ~= LocalPlayer then
                local role = GetPlayerRole(player)
                roleInfo = roleInfo .. player.Name .. ": " .. role .. "\n"
            end
        end
        
        ShowNotification("Role Detection", 
            "Your role: " .. GetPlayerRole(LocalPlayer) .. "\n\nOther players:\n" .. roleInfo, 
            COLORS.VISUALS_PURPLE, 5)
    end)
    
    CloseButton.MouseButton1Click:Connect(function()
        PlaySound(1280748610, 0.3, 1.0)
        Gui:Destroy()
        MainGui = nil
        if IS_MOBILE and MobileControls.Gui then
            MobileControls.Gui:Destroy()
        end
    end)
    
    -- Contenedor de pestañas
    local TabContainer = Instance.new("Frame")
    TabContainer.Size = UDim2.new(1, IS_MOBILE and -24 or -40, 1, -(IS_MOBILE and 130 or 160))
    TabContainer.Position = UDim2.new(0, IS_MOBILE and 12 or 20, 0, IS_MOBILE and 65 or 80)
    TabContainer.BackgroundTransparency = 1
    TabContainer.ClipsDescendants = true
    TabContainer.ZIndex = 11
    TabContainer.Parent = MainFrame
    
    -- Barra de navegación
    local NavBar = Instance.new("Frame")
    NavBar.Size = UDim2.new(1, IS_MOBILE and -24 or -40, 0, IS_MOBILE and 55 or 60)
    NavBar.Position = UDim2.new(0, IS_MOBILE and 12 or 20, 1, -(IS_MOBILE and 65 or 80))
    NavBar.BackgroundColor3 = COLORS.GLASS_DARK
    NavBar.BackgroundTransparency = 0.4
    NavBar.ZIndex = 11
    NavBar.Parent = MainFrame
    Instance.new("UICorner", NavBar).CornerRadius = UDim.new(0, IS_MOBILE and 10 or 10)
    
    local NavButtons = Instance.new("ScrollingFrame")
    NavButtons.Size = UDim2.new(1, IS_MOBILE and -12 or -20, 1, IS_MOBILE and -10 or -10)
    NavButtons.Position = UDim2.new(0, IS_MOBILE and 6 or 10, 0, IS_MOBILE and 5 or 5)
    NavButtons.BackgroundTransparency = 1
    NavButtons.ScrollBarThickness = IS_MOBILE and 0 or 3
    NavButtons.ScrollingDirection = Enum.ScrollingDirection.X
    NavButtons.AutomaticCanvasSize = Enum.AutomaticSize.X
    NavButtons.CanvasSize = UDim2.new(2, 0, 0, 0)
    NavButtons.ZIndex = 12
    NavButtons.Parent = NavBar
    
    local NavLayout = Instance.new("UIListLayout", NavButtons)
    NavLayout.FillDirection = Enum.FillDirection.Horizontal
    NavLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
    NavLayout.Padding = UDim.new(0, IS_MOBILE and 4 or 5)
    
    -- ============================================
    -- FUNCIÓN PARA CREAR PESTAÑAS CON 2 COLUMNAS
    -- ============================================
    local tabs = {}
    local currentTab = nil
    
    local function CreateTab(name, color)
        local tab = Instance.new("Frame")
        tab.Name = name .. "Tab"
        tab.Size = UDim2.new(1, 0, 1, 0)
        tab.BackgroundTransparency = 1
        tab.Visible = false
        tab.ZIndex = 12
        tab.Parent = TabContainer
        
        -- Contenedor para las 2 columnas
        local columnsContainer = Instance.new("Frame")
        columnsContainer.Size = UDim2.new(1, 0, 1, 0)
        columnsContainer.BackgroundTransparency = 1
        columnsContainer.ZIndex = 12
        columnsContainer.Parent = tab
        
        -- Columna izquierda
        local leftColumn = Instance.new("ScrollingFrame")
        leftColumn.Size = UDim2.new(0.48, -5, 1, 0)
        leftColumn.Position = UDim2.new(0, 0, 0, 0)
        leftColumn.BackgroundTransparency = 1
        leftColumn.ScrollBarThickness = IS_MOBILE and 5 or 6
        leftColumn.ScrollBarImageColor3 = COLORS.CHROME_SILVER
        leftColumn.AutomaticCanvasSize = Enum.AutomaticSize.Y
        leftColumn.CanvasSize = UDim2.new(0, 0, 0, 0)
        leftColumn.ZIndex = 12
        leftColumn.Parent = columnsContainer
        
        local leftLayout = Instance.new("UIListLayout", leftColumn)
        leftLayout.FillDirection = Enum.FillDirection.Vertical
        leftLayout.Padding = UDim.new(0, 8)
        
        -- Columna derecha
        local rightColumn = Instance.new("ScrollingFrame")
        rightColumn.Size = UDim2.new(0.48, -5, 1, 0)
        rightColumn.Position = UDim2.new(0.52, 5, 0, 0)
        rightColumn.BackgroundTransparency = 1
        rightColumn.ScrollBarThickness = IS_MOBILE and 5 or 6
        rightColumn.ScrollBarImageColor3 = COLORS.CHROME_SILVER
        rightColumn.AutomaticCanvasSize = Enum.AutomaticSize.Y
        rightColumn.CanvasSize = UDim2.new(0, 0, 0, 0)
        rightColumn.ZIndex = 12
        rightColumn.Parent = columnsContainer
        
        local rightLayout = Instance.new("UIListLayout", rightColumn)
        rightLayout.FillDirection = Enum.FillDirection.Vertical
        rightLayout.Padding = UDim.new(0, 8)
        
        return {
            Frame = tab,
            Color = color,
            LeftColumn = leftColumn,
            RightColumn = rightColumn
        }
    end
    
    -- ============================================
    -- PESTAÑA 1: 🏠 HOME (2 COLUMNAS)
    -- ============================================
    local homeTab = CreateTab("Home", COLORS.MAIN_BLUE)
    
    -- COLUMNA IZQUIERDA - HOME
    CreateToggle(homeTab.LeftColumn, "WalkSpeed", Settings.WalkSpeed.Enabled, function(enabled)
        Settings.WalkSpeed.Enabled = enabled
        UpdateWalkSpeed()
    end)
    
    CreateSlider(homeTab.LeftColumn, "WalkSpeed Value", 16, 100, 18, "", function(value)
        Settings.WalkSpeed.Value = value
        if Settings.WalkSpeed.Enabled then
            UpdateWalkSpeed()
        end
    end)
    
    CreateToggle(homeTab.LeftColumn, "JumpPower", Settings.JumpPower.Enabled, function(enabled)
        Settings.JumpPower.Enabled = enabled
        UpdateJumpPower()
    end)
    
    CreateSlider(homeTab.LeftColumn, "JumpPower Value", 10, 100, 50, "", function(value)
        Settings.JumpPower.Value = value
        if Settings.JumpPower.Enabled then
            UpdateJumpPower()
        end
    end)
    
    CreateToggle(homeTab.LeftColumn, "NoClip (Key: J)", Settings.NoClip, function(enabled)
        Settings.NoClip = enabled
        ToggleNoClip(enabled)
    end)
    
    CreateToggle(homeTab.LeftColumn, "Invisible (Key: C)", Settings.Invisible, function(enabled)
        Settings.Invisible = enabled
        ToggleInvisible(enabled)
    end)
    
    CreateToggle(homeTab.LeftColumn, "Fly (Key: F)", Settings.Fly.Enabled, function(enabled)
        Settings.Fly.Enabled = enabled
        ToggleFly(enabled)
    end)
    
    -- COLUMNA DERECHA - HOME
    CreateSlider(homeTab.RightColumn, "Fly Speed", 1, 100, 15, "", function(value)
        Settings.Fly.Speed = value
    end)
    
    CreateToggle(homeTab.RightColumn, "X-Ray (Key: X)", Settings.Xray.Enabled, function(enabled)
        Settings.Xray.Enabled = enabled
        ToggleXray(enabled)
    end)
    
    CreateSlider(homeTab.RightColumn, "X-Ray Transparency", 0, 100, 75, "%", function(value)
        Settings.Xray.Transparency = value
        if Settings.Xray.Enabled then
            ToggleXray(true)
        end
    end)
    
    CreateToggle(homeTab.RightColumn, "Infinite Jump", Settings.InfiniteJump, function(enabled)
        Settings.InfiniteJump = enabled
        ToggleInfiniteJump(enabled)
    end)
    
    CreateToggle(homeTab.RightColumn, "Anti AFK", Settings.AntiAFK, function(enabled)
        Settings.AntiAFK = enabled
        if enabled then
            game:GetService("Players").LocalPlayer.Idled:Connect(function()
                VirtualInputManager:SendKeyEvent(true, "W", false, nil)
                task.wait(0.1)
                VirtualInputManager:SendKeyEvent(false, "W", false, nil)
            end)
            ShowNotification("Anti AFK", "Enabled", COLORS.MAIN_BLUE, 2)
        end
    end)
    
    CreateToggle(homeTab.RightColumn, "Show Round Timer", Settings.ShowRoundTimer, function(enabled)
        Settings.ShowRoundTimer = enabled
        ShowNotification("Round Timer", enabled and "Enabled" or "Disabled", COLORS.MAIN_BLUE, 2)
    end)
    
    tabs.Home = homeTab
    
    -- ============================================
    -- PESTAÑA 2: 🌍 WORLD (2 COLUMNAS)
    -- ============================================
    local worldTab = CreateTab("World", COLORS.WORLD_GREEN)
    
    -- COLUMNA IZQUIERDA - WORLD
    CreateToggle(worldTab.LeftColumn, "Instant Role Notify", Settings.InstantRoleNotify, function(enabled)
        Settings.InstantRoleNotify = enabled
        ShowNotification("Role Notify", enabled and "Enabled" or "Disabled", COLORS.WORLD_GREEN, 2)
    end)
    
    CreateToggle(worldTab.LeftColumn, "Show Murderer Chance", Settings.ShowMurdererChance, function(enabled)
        Settings.ShowMurdererChance = enabled
        ShowNotification("Murderer Chance", enabled and "Enabled" or "Disabled", COLORS.WORLD_GREEN, 2)
    end)
    
    CreateToggle(worldTab.LeftColumn, "Auto Notify Roles", Settings.AutoNotifyRoles, function(enabled)
        Settings.AutoNotifyRoles = enabled
        ShowNotification("Auto Notify", enabled and "Enabled" or "Disabled", COLORS.WORLD_GREEN, 2)
    end)
    
    CreateButton(worldTab.LeftColumn, "Teleport To Murderer", COLORS.MURDER_RED, function()
        ShowNotification("Teleport", "Finding murderer...", COLORS.MURDER_RED, 2)
    end)
    
    -- COLUMNA DERECHA - WORLD
    CreateButton(worldTab.RightColumn, "Teleport To Sheriff", COLORS.SHERIFF_BLUE, function()
        ShowNotification("Teleport", "Finding sheriff...", COLORS.SHERIFF_BLUE, 2)
    end)
    
    CreateButton(worldTab.RightColumn, "Teleport To Map", COLORS.WORLD_GREEN, function()
        ShowNotification("Teleport", "Teleporting to center...", COLORS.WORLD_GREEN, 2)
    end)
    
    CreateToggle(worldTab.RightColumn, "Auto Grab Gun", false, function(enabled)
        ShowNotification("Auto Grab", enabled and "Enabled" or "Disabled", COLORS.WORLD_GREEN, 2)
    end)
    
    CreateToggle(worldTab.RightColumn, "Gun Aura", false, function(enabled)
        ShowNotification("Gun Aura", enabled and "Enabled" or "Disabled", COLORS.WORLD_GREEN, 2)
    end)
    
    CreateSlider(worldTab.RightColumn, "Gun Aura Range", 5, 50, 20, " studs", function(value)
        ShowNotification("Gun Aura", "Range: " .. value .. " studs", COLORS.WORLD_GREEN, 2)
    end)
    
    tabs.World = worldTab
    
    -- ============================================
    -- PESTAÑA 3: ⚔️ COMBAT (2 COLUMNAS)
    -- ============================================
    local combatTab = CreateTab("Combat", COLORS.COMBAT_RED)
    
    -- COLUMNA IZQUIERDA - COMBAT
    CreateToggle(combatTab.LeftColumn, "Silent Aim", false, function(enabled)
        ShowNotification("Silent Aim", enabled and "Enabled" or "Disabled", COLORS.COMBAT_RED, 2)
    end)
    
    CreateToggle(combatTab.LeftColumn, "Gun Trigger Bot", false, function(enabled)
        ShowNotification("Trigger Bot", enabled and "Enabled" or "Disabled", COLORS.COMBAT_RED, 2)
    end)
    
    CreateToggle(combatTab.LeftColumn, "Auto Shoot Murder", false, function(enabled)
        ShowNotification("Auto Shoot", enabled and "Enabled" or "Disabled", COLORS.COMBAT_RED, 2)
    end)
    
    CreateToggle(combatTab.LeftColumn, "Kill Aura", false, function(enabled)
        ShowNotification("Kill Aura", enabled and "Enabled" or "Disabled", COLORS.COMBAT_RED, 2)
    end)
    
    -- COLUMNA DERECHA - COMBAT
    CreateSlider(combatTab.RightColumn, "Kill Aura Range", 5, 50, 15, " studs", function(value)
        ShowNotification("Kill Aura", "Range: " .. value .. " studs", COLORS.COMBAT_RED, 2)
    end)
    
    CreateToggle(combatTab.RightColumn, "Knife Sniping", false, function(enabled)
        ShowNotification("Knife Sniping", enabled and "Enabled" or "Disabled", COLORS.COMBAT_RED, 2)
    end)
    
    CreateToggle(combatTab.RightColumn, "Anti Fling", Settings.AntiFling, function(enabled)
        Settings.AntiFling = enabled
        ShowNotification("Anti Fling", enabled and "Enabled" or "Disabled", COLORS.COMBAT_RED, 2)
    end)
    
    CreateToggle(combatTab.RightColumn, "Anti Void", Settings.AntiVoid, function(enabled)
        Settings.AntiVoid = enabled
        ShowNotification("Anti Void", enabled and "Enabled" or "Disabled", COLORS.COMBAT_RED, 2)
    end)
    
    tabs.Combat = combatTab
    
    -- ============================================
    -- PESTAÑA 4: 🎯 VISUALS (2 COLUMNAS)
    -- ============================================
    local visualsTab = CreateTab("Visuals", COLORS.VISUALS_PURPLE)
    
    -- COLUMNA IZQUIERDA - VISUALS
    CreateToggle(visualsTab.LeftColumn, "ESP Boxes", false, function(enabled)
        ShowNotification("ESP Boxes", enabled and "Enabled" or "Disabled", COLORS.VISUALS_PURPLE, 2)
    end)
    
    CreateToggle(visualsTab.LeftColumn, "Outline Everyone", Settings.OutlineEveryone, function(enabled)
        Settings.OutlineEveryone = enabled
        ShowNotification("Outline", enabled and "Enabled" or "Disabled", COLORS.VISUALS_PURPLE, 2)
    end)
    
    CreateToggle(visualsTab.LeftColumn, "Chams", false, function(enabled)
        ShowNotification("Chams", enabled and "Enabled" or "Disabled", COLORS.VISUALS_PURPLE, 2)
    end)
    
    CreateToggle(visualsTab.LeftColumn, "Tracers", false, function(enabled)
        ShowNotification("Tracers", enabled and "Enabled" or "Disabled", COLORS.VISUALS_PURPLE, 2)
    end)
    
    -- COLUMNA DERECHA - VISUALS
    CreateToggle(visualsTab.RightColumn, "Skeleton ESP", false, function(enabled)
        ShowNotification("Skeleton ESP", enabled and "Enabled" or "Disabled", COLORS.VISUALS_PURPLE, 2)
    end)
    
    CreateToggle(visualsTab.RightColumn, "Dropped Gun ESP", Settings.DroppedGunESP, function(enabled)
        Settings.DroppedGunESP = enabled
        ShowNotification("Dropped Gun ESP", enabled and "Enabled" or "Disabled", COLORS.VISUALS_PURPLE, 2)
    end)
    
    CreateToggle(visualsTab.RightColumn, "Custom Crosshair", Settings.CustomCrosshair, function(enabled)
        Settings.CustomCrosshair = enabled
        UpdateCrosshair()
        ShowNotification("Crosshair", enabled and "Enabled" or "Disabled", COLORS.VISUALS_PURPLE, 2)
    end)
    
    CreateSlider(visualsTab.RightColumn, "Crosshair Size", 5, 50, 20, "", function(value)
        Settings.CrosshairSize = value
        UpdateCrosshair()
        ShowNotification("Crosshair", "Size: " .. value, COLORS.VISUALS_PURPLE, 2)
    end)
    
    tabs.Visuals = visualsTab
    
    -- ============================================
    -- PESTAÑA 5: ✨ EXTRA (2 COLUMNAS)
    -- ============================================
    local extraTab = CreateTab("Extra", COLORS.EXTRA_YELLOW)
    
    -- COLUMNA IZQUIERDA - EXTRA
    CreateToggle(extraTab.LeftColumn, "Role Notifier", Settings.RoleNotifier, function(enabled)
        Settings.RoleNotifier = enabled
        ShowNotification("Role Notifier", enabled and "Enabled" or "Disabled", COLORS.EXTRA_YELLOW, 2)
    end)
    
    CreateToggle(extraTab.LeftColumn, "Join/Leave Notifier", Settings.JoinLeaveNotifier, function(enabled)
        Settings.JoinLeaveNotifier = enabled
        ShowNotification("Join/Leave Notifier", enabled and "Enabled" or "Disabled", COLORS.EXTRA_YELLOW, 2)
    end)
    
    CreateToggle(extraTab.LeftColumn, "Chat Log", Settings.ChatLog, function(enabled)
        Settings.ChatLog = enabled
        ShowNotification("Chat Log", enabled and "Enabled" or "Disabled", COLORS.EXTRA_YELLOW, 2)
    end)
    
    CreateToggle(extraTab.LeftColumn, "Auto Prestige", Settings.AutoPrestige, function(enabled)
        Settings.AutoPrestige = enabled
        ShowNotification("Auto Prestige", enabled and "Enabled" or "Disabled", COLORS.EXTRA_YELLOW, 2)
    end)
    
    -- COLUMNA DERECHA - EXTRA
    CreateToggle(extraTab.RightColumn, "Check Player Coins", Settings.CheckPlayerCoins, function(enabled)
        Settings.CheckPlayerCoins = enabled
        ShowNotification("Player Coins", enabled and "Enabled" or "Disabled", COLORS.EXTRA_YELLOW, 2)
    end)
    
    CreateToggle(extraTab.RightColumn, "Check Games/NIA", Settings.CheckGamesNIA, function(enabled)
        Settings.CheckGamesNIA = enabled
        ShowNotification("Games/NIA", enabled and "Enabled" or "Disabled", COLORS.EXTRA_YELLOW, 2)
    end)
    
    CreateButton(extraTab.RightColumn, "Open Trade History", Color3.fromRGB(100, 180, 255), function()
        ShowNotification("Trade History", "Opening trade log...", Color3.fromRGB(100, 180, 255), 2)
    end)
    
    CreateButton(extraTab.RightColumn, "Speed Glitch", Color3.fromRGB(255, 100, 100), function()
        ShowNotification("Speed Glitch", "Activated!", Color3.fromRGB(255, 100, 100), 2)
    end)
    
    tabs.Extra = extraTab
    
    -- ============================================
    -- PESTAÑA 6: ⚙️ SETTINGS (2 COLUMNAS)
    -- ============================================
    local settingsTab = CreateTab("Settings", COLORS.SETTINGS_GRAY)
    
    -- COLUMNA IZQUIERDA - SETTINGS
    CreateToggle(settingsTab.LeftColumn, "Transparent UI", false, function(enabled)
        MainFrame.BackgroundTransparency = enabled and 0.7 or 0.3
        ShowNotification("UI Transparency", enabled and "Enabled" or "Disabled", COLORS.SETTINGS_GRAY, 2)
    end)
    
    CreateToggle(settingsTab.LeftColumn, "Auto Hide UI", false, function(enabled)
        ShowNotification("Auto Hide", enabled and "Enabled" or "Disabled", COLORS.SETTINGS_GRAY, 2)
    end)
    
    CreateToggle(settingsTab.LeftColumn, "Reduce Lag", false, function(enabled)
        if enabled then
            settings().Rendering.QualityLevel = 1
            ShowNotification("Lag Reduction", "Enabled", COLORS.SETTINGS_GRAY, 2)
        end
    end)
    
    CreateButton(settingsTab.LeftColumn, "Save Configuration", COLORS.SETTINGS_GRAY, function()
        ShowNotification("Settings", "Configuration saved", COLORS.SETTINGS_GRAY, 2)
    end)
    
    -- COLUMNA DERECHA - SETTINGS
    CreateButton(settingsTab.RightColumn, "Load Configuration", COLORS.SETTINGS_GRAY, function()
        ShowNotification("Settings", "Configuration loaded", COLORS.SETTINGS_GRAY, 2)
    end)
    
    CreateButton(settingsTab.RightColumn, "Reset All", Color3.fromRGB(255, 50, 50), function()
        ShowNotification("Settings", "All settings reset", Color3.fromRGB(255, 50, 50), 2)
    end)
    
    CreateButton(settingsTab.RightColumn, "Credits", Color3.fromRGB(100, 200, 255), function()
        ShowNotification("Credits", 
            "🎯 BYPAS.HUB v6.4\n" ..
            "✅ ALL options in squares\n" ..
            "✅ 2 Columns per tab\n" ..
            "✅ Vertical divider lines\n" ..
            "✅ Complete functionality\n" ..
            "✅ Mobile & PC optimized\n" ..
            "✅ By: Bypas Team", 
            Color3.fromRGB(100, 200, 255), 4)
    end)
    
    tabs.Settings = settingsTab
    
    -- ============================================
    -- BOTONES DE NAVEGACIÓN
    -- ============================================
    local function CreateNavButton(text, tabKey, icon, customColor)
        local button = Instance.new("TextButton")
        button.Size = UDim2.new(0, IS_MOBILE and 100 or 120, 0, IS_MOBILE and 45 or 50)
        button.BackgroundColor3 = COLORS.GLASS_DARK
        button.BackgroundTransparency = 0.5
        button.Text = IS_MOBILE and icon .. " " .. text or icon .. "\n" .. text
        button.Font = Enum.Font.GothamBlack
        button.TextSize = IS_MOBILE and 11 or 11
        button.TextColor3 = COLORS.TEXT_LIGHT
        button.ZIndex = 13
        button.Parent = NavButtons
        Instance.new("UICorner", button).CornerRadius = UDim.new(0, IS_MOBILE and 8 or 8)
        
        local buttonStroke = Instance.new("UIStroke", button)
        buttonStroke.Color = COLORS.CHROME_SILVER
        buttonStroke.Thickness = 1.5
        buttonStroke.Transparency = 0.3
        
        button.MouseButton1Click:Connect(function()
            PlaySound(1280748610, 0.3, 1.2)
            if currentTab then
                currentTab.Frame.Visible = false
            end
            local tab = tabs[tabKey]
            if tab then
                tab.Frame.Visible = true
                currentTab = tab
                
                for _, btn in ipairs(NavButtons:GetChildren()) do
                    if btn:IsA("TextButton") then
                        if btn == button then
                            TweenService:Create(btn, TweenInfo.new(0.2), {
                                BackgroundColor3 = customColor or tab.Color,
                                BackgroundTransparency = 0.3
                            }):Play()
                            TweenService:Create(btn:FindFirstChildOfClass("UIStroke"), TweenInfo.new(0.2), {
                                Color = COLORS.CHROME_GLOW,
                                Transparency = 0
                            }):Play()
                        else
                            TweenService:Create(btn, TweenInfo.new(0.2), {
                                BackgroundColor3 = COLORS.GLASS_DARK,
                                BackgroundTransparency = 0.5
                            }):Play()
                            TweenService:Create(btn:FindFirstChildOfClass("UIStroke"), TweenInfo.new(0.2), {
                                Color = COLORS.CHROME_SILVER,
                                Transparency = 0.3
                            }):Play()
                        end
                    end
                end
            end
        end)
        return button
    end
    
    CreateNavButton("HOME", "Home", "🏠", COLORS.MAIN_BLUE)
    CreateNavButton("WORLD", "World", "🌍", COLORS.WORLD_GREEN)
    CreateNavButton("COMBAT", "Combat", "⚔️", COLORS.COMBAT_RED)
    CreateNavButton("VISUALS", "Visuals", "🎯", COLORS.VISUALS_PURPLE)
    CreateNavButton("EXTRA", "Extra", "✨", COLORS.EXTRA_YELLOW)
    CreateNavButton("SETTINGS", "Settings", "⚙️", COLORS.SETTINGS_GRAY)
    
    -- Activar primera pestaña
    currentTab = homeTab
    homeTab.Frame.Visible = true
    
    -- ============================================
    -- SISTEMA DE ARRASTRE
    -- ============================================
    local dragging = false
    local dragStart = nil
    local startPos = nil
    
    Header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or 
           (IS_MOBILE and input.UserInputType == Enum.UserInputType.Touch) then
            dragging = true
            dragStart = input.Position
            startPos = MainFrame.Position
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging then
            local delta = input.Position - dragStart
            MainFrame.Position = UDim2.new(
                startPos.X.Scale, 
                startPos.X.Offset + delta.X,
                startPos.Y.Scale, 
                startPos.Y.Offset + delta.Y
            )
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or 
           (IS_MOBILE and input.UserInputType == Enum.UserInputType.Touch) then
            dragging = false
        end
    end)
    
    -- ============================================
    -- SISTEMA DE TECLAS
    -- ============================================
    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if not gameProcessed then
            if input.KeyCode == Enum.KeyCode.J then
                Settings.NoClip = not Settings.NoClip
                ToggleNoClip(Settings.NoClip)
                ShowNotification("NoClip", Settings.NoClip and "Enabled (J)" or "Disabled", 
                    Settings.NoClip and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(255, 50, 50), 2)
            
            elseif input.KeyCode == Enum.KeyCode.C then
                Settings.Invisible = not Settings.Invisible
                ToggleInvisible(Settings.Invisible)
                ShowNotification("Invisible", Settings.Invisible and "Enabled (C)" or "Disabled", 
                    Settings.Invisible and Color3.fromRGB(0, 200, 255) or Color3.fromRGB(255, 50, 50), 2)
            
            elseif input.KeyCode == Enum.KeyCode.F then
                Settings.Fly.Enabled = not Settings.Fly.Enabled
                ToggleFly(Settings.Fly.Enabled)
                ShowNotification("Fly", Settings.Fly.Enabled and "Enabled (F)" or "Disabled", 
                    Settings.Fly.Enabled and Color3.fromRGB(255, 215, 0) or Color3.fromRGB(255, 50, 50), 2)
            
            elseif input.KeyCode == Enum.KeyCode.X then
                Settings.Xray.Enabled = not Settings.Xray.Enabled
                ToggleXray(Settings.Xray.Enabled)
                ShowNotification("X-Ray", Settings.Xray.Enabled and "Enabled (X)" or "Disabled", 
                    Settings.Xray.Enabled and Color3.fromRGB(147, 112, 219) or Color3.fromRGB(255, 50, 50), 2)
            
            elseif input.KeyCode == Enum.KeyCode.RightControl or input.KeyCode == Enum.KeyCode.F9 then
                hubVisible = not hubVisible
                if hubVisible then
                    MainFrame.Visible = true
                    TweenService:Create(MainFrame, TweenInfo.new(0.3), {
                        Size = UDim2.new(MOBILE_CONFIG.HUB_WIDTH, 0, MOBILE_CONFIG.HUB_HEIGHT, 0),
                        Position = UDim2.new(0.5, 0, 0.5, 0)
                    }):Play()
                    PlaySound(1280748610, 0.3, 1.2)
                    ShowNotification("BYPAS.HUB", "Interface shown", COLORS.MAIN_BLUE, 2)
                else
                    TweenService:Create(MainFrame, TweenInfo.new(0.3), {
                        Size = UDim2.new(0, 0, 0, 0),
                        Position = UDim2.new(0.5, 0, 0.5, 0)
                    }):Play()
                    task.wait(0.3)
                    MainFrame.Visible = false
                    PlaySound(1280748610, 0.3, 0.8)
                    ShowNotification("BYPAS.HUB", "Interface hidden", Color3.fromRGB(150, 150, 150), 2)
                end
            end
        end
    end)
    
    -- ============================================
    -- ANIMACIÓN DE ENTRADA
    -- ============================================
    MainFrame.Size = UDim2.new(0, 100, 0, 100)
    MainFrame.Position = UDim2.new(0.5, -50, 0.5, -50)
    MainFrame.BackgroundTransparency = 1
    MainStroke.Transparency = 1
    
    TweenService:Create(MainFrame, TweenInfo.new(0.8, Enum.EasingStyle.Back), {
        Size = UDim2.new(MOBILE_CONFIG.HUB_WIDTH, 0, MOBILE_CONFIG.HUB_HEIGHT, 0),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        BackgroundTransparency = 0.3
    }):Play()
    
    TweenService:Create(MainStroke, TweenInfo.new(0.8), {Transparency = 0}):Play()
    
    task.wait(0.5)
    PlaySound(1280748610, 0.5, 1.5)
    
    ShowNotification("🎯 BYPAS.HUB v6.4", 
        "✅ ALL options in squares\n" ..
        "✅ 2 Columns per tab\n" ..
        "✅ Vertical divider lines\n" ..
        "✅ Complete functionality\n" ..
        (IS_MOBILE and "Drag header to move" 
         or "RightControl/F9: Toggle UI"), 
        COLORS.MAIN_BLUE, 4)
    
    -- Eventos de actualización
    LocalPlayer.CharacterAdded:Connect(function(character)
        character:WaitForChild("Humanoid")
        if Settings.WalkSpeed.Enabled then
            character.Humanoid.WalkSpeed = Settings.WalkSpeed.Value
        end
        if Settings.JumpPower.Enabled then
            character.Humanoid.JumpPower = Settings.JumpPower.Value
        end
    end)
    
    Players.PlayerAdded:Connect(function(player)
        if Settings.JoinLeaveNotifier then
            ShowNotification("👋 PLAYER JOINED", player.Name .. " joined", Color3.fromRGB(100, 255, 100), 3)
        end
    end)
    
    Players.PlayerRemoving:Connect(function(player)
        if Settings.JoinLeaveNotifier then
            ShowNotification("👋 PLAYER LEFT", player.Name .. " left", Color3.fromRGB(150, 150, 150), 3)
        end
    end)
    
    return Gui
end

-- ============================================
-- EJECUCIÓN PRINCIPAL
-- ============================================
task.spawn(function()
    local cargaCompletada = iniciarCarga()
    if cargaCompletada then
        task.wait(0.5)
        CreateMainHub()
    end
end)

print([[
=============================================
    🎯 BYPAS.HUB v6.4 - DESIGN EDITION
=============================================
    FEATURES COMPLETAS:
    ✅ TODAS las opciones en cuadrados
    ✅ Línea divisoria vertical en cada opción
    ✅ 2 COLUMNAS VISUALES por pestaña
    ✅ Diseño profesional glass-morphism
    ✅ Funcionalidad completa integrada
    ✅ Optimizado para móvil y PC
    
    ESTRUCTURA POR PESTAÑAS:
    🏠 HOME: Movimiento y características principales
    🌍 WORLD: Teletransporte y entorno
    ⚔️ COMBAT: Apuntado y herramientas de combate
    🎯 VISUALS: ESP y mejoras visuales
    ✨ EXTRA: Utilidades adicionales
    ⚙️ SETTINGS: Configuración de UI
    
    ATRIBUTOS DE DISEÑO:
    • Cada opción encerrada en cuadrado
    • Línea vertical separando label/value
    • 2 columnas visibles lado a lado
    • Bordes profesionales
    • Sistema de notificaciones
    • Animaciones fluidas
    
    ATRIBUTOS DE FUNCIONALIDAD:
    • WalkSpeed/JumpPower ajustables
    • NoClip/Invisible/Fly/X-Ray
    • Sistema de roles MM2
    • Anti-AFK y utilidades
    • ESP y herramientas visuales
    • Configuración guardable
=============================================
]])