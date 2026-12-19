-- PROJECT REALM | MAINTENANCE NOTICE

local Discord = "https://discord.gg/7WT9G4VeBC"

if setclipboard then
    pcall(setclipboard, Discord)
end

local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")

local Old = CoreGui:FindFirstChild("ProjectRealmNotice")
if Old then Old:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ProjectRealmNotice"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = CoreGui

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(480, 285)
Main.Position = UDim2.new(0.5, -240, 0.5, -142)
Main.BackgroundColor3 = Color3.fromRGB(12, 12, 14)
Main.BorderSizePixel = 0
Main.Parent = ScreenGui

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 13)

local Border = Instance.new("UIStroke")
Border.Color = Color3.fromRGB(75, 75, 80)
Border.Thickness = 1
Border.Parent = Main

local function CreateText(name, text, pos, size, font, textSize, color)
    local obj = Instance.new("TextLabel")
    obj.Name = name
    obj.Position = pos
    obj.Size = size
    obj.BackgroundTransparency = 1
    obj.Text = text
    obj.TextColor3 = color
    obj.Font = font
    obj.TextSize = textSize
    obj.TextXAlignment = Enum.TextXAlignment.Left
    obj.TextYAlignment = Enum.TextYAlignment.Center
    obj.Parent = Main
    return obj
end

-- BRANDING

CreateText(
    "Brand",
    "PROJECT REALM",
    UDim2.fromOffset(28, 15),
    UDim2.fromOffset(260, 25),
    Enum.Font.GothamBold,
    19,
    Color3.fromRGB(255, 255, 255)
)

CreateText(
    "Subtitle",
    "OFFICIAL ANNOUNCEMENT",
    UDim2.fromOffset(28, 40),
    UDim2.fromOffset(250, 16),
    Enum.Font.GothamMedium,
    11,
    Color3.fromRGB(175, 175, 180)
)

-- STATUS

local Status = Instance.new("TextLabel")
Status.Size = UDim2.fromOffset(125, 27)
Status.Position = UDim2.new(1, -153, 0, 20)
Status.BackgroundColor3 = Color3.fromRGB(38, 38, 42)
Status.Text = "MAINTENANCE"
Status.TextColor3 = Color3.fromRGB(245, 245, 245)
Status.Font = Enum.Font.GothamBold
Status.TextSize = 10
Status.BorderSizePixel = 0
Status.Parent = Main

Instance.new("UICorner", Status).CornerRadius = UDim.new(0, 6)

-- HEADLINE

CreateText(
    "Headline",
    "We're currently under",
    UDim2.fromOffset(28, 72),
    UDim2.fromOffset(420, 32),
    Enum.Font.GothamBold,
    23,
    Color3.fromRGB(255, 255, 255)
)

CreateText(
    "HeadlineHighlight",
    "maintenance.",
    UDim2.fromOffset(28, 102),
    UDim2.fromOffset(420, 32),
    Enum.Font.GothamBold,
    23,
    Color3.fromRGB(195, 195, 205)
)

-- DESCRIPTION

local Description = CreateText(
    "Description",
    "Project Realm scripts are temporarily unavailable while we work on improvements and updates.\n\nJoin our Discord server to receive the latest announcements, maintenance updates and information about upcoming releases.",
    UDim2.fromOffset(28, 145),
    UDim2.fromOffset(424, 78),
    Enum.Font.GothamMedium,
    12,
    Color3.fromRGB(195, 195, 200)
)

Description.TextWrapped = true
Description.TextYAlignment = Enum.TextYAlignment.Top
Description.LineHeight = 1.15

-- DISCORD BUTTON

local Button = Instance.new("TextButton")
Button.Size = UDim2.new(1, -56, 0, 38)
Button.Position = UDim2.fromOffset(28, 238)
Button.BackgroundColor3 = Color3.fromRGB(235, 235, 240)
Button.Text = "COPY DISCORD INVITE"
Button.TextColor3 = Color3.fromRGB(15, 15, 17)
Button.Font = Enum.Font.GothamBold
Button.TextSize = 12
Button.BorderSizePixel = 0
Button.AutoButtonColor = true
Button.Parent = Main

Instance.new("UICorner", Button).CornerRadius = UDim.new(0, 7)

Button.MouseButton1Click:Connect(function()
    if setclipboard then
        pcall(setclipboard, Discord)
        Button.Text = "INVITE COPIED!"
        task.wait(1.5)
        Button.Text = "COPY DISCORD INVITE"
    end
end)

-- ENTRANCE ANIMATION

local Scale = Instance.new("UIScale")
Scale.Scale = 0.92
Scale.Parent = Main

TweenService:Create(
    Scale,
    TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
    {Scale = 1}
):Play()
