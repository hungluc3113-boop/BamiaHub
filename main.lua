local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local OldGui = PlayerGui:FindFirstChild("BamiaHubV5")
if OldGui then
    OldGui:Destroy()
end

local Gui = Instance.new("ScreenGui")
Gui.Name = "BamiaHubV5"
Gui.ResetOnSpawn = false
Gui.Parent = PlayerGui

local Button = Instance.new("TextButton")
Button.Size = UDim2.fromOffset(160, 45)
Button.Position = UDim2.new(0, 20, 0.3, 0)
Button.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
Button.TextColor3 = Color3.new(1, 1, 1)
Button.TextSize = 18
Button.Text = "LOCATOR: OFF"
Button.Parent = Gui

local SpeedButton = Instance.new("TextButton")
SpeedButton.Size = UDim2.fromOffset(160, 45)
SpeedButton.Position = UDim2.new(0, 20, 0.3, 55)
SpeedButton.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
SpeedButton.TextColor3 = Color3.new(1, 1, 1)
SpeedButton.TextSize = 18
SpeedButton.Text = "SPEED: OFF"
SpeedButton.Parent = Gui

local Enabled = false
local SpeedEnabled = false
local Marks = {}
local OriginalSpeeds = setmetatable({}, {__mode = "k"})

local function ClearMarks()
    for Player, Tag in pairs(Marks) do
        Tag:Destroy()
        Marks[Player] = nil
    end
end

local function AddMark(Player)
    if Player == LocalPlayer or Marks[Player] then return end

    local Character = Player.Character
    if not Character then return end

    local Head = Character:FindFirstChild("Head")
    if not Head then return end

    local Tag = Instance.new("BillboardGui")
    Tag.Name = "BamiaPlayerTag"
    Tag.Size = UDim2.fromOffset(180, 40)
    Tag.StudsOffset = Vector3.new(0, 3, 0)
    Tag.AlwaysOnTop = true
    Tag.Adornee = Head
    Tag.Parent = Gui

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.fromScale(1, 1)
    Label.BackgroundTransparency = 1
    Label.TextColor3 = Color3.new(1, 1, 1)
    Label.TextStrokeTransparency = 0
    Label.TextScaled = true
    Label.Text = Player.Name
    Label.Parent = Tag

    Marks[Player] = Tag
end

local function UpdatePlayers()
    if not Enabled then return end

    for _, Player in ipairs(Players:GetPlayers()) do
        if Player ~= LocalPlayer then
            local Character = Player.Character
            local Head = Character and Character:FindFirstChild("Head")

            if Head then
                if not Marks[Player] or Marks[Player].Adornee ~= Head then
                    if Marks[Player] then
                        Marks[Player]:Destroy()
                    end

                    Marks[Player] = nil
                    AddMark(Player)
                end
            end
        end
    end

    for Player, Tag in pairs(Marks) do
        if Player.Parent ~= Players or not Tag.Adornee or not Tag.Adornee.Parent then
            Tag:Destroy()
            Marks[Player] = nil
        end
    end
end

local function ApplySpeed()
    if not SpeedEnabled then return end

    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        if OriginalSpeeds[Humanoid] == nil then
            OriginalSpeeds[Humanoid] = Humanoid.WalkSpeed
        end

        Humanoid.WalkSpeed = 32
    end
end

Button.MouseButton1Click:Connect(function()
    Enabled = not Enabled
    Button.Text = Enabled and "LOCATOR: ON" or "LOCATOR: OFF"

    if Enabled then
        UpdatePlayers()
    else
        ClearMarks()
    end
end)

SpeedButton.MouseButton1Click:Connect(function()
    SpeedEnabled = not SpeedEnabled
    SpeedButton.Text = SpeedEnabled and "SPEED: ON" or "SPEED: OFF"

    if SpeedEnabled then
        ApplySpeed()
    else
        local Character = LocalPlayer.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

        if Humanoid and OriginalSpeeds[Humanoid] then
            Humanoid.WalkSpeed = OriginalSpeeds[Humanoid]
        end
    end
end)

Players.PlayerAdded:Connect(function(Player)
    Player.CharacterAdded:Connect(function()
        task.wait(1)
        UpdatePlayers()
    end)
end)

Players.PlayerRemoving:Connect(function(Player)
    if Marks[Player] then
        Marks[Player]:Destroy()
        Marks[Player] = nil
    end
end)

LocalPlayer.CharacterAdded:Connect(function()
    task.wait(1)
    ApplySpeed()
end)

task.spawn(function()
    while task.wait(1) do
        UpdatePlayers()
        ApplySpeed()
    end
end)
