local Players = game:GetService("Players")
local player = Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

-- SETTINGS
local PREFIX = "Badshah-"
local LOOTLABS_LINK = "https://lootdest.org/s?fcmmeJZf"
local LINKVERTISE_LINK = "https://link-center.net/6147628/ua2rfLp2u1ep"

-- NUMBER CONVERSION
local convert = {
    ["0"] = "X",
    ["1"] = "Z",
    ["2"] = "A",
    ["3"] = "G",
    ["4"] = "W",
    ["5"] = "Q",
    ["6"] = "M",
    ["7"] = "B",
    ["8"] = "O",
    ["9"] = "V"
}

-- GENERATE TODAY KEY
local function generateKey()
    local date = os.date("%d%m%Y")
    local result = ""

    for i = 1, #date do
        local char = date:sub(i, i)
        result = result .. (convert[char] or char)
    end

    return PREFIX .. result
end

local TODAY_KEY = generateKey()

-- GUI SETUP
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KeySystem"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = player.PlayerGui

-- MAIN CONTAINER FRAME (Full Black, Compact Size)
local Main = Instance.new("Frame")
Main.Name = "MainFrame"
Main.Parent = ScreenGui
Main.Size = UDim2.new(0, 260, 0, 180) -- Width: 260, Height: 180
Main.Position = UDim2.new(0.5, -130, 0.5, -90)
Main.BackgroundColor3 = Color3.fromRGB(0, 0, 0) -- Full Black background
Main.BorderSizePixel = 0
Main.ClipsDescendants = true -- Masks sliding transition panels

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = Main

local MainStroke = Instance.new("UIStroke")
MainStroke.Thickness = 1.5
MainStroke.Color = Color3.fromRGB(35, 35, 35) -- Subtle dark gray border
MainStroke.Parent = Main

-- DRAGGING FUNCTIONALITY
local dragging, dragInput, dragStart, startPos

local function update(input)
    local delta = input.Position - dragStart
    Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

Main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

Main.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)

-- TITLE (Centered at the top, "Najz Hub")
local Title = Instance.new("TextLabel")
Title.Name = "TitleLabel"
Title.Parent = Main
Title.BackgroundTransparency = 1
Title.Size = UDim2.new(1, 0, 0, 25)
Title.Position = UDim2.new(0, 0, 0, 14)
Title.Text = "Najz Hub"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 13
Title.TextXAlignment = Enum.TextXAlignment.Center

-- CLOSE BUTTON
local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Parent = Main
CloseButton.BackgroundTransparency = 1
CloseButton.Size = UDim2.new(0, 20, 0, 20)
CloseButton.Position = UDim2.new(1, -28, 0, 12)
CloseButton.Text = "X"
CloseButton.Font = Enum.Font.GothamBold
CloseButton.TextSize = 13
CloseButton.TextColor3 = Color3.fromRGB(150, 150, 150)

CloseButton.MouseEnter:Connect(function()
    TweenService:Create(CloseButton, TweenInfo.new(0.2), {TextColor3 = Color3.fromRGB(255, 75, 75)}):Play()
end)
CloseButton.MouseLeave:Connect(function()
    TweenService:Create(CloseButton, TweenInfo.new(0.2), {TextColor3 = Color3.fromRGB(150, 150, 150)}):Play()
end)
CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- NOTIFICATION HELPER
local function notify(text)
    pcall(function()
        game.StarterGui:SetCore("SendNotification", {
            Title = "Key System",
            Text = text,
            Duration = 3
        })
    end)
end

-- ==========================================
--             MAIN CONTROLS PANEL
-- ==========================================
local MainPanel = Instance.new("Frame")
MainPanel.Name = "MainPanel"
MainPanel.Parent = Main
MainPanel.BackgroundTransparency = 1
MainPanel.Size = UDim2.new(1, 0, 1, 0)
MainPanel.Position = UDim2.new(0, 0, 0, 0)

-- TEXT BOX (Key Entry / Write Bar)
local KeyBox = Instance.new("TextBox")
KeyBox.Name = "KeyBox"
KeyBox.Parent = MainPanel
KeyBox.Size = UDim2.new(0, 220, 0, 36)
KeyBox.Position = UDim2.new(0.5, -110, 0, 52)
KeyBox.PlaceholderText = "Enter Key"
KeyBox.Text = ""
KeyBox.Font = Enum.Font.Gotham
KeyBox.TextSize = 12
KeyBox.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
KeyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBox.PlaceholderColor3 = Color3.fromRGB(100, 100, 100)
KeyBox.ClearTextOnFocus = true
KeyBox.BorderSizePixel = 0

