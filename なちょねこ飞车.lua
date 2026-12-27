local P,R,T,C,S,U=game:GetService("Players"),game:GetService("RunService"),game:GetService("TweenService"),game:GetService("CoreGui"),game:GetService("StarterGui"),game:GetService("UserInputService")
local lp,G=P.LocalPlayer,(gethui and gethui()) or C
local C3,U2,UN,TI=Color3.fromRGB,UDim2.fromOffset,UDim2.new,TweenInfo.new
local function N(c,p,t) local i=Instance.new(c); for k,v in pairs(t or {}) do i[k]=v end; i.Parent=p; return i end
local function Cr(p,r) return N("UICorner",p,{CornerRadius=UDim.new(0,r or 10)}) end

local vp=workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280,720)
local sc=math.clamp(vp.Y/800,.78,1.12)

local gui=N("ScreenGui",G,{Name="PiFeiChe_IndependentUI",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=2147483643})
local m=N("Frame",gui,{Size=U2(280,296),Position=UN(.5,-140,.5,-148),BackgroundColor3=C3(28,22,28),BackgroundTransparency=.12,BorderSizePixel=0})
Cr(m,14)
N("UIScale",m,{Scale=sc})

local st=N("UIStroke",m,{Thickness=2,Color=Color3.new(1,1,1),ApplyStrokeMode=Enum.ApplyStrokeMode.Border})
local gr=N("UIGradient",st,{Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex("FFE6F2")),ColorSequenceKeypoint.new(.5,Color3.fromHex("FF85C0")),ColorSequenceKeypoint.new(1,Color3.fromHex("FFFFFF"))})})

local titleBar=N("Frame",m,{Size=UN(1,0,0,44),BackgroundTransparency=1})
N("TextLabel",titleBar,{BackgroundTransparency=1,Size=UN(1,-48,0,24),Position=U2(14,6),Font=Enum.Font.GothamBold,Text="なちょねこ · 飞车",TextSize=16,TextColor3=C3(255,170,215),TextXAlignment=Enum.TextXAlignment.Left})
N("TextLabel",titleBar,{BackgroundTransparency=1,Size=UN(1,-48,0,14),Position=U2(14,28),Font=Enum.Font.Gotham,Text="@Rebzyyx",TextSize=10,TextColor3=C3(255,185,220),TextXAlignment=Enum.TextXAlignment.Left})

local cb=N("TextButton",titleBar,{Size=U2(30,30),Position=UN(1,-38,0,7),BackgroundColor3=C3(62,42,54),BackgroundTransparency=.25,BorderSizePixel=0,Text="×",TextSize=22,Font=Enum.Font.GothamBold,TextColor3=C3(255,210,232)})
Cr(cb,8)
N("UIStroke",cb,{Thickness=1.2,Color=C3(255,175,215),Transparency=.45})

N("Frame",m,{Size=UN(1,-28,0,1),Position=U2(14,46),BackgroundColor3=C3(255,175,215),BackgroundTransparency=.65})

