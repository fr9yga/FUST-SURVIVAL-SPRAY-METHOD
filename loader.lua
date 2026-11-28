-- FUST SURVIVAL | SPRAY METHOD UI
-- Custom interface concept
-- No anti-cheat bypass

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer
local GUI = Instance.new("ScreenGui")
GUI.Name = "SprayMethod"
GUI.ResetOnSpawn = false

pcall(function()
    GUI.Parent = game:GetService("CoreGui")
end)

if not GUI.Parent then
    GUI.Parent = Player:WaitForChild("PlayerGui")
end

local Theme = {
    Background = Color3.fromRGB(15, 15, 19),
    Panel = Color3.fromRGB(23, 23, 29),
    Accent = Color3.fromRGB(220, 45, 55),
    Text = Color3.fromRGB(240, 240, 245),
    Muted = Color3.fromRGB(140, 140, 150)
}

local Window = Instance.new("Frame")
Window.Size = UDim2.fromOffset(580, 390)
Window.Position = UDim2.new(0.5, -290, 0.5, -195)
Window.BackgroundColor3 = Theme.Background
Window.BorderSizePixel = 0
Window.Parent = GUI

Instance.new("UICorner", Window).CornerRadius =
    UDim.new(0, 9)

local Stroke = Instance.new("UIStroke")
Stroke.Color = Theme.Accent
Stroke.Thickness = 1
Stroke.Parent = Window

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 48)
Header.BackgroundColor3 = Theme.Panel
Header.BorderSizePixel = 0
Header.Parent = Window

local HeaderText = Instance.new("TextLabel")
HeaderText.Size = UDim2.new(1, -20, 1, 0)
HeaderText.Position = UDim2.fromOffset(15, 0)
HeaderText.BackgroundTransparency = 1
HeaderText.Text = "SPRAY METHOD  /  FUST SURVIVAL"
HeaderText.TextColor3 = Theme.Text
HeaderText.Font = Enum.Font.GothamBold
HeaderText.TextSize = 15
HeaderText.TextXAlignment = Enum.TextXAlignment.Left
HeaderText.Parent = Header

-- Drag window
local dragging = false
local dragStart, startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = Window.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType ==
        Enum.UserInputType.MouseMovement then

        local delta = input.Position - dragStart

        Window.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- Sidebar
local Sidebar = Instance.new("Frame")
Sidebar.Position = UDim2.fromOffset(10, 58)
Sidebar.Size = UDim2.fromOffset(135, 320)
Sidebar.BackgroundColor3 = Theme.Panel
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Window

Instance.new("UICorner", Sidebar).CornerRadius =
    UDim.new(0, 6)

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0, 7)
SideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
SideLayout.SortOrder = Enum.SortOrder.LayoutOrder
SideLayout.Parent = Sidebar

local Padding = Instance.new("UIPadding")
Padding.PaddingTop = UDim.new(0, 10)
Padding.Parent = Sidebar

-- Content
local Content = Instance.new("Frame")
Content.Position = UDim2.fromOffset(155, 58)
Content.Size = UDim2.fromOffset(415, 320)
Content.BackgroundColor3 = Theme.Panel
Content.BorderSizePixel = 0
Content.Parent = Window

Instance.new("UICorner", Content).CornerRadius =
    UDim.new(0, 6)

local Pages = {}
local CurrentPage

local function CreatePage(name)
    local page = Instance.new("Frame")
    page.Name = name
    page.Size = UDim2.fromScale(1, 1)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = Content

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 9)
    layout.Parent = page

    local padding = Instance.new("UIPadding")
    padding.PaddingTop = UDim.new(0, 15)
    padding.PaddingLeft = UDim.new(0, 15)
    padding.Parent = page

    Pages[name] = page
    return page
end

local function AddLabel(page, text)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -25, 0, 30)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Theme.Text
    label.Font = Enum.Font.GothamBold
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = page
    return label
end

local function AddToggle(page, text, callback)
    local enabled = false

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -25, 0, 36)
    button.BackgroundColor3 = Theme.Background
    button.TextColor3 = Theme.Text
    button.Font = Enum.Font.Gotham
    button.TextSize = 12
    button.Parent = page

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 5)

    local function Update()
        button.Text = text .. "   [" ..
            (enabled and "ON" or "OFF") .. "]"

        button.BackgroundColor3 = enabled
            and Theme.Accent or Theme.Background
    end

    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        Update()

        if callback then
            callback(enabled)
        end
    end)

    Update()
    return button
end

local function SwitchPage(name)
    for pageName, page in pairs(Pages) do
        page.Visible = pageName == name
    end
    CurrentPage = name
end

local function AddTab(name)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -12, 0, 36)
    button.BackgroundColor3 = Theme.Background
    button.Text = name
    button.TextColor3 = Theme.Text
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.Parent = Sidebar

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 5)

    button.MouseButton1Click:Connect(function()
        SwitchPage(name)
    end)
end

-- Combat
local Combat = CreatePage("Combat")
AddLabel(Combat, "COMBAT SETTINGS")
AddToggle(Combat, "Show combat status", function(value)
    print("Combat status:", value)
end)

-- Visuals
local Visuals = CreatePage("Visuals")
AddLabel(Visuals, "VISUAL SETTINGS")
AddToggle(Visuals, "Interface animations", function(value)
    print("Animations:", value)
end)

-- Misc
local Misc = CreatePage("Misc")
AddLabel(Misc, "MISCELLANEOUS")
AddToggle(Misc, "Show interface watermark", function(value)
    print("Watermark:", value)
end)

-- Config
local Config = CreatePage("Config")
AddLabel(Config, "CONFIGURATION")
AddToggle(Config, "Compact interface", function(value)
    Window.Size = value
        and UDim2.fromOffset(480, 340)
        or UDim2.fromOffset(580, 390)
end)

for _, name in ipairs({
    "Combat",
    "Visuals",
    "Misc",
    "Config"
}) do
    AddTab(name)
end

SwitchPage("Combat")

-- RightShift menu visibility
UIS.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.RightShift then
        Window.Visible = not Window.Visible
    end
end)

print("[SPRAY METHOD] Interface loaded!")
