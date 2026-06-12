-- Mecky.pub | Roblox Cheat Script
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

-- Logo (from image text: M EXTERNAL PUBLIC POWERFUL)
local logoText = [[
M
EXTERNAL
PUBLIC
POWERFUL
]]

-- Services
local Camera = workspace.CurrentCamera
local WorldToViewportPoint = Camera.WorldToViewportPoint
local ViewportSize = Camera.ViewportSize

-- Variables
local enabled = true
local currentTheme = "Prince"
local themes = {
    Prince = { main = Color3.fromRGB(255, 20, 147), secondary = Color3.fromRGB(255, 105, 180), bg = Color3.fromRGB(20, 0, 30) },
    Fendy = { main = Color3.fromRGB(128, 0, 128), secondary = Color3.fromRGB(221, 160, 221), bg = Color3.fromRGB(25, 0, 25) },
    Charcoal = { main = Color3.fromRGB(64, 64, 64), secondary = Color3.fromRGB(169, 169, 169), bg = Color3.fromRGB(30, 30, 30) },
    Cherry = { main = Color3.fromRGB(139, 0, 0), secondary = Color3.fromRGB(255, 99, 71), bg = Color3.fromRGB(40, 0, 0) }
}

-- Settings
local aimbot = {
    enabled = false,
    fov = 150,
    smoothing = 5,
    bones = { Head = true, Torso = true, LeftArm = true, RightArm = true, LeftLeg = true, RightLeg = true }
}
local esp = {
    boxes = { enabled = false, color = Color3.fromRGB(255, 20, 147) },
    skeleton = { enabled = false, color = Color3.fromRGB(255, 20, 147) },
    tracers = { enabled = false, color = Color3.fromRGB(255, 20, 147) },
    nametags = { enabled = false, color = Color3.fromRGB(255, 20, 147) },
    healthbars = { enabled = false, color = Color3.fromRGB(0, 255, 0) }
}

-- Config storage
local configs = {}
local currentConfig = "Default"

-- GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MeckyPubGui"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = game:GetService("CoreGui")

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 500, 0, 400)
mainFrame.Position = UDim2.new(0.5, -250, 0.5, -200)
mainFrame.BackgroundColor3 = themes[currentTheme].bg
mainFrame.BackgroundTransparency = 0.1
mainFrame.BorderSizePixel = 2
mainFrame.BorderColor3 = themes[currentTheme].main
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui

local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 30)
titleBar.BackgroundColor3 = themes[currentTheme].main
titleBar.BackgroundTransparency = 0.3
titleBar.Parent = mainFrame

local titleText = Instance.new("TextLabel")
titleText.Size = UDim2.new(0.5, 0, 1, 0)
titleText.Position = UDim2.new(0, 5, 0, 0)
titleText.Text = "Mecky.pub " .. logoText
titleText.TextColor3 = Color3.fromRGB(255, 255, 255)
titleText.TextXAlignment = Enum.TextXAlignment.Left
titleText.BackgroundTransparency = 1
titleText.Font = Enum.Font.GothamBold
titleText.TextSize = 14
titleText.Parent = titleBar

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 80, 1, -4)
toggleBtn.Position = UDim2.new(1, -85, 0, 2)
toggleBtn.Text = "Enable"
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.BackgroundColor3 = themes[currentTheme].secondary
toggleBtn.BorderSizePixel = 0
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.TextSize = 12
toggleBtn.Parent = titleBar

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 20, 1, -4)
closeBtn.Position = UDim2.new(1, -25, 0, 2)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
closeBtn.BorderSizePixel = 0
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 12
closeBtn.Parent = titleBar

local tabContainer = Instance.new("Frame")
tabContainer.Size = UDim2.new(1, 0, 0, 30)
tabContainer.Position = UDim2.new(0, 0, 0, 30)
tabContainer.BackgroundTransparency = 1
tabContainer.Parent = mainFrame

local tabs = {"Aimbot", "ESP", "Settings"}
local tabBtns = {}
local contentFrame = Instance.new("Frame")
contentFrame.Size = UDim2.new(1, 0, 1, -60)
contentFrame.Position = UDim2.new(0, 0, 0, 60)
contentFrame.BackgroundTransparency = 1
contentFrame.Parent = mainFrame

-- Tab contents
local aimbotFrame, espFrame, settingsFrame

-- Dragging
local dragging = false
local dragStart, startPos

titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- Functions
function applyTheme(themeName)
    local theme = themes[themeName]
    mainFrame.BackgroundColor3 = theme.bg
    mainFrame.BorderColor3 = theme.main
    titleBar.BackgroundColor3 = theme.main
    toggleBtn.BackgroundColor3 = theme.secondary
    for _, btn in pairs(tabBtns) do
        if btn.Text == currentTab then
            btn.BackgroundColor3 = theme.main
        else
            btn.BackgroundColor3 = theme.secondary
        end
    end
end

function saveConfig(name)
    local cfg = {
        aimbot = aimbot,
        esp = esp,
        theme = currentTheme
    }
    configs[name] = cfg
end

