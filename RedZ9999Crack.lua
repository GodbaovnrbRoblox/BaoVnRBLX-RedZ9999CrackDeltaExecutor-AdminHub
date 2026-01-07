if not game:IsLoaded() then game.Loaded:Wait() end

local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local TeleportService=game:GetService("TeleportService")
local StarterGui=game:GetService("StarterGui")
local VirtualUser=game:GetService("VirtualUser")

local LP=Players.LocalPlayer
local Char,HRP,Hum
local function Setup(c)
    Char=c
    HRP=c:WaitForChild("HumanoidRootPart")
    Hum=c:WaitForChild("Humanoid")
end
Setup(LP.Character or LP.CharacterAdded:Wait())
LP.CharacterAdded:Connect(Setup)

LP.Idled:Connect(function()
    VirtualUser:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
    task.wait(1)
    VirtualUser:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
end)

task.spawn(function()
    while task.wait(1) do
        if Hum then
            if Hum.WalkSpeed>50 then Hum.WalkSpeed=30 end
            if Hum.JumpPower>120 then Hum.JumpPower=70 end
        end
    end
end)

local mt=getrawmetatable(game)
setreadonly(mt,false)
local old=mt.__namecall
mt.__namecall=newcclosure(function(self,...)
    if tostring(getnamecallmethod())=="Kick" then return end
    return old(self,...)
end)
setreadonly(mt,true)

local KEY="KEY_7393ag638g6384fam848"
local KEY_URL="https://anotepad.com/note/read/9fwy8pfe"

local Gui=Instance.new("ScreenGui",game.CoreGui)
Gui.Name="AdminHub"

local Main=Instance.new("Frame",Gui)
Main.Size=UDim2.new(0,560,0,360)
Main.Position=UDim2.new(0.5,-280,0.5,-180)
Main.BackgroundColor3=Color3.fromRGB(15,15,15)
Main.Active=true
Main.Draggable=true
Instance.new("UICorner",Main).CornerRadius=UDim.new(0,8)

local Top=Instance.new("Frame",Main)
Top.Size=UDim2.new(1,0,0,40)
Top.BackgroundColor3=Color3.fromRGB(120,0,0)

local Title=Instance.new("TextLabel",Top)
Title.Size=UDim2.new(1,0,1,0)
Title.Text="ADMIN HUB"
Title.Font=Enum.Font.GothamBold
Title.TextSize=15
Title.TextColor3=Color3.new(1,1,1)
Title.BackgroundTransparency=1

local Close=Instance.new("TextButton",Top)
Close.Size=UDim2.new(0,40,1,0)
Close.Position=UDim2.new(1,-40,0,0)
Close.Text="×"
Close.TextSize=20
Close.TextColor3=Color3.new(1,1,1)
Close.BackgroundTransparency=1

local Min=Instance.new("TextButton",Top)
Min.Size=UDim2.new(0,40,1,0)
Min.Position=UDim2.new(1,-80,0,0)
Min.Text="-"
Min.TextSize=20
Min.TextColor3=Color3.new(1,1,1)
Min.BackgroundTransparency=1

local Tabs=Instance.new("Frame",Main)
Tabs.Size=UDim2.new(0,150,1,-40)
Tabs.Position=UDim2.new(0,0,0,40)
Tabs.BackgroundColor3=Color3.fromRGB(20,20,20)

local Content=Instance.new("Frame",Main)
Content.Size=UDim2.new(1,-150,1,-40)
Content.Position=UDim2.new(0,150,0,40)
Content.BackgroundColor3=Color3.fromRGB(18,18,18)

local function Clear()
    for _,v in pairs(Content:GetChildren()) do
        v:Destroy()
    end
end

local function Btn(text,y,cb)
    local b=Instance.new("TextButton",Content)
    b.Size=UDim2.new(0.9,0,0,32)
    b.Position=UDim2.new(0.05,0,0,y)
    b.Text=text
    b.Font=Enum.Font.Gotham
    b.TextSize=13
    b.TextColor3=Color3.new(1,1,1)
    b.BackgroundColor3=Color3.fromRGB(35,35,35)
    Instance.new("UICorner",b)
    b.MouseButton1Click:Connect(cb)
end

local function TabBtn(text,y,cb)
    local b=Instance.new("TextButton",Tabs)
    b.Size=UDim2.new(1,0,0,36)
    b.Position=UDim2.new(0,0,0,y)
    b.Text=text
    b.Font=Enum.Font.Gotham
    b.TextSize=13
    b.TextColor3=Color3.new(1,1,1)
    b.BackgroundColor3=Color3.fromRGB(30,30,30)
    b.MouseButton1Click:Connect(cb)
end

local flying=false
local bv,bg,fc

