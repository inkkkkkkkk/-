local P,R,T,C,S,U=game:GetService("Players"),game:GetService("RunService"),game:GetService("TweenService"),game:GetService("CoreGui"),game:GetService("StarterGui"),game:GetService("UserInputService")
local lp,G=P.LocalPlayer,(gethui and gethui()) or C
local A={[10380595563]="脚本作者_Rebzyyx",[4122111506]="脚本作者_司空",[10619015725]="脚本作者_司空"}
local BL=71895508397153
local function BK() return not A[lp.UserId] and (game.PlaceId==BL or game.GameId==BL or tostring(game.JobId)=="71895508397153") end
local F=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex("FFE6F2")),ColorSequenceKeypoint.new(.25,Color3.fromHex("FFB8DC")),ColorSequenceKeypoint.new(.45,Color3.fromHex("FF85C0")),ColorSequenceKeypoint.new(.55,Color3.fromHex("FFFFFF")),ColorSequenceKeypoint.new(.75,Color3.fromHex("FFA6D2")),ColorSequenceKeypoint.new(1,Color3.fromHex("FFE0F0"))})
local C3,U2,UN,TI=Color3.fromRGB,UDim2.fromOffset,UDim2.new,TweenInfo.new
local function N(c,p,t) local i=Instance.new(c); for k,v in pairs(t or {}) do i[k]=v end; i.Parent=p; return i end
local function Gr(t,a,b) local r,c={},{}; for u in t:gmatch("[%z\1-\127\194-\244][\128-\191]*") do c[#c+1]=u end; for i=1,#c do local w=(i-1)/math.max(#c-1,1); r[i]=string.format('<font color="rgb(%d,%d,%d)">%s</font>',math.floor((a.R+(b.R-a.R)*w)*255),math.floor((a.G+(b.G-a.G)*w)*255),math.floor((a.B+(b.B-a.B)*w)*255),c[i]) end; return table.concat(r) end
if _G.NekoAuthorClean then pcall(_G.NekoAuthorClean) end
if _G.NA then pcall(_G.NA) end
for _,r in ipairs({C,G}) do if r then local o=r:FindFirstChild("AuthorControl_IndependentUI"); if o then o:Destroy() end end end
for _,p in ipairs(P:GetPlayers()) do local h=p.Character and p.Character:FindFirstChild("Head"); if h then for _,n in ipairs({"AuthorTag","NachonekoAuthorTag"}) do local o=h:FindFirstChild(n); if o then o:Destroy() end end end end
local D,K,G1,St={},{},{},{Alive=true,Hide=false}
local function Cn(c) K[#K+1]=c; return c end
local function Cr(p) return N("UICorner",p,{CornerRadius=UDim.new(1,0)}) end
local function Sk(p,t,spin)
    local s=N("UIStroke",p,{Thickness=t,Color=Color3.new(1,1,1),ApplyStrokeMode=Enum.ApplyStrokeMode.Border})
    local g=N("UIGradient",s,{Color=F,Rotation=spin and math.random(0,360) or 0})
    if spin then D[#D+1]=g end
    return s,g
end
local function AddTag(ch,txt)
    if BK() or not St.Alive or not ch or not ch:IsA("Model") then return end
    local h=ch:FindFirstChild("Head"); if not h or h:FindFirstChild("NachonekoAuthorTag") or h:FindFirstChild("AuthorTag") then return end
    local b=N("BillboardGui",h,{Name="NachonekoAuthorTag",Size=U2(215,54),AlwaysOnTop=true,MaxDistance=120,StudsOffset=Vector3.new(0,3,0)})
    for _,x in ipairs({32,167}) do
        local e=N("Frame",b,{Position=U2(x,2),Size=U2(16,16),BackgroundColor3=C3(255,170,215),BorderSizePixel=0,Rotation=45,ZIndex=1}); N("UICorner",e,{CornerRadius=UDim.new(0,3)})
        N("UIStroke",e,{Thickness=1.2,Color=Color3.new(1,1,1),Transparency=.2})
        N("UICorner",N("Frame",e,{Position=U2(4,4),Size=U2(8,8),BackgroundColor3=C3(255,238,248),BorderSizePixel=0,ZIndex=2}),{CornerRadius=UDim.new(0,2)})
    end
    local m=N("Frame",b,{Position=U2(0,10),Size=UN(1,0,1,-10),BackgroundColor3=C3(255,246,251),BackgroundTransparency=.04,BorderSizePixel=0,ZIndex=2}); Cr(m)
    N("UIGradient",m,{Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex("FFDDF0")),ColorSequenceKeypoint.new(.5,Color3.fromHex("FFFFFF")),ColorSequenceKeypoint.new(1,Color3.fromHex("FFD2EA"))})})
    local ms=Sk(m,2.2,false); ms.Transparency=.1
    N("TextLabel",m,{Size=UN(1,-26,1,-6),Position=U2(13,3),BackgroundTransparency=1,RichText=true,Text=Gr(txt or "脚本作者",Color3.fromHex("#A6467B"),Color3.fromHex("#FF6FB5")),TextScaled=true,Font=Enum.Font.GothamBold,TextStrokeColor3=Color3.new(1,1,1),TextStrokeTransparency=.15,ZIndex=4})
    G1[b]=true; b.AncestryChanged:Connect(function() if not b.Parent then G1[b]=nil end end)