function loadConfig(name)
    local cfg = configs[name]
    if cfg then
        aimbot = cfg.aimbot
        esp = cfg.esp
        currentTheme = cfg.theme
        applyTheme(currentTheme)
        -- refresh UI toggles would need full rebuild, simplified
    end
end

function unloadScript()
    screenGui:Destroy()
    -- Remove any connections
    -- Aimbot loop would be stopped
end

-- Create Aimbot Tab
aimbotFrame = Instance.new("ScrollingFrame")
aimbotFrame.Size = UDim2.new(1, 0, 1, 0)
aimbotFrame.BackgroundTransparency = 1
aimbotFrame.ScrollBarThickness = 5
aimbotFrame.Parent = contentFrame

local yPos = 5
local function addToggle(parent, text, varTable, varName, y)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 150, 0, 30)
    btn.Position = UDim2.new(0, 10, 0, y)
    btn.Text = text .. ": " .. tostring(varTable[varName])
    btn.BackgroundColor3 = themes[currentTheme].secondary
    btn.TextColor3 = Color3.fromRGB(255,255,255)
    btn.BorderSizePixel = 0
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 12
    btn.Parent = parent
    btn.MouseButton1Click:Connect(function()
        varTable[varName] = not varTable[varName]
        btn.Text = text .. ": " .. tostring(varTable[varName])
    end)
    return btn
end

addToggle(aimbotFrame, "Aimbot Enabled", aimbot, "enabled", yPos); yPos = yPos + 35
-- FOV slider
local fovSlider = Instance.new("TextBox")
fovSlider.Size = UDim2.new(0, 150, 0, 30)
fovSlider.Position = UDim2.new(0, 10, 0, yPos)
fovSlider.Text = "FOV: " .. aimbot.fov
fovSlider.BackgroundColor3 = themes[currentTheme].secondary
fovSlider.TextColor3 = Color3.fromRGB(255,255,255)
fovSlider.Parent = aimbotFrame
fovSlider.FocusLost:Connect(function()
    local num = tonumber(fovSlider.Text)
    if num then aimbot.fov = num end
    fovSlider.Text = "FOV: " .. aimbot.fov
end)
yPos = yPos + 35

local smoothSlider = Instance.new("TextBox")
smoothSlider.Size = UDim2.new(0, 150, 0, 30)
smoothSlider.Position = UDim2.new(0, 10, 0, yPos)
smoothSlider.Text = "Smoothing: " .. aimbot.smoothing
smoothSlider.BackgroundColor3 = themes[currentTheme].secondary
smoothSlider.TextColor3 = Color3.fromRGB(255,255,255)
smoothSlider.Parent = aimbotFrame
smoothSlider.FocusLost:Connect(function()
    local num = tonumber(smoothSlider.Text)
    if num then aimbot.smoothing = num end
    smoothSlider.Text = "Smoothing: " .. aimbot.smoothing
end)
yPos = yPos + 35

local bones = {"Head", "Torso", "LeftArm", "RightArm", "LeftLeg", "RightLeg"}
for _, bone in pairs(bones) do
    addToggle(aimbotFrame, "Bone: " .. bone, aimbot.bones, bone, yPos)
    yPos = yPos + 35
end

-- ESP Tab
espFrame = Instance.new("ScrollingFrame")
espFrame.Size = UDim2.new(1, 0, 1, 0)
espFrame.BackgroundTransparency = 1
espFrame.Visible = false
espFrame.Parent = contentFrame
local espY = 5

local function addEspToggle(parent, espType, y)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 180, 0, 30)
    btn.Position = UDim2.new(0, 10, 0, y)
    btn.Text = espType .. ": " .. tostring(esp[espType].enabled)
    btn.BackgroundColor3 = themes[currentTheme].secondary
    btn.TextColor3 = Color3.fromRGB(255,255,255)
    btn.Parent = parent
    btn.MouseButton1Click:Connect(function()
        esp[espType].enabled = not esp[espType].enabled
        btn.Text = espType .. ": " .. tostring(esp[espType].enabled)
    end)
    local colorPicker = Instance.new("TextBox")
    colorPicker.Size = UDim2.new(0, 100, 0, 30)
    colorPicker.Position = UDim2.new(0, 200, 0, y)
    colorPicker.Text = string.format("%.0f,%.0f,%.0f", esp[espType].color.R*255, esp[espType].color.G*255, esp[espType].color.B*255)
    colorPicker.BackgroundColor3 = themes[currentTheme].secondary
    colorPicker.TextColor3 = Color3.fromRGB(255,255,255)
    colorPicker.Parent = parent
    colorPicker.FocusLost:Connect(function()
        local r,g,b = colorPicker.Text:match("(%d+),(%d+),(%d+)")
        if r and g and b then
            esp[espType].color = Color3.fromRGB(tonumber(r), tonumber(g), tonumber(b))
            colorPicker.Text = string.format("%d,%d,%d", tonumber(r), tonumber(g), tonumber(b))
        end
    end)
    return btn
end

