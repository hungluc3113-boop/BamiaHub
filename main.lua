local P=game:GetService("Players")
local L=P.LocalPlayer
local R=game:GetService("RunService")
local T,on=nil,false

local G=Instance.new("ScreenGui")
G.Name="BamiaHubV4"
G.Parent=game:GetService("CoreGui")

local F=Instance.new("Frame",G)
F.Size=UDim2.fromOffset(190,130)
F.Position=UDim2.new(.1,0,.3,0)
F.BackgroundColor3=Color3.fromRGB(30,30,40)

local function B(txt,y,fn)
    local b=Instance.new("TextButton",F)
    b.Size=UDim2.new(.9,0,0,35)
    b.Position=UDim2.new(.05,0,0,y)
    b.Text=txt
    b.MouseButton1Click:Connect(fn)
end

local I=Instance.new("TextLabel",F)
I.Size=UDim2.new(1,0,0,25)
I.Position=UDim2.new(0,0,0,100)
I.BackgroundTransparency=1
I.Text="BAMIAHUB V4"

B("Chọn người chơi",5,function()
    local list={}
    for _,v in ipairs(P:GetPlayers()) do
        if v~=L then table.insert(list,v) end
    end
    if #list>0 then
        T=list[1]
        I.Text=T.Name
    end
end)

B("Định vị ON/OFF",45,function()
    on=not on
end)

R.RenderStepped:Connect(function()
    if on and T and T.Character and L.Character then
        local a=T.Character:FindFirstChild("HumanoidRootPart")
        local b=L.Character:FindFirstChild("HumanoidRootPart")
        if a and b then
            I.Text=T.Name.." | "..math.floor((a.Position-b.Position).Magnitude).." studs"
        end
    end
end)

print("BAMIAHUB V4 LOADED")