local KeyCorner = Instance.new("UICorner")
KeyCorner.CornerRadius = UDim.new(0, 8)
KeyCorner.Parent = KeyBox

local KeyStroke = Instance.new("UIStroke")
KeyStroke.Thickness = 1
KeyStroke.Color = Color3.fromRGB(35, 35, 35)
KeyStroke.Parent = KeyBox

KeyBox.Focused:Connect(function()
    TweenService:Create(KeyStroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(80, 80, 80)}):Play()
end)
KeyBox.FocusLost:Connect(function()
    TweenService:Create(KeyStroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(35, 35, 35)}):Play()
end)

-- BUTTONS CONTAINER
local ButtonsContainer = Instance.new("Frame")
ButtonsContainer.Name = "ButtonsContainer"
ButtonsContainer.Parent = MainPanel
ButtonsContainer.BackgroundTransparency = 1
ButtonsContainer.Size = UDim2.new(0, 220, 0, 36)
ButtonsContainer.Position = UDim2.new(0.5, -110, 0, 100)

-- GET KEY BUTTON (Blue background, white text)
local GetKey = Instance.new("TextButton")
GetKey.Name = "GetKeyButton"
GetKey.Parent = ButtonsContainer
GetKey.Size = UDim2.new(0.48, 0, 1, 0)
GetKey.Position = UDim2.new(0, 0, 0, 0)
GetKey.Text = "Get Key"
GetKey.Font = Enum.Font.GothamBold
GetKey.TextSize = 11
GetKey.BackgroundColor3 = Color3.fromRGB(0, 120, 215) -- Blue
GetKey.TextColor3 = Color3.fromRGB(255, 255, 255) -- White
GetKey.BorderSizePixel = 0

local GetCorner = Instance.new("UICorner")
GetCorner.CornerRadius = UDim.new(0, 8)
GetCorner.Parent = GetKey

local GetStroke = Instance.new("UIStroke")
GetStroke.Thickness = 1
GetStroke.Color = Color3.fromRGB(0, 95, 175)
GetStroke.Parent = GetKey

GetKey.MouseEnter:Connect(function()
    TweenService:Create(GetKey, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(0, 140, 245)}):Play()
    TweenService:Create(GetStroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(0, 115, 205)}):Play()
end)
GetKey.MouseLeave:Connect(function()
    TweenService:Create(GetKey, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(0, 120, 215)}):Play()
    TweenService:Create(GetStroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(0, 95, 175)}):Play()
end)

-- SUBMIT KEY BUTTON (White background, black text)
local Submit = Instance.new("TextButton")
Submit.Name = "SubmitButton"
Submit.Parent = ButtonsContainer
Submit.Size = UDim2.new(0.48, 0, 1, 0)
Submit.Position = UDim2.new(0.52, 0, 0, 0)
Submit.Text = "Submit Key"
Submit.Font = Enum.Font.GothamBold
Submit.TextSize = 11
Submit.BackgroundColor3 = Color3.fromRGB(255, 255, 255) -- White
Submit.TextColor3 = Color3.fromRGB(0, 0, 0) -- Black
Submit.BorderSizePixel = 0

local SubmitCorner = Instance.new("UICorner")
SubmitCorner.CornerRadius = UDim.new(0, 8)
SubmitCorner.Parent = Submit

local SubmitStroke = Instance.new("UIStroke")
SubmitStroke.Thickness = 1
SubmitStroke.Color = Color3.fromRGB(200, 200, 200)
SubmitStroke.Parent = Submit

Submit.MouseEnter:Connect(function()
    TweenService:Create(Submit, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(235, 235, 235)}):Play()
end)
Submit.MouseLeave:Connect(function()
    TweenService:Create(Submit, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(255, 255, 255)}):Play()
end)

-- ==========================================
--            PROVIDER SELECTION PANEL
-- ==========================================
local ProviderPanel = Instance.new("Frame")
ProviderPanel.Name = "ProviderPanel"
ProviderPanel.Parent = Main
ProviderPanel.BackgroundTransparency = 1
ProviderPanel.Size = UDim2.new(1, 0, 1, 0)
ProviderPanel.Position = UDim2.new(1, 0, 0, 0) -- Starts offset to the right

-- LOOTLABS PROVIDER
local LootLabs = Instance.new("TextButton")
LootLabs.Name = "LootLabsButton"
LootLabs.Parent = ProviderPanel
LootLabs.Size = UDim2.new(0, 220, 0, 36)
LootLabs.Position = UDim2.new(0.5, -110, 0, 52)
LootLabs.Text = "LootLabs"
LootLabs.Font = Enum.Font.GothamBold
LootLabs.TextSize = 12
LootLabs.BackgroundColor3 = Color3.fromRGB(100, 50, 180)
LootLabs.TextColor3 = Color3.fromRGB(255, 255, 255)
LootLabs.BorderSizePixel = 0