end
local function GT(p) local h=p and p.Character and p.Character:FindFirstChild("Head"); return h and (h:FindFirstChild("NachonekoAuthorTag") or h:FindFirstChild("AuthorTag")) end
local function AH()
    if BK() then
        for _,p in ipairs(P:GetPlayers()) do local t=GT(p); if t then t:Destroy() end end
        return
    end
    local want=not St.Hide
    for _,p in ipairs(P:GetPlayers()) do if A[p.UserId] then local t=GT(p); if t and t.Enabled~=want then t.Enabled=want end end end
end
local function Sc() if BK() or not St.Alive then return end; for _,p in ipairs(P:GetPlayers()) do if A[p.UserId] and p.Character then AddTag(p.Character,A[p.UserId]) end end; AH() end
local function Bd(p)
    if not A[p.UserId] then return end
    Cn(p.CharacterAdded:Connect(function(c) task.wait(.4); if St.Alive then AddTag(c,A[p.UserId]); task.defer(AH) end end))
    if p.Character then task.defer(function() AddTag(p.Character,A[p.UserId]); AH() end) end
end
for _,p in ipairs(P:GetPlayers()) do Bd(p) end; Cn(P.PlayerAdded:Connect(Bd))
if A[lp.UserId] then
    local gui=N("ScreenGui",G,{Name="AuthorControl_IndependentUI",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=2147483646})
    local W,H=310,116
    local m=N("Frame",gui,{AnchorPoint=Vector2.new(0,0),Position=UN(.5,-155,.5,-58),Size=U2(W,H),BackgroundColor3=C3(28,22,28),BackgroundTransparency=.12,BorderSizePixel=0,ClipsDescendants=true}); N("UICorner",m,{CornerRadius=UDim.new(0,14)}); Sk(m,2.2,true)
    local bar=N("Frame",m,{Size=UN(1,0,0,48),BackgroundTransparency=1})
    N("TextLabel",bar,{BackgroundTransparency=1,Size=UN(1,-88,0,22),Position=U2(14,8),Font=Enum.Font.GothamBold,RichText=true,Text=Gr("なちょねこ · 作者控制",Color3.fromHex("#FF85C0"),Color3.fromHex("#FFFFFF")),TextSize=15,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd})
    local sub=N("TextLabel",m,{BackgroundTransparency=1,Size=UN(1,-32,0,14),Position=U2(14,31),Font=Enum.Font.Gotham,Text="欢迎尊贵的作者",TextSize=10,TextColor3=C3(255,185,220),TextXAlignment=Enum.TextXAlignment.Left})
    local function WBtn(txt,x,sz)
        local b=N("TextButton",bar,{Size=U2(28,28),Position=UN(1,x,0,10),BackgroundColor3=C3(62,42,54),BackgroundTransparency=.25,BorderSizePixel=0,Text=txt,TextSize=sz,Font=Enum.Font.GothamBold,TextColor3=C3(255,210,232)}); N("UICorner",b,{CornerRadius=UDim.new(0,8)})
        N("UIStroke",b,{Thickness=1.2,Color=C3(255,175,215),Transparency=.45})
        b.MouseEnter:Connect(function() T:Create(b,TI(.15),{BackgroundColor3=C3(255,130,185),BackgroundTransparency=.1}):Play() end)
        b.MouseLeave:Connect(function() T:Create(b,TI(.15),{BackgroundColor3=C3(62,42,54),BackgroundTransparency=.25}):Play() end)
        return b
    end
    local mn,cl=WBtn("—",-68,18),WBtn("×",-36,24)
    local ln=N("Frame",m,{Size=UN(1,-28,0,1),Position=U2(14,52),BackgroundColor3=C3(255,175,215),BackgroundTransparency=.65,BorderSizePixel=0})
    local gb=N("TextButton",m,{Size=UN(1,-28,0,44),Position=U2(14,62),BackgroundColor3=C3(46,32,42),BackgroundTransparency=.15,BorderSizePixel=0,TextSize=14,Font=Enum.Font.GothamBold,TextColor3=C3(255,220,240)}); N("UICorner",gb,{CornerRadius=UDim.new(0,10)}); N("UIStroke",gb,{Thickness=1.5,Color=C3(255,165,210),Transparency=.35})
    gb.MouseEnter:Connect(function() T:Create(gb,TI(.15),{BackgroundColor3=C3(88,54,74),BackgroundTransparency=.05}):Play() end)
    gb.MouseLeave:Connect(function() T:Create(gb,TI(.15),{BackgroundColor3=C3(46,32,42),BackgroundTransparency=.15}):Play() end)
    local mini=false
    local function Rf() gb.Text="头顶作者称号："..(St.Hide and "已隐藏" or "显示中") end
    local function SetM(v)
        mini=v
        if mini then T:Create(m,TI(.22),{Size=U2(W,48)}):Play(); sub.Visible=false; ln.Visible=false; gb.Visible=false; mn.Text="+"
        else T:Create(m,TI(.24,Enum.EasingStyle.Back),{Size=U2(W,H)}):Play(); sub.Visible=true; ln.Visible=true; gb.Visible=true; mn.Text="—" end
    end
    local dr,dS,dP=false,nil,nil
    Cn(bar.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then if m.AbsoluteSize.X>0 and (i.Position.X-m.AbsolutePosition.X)>(m.AbsoluteSize.X-72) then return end; dr=true; dS=i.Position; dP=m.Position end end))
    Cn(U.InputChanged:Connect(function(i) if dr and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then local d=i.Position-dS; m.Position=UN(dP.X.Scale,dP.X.Offset+d.X,dP.Y.Scale,dP.Y.Offset+d.Y) end end))
    Cn(U.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dr=false end end))
    Cn(gb.MouseButton1Click:Connect(function() St.Hide=not St.Hide; AH(); Rf() end))
    Cn(mn.MouseButton1Click:Connect(function() SetM(not mini) end))
    Cn(cl.MouseButton1Click:Connect(function() gui:Destroy() end))
    Rf(); T:Create(m,TI(.26),{Position=UN(.5,-155,.5,-58)}):Play()
end
local function Clean()
    if not St.Alive then return end; St.Alive=false
    for _,c in ipairs(K) do pcall(function() c:Disconnect() end) end; K={}
    for b in pairs(G1) do pcall(function() b:Destroy() end) end; G1={}
    for _,r in ipairs({C,G}) do if r then local o=r:FindFirstChild("AuthorControl_IndependentUI"); if o then o:Destroy() end end end
    for _,p in ipairs(P:GetPlayers()) do local h=p.Character and p.Character:FindFirstChild("Head"); if h then for _,n in ipairs({"AuthorTag","NachonekoAuthorTag"}) do local o=h:FindFirstChild(n); if o then o:Destroy() end end end end
end
_G.NekoAuthorClean=Clean
_G.NA=Clean
local lt=0
Cn(R.RenderStepped:Connect(function()
    if not St.Alive then return end
    local n=tick()
    if n-lt>=.016 then
        lt=n
        for i=#D,1,-1 do
            local g=D[i]
            if g and g.Parent and g.Parent.Parent then g.Rotation=(g.Rotation+1.4)%360
            else table.remove(D,i) end
        end
    end
end))
Cn(task.spawn(function() while St.Alive do Sc(); task.wait(1.5) end end))
Sc()