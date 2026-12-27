local P,R,T,C,U=game:GetService("Players"),game:GetService("RunService"),game:GetService("TweenService"),game:GetService("CoreGui"),game:GetService("UserInputService")
local lp,G=P.LocalPlayer,(gethui and gethui()) or C
local function N(c,p,t) local i=Instance.new(c); for k,v in pairs(t or {}) do i[k]=v end; i.Parent=p; return i end
local function Cr(p,r) return N("UICorner",p,{CornerRadius=UDim.new(0,r or 9)}) end
local gui=N("ScreenGui",G,{Name="NekoFlyUI",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=2147483644})
local fr=N("Frame",gui,{Size=UDim2.fromOffset(230,124),Position=UDim2.new(.12,0,.36,0),BackgroundColor3=Color3.fromRGB(28,22,28),BackgroundTransparency=.14,BorderSizePixel=0})
Cr(fr,14)
local sk=N("UIStroke",fr,{Thickness=1.8,Color=Color3.new(1,1,1),ApplyStrokeMode=Enum.ApplyStrokeMode.Border})
N("UIGradient",sk,{Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex("FFE6F2")),ColorSequenceKeypoint.new(.5,Color3.fromHex("FF85C0")),ColorSequenceKeypoint.new(1,Color3.fromHex("FFFFFF"))})})
local tt=N("TextLabel",fr,{Size=UDim2.new(1,-80,0,26),Position=UDim2.fromOffset(12,6),BackgroundTransparency=1,Font=Enum.Font.GothamBold,Text="なちょねこ · 飞行",TextSize=14,TextColor3=Color3.fromRGB(255,170,215),TextXAlignment=Enum.TextXAlignment.Left})
local mb=N("TextButton",fr,{Size=UDim2.fromOffset(26,26),Position=UDim2.new(1,-62,0,6),BackgroundColor3=Color3.fromRGB(62,42,54),BackgroundTransparency=.25,BorderSizePixel=0,Text="—",Font=Enum.Font.GothamBold,TextSize=16,TextColor3=Color3.fromRGB(255,210,232)}); Cr(mb,7)
local cb=N("TextButton",fr,{Size=UDim2.fromOffset(26,26),Position=UDim2.new(1,-32,0,6),BackgroundColor3=Color3.fromRGB(62,42,54),BackgroundTransparency=.25,BorderSizePixel=0,Text="×",Font=Enum.Font.GothamBold,TextSize=20,TextColor3=Color3.fromRGB(255,210,232)}); Cr(cb,7)
N("Frame",fr,{Size=UDim2.new(1,-24,0,1),Position=UDim2.fromOffset(12,36),BackgroundColor3=Color3.fromRGB(255,175,215),BackgroundTransparency=.65})
local K={}
local function Cn(c) K[#K+1]=c return c end
local dr,dS,dP=false,nil,nil
Cn(tt.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dr=true dS=i.Position dP=fr.Position end end))
Cn(U.InputChanged:Connect(function(i) if dr and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then local d=i.Position-dS fr.Position=UDim2.new(dP.X.Scale,dP.X.Offset+d.X,dP.Y.Scale,dP.Y.Offset+d.Y) end end))
Cn(U.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dr=false end end))
local function B(t,x,y,w,h)
    local b=N("TextButton",fr,{Size=UDim2.fromOffset(w,h),Position=UDim2.fromOffset(x,y),BackgroundColor3=Color3.fromRGB(46,32,42),BackgroundTransparency=.15,BorderSizePixel=0,Text=t,Font=Enum.Font.GothamBold,TextSize=13,TextColor3=Color3.fromRGB(255,225,240)})
    Cr(b)
    b.MouseEnter:Connect(function() T:Create(b,TweenInfo.new(.15),{BackgroundColor3=Color3.fromRGB(255,130,185),BackgroundTransparency=.08}):Play() end)
    b.MouseLeave:Connect(function() T:Create(b,TweenInfo.new(.15),{BackgroundColor3=Color3.fromRGB(46,32,42),BackgroundTransparency=.15}):Play() end)
    return b
end
local upB,dnB,flyB,miB=B("向上",12,46,64,32),B("向下",12,82,64,32),B("飞行：关",84,46,64,32),B("-",84,82,28,32)
local sp=N("TextLabel",fr,{Size=UDim2.fromOffset(36,32),Position=UDim2.fromOffset(114,82),BackgroundColor3=Color3.fromRGB(36,26,34),BackgroundTransparency=.15,BorderSizePixel=0,Text="1",Font=Enum.Font.GothamBold,TextSize=13,TextColor3=Color3.new(1,1,1)}); Cr(sp,8)
local plB=B("+",152,82,28,32)
local fly,spd,upH,dnH=false,1,false,false
local bg,bv
local function stop()
    fly=false
    if bg then pcall(function() bg:Destroy() end) bg=nil end
    if bv then pcall(function() bv:Destroy() end) bv=nil end
    local h=lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
    if h then pcall(function() h.PlatformStand=false end) end
    flyB.Text="飞行：关"