local LootCorner = Instance.new("UICorner")
LootCorner.CornerRadius = UDim.new(0, 8)
LootCorner.Parent = LootLabs

LootLabs.MouseEnter:Connect(function()
    TweenService:Create(LootLabs, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(120, 60, 210)}):Play()
end)
LootLabs.MouseLeave:Connect(function()
    TweenService:Create(LootLabs, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(100, 50, 180)}):Play()
end)

-- LINKVERTISE PROVIDER
local Linkvertise = Instance.new("TextButton")
Linkvertise.Name = "LinkvertiseButton"
Linkvertise.Parent = ProviderPanel
Linkvertise.Size = UDim2.new(0, 220, 0, 36)
Linkvertise.Position = UDim2.new(0.5, -110, 0, 100)
Linkvertise.Text = "Linkvertise"
Linkvertise.Font = Enum.Font.GothamBold
Linkvertise.TextSize = 12
Linkvertise.BackgroundColor3 = Color3.fromRGB(200, 90, 30)
Linkvertise.TextColor3 = Color3.fromRGB(255, 255, 255)
Linkvertise.BorderSizePixel = 0

local LinkCorner = Instance.new("UICorner")
LinkCorner.CornerRadius = UDim.new(0, 8)
LinkCorner.Parent = Linkvertise

Linkvertise.MouseEnter:Connect(function()
    TweenService:Create(Linkvertise, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(220, 110, 40)}):Play()
end)
Linkvertise.MouseLeave:Connect(function()
    TweenService:Create(Linkvertise, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(200, 90, 30)}):Play()
end)

-- GO BACK BUTTON (Compact structure)
local Back = Instance.new("TextButton")
Back.Name = "BackButton"
Back.Parent = ProviderPanel
Back.Size = UDim2.new(0, 220, 0, 24)
Back.Position = UDim2.new(0.5, -110, 0, 142)
Back.Text = "Go Back"
Back.Font = Enum.Font.GothamBold
Back.TextSize = 10
Back.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
Back.TextColor3 = Color3.fromRGB(200, 200, 200)
Back.BorderSizePixel = 0

local BackCorner = Instance.new("UICorner")
BackCorner.CornerRadius = UDim.new(0, 6)
BackCorner.Parent = Back

Back.MouseEnter:Connect(function()
    TweenService:Create(Back, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(60, 60, 60), TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
end)
Back.MouseLeave:Connect(function()
    TweenService:Create(Back, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(40, 40, 40), TextColor3 = Color3.fromRGB(200, 200, 200)}):Play()
end)

-- ==========================================
--             PANEL NAVIGATION
-- ==========================================
GetKey.MouseButton1Click:Connect(function()
    Title.Text = "Select Key Provider"
    TweenService:Create(MainPanel, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = UDim2.new(-1, 0, 0, 0)}):Play()
    TweenService:Create(ProviderPanel, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = UDim2.new(0, 0, 0, 0)}):Play()
end)

local function goBack()
    Title.Text = "Najz Hub"
    TweenService:Create(MainPanel, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = UDim2.new(0, 0, 0, 0)}):Play()
    TweenService:Create(ProviderPanel, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = UDim2.new(1, 0, 0, 0)}):Play()
end

Back.MouseButton1Click:Connect(goBack)

-- ==========================================
--                  ACTIONS
-- ==========================================

-- COPY LOOTLABS LINK
LootLabs.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(LOOTLABS_LINK)
        notify("LootLabs link copied to clipboard")
    else
        notify("Clipboard not supported. Link: " .. LOOTLABS_LINK)
    end
    goBack()
end)

-- COPY LINKVERTISE LINK
Linkvertise.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(LINKVERTISE_LINK)
        notify("Linkvertise link copied to clipboard")
    else
        notify("Clipboard not supported. Link: " .. LINKVERTISE_LINK)
    end
    goBack()
end)

-- SUBMIT KEY verification
Submit.MouseButton1Click:Connect(function()
    if KeyBox.Text == TODAY_KEY then
        notify("Key Verified Successfully")
        task.wait(1)
        ScreenGui:Destroy()
        -- Load target script
        loadstring(game:HttpGet("https://raw.githubusercontent.com/najzgaming/Rng-heroes/refs/heads/main/RNG.lua"))()
    else
        notify("Invalid Key")
        KeyBox.Text = ""
    end
end)
