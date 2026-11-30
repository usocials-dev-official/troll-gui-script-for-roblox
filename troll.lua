local P,RS,UIS=game:GetService("Players"),game:GetService("RunService"),game:GetService("UserInputService")
local LP,Cam=P.LocalPlayer,workspace.CurrentCamera
if LP.PlayerGui:FindFirstChild("TrollUI") then LP.PlayerGui.TrollUI:Destroy() end

local G=Instance.new("ScreenGui",LP:WaitForChild("PlayerGui")) G.Name="TrollUI" G.ResetOnSpawn=false
local O=Instance.new("TextButton",G) O.Size=UDim2.new(0,85,0,30) O.Position=UDim2.new(0.02,0,0.32,0)
O.BackgroundColor3=Color3.fromRGB(200,35,60) O.TextColor3=Color3.new(1,1,1) O.Font=Enum.Font.GothamBold O.TextSize=13 O.Text="Troll GUI"
Instance.new("UICorner",O)

local F=Instance.new("Frame",G) F.Size=UDim2.new(0,240,0,305) F.Position=UDim2.new(0.5,-120,0.15,0)
F.BackgroundColor3=Color3.fromRGB(24,20,28) F.Active=true F.Draggable=true Instance.new("UICorner",F)
O.MouseButton1Click:Connect(function() F.Visible=not F.Visible end)

local Box=Instance.new("TextBox",F) Box.Size=UDim2.new(0.9,0,0,28) Box.Position=UDim2.new(0.05,0,0.03,0)
Box.PlaceholderText="Target (first 2-3 letters)..." Box.Text="" Box.BackgroundColor3=Color3.fromRGB(45,38,52) Box.TextColor3=Color3.new(1,1,1) Box.TextSize=12
Instance.new("UICorner",Box)

local Sc=Instance.new("ScrollingFrame",F) Sc.Size=UDim2.new(0.9,0,0.82,0) Sc.Position=UDim2.new(0.05,0,0.15,0)
Sc.BackgroundTransparency=1 Sc.CanvasSize=UDim2.new(0,0,0,500) Instance.new("UIListLayout",Sc).Padding=UDim.new(0,5)