end
local function start()
    local ch=lp.Character
    local h=ch and ch:FindFirstChildOfClass("Humanoid")
    if not h then return end
    local rt=ch:FindFirstChild("HumanoidRootPart") or ch:FindFirstChild("UpperTorso") or ch:FindFirstChild("Torso")
    if not rt then return end
    fly=true
    flyB.Text="飞行：开"
    bg=N("BodyGyro",rt,{P=9e4,MaxTorque=Vector3.new(9e9,9e9,9e9),CFrame=rt.CFrame})
    bv=N("BodyVelocity",rt,{Velocity=Vector3.zero,MaxForce=Vector3.new(9e9,9e9,9e9)})
    h.PlatformStand=true
end
local function setS(v) spd=math.clamp(v,1,999) sp.Text=tostring(spd) end
Cn(plB.MouseButton1Click:Connect(function() setS(spd+1) end))
Cn(miB.MouseButton1Click:Connect(function() setS(spd-1) end))
Cn(flyB.MouseButton1Click:Connect(function() if fly then stop() else start() end end))
local function hold(b,set)
    Cn(b.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then set(true) end end))
    Cn(b.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then set(false) end end))
    Cn(b.MouseLeave:Connect(function() set(false) end))
end
hold(upB,function(v) upH=v end)
hold(dnB,function(v) dnH=v end)
Cn(R.RenderStepped:Connect(function()
    local ch=lp.Character
    if not ch then return end
    local h=ch:FindFirstChildOfClass("Humanoid")
    local rt=ch:FindFirstChild("HumanoidRootPart")
    if not rt then return end
    local cam=workspace.CurrentCamera
    local upKey=upH or U:IsKeyDown(Enum.KeyCode.Space)
    local dnKey=dnH or U:IsKeyDown(Enum.KeyCode.LeftControl)
    if fly and h and bg and bv and cam then
        local dir=Vector3.zero
        local look=cam.CFrame.LookVector
        local right=cam.CFrame.RightVector
        local md=h.MoveDirection
        if md.Magnitude>.05 then
            local fl=Vector3.new(look.X,0,look.Z)
            if fl.Magnitude>.001 then fl=fl.Unit else fl=Vector3.new(0,0,-1) end
            local fr2=Vector3.new(right.X,0,right.Z)
            if fr2.Magnitude>.001 then fr2=fr2.Unit else fr2=Vector3.new(1,0,0) end
            local fb=md:Dot(fl)
            local lr=md:Dot(fr2)
            dir=dir+look*fb+right*lr
        else
            if U:IsKeyDown(Enum.KeyCode.W) then dir=dir+look end
            if U:IsKeyDown(Enum.KeyCode.S) then dir=dir-look end
            if U:IsKeyDown(Enum.KeyCode.A) then dir=dir-right end
            if U:IsKeyDown(Enum.KeyCode.D) then dir=dir+right end
        end
        if upKey then dir=dir+Vector3.new(0,1,0) end
        if dnKey then dir=dir-Vector3.new(0,1,0) end
        if dir.Magnitude>0 then
            bv.Velocity=dir.Unit*(spd*40)
        else
            bv.Velocity=Vector3.zero
        end
        bg.CFrame=cam.CFrame
    else
        if upKey or dnKey then
            local step=(upKey and 1 or 0)-(dnKey and 1 or 0)
            rt.CFrame=rt.CFrame+Vector3.new(0,step,0)
        end
    end
end))
local mini=false
Cn(mb.MouseButton1Click:Connect(function()
    mini=not mini
    local v=not mini
    upB.Visible=v dnB.Visible=v flyB.Visible=v miB.Visible=v sp.Visible=v plB.Visible=v
    T:Create(fr,TweenInfo.new(.2),{Size=UDim2.fromOffset(230,mini and 42 or 124)}):Play()
    mb.Text=mini and "+" or "—"
end))
Cn(cb.MouseButton1Click:Connect(function()
    stop()
    for _,c in ipairs(K) do pcall(function() c:Disconnect() end) end
    gui:Destroy()
end))
Cn(lp.CharacterAdded:Connect(stop))