local P = game:GetService("Players")
local L = P.LocalPlayer

local G = Instance.new("ScreenGui")
G.Name = "BamiaHubV4"
G.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

local B = Instance.new("TextButton", G)
B.Size = UDim2.fromOffset(160, 45)
B.Position = UDim2.new(0, 20, 0.3, 0)
B.Text = "BAMIAHUB: OFF"

local on = false
local marks = {}

local function clear()
    for _,v in pairs(marks) do
        v:Destroy()
    end
    table.clear(marks)
end

local function update()
    clear()
    for _,p in pairs(P:GetPlayers()) do
        if p ~= L and p.Character then
            local h = p.Character:FindFirstChild("HumanoidRootPart")
            local head = p.Character:FindFirstChild("Head")
            if h and head then
                local tag = Instance.new("BillboardGui")
                tag.Size = UDim2.fromOffset(180, 45)
                tag.StudsOffset = Vector3.new(0, 3, 0)
                tag.AlwaysOnTop = true
                tag.Adornee = head
                tag.Parent = G

                local text = Instance.new("TextLabel", tag)
                text.Size = UDim2.fromScale(1, 1)
                text.BackgroundTransparency = 1
                text.TextColor3 = Color3.new(1, 1, 1)
                text.TextScaled = true
                text.Text = p.Name
                table.insert(marks, tag)
            end
        end
    end
end

B.MouseButton1Click:Connect(function()
    on = not on
    B.Text = on and "BAMIAHUB: ON" or "BAMIAHUB: OFF"
    if not on then clear() else update() end
end)

P.PlayerAdded:Connect(function()
    if on then task.wait(2) update() end
end)

P.PlayerRemoving:Connect(function()
    if on then task.wait() update() end
end)

task.spawn(function()
    while task.wait(1) do
        if on then update() end
    end
        end)