addEspToggle(espFrame, "boxes", espY); espY = espY + 35
addEspToggle(espFrame, "skeleton", espY); espY = espY + 35
addEspToggle(espFrame, "tracers", espY); espY = espY + 35
addEspToggle(espFrame, "nametags", espY); espY = espY + 35
addEspToggle(espFrame, "healthbars", espY); espY = espY + 35

-- Settings Tab
settingsFrame = Instance.new("ScrollingFrame")
settingsFrame.Size = UDim2.new(1, 0, 1, 0)
settingsFrame.BackgroundTransparency = 1
settingsFrame.Visible = false
settingsFrame.Parent = contentFrame
local setY = 5

local themeDropdown = Instance.new("TextBox")
themeDropdown.Size = UDim2.new(0, 150, 0, 30)
themeDropdown.Position = UDim2.new(0, 10, 0, setY)
themeDropdown.Text = "Theme: " .. currentTheme
themeDropdown.BackgroundColor3 = themes[currentTheme].secondary
themeDropdown.Parent = settingsFrame
themeDropdown.FocusLost:Connect(function()
    if themeDropdown.Text == "Prince" or themeDropdown.Text == "Fendy" or themeDropdown.Text == "Charcoal" or themeDropdown.Text == "Cherry" then
        currentTheme = themeDropdown.Text
        applyTheme(currentTheme)
        themeDropdown.Text = "Theme: " .. currentTheme
    else
        themeDropdown.Text = "Theme: " .. currentTheme
    end
end)
setY = setY + 35

local configNameBox = Instance.new("TextBox")
configNameBox.Size = UDim2.new(0, 150, 0, 30)
configNameBox.Position = UDim2.new(0, 10, 0, setY)
configNameBox.PlaceholderText = "Config name"
configNameBox.BackgroundColor3 = themes[currentTheme].secondary
configNameBox.Parent = settingsFrame
setY = setY + 35

local saveConfigBtn = Instance.new("TextButton")
saveConfigBtn.Size = UDim2.new(0, 100, 0, 30)
saveConfigBtn.Position = UDim2.new(0, 10, 0, setY)
saveConfigBtn.Text = "Save Config"
saveConfigBtn.BackgroundColor3 = themes[currentTheme].secondary
saveConfigBtn.Parent = settingsFrame
saveConfigBtn.MouseButton1Click:Connect(function()
    if configNameBox.Text ~= "" then
        saveConfig(configNameBox.Text)
    end
end)
setY = setY + 35

local loadConfigBtn = Instance.new("TextButton")
loadConfigBtn.Size = UDim2.new(0, 100, 0, 30)
loadConfigBtn.Position = UDim2.new(0, 10, 0, setY)
loadConfigBtn.Text = "Load Config"
loadConfigBtn.BackgroundColor3 = themes[currentTheme].secondary
loadConfigBtn.Parent = settingsFrame
loadConfigBtn.MouseButton1Click:Connect(function()
    if configNameBox.Text ~= "" and configs[configNameBox.Text] then
        loadConfig(configNameBox.Text)
    end
end)
setY = setY + 35

local unloadBtn = Instance.new("TextButton")
unloadBtn.Size = UDim2.new(0, 100, 0, 30)
unloadBtn.Position = UDim2.new(0, 10, 0, setY)
unloadBtn.Text = "Unload Script"
unloadBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
unloadBtn.TextColor3 = Color3.fromRGB(255,255,255)
unloadBtn.Parent = settingsFrame
unloadBtn.MouseButton1Click:Connect(function()
    unloadScript()
end)

-- Tab switching
for i, tabName in ipairs(tabs) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 100, 1, 0)
    btn.Position = UDim2.new((i-1)*0.2, 0, 0, 0)
    btn.Text = tabName
    btn.BackgroundColor3 = themes[currentTheme].secondary
    btn.TextColor3 = Color3.fromRGB(255,255,255)
    btn.BorderSizePixel = 0
    btn.Parent = tabContainer
    table.insert(tabBtns, btn)
    btn.MouseButton1Click:Connect(function()
        for _, b in pairs(tabBtns) do
            b.BackgroundColor3 = themes[currentTheme].secondary
        end
        btn.BackgroundColor3 = themes[currentTheme].main
        aimbotFrame.Visible = (tabName == "Aimbot")
        espFrame.Visible = (tabName == "ESP")
        settingsFrame.Visible = (tabName == "Settings")
    end)
end

-- Toggle button (enable/disable whole script)
local scriptEnabled = true
toggleBtn.MouseButton1Click:Connect(function()
    scriptEnabled = not scriptEnabled
    toggleBtn.Text = scriptEnabled and "Enabled" or "Disabled"
end)

closeBtn.MouseButton1Click:Connect(function()
    unloadScript()
end)

-- Simple ESP and Aimbot loops (placeholder for actual drawing/shooting)
RunService.RenderStepped:Connect(function()
    if not scriptEnabled then return end
    -- ESP drawing would go here using Drawing objects or ViewportFrame
    -- Aimbot logic would go here
end)

-- Initial visibility
aimbotFrame.Visible = true
espFrame.Visible = false
settingsFrame.Visible = false
tabBtns[1].BackgroundColor3 = themes[currentTheme].main

print("Mecky.pub loaded - No morals mode active")