local function getT()
    local s=Box.Text:lower() if s=="" then return end
    for _,p in ipairs(P:GetPlayers()) do if p~=LP and (p.Name:lower():sub(1,#s)==s or p.DisplayName:lower():sub(1,#s)==s) then return p end end
end
local function ch() local c=LP.Character return c,c and c:FindFirstChild("Humanoid"),c and c:FindFirstChild("HumanoidRootPart") end

local mode,ang,btns="none",0,{}
local function setMode(m,b)
    local _,h=ch() if h then h.PlatformStand=false h.Sit=false end
    for _,x in pairs(btns) do x.b.Text=x.t x.b.BackgroundColor3=Color3.fromRGB(50,40,60) end
    if mode==m then mode="none" else mode=m b.Text=btns[m].t.." [ON]" b.BackgroundColor3=Color3.fromRGB(210,40,70) end
end

local list={
{"orbit","1. Helicopter Orbit",function(b) setMode("orbit",b) end},
{"sit","2. Piggyback / Head Sit",function(b) setMode("sit",b) end},
{"stalk","3. Creepy Stalker (Behind)",function(b) setMode("stalk",b) end},
{"block","4. Body Block (Front)",function(b) setMode("block",b) end},
{"bang","5. Classic Bang / Thrust",function(b) setMode("bang",b) end},
{"fling","6. Spin Fling Target",function(b) setMode("fling",b) end},
{"floor","7. Floor Worm / Carpet",function(b) setMode("floor",b) end},
{"tornado","8. Human Tornado",function(b) setMode("tornado",b) end},
{"seizure","9. Ragdoll Flop",function(b) setMode("seizure",b) end},
{"tp","10. Jump Scare TP",function() local t=getT() local _,_,r=ch() local tr=t and t.Character and t.Character:FindFirstChild("HumanoidRootPart") if r and tr then r.CFrame=tr.CFrame*CFrame.new(0,0,-2)*CFrame.Angles(0,math.pi,0) end end},
{"fake","11. Fake Lag / Stutter",function(b) setMode("fake",b) end},
{"tpall","12. Orbit ALL Players",function(b) setMode("tpall",b) end},
{"trip","13. Instant Trip",function() local _,h=ch() if h then h:ChangeState(Enum.HumanoidStateType.FallingDown) end end},
{"stop","14. STOP ALL TROLLS",function() setMode("none",nil) end}
}

for _,v in ipairs(list) do
    local b=Instance.new("TextButton",Sc) b.Size=UDim2.new(0.95,0,0,30)
    b.BackgroundColor3=(v[1]=="stop") and Color3.fromRGB(150,35,35) or Color3.fromRGB(50,40,60)
    b.TextColor3=Color3.new(1,1,1) b.Font=Enum.Font.GothamBold b.TextSize=12 b.Text=v[2] Instance.new("UICorner",b)
    btns[v[1]]={b=b,t=v[2]}
    b.MouseButton1Click:Connect(function() v[3](b) end)
end

local tickTimer=0
RS.Heartbeat:Connect(function(dt)
    if mode=="none" then return end
    local c,h,r=ch() if not (c and h and r) then return end
    ang=ang+(dt*28)
    local t=getT()
    local tr=t and t.Character and t.Character:FindFirstChild("HumanoidRootPart")
    local th=t and t.Character and t.Character:FindFirstChild("Head")

    if mode=="orbit" and tr then
        h.PlatformStand=true r.AssemblyLinearVelocity=Vector3.zero
        r.CFrame=CFrame.new(tr.Position+Vector3.new(math.cos(ang)*5,3,math.sin(ang)*5))*CFrame.Angles(0,ang*2,0)*CFrame.Angles(math.rad(90),0,0)
    elseif mode=="sit" and th then
        h.Sit=true r.AssemblyLinearVelocity=Vector3.zero r.CFrame=th.CFrame*CFrame.new(0,1.4,0)
    elseif mode=="stalk" and tr then
        h.PlatformStand=true r.AssemblyLinearVelocity=Vector3.zero r.CFrame=tr.CFrame*CFrame.new(0,0,2.2)
    elseif mode=="block" and tr then
        h.PlatformStand=true r.AssemblyLinearVelocity=Vector3.zero r.CFrame=tr.CFrame*CFrame.new(0,0,-2.5)*CFrame.Angles(0,math.pi,0)
    elseif mode=="bang" and tr then
        h.PlatformStand=true r.AssemblyLinearVelocity=Vector3.zero
        r.CFrame=tr.CFrame*CFrame.new(0,0,1.6+math.sin(ang*1.5)*1.1)
    elseif mode=="fling" and tr then
        h.PlatformStand=true r.CFrame=tr.CFrame r.AssemblyAngularVelocity=Vector3.new(0,9999,0) r.AssemblyLinearVelocity=Vector3.new(0,5,0)
    elseif mode=="floor" then
        h.PlatformStand=true r.CFrame=CFrame.new(r.Position)*CFrame.Angles(0,select(2,r.CFrame:ToOrientation()),0)*CFrame.Angles(math.rad(90),0,0)
    elseif mode=="tornado" then
        r.CFrame=r.CFrame*CFrame.Angles(0,math.rad(45),0)
    elseif mode=="seizure" then
        h:ChangeState(Enum.HumanoidStateType.FallingDown) r.AssemblyAngularVelocity=Vector3.new(math.random(-25,25),math.random(-25,25),math.random(-25,25))
    elseif mode=="fake" then
        tickTimer=tickTimer+dt if tickTimer>0.25 then tickTimer=0 r.Anchored=not r.Anchored end
    elseif mode=="tpall" then
        local pl=P:GetPlayers() local pick=pl[(math.floor(ang/15)%#pl)+1]
        if pick and pick~=LP and pick.Character and pick.Character:FindFirstChild("HumanoidRootPart") then
            r.CFrame=pick.Character.HumanoidRootPart.CFrame*CFrame.new(0,3,0)
        end
    end
end)