local function Fly()
    if flying then return end
    flying=true
    bv=Instance.new("BodyVelocity",HRP)
    bv.MaxForce=Vector3.new(1e9,1e9,1e9)
    bg=Instance.new("BodyGyro",HRP)
    bg.MaxTorque=Vector3.new(1e9,1e9,1e9)
    fc=RunService.RenderStepped:Connect(function()
        local cam=workspace.CurrentCamera
        bg.CFrame=cam.CFrame
        bv.Velocity=cam.CFrame.LookVector*50
    end)
end

local function UnFly()
    flying=false
    if fc then fc:Disconnect() end
    if bv then bv:Destroy() end
    if bg then bg:Destroy() end
end

local ESP=false
local ESPs={}

local function ToggleESP()
    ESP=not ESP
    for _,v in pairs(ESPs) do if v then v:Destroy() end end
    ESPs={}
    if not ESP then return end
    for _,p in pairs(Players:GetPlayers()) do
        if p~=LP and p.Character then
            local box=Instance.new("BoxHandleAdornment",Gui)
            box.Adornee=p.Character
            box.Size=p.Character:GetExtentsSize()
            box.AlwaysOnTop=true
            box.Color3=Color3.fromRGB(255,0,0)
            box.Transparency=0.6
            ESPs[#ESPs+1]=box
        end
    end
end

local function TeleportTab()
    Clear()
    local Search=Instance.new("TextBox",Content)
    Search.Size=UDim2.new(0.9,0,0,30)
    Search.Position=UDim2.new(0.05,0,0,10)
    Search.PlaceholderText="Search player"
    Search.Text=""
    Search.BackgroundColor3=Color3.fromRGB(30,30,30)
    Search.TextColor3=Color3.new(1,1,1)
    Instance.new("UICorner",Search)

    local y=50
    for _,p in pairs(Players:GetPlayers()) do
        if p~=LP then
            local b=Instance.new("TextButton",Content)
            b.Size=UDim2.new(0.9,0,0,28)
            b.Position=UDim2.new(0.05,0,0,y)
            b.Text=p.Name
            b.BackgroundColor3=Color3.fromRGB(35,35,35)
            b.TextColor3=Color3.new(1,1,1)
            Instance.new("UICorner",b)
            b.MouseButton1Click:Connect(function()
                if p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                    HRP.CFrame=p.Character.HumanoidRootPart.CFrame
                end
            end)
            Search:GetPropertyChangedSignal("Text"):Connect(function()
                b.Visible=p.Name:lower():find(Search.Text:lower())~=nil
            end)
            y=y+32
        end
    end
end

local function MainTab()
    Clear()
    Btn("Fly",20,Fly)
    Btn("UnFly",60,UnFly)
    Btn("Server Hop",100,function()
        TeleportService:Teleport(game.PlaceId,LP)
    end)
end

local function PlayerTab()
    Clear()
    Btn("WalkSpeed +",20,function() Hum.WalkSpeed+=5 end)
    Btn("WalkSpeed -",60,function() Hum.WalkSpeed=math.max(16,Hum.WalkSpeed-5) end)
    Btn("JumpPower +",100,function() Hum.JumpPower+=10 end)
end

local function VisualTab()
    Clear()
    Btn("ESP Toggle",20,ToggleESP)
end

local function SettingTab()
    Clear()
    Btn("Copy Key Link",20,function()
        setclipboard(KEY_URL)
        StarterGui:SetCore("SendNotification",{Title="ADMIN HUB",Text="Key copied"})
    end)
end

TabBtn("MAIN",10,MainTab)
TabBtn("PLAYER",50,PlayerTab)
TabBtn("TELEPORT",90,TeleportTab)
TabBtn("VISUAL",130,VisualTab)
TabBtn("SETTING",170,SettingTab)

local KeyBox=Instance.new("TextBox",Content)
KeyBox.Size=UDim2.new(0.9,0,0,32)
KeyBox.Position=UDim2.new(0.05,0,0,80)
KeyBox.PlaceholderText="Enter Key"
KeyBox.Text=""
KeyBox.BackgroundColor3=Color3.fromRGB(30,30,30)
KeyBox.TextColor3=Color3.new(1,1,1)
Instance.new("UICorner",KeyBox)

local Unlock=Instance.new("TextButton",Content)
Unlock.Size=UDim2.new(0.9,0,0,32)
Unlock.Position=UDim2.new(0.05,0,0,130)
Unlock.Text="UNLOCK"
Unlock.BackgroundColor3=Color3.fromRGB(120,0,0)
Unlock.TextColor3=Color3.new(1,1,1)
Instance.new("UICorner",Unlock)

Unlock.MouseButton1Click:Connect(function()
    if KeyBox.Text==KEY then
        MainTab()
    else
        KeyBox.Text=""
        KeyBox.PlaceholderText="Wrong Key"
    end
end)

Close.MouseButton1Click:Connect(function()
    Main.Visible=false
end)

Min.MouseButton1Click:Connect(function()
    Content.Visible=not Content.Visible
end)