local K={}
local function Cn(c) K[#K+1]=c; return c end

Cn(titleBar.InputBegan:Connect(function(input)
    if input.UserInputType~=Enum.UserInputType.MouseButton1 and input.UserInputType~=Enum.UserInputType.Touch then return end
    local startP=m.Position
    local startI=input.Position
    local c1,c2
    c1=U.InputChanged:Connect(function(inp)
        if inp~=input then return end
        local d=inp.Position-startI
        m.Position=UN(startP.X.Scale,startP.X.Offset+d.X,startP.Y.Scale,startP.Y.Offset+d.Y)
    end)
    c2=U.InputEnded:Connect(function(inp)
        if inp~=input then return end
        if c1 then c1:Disconnect() end
        if c2 then c2:Disconnect() end
    end)
end))

local function B(t,pos,sz,fs)
    local b=N("TextButton",m,{Size=sz,Position=pos,BackgroundColor3=C3(46,32,42),BackgroundTransparency=.15,BorderSizePixel=0,Text=t,TextSize=fs or 14,Font=Enum.Font.GothamBold,TextColor3=C3(255,225,240),AutoButtonColor=true})
    Cr(b,9)
    N("UIStroke",b,{Thickness=1.2,Color=C3(255,165,210),Transparency=.35})
    return b
end

local fly,spd,bv,bg=false,50,nil,nil
local function root() local ch=lp.Character; return ch and ch:FindFirstChild("HumanoidRootPart") end
local function stopFly()
    fly=false
    if bv then pcall(function() bv:Destroy() end); bv=nil end
    if bg then pcall(function() bg:Destroy() end); bg=nil end
end
local function startFly()
    stopFly()
    local rt=root()
    if not rt then return end
    fly=true
    bv=N("BodyVelocity",rt,{Name="inkHUB_FlyVelocity",MaxForce=Vector3.new(math.huge,math.huge,math.huge),Velocity=Vector3.zero})
    bg=N("BodyGyro",rt,{Name="inkHUB_FlyGyro",MaxTorque=Vector3.new(math.huge,math.huge,math.huge),D=5000,P=100000,CFrame=workspace.CurrentCamera.CFrame})
end

local flyB=B("飞车：关闭",U2(14,56),UN(1,-28,0,40),15)
local stat=N("TextLabel",m,{BackgroundTransparency=1,Size=UN(1,-28,0,20),Position=U2(14,262),Font=Enum.Font.Gotham,Text="状态：待机",TextSize=11,TextColor3=C3(220,170,200),TextXAlignment=Enum.TextXAlignment.Left})

local miB=B("-",U2(14,104),U2(46,38),20)
local spT=N("TextLabel",m,{BackgroundTransparency=1,Size=U2(144,38),Position=U2(68,104),BackgroundColor3=C3(36,26,34),BackgroundTransparency=.15,Text="飞车速度：50",Font=Enum.Font.GothamBold,TextSize=13,TextColor3=C3(255,210,235)})
Cr(spT,9)
local plB=B("+",U2(220,104),U2(46,38),20)

local sl=N("Frame",m,{Size=UN(1,-28,0,14),Position=U2(14,150),BackgroundColor3=C3(60,42,54),BorderSizePixel=0})
Cr(sl,999)
local sf=N("Frame",sl,{Size=UN(spd/500,0,1,0),BackgroundColor3=C3(255,130,185),BorderSizePixel=0}); Cr(sf,999)
local knob=N("Frame",sl,{Size=U2(26,26),AnchorPoint=Vector2.new(.5,.5),Position=UN(spd/500,0,.5,0),BackgroundColor3=C3(255,210,232),BorderSizePixel=0}); Cr(knob,999)
N("UIStroke",knob,{Thickness=1.5,Color=C3(255,130,185),Transparency=.2})

local function syncSpeed()
    spd=math.clamp(math.floor(spd),1,500)
    spT.Text="飞车速度："..spd
    local r=(spd-1)/499
    sf.Size=UN(r,0,1,0)
    knob.Position=UN(r,0,.5,0)
end
syncSpeed()

local function setFromX(x)
    local r=math.clamp((x-sl.AbsolutePosition.X)/math.max(sl.AbsoluteSize.X,1),0,1)
    spd=math.clamp(math.floor(r*499+1),1,500)
    syncSpeed()
end
Cn(sl.InputBegan:Connect(function(input)
    if input.UserInputType~=Enum.UserInputType.MouseButton1 and input.UserInputType~=Enum.UserInputType.Touch then return end
    setFromX(input.Position.X)
    local c1,c2
    c1=U.InputChanged:Connect(function(inp)
        if inp~=input then return end
        setFromX(inp.Position.X)
    end)
    c2=U.InputEnded:Connect(function(inp)
        if inp~=input then return end
        if c1 then c1:Disconnect() end
        if c2 then c2:Disconnect() end
    end)
end))

Cn(miB.MouseButton1Click:Connect(function() spd=spd-10; syncSpeed() end))
Cn(plB.MouseButton1Click:Connect(function() spd=spd+10; syncSpeed() end))

local presets={50,150,300,500}
for i,v in ipairs(presets) do
    local pb=B(tostring(v),U2(14+(i-1)*63,174),U2(58,32),13)
    Cn(pb.MouseButton1Click:Connect(function() spd=v; syncSpeed() end))
end

local fw=B("↑ 前飞",U2(14,216),U2(80,42),14)
local stpB=B("■ 停",U2(100,216),U2(80,42),14)
local bw=B("↓ 后飞",U2(186,216),U2(80,42),14)

local function setVel(d)
    if not fly or not bv or not bv.Parent then stat.Text="状态：请先开启飞车"; return end
    bv.Velocity=workspace.CurrentCamera.CFrame.LookVector*spd*d
    task.delay(.9,function() if fly and bv and bv.Parent then bv.Velocity=Vector3.zero end end)
end

Cn(flyB.MouseButton1Click:Connect(function()
    if fly then
        stopFly()
        flyB.Text="飞车：关闭"
        flyB.BackgroundColor3=C3(46,32,42)
        stat.Text="状态：已关闭"
    else
        startFly()
        if fly then
            flyB.Text="飞车：开启"
            flyB.BackgroundColor3=C3(255,130,185)
            stat.Text="状态：飞车中"
        else
            stat.Text="状态：没有角色"
        end
    end
end))
Cn(fw.MouseButton1Click:Connect(function() setVel(1); if fly then stat.Text="状态：向前飞行" end end))
Cn(bw.MouseButton1Click:Connect(function() setVel(-1); if fly then stat.Text="状态：向后飞行" end end))
Cn(stpB.MouseButton1Click:Connect(function() if bv and bv.Parent then bv.Velocity=Vector3.zero end; if fly then stat.Text="状态：已停止移动" end end))

Cn(cb.MouseButton1Click:Connect(function()
    stopFly()
    for _,c in ipairs(K) do pcall(function() c:Disconnect() end) end
    gui:Destroy()
end))

Cn(lp.CharacterAdded:Connect(function()
    stopFly()
    flyB.Text="飞车：关闭"
    flyB.BackgroundColor3=C3(46,32,42)
    stat.Text="状态：角色已重置"
end))

Cn(R.RenderStepped:Connect(function()
    if fly and bg and bg.Parent then bg.CFrame=workspace.CurrentCamera.CFrame end
end))
local lt=0
Cn(R.RenderStepped:Connect(function()
    local n=tick()
    if n-lt>=.016 then lt=n; gr.Rotation=(gr.Rotation+1.2)%360 end
end))

pcall(function() S:SetCore("SendNotification",{Title="なちょねこ · 飞车",Text="(⑉• •⑉)‥♡",Duration=3}) end)