local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local OldGui = PlayerGui:FindFirstChild("BamiaHubV4")
if OldGui then
    OldGui:Destroy()
end

local Gui = Instance.new("ScreenGui")
Gui.Name = "BamiaHubV4"
Gui.ResetOnSpawn = false
Gui.Parent = PlayerGui

local Button = Instance.new("TextButton")
Button.Size = UDim2.fromOffset(160, 45)
Button.Position = UDim2.new(0, 20, 0.3, 0)
Button.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
Button.TextColor3 = Color3.fromRGB(255, 255, 255)
Button.TextSize = 18
Button.Text = "BAMIAHUB: OFF"
Button.Parent = Gui

local Enabled = false
local Marks = {}

local function ClearMarks()
    for Player, Tag in pairs(Marks) do
        if Tag then
            Tag:Destroy()
        end
        Marks[Player] = nil
    end
end

local function AddMark(Player)
    if Player == LocalPlayer then return end
    if Marks[Player] then return end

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
    Label.TextColor3 = Color3.fromRGB(255, 255, 255)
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

            if Character then
                local Head = Character:FindFirstChild("Head")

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
    end

    for Player, Tag in pairs(Marks) do
        if Player.Parent ~= Players or not Tag.Adornee or not Tag.Adornee.Parent then
            Tag:Destroy()
            Marks[Player] = nil
        end
    end
end

Button.MouseButton1Click:Connect(function()
    Enabled = not Enabled

    if Enabled then
        Button.Text = "BAMIAHUB: ON"
        UpdatePlayers()
    else
        Button.Text = "BAMIAHUB: OFF"
        ClearMarks()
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

task.spawn(function()
    while task.wait(1) do
        UpdatePlayers()
    end
end)
