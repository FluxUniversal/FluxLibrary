-- This script was generated using MoonVeil 2.1.1 [https://moonveil.cc]
local fT={}
fT.__index=fT
local VD=game:GetService"Players"
local t=game:GetService"RunService"
local OR=game:GetService"TweenService"
local VH=game:GetService"UserInputService"
local aS=game:GetService"HttpService"
local ny=game:GetService"CoreGui"
local fD=game:GetService"Stats"
local k=game:GetService"Lighting"
local vS=game:GetService"TeleportService"
local LS=VD.LocalPlayer
local oQ=LS:WaitForChild"PlayerGui"
local q=t.Heartbeat
local eI=t.RenderStepped
local function gR(z,A,G)
    local H=Instance.new(z)
    for C,D in pairs(A)do
        H[C]=D
    end
    if G then
        H.Parent=G
    end
    return H
end
local function kR(N,M)
    return gR("UICorner",{
        CornerRadius=UDim.new(0,M)
    },N)
end
local function mR(X,U,V,W)
    return gR("UIStroke",{
        Color=U,
        Thickness=V or 1,
        Transparency=W or 0,
        ApplyStrokeMode=Enum.ApplyStrokeMode.Border
    },X)
end
local function wR(ca)
    if ca and ca.Parent then
        pcall(function()
            ca:Destroy()
        end)
    end
end
local function fc(ka)
    ka=tostring(ka or""):gsub("#","")
    if#ka~=6 then
        return Color3.new(1,1,1)
    end
    return Color3.fromRGB(tonumber(ka:sub(1,2),16)or 255,tonumber(ka:sub(3,4),16)or 255,tonumber(ka:sub(5,6),16)or 255)
end
local function cE(na)
    return"#"..na:ToHex()
end
pcall(function()
    if makefolder and isfolder and not isfolder"FluxUI"then
        makefolder"FluxUI"
    end
end)
local function Rb(ta)
    local ua,Aa=pcall(function()
        if isfile and readfile and isfile(ta)then
            return readfile(ta)
        end
    end)
    if not ua or not Aa then
        return nil
    end
    local Ba,Da=pcall(aS.JSONDecode,aS,Aa)
    return(Ba and type(Da)=="table")and Da or nil
end
local function uc(Na,La)
    local Ma,Oa=pcall(aS.JSONEncode,aS,La)
    if Ma then
        pcall(function()
            if writefile then
                writefile(Na,Oa)
            end
        end)
    end
end
local Ib={
    toggles={},
    sliders={},
    dropdowns={},
    inputs={},
    binds={}
}
local function Ob()
    local fb=Rb"FluxUI/config.json"
    if fb and(fb.__schema==nil or fb.__schema==4)then
        Ib.toggles=fb.toggles or{}
        Ib.sliders=fb.sliders or{}
        Ib.dropdowns=fb.dropdowns or{}
        Ib.inputs=fb.inputs or{}
        Ib.binds=fb.binds or{}
    end
end
local function cT()
    Ib.__schema=4
    uc("FluxUI/config.json",Ib)
end
local ob=false
local function Ab()
    if ob then
        return
    end
    ob=true
    task.delay(0.5,function()
        ob=false
        cT()
    end)
end
local function Nx(xb,yb,zb)
    if not yb or yb==""then
        return
    end
    Ib[xb][yb]=zb
    Ab()
end
local function ov(Jb,Kb,Nb)
    if not Kb then
        return Nb
    end
    local Mb=Ib[Jb][Kb]
    return Mb~=nil and Mb or Nb
end
Ob()
local wc={
    ESPColor="#FF0000",
    NameColor="#FFFFFF",
    TracerColor="#0000FF",
    SkeletonColor="#FFFFFF",
    FOVColor="#FF0000",
    BoxColor="#00FF00",
    HealthBarColor="#00FF00",
    DistanceColor="#FFFFFF"
}
do
    local Tb=Rb"FluxUI/colors.json"
    if Tb then
        for Xb,Yb in pairs(Tb)do
            if wc[Xb]then
                wc[Xb]=Yb
            end
        end
    end
end
local sc={}
function fT:GetColor(jc)
    if sc[jc]==nil then
        sc[jc]=fc(wc[jc])
    end
    return sc[jc]
end
function fT:SetColor(tc,rc)
    if not wc[tc]then
        return
    end
    wc[tc]=rc
    sc[tc]=nil
    uc(vc,wc)
end
local function hB(Cc,Dc,Ec)
    return Color3.fromRGB(Cc,Dc,Ec)
end
local tg={
    Amethyst={
        Background=hB(30,20,40),
        Panel=hB(46,31,64),
        Topbar=hB(40,25,50),
        TabBackground=hB(60,40,80),
        TabBackgroundSelected=hB(180,140,200),
        TabBackgroundBright=hB(95,70,125),
        TabBackgroundHoverBright=hB(130,100,165),
        TabTextColor=hB(230,230,240),
        SelectedTabTextColor=hB(50,20,50),
        ElementBackground=hB(45,30,60),
        ElementBackgroundHover=hB(50,35,70),
        ElementStroke=hB(70,50,85),
        ToggleBackground=hB(45,30,55),
        ToggleEnabled=hB(120,60,150),
        ToggleDisabled=hB(94,47,117),
        ToggleEnabledStroke=hB(140,80,170),
        ToggleDisabledStroke=hB(124,71,150),
        ToggleEnabledOuter=hB(90,40,120),
        ToggleDisabledOuter=hB(80,50,110),
        TextColor=hB(240,240,240),
        SectionText=hB(180,140,200),
        InputBackground=hB(35,25,50),
        InputStroke=hB(80,50,110),
        Placeholder=hB(170,150,200),
        DropdownSelected=hB(50,35,70),
        DropdownUnselected=hB(35,25,50),
        SliderTrack=hB(25,15,35),
        SliderFill=hB(130,70,170),
        SliderKnob=hB(220,190,245),
        SliderKnobStroke=hB(180,120,220)
    },
    Midnight={
        Background=hB(14,18,30),
        Panel=hB(24,32,50),
        Topbar=hB(20,26,42),
        TabBackground=hB(30,42,66),
        TabBackgroundSelected=hB(120,170,230),
        TabBackgroundBright=hB(46,62,94),
        TabBackgroundHoverBright=hB(70,90,130),
        TabTextColor=hB(220,230,245),
        SelectedTabTextColor=hB(14,20,34),
        ElementBackground=hB(24,32,50),
        ElementBackgroundHover=hB(30,40,62),
        ElementStroke=hB(50,66,94),
        ToggleBackground=hB(24,30,46),
        ToggleEnabled=hB(60,110,180),
        ToggleDisabled=hB(50,70,110),
        ToggleEnabledStroke=hB(90,140,210),
        ToggleDisabledStroke=hB(70,90,130),
        ToggleEnabledOuter=hB(40,80,130),
        ToggleDisabledOuter=hB(40,56,84),
        TextColor=hB(235,240,250),
        SectionText=hB(140,170,220),
        InputBackground=hB(18,24,38),
        InputStroke=hB(54,70,100),
        Placeholder=hB(140,160,195),
        DropdownSelected=hB(30,40,62),
        DropdownUnselected=hB(22,30,46),
        SliderTrack=hB(14,18,30),
        SliderFill=hB(70,120,190),
        SliderKnob=hB(180,210,245),
        SliderKnobStroke=hB(120,160,220)
    },
    Cherry={
        Background=hB(40,14,22),
        Panel=hB(58,22,34),
        Topbar=hB(52,20,30),
        TabBackground=hB(78,28,42),
        TabBackgroundSelected=hB(240,140,165),
        TabBackgroundBright=hB(118,44,62),
        TabBackgroundHoverBright=hB(160,64,88),
        TabTextColor=hB(250,225,230),
        SelectedTabTextColor=hB(60,16,26),
        ElementBackground=hB(58,22,34),
        ElementBackgroundHover=hB(68,28,42),
        ElementStroke=hB(94,40,56),
        ToggleBackground=hB(56,20,30),
        ToggleEnabled=hB(170,50,80),
        ToggleDisabled=hB(120,40,60),
        ToggleEnabledStroke=hB(200,80,110),
        ToggleDisabledStroke=hB(150,60,85),
        ToggleEnabledOuter=hB(120,34,54),
        ToggleDisabledOuter=hB(90,34,48),
        TextColor=hB(250,240,242),
        SectionText=hB(220,140,165),
        InputBackground=hB(44,16,26),
        InputStroke=hB(104,44,60),
        Placeholder=hB(200,150,165),
        DropdownSelected=hB(68,28,42),
        DropdownUnselected=hB(44,18,28),
        SliderTrack=hB(30,10,18),
        SliderFill=hB(180,60,90),
        SliderKnob=hB(250,200,210),
        SliderKnobStroke=hB(210,120,145)
    },
    Mono={
        Background=hB(22,22,24),
        Panel=hB(36,36,40),
        Topbar=hB(32,32,36),
        TabBackground=hB(46,46,52),
        TabBackgroundSelected=hB(210,210,215),
        TabBackgroundBright=hB(72,72,80),
        TabBackgroundHoverBright=hB(100,100,110),
        TabTextColor=hB(230,230,235),
        SelectedTabTextColor=hB(24,24,26),
        ElementBackground=hB(36,36,40),
        ElementBackgroundHover=hB(44,44,50),
        ElementStroke=hB(64,64,72),
        ToggleBackground=hB(36,36,40),
        ToggleEnabled=hB(120,120,128),
        ToggleDisabled=hB(80,80,86),
        ToggleEnabledStroke=hB(160,160,168),
        ToggleDisabledStroke=hB(110,110,118),
        ToggleEnabledOuter=hB(90,90,96),
        ToggleDisabledOuter=hB(70,70,76),
        TextColor=hB(240,240,242),
        SectionText=hB(180,180,188),
        InputBackground=hB(28,28,32),
        InputStroke=hB(78,78,86),
        Placeholder=hB(150,150,158),
        DropdownSelected=hB(44,44,50),
        DropdownUnselected=hB(32,32,36),
        SliderTrack=hB(18,18,20),
        SliderFill=hB(130,130,140),
        SliderKnob=hB(230,230,235),
        SliderKnobStroke=hB(170,170,180)
    }
}
local oR={}
local ug="Amethyst"
local Lf={}
local function sg(bf)
    for df,ef in pairs(bf)do
        oR[df]=ef
    end
end
local function tL(rf,pf,qf)
    if rf and pf and qf then
        Lf[#Lf+1]={
            inst=rf,
            prop=pf,
            role=qf
        }
    end
    return rf
end
local function _g()
    local Qf=tg[ug]
    if not Qf then
        return
    end
    local Mf={}
    for _,Kf in ipairs(Lf)do
        if Kf.inst and Kf.inst.Parent then
            local Hf=Qf[Kf.role]
            if Hf then
                pcall(function()
                    Kf.inst[Kf.prop]=Hf
                end)
            end
            Mf[#Mf+1]=Kf
        end
    end
    Lf=Mf
    if fT._activeWindow and fT._activeWindow._applyTheme then
        pcall(fT._activeWindow._applyTheme,Qf)
    end
end
function fT:SetTheme(bg)
    if not tg[bg]then
        return false
    end
    ug=bg
    sg(tg[bg])
    _g()
    Nx("dropdowns","ActiveTheme",bg)
    return true
end
function fT:GetTheme()
    return ug
end
function fT:ListThemes()
    local kg={}
    for jg in pairs(tg)do
        kg[#kg+1]=jg
    end
    return kg
end
do
    local rg=ov("dropdowns","ActiveTheme","Amethyst")
    ug=tg[rg]and rg or"Amethyst"
    sg(tg[ug])
end
local aT,bT,Sg,eh={},{},0,0
local function _z(Kg)
    table.clear(aT)
    table.clear(bT)
    for _=1,4 do
        aT[#aT+1]=gR("Sound",{
            SoundId="rbxassetid://76930511030201",
            Volume=0.35
        },Kg)
        bT[#bT+1]=gR("Sound",{
            SoundId="rbxassetid://87437544236708",
            Volume=0.5
        },Kg)
    end
end
local function YL()
    if#aT==0 then
        return
    end
    Sg=(Sg%#aT)+1
    local Wg=aT[Sg]
    if Wg and Wg.Parent then
        Wg.TimePosition=0
        Wg:Play()
    end
end
local function uM()
    if#bT==0 then
        return
    end
    eh=(eh%#bT)+1
    local ih=bT[eh]
    if ih and ih.Parent then
        ih.TimePosition=0
        ih:Play()
    end
end
local OP={}
function OP.section(oh,rh)
    local Ch=gR("Frame",{
        Size=UDim2.new(1,0,0,26),
        BackgroundTransparency=1
    },oh)
    local vh=gR("TextLabel",{
        Size=UDim2.new(1,0,1,0),
        BackgroundTransparency=1,
        Text=rh,
        TextColor3=oR.SectionText,
        Font=Enum.Font.GothamBold,
        TextSize=13,
        TextXAlignment=Enum.TextXAlignment.Left
    },Ch)
    tL(vh,"TextColor3","SectionText")
    local Bh=gR("Frame",{
        Size=UDim2.new(1,0,0,1),
        Position=UDim2.new(0,0,1,-1),
        BackgroundColor3=oR.SectionText,
        BackgroundTransparency=0.7,
        BorderSizePixel=0
    },Ch)
    tL(Bh,"BackgroundColor3","SectionText")
    return Ch
end
function OP.label(Jh,Qh)
    local Vh=gR("Frame",{
        Size=UDim2.new(1,0,0,22),
        BackgroundColor3=oR.InputBackground,
        BorderSizePixel=0
    },Jh)
    kR(Vh,5)
    tL(Vh,"BackgroundColor3","InputBackground")
    local Yh=gR("TextLabel",{
        Size=UDim2.new(1,-14,1,0),
        Position=UDim2.new(0,7,0,0),
        BackgroundTransparency=1,
        Text=Qh,
        TextColor3=oR.TextColor,
        Font=Enum.Font.Gotham,
        TextSize=12,
        TextXAlignment=Enum.TextXAlignment.Left,
        TextTruncate=Enum.TextTruncate.AtEnd
    },Vh)
    tL(Yh,"TextColor3","TextColor")
    return{
        frame=Vh,
        set=function(_i)
            if Yh.Parent then
                Yh.Text=_i
            end
        end
    }
end
function OP.paragraph(ki,gi)
    local zi=gi.Title or""
    local Gi=gi.Content or""
    local Li=gR("Frame",{
        Size=UDim2.new(1,0,0,0),
        AutomaticSize=Enum.AutomaticSize.Y,
        BackgroundColor3=oR.ElementBackground,
        BorderSizePixel=0
    },ki)
    kR(Li,6)
    mR(Li,oR.ElementStroke,1,0)
    gR("UIPadding",{
        PaddingTop=UDim.new(0,8),
        PaddingBottom=UDim.new(0,8),
        PaddingLeft=UDim.new(0,12),
        PaddingRight=UDim.new(0,12)
    },Li)
    gR("UIListLayout",{
        Padding=UDim.new(0,4),
        SortOrder=Enum.SortOrder.LayoutOrder
    },Li)
    tL(Li,"BackgroundColor3","ElementBackground")
    if zi~=""then
        local Di=gR("TextLabel",{
            Size=UDim2.new(1,0,0,16),
            LayoutOrder=1,
            BackgroundTransparency=1,
            Text=zi,
            TextColor3=oR.TextColor,
            Font=Enum.Font.GothamBold,
            TextSize=13,
            TextXAlignment=Enum.TextXAlignment.Left
        },Li)
        tL(Di,"TextColor3","TextColor")
    end
    local Oi=gR("TextLabel",{
        Size=UDim2.new(1,0,0,0),
        AutomaticSize=Enum.AutomaticSize.Y,
        LayoutOrder=2,
        BackgroundTransparency=1,
        Text=Gi,
        TextColor3=oR.Placeholder,
        Font=Enum.Font.Gotham,
        TextSize=12,
        TextWrapped=true,
        TextXAlignment=Enum.TextXAlignment.Left,
        TextYAlignment=Enum.TextYAlignment.Top
    },Li)
    tL(Oi,"TextColor3","Placeholder")
    return{
        frame=Li,
        set=function(Pi)
            if Oi.Parent then
                Oi.Text=Pi
            end
        end
    }
end
function OP.button(_j,xj,Aj)
    local Cj=gR("TextButton",{
        Size=UDim2.new(1,0,0,32),
        BackgroundColor3=oR.ElementBackground,
        Text=xj.Name or"Button",
        TextColor3=oR.TextColor,
        Font=Enum.Font.GothamMedium,
        TextSize=13,
        TextTruncate=Enum.TextTruncate.AtEnd,
        AutoButtonColor=false,
        BorderSizePixel=0
    },_j)
    kR(Cj,6)
    mR(Cj,oR.ElementStroke,1,0)
    tL(Cj,"BackgroundColor3","ElementBackground")
    tL(Cj,"TextColor3","TextColor")
    Cj.MouseEnter:Connect(function()
        YL()
        OR:Create(Cj,TweenInfo.new(0.2),{
            BackgroundColor3=oR.ElementBackgroundHover
        }):Play()
    end)
    Cj.MouseLeave:Connect(function()
        OR:Create(Cj,TweenInfo.new(0.2),{
            BackgroundColor3=oR.ElementBackground
        }):Play()
    end)
    Cj.MouseButton1Click:Connect(function()
        uM()
        if xj.Callback then
            local yj,Bj=pcall(xj.Callback)
            if not yj and Aj then
                Aj("Error",tostring(Bj),3)
            end
        end
    end)
    return Cj
end
function OP.toggle(Uj,fm,Ql)
    local bm=fm.ConfigKey or fm.Name
    local Sl=ov("toggles",bm,nil)
    local hm=Sl~=nil and Sl==true or fm.Default==true
    local Wl=gR("TextButton",{
        Size=UDim2.new(1,0,0,42),
        BackgroundColor3=oR.ElementBackground,
        BorderSizePixel=0,
        Text="",
        AutoButtonColor=false
    },Uj)
    kR(Wl,6)
    mR(Wl,oR.ElementStroke,1,0)
    tL(Wl,"BackgroundColor3","ElementBackground")
    local ik=gR("TextLabel",{
        Size=UDim2.new(1,-80,1,0),
        Position=UDim2.new(0,14,0,0),
        BackgroundTransparency=1,
        Text=fm.Name,
        TextColor3=oR.TextColor,
        Font=Enum.Font.Gotham,
        TextSize=14,
        TextXAlignment=Enum.TextXAlignment.Left,
        TextTruncate=Enum.TextTruncate.AtEnd,
        ZIndex=2
    },Wl)
    tL(ik,"TextColor3","TextColor")
    local Gk=gR("Frame",{
        Size=UDim2.new(0,40,0,20),
        Position=UDim2.new(1,-54,0.5,-10),
        BackgroundColor3=oR.ToggleBackground,
        BorderSizePixel=0,
        ZIndex=2
    },Wl)
    kR(Gk,10)
    mR(Gk,oR.ToggleDisabledOuter,1,0)
    tL(Gk,"BackgroundColor3","ToggleBackground")
    local jl=gR("Frame",{
        Size=UDim2.new(0,16,0,16),
        Position=UDim2.new(0,2,0.5,-8),
        BackgroundColor3=oR.ToggleDisabled,
        BorderSizePixel=0,
        ZIndex=3
    },Gk)
    kR(jl,8)
    mR(jl,oR.ToggleDisabledStroke,1,0)
    tL(jl,"BackgroundColor3","ToggleDisabled")
    local pl=Gk:FindFirstChildOfClass"UIStroke"
    local ml=jl:FindFirstChildOfClass"UIStroke"
    local function dm(Pk)
        local Sk=TweenInfo.new(0.3,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
        local function ol(Vk,Uk)
            if Pk then
                OR:Create(Vk,Sk,Uk):Play()
            else
                for Wk,Xk in pairs(Uk)do
                    Vk[Wk]=Xk
                end
            end
        end
        if hm then
            ol(jl,{
                Position=UDim2.new(1,-18,0.5,-8),
                BackgroundColor3=oR.ToggleEnabled
            })
            ol(ml,{
                Color=oR.ToggleEnabledStroke
            })
            ol(pl,{
                Color=oR.ToggleEnabledOuter
            })
        else
            ol(jl,{
                Position=UDim2.new(0,2,0.5,-8),
                BackgroundColor3=oR.ToggleDisabled
            })
            ol(ml,{
                Color=oR.ToggleDisabledStroke
            })
            ol(pl,{
                Color=oR.ToggleDisabledOuter
            })
        end
    end
    dm(false)
    Wl.MouseEnter:Connect(function()
        YL()
        OR:Create(Wl,TweenInfo.new(0.2),{
            BackgroundColor3=oR.ElementBackgroundHover
        }):Play()
    end)
    Wl.MouseLeave:Connect(function()
        OR:Create(Wl,TweenInfo.new(0.2),{
            BackgroundColor3=oR.ElementBackground
        }):Play()
    end)
    Wl.MouseButton1Click:Connect(function()
        uM()
        hm=not hm
        Nx("toggles",bm,hm)
        dm(true)
        if fm.Callback then
            local Ol,Rl=pcall(fm.Callback,hm)
            if not Ol and Ql then
                Ql("Error",tostring(Rl),3)
            end
        end
    end)
    if Sl~=nil and fm.Callback then
        task.delay(0,function()
            pcall(fm.Callback,hm)
        end)
    end
    return{
        frame=Wl,
        set=function(_m)
            hm=_m==true
            Nx("toggles",bm,hm)
            dm(true)
            if fm.Callback then
                pcall(fm.Callback,hm)
            end
        end,
        get=function()
            return hm
        end
    }
end
function OP.slider(Fm,sq,sp)
    local Ip=sq.Min or 0
    local Hp=sq.Max or 100
    local Oo=sq.Increment or 1
    local ip=sq.ConfigKey or sq.Name
    local qq=ov("sliders",ip,nil)
    local xq=qq or sq.Default or Ip
    local Fn=gR("Frame",{
        Size=UDim2.new(1,0,0,58),
        BackgroundColor3=oR.ElementBackground,
        BorderSizePixel=0
    },Fm)
    kR(Fn,6)
    local bn=mR(Fn,oR.ElementStroke,1,0)
    tL(Fn,"BackgroundColor3","ElementBackground")
    Fn.MouseEnter:Connect(function()
        YL()
        OR:Create(Fn,TweenInfo.new(0.2),{
            BackgroundColor3=oR.ElementBackgroundHover
        }):Play()
        OR:Create(bn,TweenInfo.new(0.2),{
            Color=oR.SliderFill
        }):Play()
    end)
    Fn.MouseLeave:Connect(function()
        OR:Create(Fn,TweenInfo.new(0.2),{
            BackgroundColor3=oR.ElementBackground
        }):Play()
        OR:Create(bn,TweenInfo.new(0.2),{
            Color=oR.ElementStroke
        }):Play()
    end)
    local jn=gR("TextLabel",{
        Size=UDim2.new(1,-130,0,20),
        Position=UDim2.new(0,14,0,4),
        BackgroundTransparency=1,
        Text=sq.Name,
        TextColor3=oR.TextColor,
        Font=Enum.Font.GothamMedium,
        TextSize=13,
        TextXAlignment=Enum.TextXAlignment.Left,
        TextTruncate=Enum.TextTruncate.AtEnd
    },Fn)
    tL(jn,"TextColor3","TextColor")
    local zn=gR("Frame",{
        Size=UDim2.new(0,108,0,22),
        Position=UDim2.new(1,-122,0,4),
        BackgroundColor3=oR.InputBackground,
        BorderSizePixel=0
    },Fn)
    kR(zn,5)
    local eq=mR(zn,oR.InputStroke,1,0)
    tL(zn,"BackgroundColor3","InputBackground")
    local dp=gR("TextLabel",{
        Size=UDim2.new(1,-8,1,0),
        Position=UDim2.new(0,4,0,0),
        BackgroundTransparency=1,
        Text="",
        TextColor3=oR.TextColor,
        Font=Enum.Font.GothamBold,
        TextSize=12,
        TextXAlignment=Enum.TextXAlignment.Center
    },zn)
    tL(dp,"TextColor3","TextColor")
    local Cp=gR("Frame",{
        Size=UDim2.new(1,-28,0,8),
        Position=UDim2.new(0,14,1,-18),
        BackgroundColor3=oR.SliderTrack,
        BorderSizePixel=0
    },Fn)
    kR(Cp,4)
    tL(Cp,"BackgroundColor3","SliderTrack")
    local _p=gR("Frame",{
        Size=UDim2.new(0,0,1,0),
        BackgroundColor3=oR.SliderFill,
        BorderSizePixel=0
    },Cp)
    kR(_p,4)
    tL(_p,"BackgroundColor3","SliderFill")
    gR("UIGradient",{
        Color=ColorSequence.new{
            ColorSequenceKeypoint.new(0,oR.ToggleEnabledStroke),
            ColorSequenceKeypoint.new(1,oR.SliderKnob)
        }
    },_p)
    local nq=gR("Frame",{
        Size=UDim2.new(0,14,0,14),
        AnchorPoint=Vector2.new(0.5,0.5),
        Position=UDim2.new(0,0,0.5,0),
        BackgroundColor3=oR.SliderKnob,
        BorderSizePixel=0,
        ZIndex=4
    },Cp)
    kR(nq,7)
    local cq=mR(nq,oR.SliderKnobStroke,1.5,0)
    tL(nq,"BackgroundColor3","SliderKnob")
    local kq=gR("TextButton",{
        Size=UDim2.new(1,0,0,26),
        Position=UDim2.new(0,0,0.5,-13),
        BackgroundTransparency=1,
        Text=""
    },Cp)
    local function ep(yo)
        local zo
        if Oo>=1 then
            zo=tostring(math.floor(yo+0.5))
        elseif Oo>=0.1 then
            zo=string.format("%.1f",yo)
        elseif Oo>=0.01 then
            zo=string.format("%.2f",yo)
        else
            zo=string.format("%.3f",yo)
        end
        return zo..(sq.Suffix and(" "..sq.Suffix)or"")
    end
    local function vq(Ho,kp,gp)
        xq=math.clamp(Ho,Ip,Hp)
        if Oo>0 then
            xq=math.clamp(math.floor(xq/Oo+0.5)*Oo,Ip,Hp)
        end
        local Yo=Hp-Ip
        local cp=Yo>0 and math.clamp((xq-Ip)/Yo,0,1)or 0
        _p.Size=UDim2.new(cp,0,1,0)
        nq.Position=UDim2.new(cp,0,0.5,0)
        dp.Text=ep(xq)
        if gp then
            Nx("sliders",ip,xq)
        end
        if kp and sq.Callback then
            local qp,tp=pcall(sq.Callback,xq)
            if not qp and sp then
                sp("Error",tostring(tp),3)
            end
        end
    end
    local function Qp(Bp)
        if not Cp.Parent then
            return
        end
        local Dp=Cp.AbsoluteSize.X
        if Dp<=0 then
            return
        end
        local Gp=math.clamp((Bp-Cp.AbsolutePosition.X)/Dp,0,1)
        vq(Ip+Gp*(Hp-Ip),true,true)
    end
    kq.InputBegan:Connect(function(Op)
        if Op.UserInputType==Enum.UserInputType.MouseButton1 then
            uM()
            Qp(Op.Position.X)
            fT._activeSlider={
                update=Qp,
                endDrag=function()
                    OR:Create(nq,TweenInfo.new(0.15),{
                        Size=UDim2.new(0,14,0,14)
                    }):Play()
                    OR:Create(cq,TweenInfo.new(0.15),{
                        Color=oR.SliderKnobStroke,
                        Thickness=1.5
                    }):Play()
                    OR:Create(eq,TweenInfo.new(0.15),{
                        Color=oR.InputStroke
                    }):Play()
                end
            }
            OR:Create(nq,TweenInfo.new(0.15),{
                Size=UDim2.new(0,18,0,18)
            }):Play()
            OR:Create(cq,TweenInfo.new(0.15),{
                Color=Color3.fromRGB(220,170,255),
                Thickness=2
            }):Play()
            OR:Create(eq,TweenInfo.new(0.15),{
                Color=oR.SliderKnob
            }):Play()
        end
    end)
    kq.MouseEnter:Connect(function()
        if not fT._activeSlider then
            OR:Create(nq,TweenInfo.new(0.15),{
                Size=UDim2.new(0,17,0,17)
            }):Play()
        end
    end)
    kq.MouseLeave:Connect(function()
        if not fT._activeSlider then
            OR:Create(nq,TweenInfo.new(0.15),{
                Size=UDim2.new(0,14,0,14)
            }):Play()
        end
    end)
    vq(xq,false,false)
    if qq~=nil and sq.Callback then
        task.delay(0,function()
            pcall(sq.Callback,xq)
        end)
    end
    return{
        set=function(wq)
            vq(wq,true,true)
        end,
        get=function()
            return xq
        end
    }
end
function OP.input(Lq,Jr,Fr)
    local Xr=Jr.ConfigKey or Jr.Name
    local Kr=ov("inputs",Xr,nil)
    local Lr=gR("Frame",{
        Size=UDim2.new(1,0,0,46),
        BackgroundColor3=oR.ElementBackground,
        BorderSizePixel=0
    },Lq)
    kR(Lr,6)
    mR(Lr,oR.ElementStroke,1,0)
    tL(Lr,"BackgroundColor3","ElementBackground")
    local _r=gR("TextLabel",{
        Size=UDim2.new(1,-20,0,16),
        Position=UDim2.new(0,12,0,3),
        BackgroundTransparency=1,
        Text=Jr.Name,
        TextColor3=oR.TextColor,
        Font=Enum.Font.Gotham,
        TextSize=12,
        TextXAlignment=Enum.TextXAlignment.Left,
        TextTruncate=Enum.TextTruncate.AtEnd
    },Lr)
    tL(_r,"TextColor3","TextColor")
    local Vr=gR("TextBox",{
        Size=UDim2.new(1,-20,0,22),
        Position=UDim2.new(0,10,0,21),
        BackgroundColor3=oR.InputBackground,
        BorderSizePixel=0,
        Text=Kr or Jr.Default or"",
        PlaceholderText=Jr.Placeholder or"",
        PlaceholderColor3=oR.Placeholder,
        TextColor3=oR.TextColor,
        Font=Enum.Font.Gotham,
        TextSize=12,
        ClearTextOnFocus=false
    },Lr)
    kR(Vr,5)
    mR(Vr,oR.InputStroke,1,0)
    tL(Vr,"BackgroundColor3","InputBackground")
    tL(Vr,"TextColor3","TextColor")
    tL(Vr,"PlaceholderColor3","Placeholder")
    Vr.FocusLost:Connect(function()
        Nx("inputs",Xr,Vr.Text)
        if Jr.Callback then
            local Dr,Gr=pcall(Jr.Callback,Vr.Text)
            if not Dr and Fr then
                Fr("Error",tostring(Gr),3)
            end
        end
    end)
    if Kr~=nil and Jr.Callback then
        task.delay(0,function()
            pcall(Jr.Callback,Kr)
        end)
    end
    return{
        frame=Lr,
        set=function(Pr)
            if Vr.Parent then
                Vr.Text=tostring(Pr)
                Nx("inputs",Xr,Vr.Text)
            end
        end,
        get=function()
            return Vr.Text
        end,
        clear=function()
            if Vr.Parent then
                Vr.Text=""
                Nx("inputs",Xr,"")
            end
        end
    }
end
function OP.dropdown(qs,dv,Ou)
    local av=dv.ConfigKey or dv.Name
    local Tu=ov("dropdowns",av,nil)
    local fv=Tu or dv.Default or(dv.Options and dv.Options[1])or""
    local Tt=gR("Frame",{
        Size=UDim2.new(1,0,0,42),
        BackgroundColor3=oR.ElementBackground,
        BorderSizePixel=0,
        ClipsDescendants=true
    },qs)
    kR(Tt,6)
    mR(Tt,oR.ElementStroke,1,0)
    tL(Tt,"BackgroundColor3","ElementBackground")
    local Es=gR("TextLabel",{
        Size=UDim2.new(0.5,-10,0,42),
        Position=UDim2.new(0,12,0,0),
        BackgroundTransparency=1,
        Text=dv.Name,
        TextColor3=oR.TextColor,
        Font=Enum.Font.Gotham,
        TextSize=13,
        TextXAlignment=Enum.TextXAlignment.Left,
        TextYAlignment=Enum.TextYAlignment.Center,
        ZIndex=2,
        TextTruncate=Enum.TextTruncate.AtEnd
    },Tt)
    tL(Es,"TextColor3","TextColor")
    local Xu=gR("TextButton",{
        Size=UDim2.new(0.5,-22,0,28),
        Position=UDim2.new(0.5,10,0,7),
        BackgroundColor3=oR.InputBackground,
        Text=fv,
        TextColor3=oR.TextColor,
        Font=Enum.Font.Gotham,
        TextSize=12,
        AutoButtonColor=false,
        BorderSizePixel=0,
        ZIndex=2,
        TextTruncate=Enum.TextTruncate.AtEnd
    },Tt)
    kR(Xu,5)
    mR(Xu,oR.InputStroke,1,0)
    tL(Xu,"BackgroundColor3","InputBackground")
    tL(Xu,"TextColor3","TextColor")
    local hu=gR("Frame",{
        Size=UDim2.new(1,-20,0,0),
        Position=UDim2.new(0,10,0,44),
        BackgroundColor3=oR.DropdownUnselected,
        BorderSizePixel=0,
        Visible=false,
        ZIndex=3
    },Tt)
    kR(hu,5)
    mR(hu,oR.ElementStroke,1,0)
    tL(hu,"BackgroundColor3","DropdownUnselected")
    gR("UIListLayout",{
        Padding=UDim.new(0,2),
        SortOrder=Enum.SortOrder.LayoutOrder
    },hu)
    gR("UIPadding",{
        PaddingTop=UDim.new(0,4),
        PaddingBottom=UDim.new(0,4),
        PaddingLeft=UDim.new(0,4),
        PaddingRight=UDim.new(0,4)
    },hu)
    local ot=#dv.Options
    local Ut=ot>0 and((ot*22)+((ot-1)*2)+8)or 0
    local Xt=false
    local Nt
    local function Gu()
        if not Xt then
            return
        end
        Xt=false
        if fT._activeDropdown==Nt then
            fT._activeDropdown=nil
        end
        OR:Create(hu,TweenInfo.new(0.2,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{
            Size=UDim2.new(1,-20,0,0)
        }):Play()
        OR:Create(Tt,TweenInfo.new(0.2,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{
            Size=UDim2.new(1,0,0,42)
        }):Play()
        task.delay(0.2,function()
            if not Xt and hu.Parent then
                hu.Visible=false
            end
        end)
    end
    Nt=Gu
    local function _u()
        Xt=true
        if fT._activeDropdown and fT._activeDropdown~=Nt then
            pcall(fT._activeDropdown)
        end
        fT._activeDropdown=Nt
        hu.Visible=true
        OR:Create(hu,TweenInfo.new(0.25,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{
            Size=UDim2.new(1,-20,0,Ut)
        }):Play()
        OR:Create(Tt,TweenInfo.new(0.25,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{
            Size=UDim2.new(1,0,0,42+Ut+6)
        }):Play()
    end
    Xu.MouseButton1Click:Connect(function()
        uM()
        if Xt then
            Gu()
        else
            _u()
        end
    end)
    for du,Lu in ipairs(dv.Options)do
        local xu=gR("TextButton",{
            Size=UDim2.new(1,0,0,22),
            LayoutOrder=du,
            BackgroundColor3=oR.DropdownUnselected,
            Text=Lu,
            TextColor3=oR.TextColor,
            Font=Enum.Font.Gotham,
            TextSize=12,
            AutoButtonColor=false,
            BorderSizePixel=0,
            ZIndex=3
        },hu)
        kR(xu,4)
        tL(xu,"BackgroundColor3","DropdownUnselected")
        tL(xu,"TextColor3","TextColor")
        xu.MouseEnter:Connect(function()
            YL()
            OR:Create(xu,TweenInfo.new(0.15),{
                BackgroundColor3=oR.DropdownSelected
            }):Play()
        end)
        xu.MouseLeave:Connect(function()
            OR:Create(xu,TweenInfo.new(0.15),{
                BackgroundColor3=oR.DropdownUnselected
            }):Play()
        end)
        xu.MouseButton1Click:Connect(function()
            uM()
            fv=Lu
            Xu.Text=Lu
            Nx("dropdowns",av,Lu)
            Gu()
            if dv.Callback then
                local Mu,Pu=pcall(dv.Callback,Lu)
                if not Mu and Ou then
                    Ou("Error",tostring(Pu),3)
                end
            end
        end)
    end
    if Tu and dv.Callback then
        task.delay(0,function()
            pcall(dv.Callback,Tu)
        end)
    end
    return{
        set=function(ev)
            fv=ev
            Xu.Text=ev
            Nx("dropdowns",av,ev)
            if dv.Callback then
                pcall(dv.Callback,ev)
            end
        end,
        get=function()
            return fv
        end
    }
end
function OP.keybind(Bv,Bx,Xw)
    local Ox=Bx.ConfigKey or Bx.Name
    local uv=ov("binds",Ox,nil)
    local Mx=Bx.Default or Enum.KeyCode.Unknown
    local Sx=uv and Enum.KeyCode[uv]or Mx
    local wx=false
    local Ex=nil
    local Cx=gR("Frame",{
        Size=UDim2.new(1,0,0,42),
        BackgroundColor3=oR.ElementBackground,
        BorderSizePixel=0
    },Bv)
    kR(Cx,6)
    mR(Cx,oR.ElementStroke,1,0)
    tL(Cx,"BackgroundColor3","ElementBackground")
    local Pv=gR("TextLabel",{
        Size=UDim2.new(1,-110,1,0),
        Position=UDim2.new(0,14,0,0),
        BackgroundTransparency=1,
        Text=Bx.Name,
        TextColor3=oR.TextColor,
        Font=Enum.Font.Gotham,
        TextSize=14,
        TextXAlignment=Enum.TextXAlignment.Left,
        TextTruncate=Enum.TextTruncate.AtEnd
    },Cx)
    tL(Pv,"TextColor3","TextColor")
    local Qx=gR("TextButton",{
        Size=UDim2.new(0,82,0,26),
        Position=UDim2.new(1,-96,0.5,-13),
        BackgroundColor3=oR.InputBackground,
        Text=Sx.Name,
        TextColor3=oR.TextColor,
        Font=Enum.Font.GothamBold,
        TextSize=12,
        AutoButtonColor=false,
        BorderSizePixel=0
    },Cx)
    kR(Qx,5)
    local xw=mR(Qx,oR.InputStroke,1,0)
    tL(Qx,"BackgroundColor3","InputBackground")
    tL(Qx,"TextColor3","TextColor")
    local function Tx()
        wx=false
        Qx.Text=Sx.Name
        OR:Create(xw,TweenInfo.new(0.2),{
            Color=oR.InputStroke
        }):Play()
        OR:Create(Qx,TweenInfo.new(0.2),{
            BackgroundColor3=oR.InputBackground
        }):Play()
        if Ex then
            Ex:Disconnect()
            Ex=nil
        end
    end
    local function dx()
        wx=true
        Qx.Text="Press..."
        OR:Create(xw,TweenInfo.new(0.2),{
            Color=oR.SliderKnob
        }):Play()
        OR:Create(Qx,TweenInfo.new(0.2),{
            BackgroundColor3=oR.ElementBackgroundHover
        }):Play()
        Ex=VH.InputBegan:Connect(function(Uw,Gw)
            if Gw then
                return
            end
            if Uw.UserInputType==Enum.UserInputType.Keyboard then
                if Uw.KeyCode==Enum.KeyCode.Escape then
                    Tx()
                else
                    Sx=Uw.KeyCode
                    Nx("binds",Ox,Uw.KeyCode.Name)
                    Tx()
                    if Bx.Callback then
                        local Vw,Yw=pcall(Bx.Callback,Uw.KeyCode)
                        if not Vw and Xw then
                            Xw("Error",tostring(Yw),3)
                        end
                    end
                end
            end
        end)
    end
    Qx.MouseButton1Click:Connect(function()
        uM()
        if wx then
            Tx()
        else
            dx()
        end
    end)
    Qx.MouseEnter:Connect(YL)
    local Gx=VH.InputBegan:Connect(function(nx,kx)
        if kx or wx then
            return
        end
        if nx.UserInputType==Enum.UserInputType.Keyboard and nx.KeyCode==Sx then
            if Bx.OnPressed then
                pcall(Bx.OnPressed)
            end
        end
    end)
    local Ix=VH.InputEnded:Connect(function(yx,vx)
        if vx or wx then
            return
        end
        if yx.UserInputType==Enum.UserInputType.Keyboard and yx.KeyCode==Sx then
            if Bx.OnReleased then
                pcall(Bx.OnReleased)
            end
        end
    end)
    return{
        frame=Cx,
        _cleanup=function()
            if Ex then
                Ex:Disconnect()
            end
            if Gx then
                Gx:Disconnect()
            end
            if Ix then
                Ix:Disconnect()
            end
        end,
        set=function(Lx)
            Sx=Lx or Mx
            Nx("binds",Ox,Sx.Name)
            Qx.Text=Sx.Name
        end,
        get=function()
            return Sx
        end,
        stopListening=Tx
    }
end
local function Xy(py)
    local Xx,Yx=pcall(function()
        if type(syn)=="table"and type(syn.protect_gui)=="function"then
            syn.protect_gui(py)
            py.Parent=ny
            return true
        end
    end)
    if py.Parent then
        return
    end
    pcall(function()
        if type(gethui)=="function"then
            local gy=gethui()
            if gy then
                py.Parent=gy
            end
        end
    end)
    if py.Parent then
        return
    end
    pcall(function()
        if type(protect_gui)=="function"then
            protect_gui(py)
            py.Parent=ny
        end
    end)
    if not py.Parent then
        pcall(function()
            py.Parent=ny
        end)
    end
    if not py.Parent then
        py.Parent=oQ
    end
end
local iQ={}
local wL={}
function fT:CreateWindow(IK)
    IK=IK or{}
    if self._activeWindow then
        pcall(function()
            self._activeWindow:Destroy()
        end)
    end
    local OI=IK.Name or"FluxUI"
    local hK=IK.ToggleKey or Enum.KeyCode.RightControl
    local FJ=IK.ShowProfileHud~=false
    local HI=220
    local wK={}
    local uK={}
    local function wI(Ny)
        if Ny then
            wK[#wK+1]=Ny
        end
        return Ny
    end
    local function gG(Ty)
        if Ty then
            uK[#uK+1]=Ty
        end
    end
    local zK=gR("ScreenGui",{
        Name=OI,
        ResetOnSpawn=false,
        IgnoreGuiInset=true,
        ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
        DisplayOrder=2147483646
    })
    Xy(zK)
    _z(zK)
    gG(function()
        wR(zK)
    end)
    local FK=gR("Frame",{
        Name="Container",
        AnchorPoint=Vector2.new(0.5,0),
        Position=UDim2.new(0.5,0,0,-80),
        Size=UDim2.fromOffset(52,52),
        BackgroundColor3=oR.Panel,
        BorderSizePixel=0,
        ClipsDescendants=true,
        ZIndex=1
    },zK)
    gR("UIGradient",{
        Rotation=90,
        Color=ColorSequence.new{
            ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
            ColorSequenceKeypoint.new(1,Color3.fromRGB(168,156,192))
        }
    },FK)
    local iF=kR(FK,26)
    local EJ=mR(FK,oR.ElementStroke,1.5,0.15)
    local oF=gR("CanvasGroup",{
        AnchorPoint=Vector2.new(0.5,0.5),
        Position=UDim2.fromScale(0.5,0.5),
        Size=UDim2.fromOffset(20,14),
        BackgroundTransparency=1,
        ZIndex=3
    },FK)
    local qF=gR("UIScale",{
        Scale=1
    },oF)
    for zz,Bz in ipairs{
        {
            -6,
            20
        },
        {
            0,
            14
        },
        {
            6,
            20
        }
    }do
        local Fz=gR("Frame",{
            Name="Line"..zz,
            AnchorPoint=Vector2.new(0.5,0.5),
            Position=UDim2.new(0.5,0,0.5,Bz[1]),
            Size=UDim2.fromOffset(Bz[2],2),
            BackgroundColor3=oR.TextColor,
            BorderSizePixel=0
        },oF)
        kR(Fz,10)
    end
    local SH=gR("TextButton",{
        Name="Toggle",
        Size=UDim2.new(1,0,0,145),
        BackgroundTransparency=1,
        Text="",
        AutoButtonColor=false,
        Selectable=false,
        ZIndex=10
    },FK)
    local UI=gR("CanvasGroup",{
        Name="Content",
        Size=UDim2.fromScale(1,1),
        BackgroundTransparency=1,
        GroupTransparency=1,
        Visible=false,
        ZIndex=3
    },FK)
    local oA=gR("Frame",{
        AnchorPoint=Vector2.new(0,0.5),
        Position=UDim2.fromOffset(18,44),
        Size=UDim2.fromOffset(56,56),
        BackgroundTransparency=1
    },UI)
    local bA=gR("Frame",{
        AnchorPoint=Vector2.new(0.5,0.5),
        Position=UDim2.fromScale(0.5,0.5),
        Size=UDim2.fromOffset(56,56),
        BackgroundColor3=oR.TabBackgroundSelected,
        BorderSizePixel=0,
        ZIndex=1
    },oA)
    kR(bA,28)
    local uI=gR("UIGradient",{
        Color=ColorSequence.new{
            ColorSequenceKeypoint.new(0,oR.TabBackgroundSelected),
            ColorSequenceKeypoint.new(0.35,oR.TabBackgroundBright),
            ColorSequenceKeypoint.new(0.6,oR.Background),
            ColorSequenceKeypoint.new(1,oR.TabBackgroundSelected)
        }
    },bA)
    gR("Frame",{
        AnchorPoint=Vector2.new(0.5,0.5),
        Position=UDim2.fromScale(0.5,0.5),
        Size=UDim2.fromOffset(50,50),
        BackgroundColor3=oR.Background,
        BorderSizePixel=0,
        ZIndex=2
    },oA).Name="Mask"
    do
        local jA=oA:FindFirstChild"Mask"
        if jA then
            kR(jA,25)
        end
    end
    local qA=gR("ImageLabel",{
        Name="Avatar",
        AnchorPoint=Vector2.new(0.5,0.5),
        Position=UDim2.fromScale(0.5,0.5),
        Size=UDim2.fromOffset(46,46),
        BackgroundColor3=oR.ElementBackground,
        BorderSizePixel=0,
        ZIndex=3,
        Image="rbxthumb://type=AvatarHeadShot&id="..LS.UserId.."&w=150&h=150"
    },oA)
    kR(qA,23)
    local IA=UDim2.new(1,-234,0,0)
    local _D=gR("TextLabel",{
        Position=UDim2.fromOffset(84,20),
        Size=UDim2.new(IA.X.Scale,IA.X.Offset,0,14),
        BackgroundTransparency=1,
        Text="Welcome,",
        TextSize=12,
        TextColor3=oR.Placeholder,
        Font=Enum.Font.GothamMedium,
        TextXAlignment=Enum.TextXAlignment.Left
    },UI)
    tL(_D,"TextColor3","Placeholder")
    gR("TextLabel",{
        Position=UDim2.fromOffset(84,34),
        Size=UDim2.new(IA.X.Scale,IA.X.Offset,0,24),
        BackgroundTransparency=1,
        Text=LS.DisplayName,
        Font=Enum.Font.GothamBold,
        TextSize=20,
        TextColor3=oR.TextColor,
        TextXAlignment=Enum.TextXAlignment.Left,
        TextTruncate=Enum.TextTruncate.AtEnd
    },UI)
    gR("TextLabel",{
        Position=UDim2.fromOffset(84,58),
        Size=UDim2.new(IA.X.Scale,IA.X.Offset,0,14),
        BackgroundTransparency=1,
        Text="@"..LS.Name,
        TextSize=11,
        TextColor3=oR.Placeholder,
        Font=Enum.Font.GothamMedium,
        TextXAlignment=Enum.TextXAlignment.Left,
        TextTruncate=Enum.TextTruncate.AtEnd
    },UI)
    local UC=gR("TextLabel",{
        AnchorPoint=Vector2.new(1,0),
        Position=UDim2.new(1,-18,0,22),
        Size=UDim2.fromOffset(130,26),
        BackgroundTransparency=1,
        RichText=true,
        Text="",
        Font=Enum.Font.GothamBold,
        TextSize=24,
        TextColor3=oR.TabBackgroundSelected,
        TextXAlignment=Enum.TextXAlignment.Right
    },UI)
    local XC=gR("TextLabel",{
        AnchorPoint=Vector2.new(1,0),
        Position=UDim2.new(1,-18,0,50),
        Size=UDim2.fromOffset(130,14),
        BackgroundTransparency=1,
        Text="",
        TextSize=11,
        TextColor3=oR.Placeholder,
        Font=Enum.Font.GothamMedium,
        TextXAlignment=Enum.TextXAlignment.Right
    },UI)
    gR("Frame",{
        Position=UDim2.fromOffset(18,86),
        Size=UDim2.new(1,-36,0,1),
        BackgroundColor3=oR.ElementStroke,
        BorderSizePixel=0
    },UI)
    local qB=gR("Frame",{
        Position=UDim2.fromOffset(18,98),
        Size=UDim2.new(1,-36,0,46),
        BackgroundTransparency=1
    },UI)
    gR("UIListLayout",{
        FillDirection=Enum.FillDirection.Horizontal,
        Padding=UDim.new(0,9),
        SortOrder=Enum.SortOrder.LayoutOrder
    },qB)
    local GD,ID,JD=hB(90,225,130),hB(245,205,85),hB(245,100,100)
    local function mC(oB,EB,eC)
        local TB=gR("Frame",{
            LayoutOrder=oB,
            Size=UDim2.new(1/3,-6,1,0),
            BackgroundColor3=oR.ElementBackground,
            BackgroundTransparency=0.2,
            BorderSizePixel=0
        },qB)
        kR(TB,10)
        mR(TB,oR.ElementStroke,1,0.4)
        local BB=gR("Frame",{
            AnchorPoint=Vector2.new(0,0.5),
            Position=UDim2.fromOffset(10,13),
            Size=UDim2.fromOffset(6,6),
            BackgroundColor3=eC,
            BorderSizePixel=0
        },TB)
        kR(BB,3)
        local IB=gR("TextLabel",{
            Position=UDim2.fromOffset(21,7),
            Size=UDim2.new(1,-28,0,12),
            BackgroundTransparency=1,
            Text=EB,
            TextColor3=oR.Placeholder,
            Font=Enum.Font.GothamBold,
            TextSize=10
        },TB)
        tL(IB,"TextColor3","Placeholder")
        local cC=gR("TextLabel",{
            Position=UDim2.fromOffset(10,19),
            Size=UDim2.new(1,-20,0,16),
            BackgroundTransparency=1,
            RichText=true,
            Text="",
            TextColor3=oR.Placeholder,
            Font=Enum.Font.Gotham,
            TextSize=14
        },TB)
        local _C=gR("Frame",{
            AnchorPoint=Vector2.new(0,1),
            Position=UDim2.new(0,10,1,-6),
            Size=UDim2.new(1,-20,0,3),
            BackgroundColor3=oR.ElementStroke,
            BackgroundTransparency=0.35,
            BorderSizePixel=0
        },wI and nil or TB)
        if _C.Parent==TB then
            kR(_C,2)
        end
        local dC=gR("Frame",{
            Size=UDim2.fromScale(0,1),
            BackgroundColor3=eC,
            BorderSizePixel=0
        },_C)
        kR(dC,2)
        return{
            value=cC,
            fill=dC,
            color=eC,
            text="",
            ratio=-1
        }
    end
    local wD=mC(1,"PING",GD)
    local LD=mC(2,"FPS",GD)
    local YD=mC(3,"PLAYERS",oR.TabBackgroundSelected)
    local function XD(NC,yC,FC,OC)
        if NC.text~=yC then
            NC.text=yC
            NC.value.Text=yC
        end
        if NC.color~=FC then
            NC.color=FC
            OR:Create(NC.fill,TweenInfo.new(0.4),{
                BackgroundColor3=FC
            }):Play()
        end
        OC=math.clamp(OC,0.04,1)
        if math.abs(NC.ratio-OC)>0.01 then
            NC.ratio=OC
            OR:Create(NC.fill,TweenInfo.new(0.4),{
                Size=UDim2.fromScale(OC,1)
            }):Play()
        end
    end
    local nI,oI,kI=0,0,0
    local function qI()
        local cD=os.date"*t"
        UC.Text=string.format("%02d:%02d",cD.hour,cD.min)
        XC.Text=string.format("%s %d",os.date"%a, %b",cD.day)
        _D.Text=cD.hour<5 and"Up late,"or cD.hour<12 and"Good morning,"or cD.hour<18 and"Good afternoon,"or"Good evening,"
        local DD=0
        pcall(function()
            local iD=fD:FindFirstChild"Network"
            local lD=iD and iD:FindFirstChild"ServerStatsItem"
            local oD=lD and lD:FindFirstChild"Data Ping"
            if oD then
                DD=math.floor(oD:GetValue()+0.5)
            end
        end)
        local CD=DD<=80 and GD or DD<=160 and ID or JD
        XD(wD,string.format("<font color=\"%s\"><b>%d</b></font><font color=\"%s\"> ms</font>",cE(CD),DD,cE(oR.Placeholder)),CD,1-math.clamp(DD/250,0,1))
        local QD=kI>=55 and GD or kI>=30 and ID or JD
        XD(LD,string.format("<font color=\"%s\"><b>%s</b></font>",cE(QD),kI>0 and tostring(kI)or"--"),QD,math.clamp(kI/60,0,1))
        local gE=#VD:GetPlayers()
        local hE=math.max(VD.MaxPlayers,gE,1)
        XD(YD,string.format("<font color=\"%s\"><b>%d</b></font><font color=\"%s\"> / %d</font>",cE(oR.TextColor),gE,cE(oR.Placeholder),hE),oR.TabBackgroundSelected,gE/hE)
    end
    local HJ=gR("Frame",{
        Name="TabStrip",
        Position=UDim2.new(0,14,0,152),
        Size=UDim2.new(1,-28,0,56),
        BackgroundTransparency=1,
        ZIndex=4
    },UI)
    gR("UIListLayout",{
        FillDirection=Enum.FillDirection.Horizontal,
        Padding=UDim.new(0,5),
        SortOrder=Enum.SortOrder.LayoutOrder,
        HorizontalAlignment=Enum.HorizontalAlignment.Center,
        VerticalAlignment=Enum.VerticalAlignment.Center
    },HJ)
    local pK=gR("Frame",{
        Name="PopupHolder",
        AnchorPoint=Vector2.new(0.5,0),
        Position=UDim2.new(0.5,0,0,HI+20),
        Size=UDim2.fromOffset(360,460),
        BackgroundTransparency=1,
        Visible=false,
        ZIndex=2
    },zK)
    local wJ=false
    local TH=false
    local oK=nil
    local kK={}
    local function BI()
        local CE=zK.AbsoluteSize.X-24
        local DE=math.min(300,CE)
        local EE=math.min(460,CE)
        return math.clamp(CE,DE,EE)
    end
    local function wF()
        if wJ then
            return
        end
        wJ=true
        qI()
        UI.Visible=true
        OR:Create(FK,TweenInfo.new(0.5,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{
            Size=UDim2.fromOffset(BI(),HI)
        }):Play()
        OR:Create(iF,TweenInfo.new(0.3),{
            CornerRadius=UDim.new(0,22)
        }):Play()
        OR:Create(EJ,TweenInfo.new(0.3),{
            Transparency=0,
            Thickness=2
        }):Play()
        OR:Create(UI,TweenInfo.new(0.3,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
            GroupTransparency=0
        }):Play()
        OR:Create(oF,TweenInfo.new(0.16),{
            GroupTransparency=1
        }):Play()
        OR:Create(qF,TweenInfo.new(0.16),{
            Scale=0.5
        }):Play()
    end
    local function vF()
        if not wJ then
            return
        end
        wJ=false
        if oK then
            oK:SetActive(false)
            oK=nil
        end
        pK.Visible=false
        OR:Create(FK,TweenInfo.new(0.28,Enum.EasingStyle.Quart,Enum.EasingDirection.InOut),{
            Size=UDim2.fromOffset(52,52)
        }):Play()
        OR:Create(iF,TweenInfo.new(0.28),{
            CornerRadius=UDim.new(1,0)
        }):Play()
        OR:Create(EJ,TweenInfo.new(0.28),{
            Transparency=0.15,
            Thickness=1.5
        }):Play()
        OR:Create(UI,TweenInfo.new(0.16),{
            GroupTransparency=1
        }):Play()
        OR:Create(oF,TweenInfo.new(0.16),{
            GroupTransparency=0
        }):Play()
        OR:Create(qF,TweenInfo.new(0.16),{
            Scale=1
        }):Play()
        task.delay(0.18,function()
            if not wJ then
                UI.Visible=false
            end
        end)
    end
    local function cI()
        if wJ then
            vF()
        else
            wF()
        end
    end
    local function xF(yF)
        return pK
    end
    local function aJ()
        local PF=gR("ScrollingFrame",{
            Name="Popup",
            Size=UDim2.fromScale(1,1),
            BackgroundColor3=oR.Panel,
            BorderSizePixel=0,
            ScrollBarThickness=4,
            CanvasSize=UDim2.new(0,0,0,0),
            AutomaticCanvasSize=Enum.AutomaticSize.Y,
            ScrollBarImageColor3=oR.ElementStroke,
            ScrollBarImageTransparency=0.2,
            ZIndex=2
        },pK)
        kR(PF,12)
        mR(PF,oR.ElementStroke,1,0)
        gR("UIPadding",{
            PaddingTop=UDim.new(0,10),
            PaddingBottom=UDim.new(0,10),
            PaddingLeft=UDim.new(0,10),
            PaddingRight=UDim.new(0,10)
        },PF)
        gR("UIListLayout",{
            Padding=UDim.new(0,8),
            SortOrder=Enum.SortOrder.LayoutOrder
        },PF)
        return PF
    end
    local function cJ()
        if self._activeSlider then
            pcall(function()
                self._activeSlider.endDrag()
            end)
            self._activeSlider=nil
        end
        if self._activeDropdown then
            pcall(self._activeDropdown)
            self._activeDropdown=nil
        end
        pK.Visible=false
    end
    gG(cJ)
    local uG=gR("Frame",{
        Name="Notifications",
        Size=UDim2.new(0,300,1,-40),
        Position=UDim2.new(1,-320,0,20),
        BackgroundTransparency=1,
        ZIndex=200
    },zK)
    gR("UIListLayout",{
        Padding=UDim.new(0,8),
        VerticalAlignment=Enum.VerticalAlignment.Bottom,
        HorizontalAlignment=Enum.HorizontalAlignment.Right,
        SortOrder=Enum.SortOrder.LayoutOrder
    },uG)
    local bH={}
    gG(function()
        for _,iG in ipairs(bH)do
            pcall(function()
                iG:Cancel()
            end)
        end
    end)
    local tG=0
    local function qK(FG,MG,mH)
        if not uG.Parent then
            return
        end
        tG+=1
        local xH=gR("Frame",{
            Size=UDim2.new(0,280,0,0),
            BackgroundColor3=oR.Topbar,
            BackgroundTransparency=1,
            BorderSizePixel=0,
            ZIndex=200,
            LayoutOrder=tG,
            ClipsDescendants=true
        },uG)
        kR(xH,8)
        local rH=mR(xH,oR.ElementStroke,1,1)
        tL(xH,"BackgroundColor3","Topbar")
        local tH=gR("TextLabel",{
            Size=UDim2.new(1,-20,0,22),
            Position=UDim2.new(0,10,0,6),
            BackgroundTransparency=1,
            Text=FG or"",
            TextColor3=oR.TextColor,
            TextTransparency=1,
            Font=Enum.Font.GothamBold,
            TextSize=13,
            TextXAlignment=Enum.TextXAlignment.Left,
            ZIndex=201
        },xH)
        tL(tH,"TextColor3","TextColor")
        local vH=gR("TextLabel",{
            Size=UDim2.new(1,-20,0,26),
            Position=UDim2.new(0,10,0,26),
            BackgroundTransparency=1,
            Text=MG or"",
            TextColor3=oR.TextColor,
            TextTransparency=1,
            Font=Enum.Font.Gotham,
            TextSize=12,
            TextWrapped=true,
            TextXAlignment=Enum.TextXAlignment.Left,
            TextYAlignment=Enum.TextYAlignment.Top,
            ZIndex=201
        },xH)
        tL(vH,"TextColor3","TextColor")
        local function uH(XG,YG,_H)
            local dH=OR:Create(XG,YG,_H)
            bH[#bH+1]=dH
            dH:Play()
        end
        uH(xH,TweenInfo.new(0.3,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{
            Size=UDim2.new(0,280,0,60),
            BackgroundTransparency=0
        })
        uH(rH,TweenInfo.new(0.3),{
            Transparency=0
        })
        uH(tH,TweenInfo.new(0.3),{
            TextTransparency=0
        })
        uH(vH,TweenInfo.new(0.3),{
            TextTransparency=0.3
        })
        task.delay(math.max(0,mH or 3),function()
            if not xH.Parent then
                return
            end
            uH(xH,TweenInfo.new(0.25),{
                Size=UDim2.new(0,280,0,0),
                BackgroundTransparency=1
            })
            uH(rH,TweenInfo.new(0.25),{
                Transparency=1
            })
            uH(tH,TweenInfo.new(0.2),{
                TextTransparency=1
            })
            uH(vH,TweenInfo.new(0.2),{
                TextTransparency=1
            })
            task.delay(0.35,function()
                wR(xH)
            end)
        end)
    end
    wI(VH.InputChanged:Connect(function(EH)
        if self._activeSlider and EH.UserInputType==Enum.UserInputType.MouseMovement then
            pcall(function()
                self._activeSlider.update(EH.Position.X)
            end)
        end
    end))
    wI(VH.InputEnded:Connect(function(JH)
        if self._activeSlider and JH.UserInputType==Enum.UserInputType.MouseButton1 then
            pcall(function()
                self._activeSlider.endDrag()
            end)
            self._activeSlider=nil
        end
    end))
    SH.Activated:Connect(function()
        uM()
        cI()
    end)
    SH.MouseEnter:Connect(function()
        TH=true
        YL()
    end)
    SH.MouseLeave:Connect(function()
        TH=false
    end)
    wI(VH.InputBegan:Connect(function(_I,YH)
        if YH then
            return
        end
        if _I.KeyCode==hK then
            uM()
            cI()
        end
    end))
    wI(eI:Connect(function(vI)
        nI+=1
        oI+=vI
        if oI>=0.5 then
            kI=math.floor(nI/oI+0.5)
            nI=0
            oI=0
            if wJ then
                qI()
            end
        end
        if wJ and uI then
            uI.Rotation=(uI.Rotation+vI*45)%360
        end
    end))
    wI(zK:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
        if wJ then
            OR:Create(FK,TweenInfo.new(0.2),{
                Size=UDim2.fromOffset(BI(),HI)
            }):Play()
        end
        local JI=math.min(360,zK.AbsoluteSize.X-24)
        local KI=math.min(460,zK.AbsoluteSize.Y-HI-40)
        pK.Size=UDim2.fromOffset(JI,KI)
    end))
    local JK=setmetatable({},iQ)
    JK._name=OI
    JK._hudGui=zK
    JK._container=FK
    JK._content=UI
    JK._tabStrip=HJ
    JK._popupHolder=pK
    JK._buildPopup=aJ
    JK._hidePopup=cJ
    JK._notify=qK
    JK._tabs=kK
    JK._connections=wK
    JK._cleanups=uK
    JK._getActiveTab=function()
        return oK
    end
    JK._setActiveTab=function(uJ)
        if oK then
            oK:SetActive(false)
        end
        oK=uJ
        if uJ then
            uJ:SetActive(true)
        end
    end
    JK._getIsOpen=function()
        return wJ
    end
    JK._applyTheme=function(DJ)
        pcall(function()
            FK.BackgroundColor3=DJ.Panel or DJ.Background
            EJ.Color=DJ.ElementStroke or EJ.Color
        end)
    end
    if not FJ then
        FK.Visible=false
        HJ.Visible=false
    end
    self._activeWindow=JK
    function JK:Notify(OJ,PJ,QJ)
        qK(OJ,PJ,QJ)
    end
    function JK:GetTabs()
        return kK
    end
    function JK:GetActiveTab()
        return oK
    end
    function JK:OnClose(aK)
        if aK then
            uK[#uK+1]=aK
        end
    end
    function JK:ShowHud()
        FK.Visible=true
    end
    function JK:HideHud()
        FK.Visible=false
    end
    function JK:SetToggleKey(iK)
        hK=iK
    end
    function JK:ResetLayout()
        for _,lK in ipairs(kK)do
            lK:Reset()
        end
        if oK then
            oK:SetActive(false)
            oK=nil
        end
        pK.Visible=false
        qK("Layout","Reset. Reopen a tab to apply.",3)
    end
    function JK:Destroy()
        if JK._destroyed then
            return
        end
        JK._destroyed=true
        for _,vK in ipairs(uK)do
            pcall(vK)
        end
        for _,xK in ipairs(wK)do
            pcall(function()
                xK:Disconnect()
            end)
        end
        wR(zK)
        if fT._activeWindow==JK then
            fT._activeWindow=nil
        end
    end
    OR:Create(FK,TweenInfo.new(0.6,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{
        Position=UDim2.new(0.5,0,0,12)
    }):Play()
    if IK.Discord then
        task.spawn(function()
            fT:_ShowDiscordPopup(IK.Discord)
        end)
    end
    return JK
end
function iQ:CreateTab(RK)
    RK=RK or{}
    local UN=RK.Name or"Tab"
    local aO=RK.Icon
    local _N=gR("TextButton",{
        Name=UN,
        Size=UDim2.new(1/math.max(#self._tabs+1,1),-5,1,0),
        BackgroundColor3=oR.TabBackgroundBright,
        BackgroundTransparency=0.4,
        Text="",
        AutoButtonColor=false,
        BorderSizePixel=0,
        LayoutOrder=#self._tabs+1,
        ZIndex=4
    },self._tabStrip)
    kR(_N,6)
    local dN=mR(_N,oR.ElementStroke,1,0.3)
    tL(_N,"BackgroundColor3","TabBackgroundBright")
    local YN=gR("ImageLabel",{
        Size=UDim2.new(0,20,0,20),
        Position=UDim2.new(0.5,-10,0,6),
        BackgroundTransparency=1,
        Image=aO or"",
        ImageColor3=oR.TabTextColor,
        ImageTransparency=0.1,
        ZIndex=5
    },_N)
    tL(YN,"ImageColor3","TabTextColor")
    local SN=gR("TextLabel",{
        Size=UDim2.new(1,0,0,14),
        Position=UDim2.new(0,0,1,-17),
        BackgroundTransparency=1,
        Text=UN,
        TextColor3=oR.TabTextColor,
        TextTransparency=0.1,
        Font=Enum.Font.GothamMedium,
        TextSize=10,
        ZIndex=5
    },_N)
    tL(SN,"TextColor3","TabTextColor")
    local hQ=setmetatable({},wL)
    hQ._window=self
    hQ._btn=_N
    hQ._btnStroke=dN
    hQ._icon=YN
    hQ._text=SN
    hQ._popup=nil
    hQ._elements={}
    hQ._active=false
    self._tabs[#self._tabs+1]=hQ
    local function VL()
        local SL=#self._tabs
        for UL,TL in ipairs(self._tabs)do
            TL._btn.Size=UDim2.new(1/SL,-5,1,0)
            TL._btn.LayoutOrder=UL
        end
    end
    VL()
    _N.MouseEnter:Connect(function()
        if hQ._active then
            return
        end
        YL()
        OR:Create(_N,TweenInfo.new(0.3,Enum.EasingStyle.Exponential),{
            BackgroundColor3=oR.TabBackgroundHoverBright,
            BackgroundTransparency=0
        }):Play()
        OR:Create(dN,TweenInfo.new(0.3),{
            Transparency=0
        }):Play()
        OR:Create(YN,TweenInfo.new(0.3),{
            ImageTransparency=0
        }):Play()
        OR:Create(SN,TweenInfo.new(0.3),{
            TextTransparency=0
        }):Play()
    end)
    _N.MouseLeave:Connect(function()
        if hQ._active then
            return
        end
        OR:Create(_N,TweenInfo.new(0.3,Enum.EasingStyle.Exponential),{
            BackgroundColor3=oR.TabBackgroundBright,
            BackgroundTransparency=0.4
        }):Play()
        OR:Create(dN,TweenInfo.new(0.3),{
            Transparency=0.3
        }):Play()
        OR:Create(YN,TweenInfo.new(0.3),{
            ImageTransparency=0.1
        }):Play()
        OR:Create(SN,TweenInfo.new(0.3),{
            TextTransparency=0.1
        }):Play()
    end)
    _N.MouseButton1Click:Connect(function()
        uM()
        if not self._getIsOpen()then
            return
        end
        if hQ._active then
            self._hidePopup()
            self._setActiveTab(nil)
            return
        end
        self._hidePopup()
        self._setActiveTab(hQ)
        hQ:_ensurePopup()
        self._popupHolder.Visible=true
    end)
    function hQ:SetActive(IM)
        hQ._active=IM==true
        local lN=TweenInfo.new(0.35,Enum.EasingStyle.Exponential)
        if IM then
            OR:Create(_N,lN,{
                BackgroundColor3=oR.TabBackgroundSelected,
                BackgroundTransparency=0
            }):Play()
            OR:Create(dN,lN,{
                Transparency=0
            }):Play()
            OR:Create(YN,lN,{
                ImageColor3=oR.SelectedTabTextColor,
                ImageTransparency=0
            }):Play()
            OR:Create(SN,lN,{
                TextColor3=oR.SelectedTabTextColor,
                TextTransparency=0
            }):Play()
        else
            OR:Create(_N,lN,{
                BackgroundColor3=oR.TabBackgroundBright,
                BackgroundTransparency=0.4
            }):Play()
            OR:Create(dN,lN,{
                Transparency=0.3
            }):Play()
            OR:Create(YN,lN,{
                ImageColor3=oR.TabTextColor,
                ImageTransparency=0.1
            }):Play()
            OR:Create(SN,lN,{
                TextColor3=oR.TabTextColor,
                TextTransparency=0.1
            }):Play()
        end
    end
    function hQ:_ensurePopup()
        if not hQ._popup or not hQ._popup.Parent then
            for _,sN in ipairs(self._popupHolder:GetChildren())do
                if sN:IsA"ScrollingFrame"then
                    sN:Destroy()
                end
            end
            hQ._popup=self._buildPopup()
        end
        return hQ._popup
    end
    function hQ:Select()
        if not self._getIsOpen()then
            return
        end
        self._hidePopup()
        self._setActiveTab(hQ)
        hQ:_ensurePopup()
        self._popupHolder.Visible=true
    end
    function hQ:Reset()
        for _,JN in ipairs(hQ._elements)do
            if JN._cleanup then
                pcall(JN._cleanup)
            end
            if JN.frame then
                wR(JN.frame)
            end
        end
        table.clear(hQ._elements)
        if hQ._popup then
            hQ._popup:Destroy()
            hQ._popup=nil
        end
    end
    function hQ:Clear()
        hQ:Reset()
    end
    function hQ:SetLabel(VN)
        SN.Text=VN
        UN=VN
    end
    function hQ:SetIcon(bO)
        YN.Image=bO
        aO=bO
    end
    function hQ:GetPopup()
        return hQ:_ensurePopup()
    end
    function hQ:CreateSection(jO)
        local nO=OP.section(hQ:_ensurePopup(),jO)
        hQ._elements[#hQ._elements+1]={
            frame=nO
        }
        return nO
    end
    function hQ:CreateLabel(tO)
        local xO=OP.label(hQ:_ensurePopup(),tO)
        hQ._elements[#hQ._elements+1]={
            frame=xO.frame
        }
        return xO
    end
    function hQ:CreateParagraph(DO)
        local HO=OP.paragraph(hQ:_ensurePopup(),DO)
        hQ._elements[#hQ._elements+1]={
            frame=HO.frame
        }
        return HO
    end
    function hQ:CreateButton(NO)
        local SO=OP.button(hQ:_ensurePopup(),NO,self._notify)
        hQ._elements[#hQ._elements+1]={
            frame=SO
        }
        return SO
    end
    function hQ:CreateToggle(YO)
        local dP=OP.toggle(hQ:_ensurePopup(),YO,self._notify)
        hQ._elements[#hQ._elements+1]={
            frame=dP.frame,
            _cleanup=nil
        }
        return dP
    end
    function hQ:CreateSlider(jP)
        local oP=OP.slider(hQ:_ensurePopup(),jP,self._notify)
        hQ._elements[#hQ._elements+1]={
            frame=oP
        }
        return oP
    end
    function hQ:CreateInput(uP)
        local zP=OP.input(hQ:_ensurePopup(),uP,self._notify)
        hQ._elements[#hQ._elements+1]={
            frame=zP.frame
        }
        return zP
    end
    function hQ:CreateDropdown(FP)
        local KP=OP.dropdown(hQ:_ensurePopup(),FP,self._notify)
        hQ._elements[#hQ._elements+1]={
            frame=KP
        }
        return KP
    end
    function hQ:CreateKeybind(QP)
        local WP=OP.keybind(hQ:_ensurePopup(),QP,self._notify)
        hQ._elements[#hQ._elements+1]={
            frame=WP.frame,
            _cleanup=WP._cleanup
        }
        return WP
    end
    function hQ:CreateDivider()
        local fQ=gR("Frame",{
            Size=UDim2.new(1,0,0,1),
            BackgroundColor3=oR.ElementStroke,
            BackgroundTransparency=0.5,
            BorderSizePixel=0
        },hQ:_ensurePopup())
        hQ._elements[#hQ._elements+1]={
            frame=fQ
        }
        return fQ
    end
    return hQ
end
function fT:_ShowDiscordPopup(zR)
    local xR=gR("ScreenGui",{
        Name="FluxUI_DiscordPopup",
        ResetOnSpawn=false,
        IgnoreGuiInset=true,
        ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
        DisplayOrder=2147483647
    })
    pcall(function()
        if type(syn)=="table"and type(syn.protect_gui)=="function"then
            syn.protect_gui(xR)
        end
    end)
    xR.Parent=oQ
    local FR=gR("Frame",{
        Size=UDim2.fromScale(1,1),
        BackgroundColor3=Color3.new(0,0,0),
        BackgroundTransparency=1,
        BorderSizePixel=0,
        ZIndex=1
    },xR)
    local HR=gR("Frame",{
        AnchorPoint=Vector2.new(0.5,0.5),
        Position=UDim2.new(0.5,0,0.5,0),
        Size=UDim2.fromOffset(0,0),
        BackgroundColor3=oR.Background,
        BackgroundTransparency=1,
        BorderSizePixel=0,
        ZIndex=2
    },xR)
    kR(HR,12)
    local JR=mR(HR,oR.ElementStroke,1.5,1)
    local LR=gR("Frame",{
        Size=UDim2.new(1,0,0,44),
        BackgroundColor3=oR.Topbar,
        BackgroundTransparency=1,
        BorderSizePixel=0,
        ZIndex=3
    },HR)
    kR(LR,12)
    local NR=gR("TextLabel",{
        Size=UDim2.new(1,-80,1,0),
        Position=UDim2.new(0,46,0,0),
        BackgroundTransparency=1,
        Text="Join our Discord!",
        TextColor3=oR.TextColor,
        Font=Enum.Font.GothamBold,
        TextSize=16,
        TextTransparency=1,
        TextXAlignment=Enum.TextXAlignment.Left,
        ZIndex=4
    },LR)
    local PR=gR("TextLabel",{
        Size=UDim2.new(1,-28,0,70),
        Position=UDim2.new(0,14,0,54),
        BackgroundTransparency=1,
        Text="Join the Discord server to see updates in real time!",
        TextColor3=oR.TextColor,
        Font=Enum.Font.Gotham,
        TextSize=13,
        TextWrapped=true,
        TextTransparency=1,
        TextXAlignment=Enum.TextXAlignment.Center,
        TextYAlignment=Enum.TextYAlignment.Center,
        ZIndex=4
    },HR)
    local jR=gR("Frame",{
        Size=UDim2.new(1,-28,0,40),
        Position=UDim2.new(0,14,1,-54),
        BackgroundTransparency=1,
        ZIndex=3
    },HR)
    gR("UIListLayout",{
        FillDirection=Enum.FillDirection.Horizontal,
        Padding=UDim.new(0,10),
        HorizontalAlignment=Enum.HorizontalAlignment.Center
    },jR)
    local AR=gR("TextButton",{
        Size=UDim2.new(0.5,-5,1,0),
        BackgroundColor3=oR.TabBackgroundSelected,
        Text="Copy Link",
        TextColor3=oR.Background,
        Font=Enum.Font.GothamBold,
        TextSize=13,
        AutoButtonColor=false,
        BorderSizePixel=0,
        ZIndex=4
    },jR)
    kR(AR,6)
    mR(AR,oR.TabBackgroundHoverBright,1,0.3)
    local CR=gR("TextButton",{
        Size=UDim2.new(0.5,-5,1,0),
        BackgroundColor3=oR.ElementBackground,
        Text="No thanks",
        TextColor3=oR.TextColor,
        Font=Enum.Font.GothamMedium,
        TextSize=13,
        AutoButtonColor=false,
        BorderSizePixel=0,
        ZIndex=4
    },jR)
    kR(CR,6)
    mR(CR,oR.ElementStroke,1,0)
    local function DR()
        OR:Create(HR,TweenInfo.new(0.3),{
            Size=UDim2.fromOffset(0,0),
            BackgroundTransparency=1
        }):Play()
        OR:Create(FR,TweenInfo.new(0.3),{
            BackgroundTransparency=1
        }):Play()
        OR:Create(JR,TweenInfo.new(0.3),{
            Transparency=1
        }):Play()
        task.delay(0.35,function()
            wR(xR)
        end)
    end
    AR.MouseButton1Click:Connect(function()
        pcall(function()
            if setclipboard then
                setclipboard(zR)
            end
        end)
        AR.Text="Copied!"
        task.delay(0.4,DR)
    end)
    CR.MouseButton1Click:Connect(DR)
    task.spawn(function()
        OR:Create(FR,TweenInfo.new(0.3),{
            BackgroundTransparency=0.5
        }):Play()
        OR:Create(HR,TweenInfo.new(0.4,Enum.EasingStyle.Back),{
            Size=UDim2.fromOffset(340,200),
            BackgroundTransparency=0
        }):Play()
        OR:Create(JR,TweenInfo.new(0.4),{
            Transparency=0
        }):Play()
        OR:Create(LR,TweenInfo.new(0.3),{
            BackgroundTransparency=0
        }):Play()
        OR:Create(NR,TweenInfo.new(0.3),{
            TextTransparency=0
        }):Play()
        OR:Create(PR,TweenInfo.new(0.3),{
            TextTransparency=0
        }):Play()
    end)
end
function fT:SetFpsCap(SR)
    if type(setfpscap)~="function"then
        return false
    end
    return(pcall(setfpscap,SR))
end
function fT:ServerHop()
    local WR,bS=pcall(function()
        return game:HttpGet("https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder=Asc&limit=100")
    end)
    if not WR then
        return false,"fetch failed"
    end
    local cS,gS=pcall(aS.JSONDecode,aS,bS)
    if not cS or not gS or not gS.data then
        return false,"invalid data"
    end
    local qS={}
    for _,mS in ipairs(gS.data)do
        if mS.id~=game.JobId and mS.playing<mS.maxPlayers then
            qS[#qS+1]=mS
        end
    end
    if#qS==0 then
        return false,"no servers"
    end
    local sS=qS[math.random(1,#qS)]
    vS:TeleportToPlaceInstance(game.PlaceId,sS.id,LS)
    return true
end
function fT:Rejoin()
    pcall(function()
        vS:TeleportToPlaceInstance(game.PlaceId,game.JobId,LS)
    end)
    return true
end
function fT:GetCharacter()
    return LS.Character
end
function fT:GetHumanoid()
    local DS=LS.Character
    return DS and DS:FindFirstChildOfClass"Humanoid"
end
function fT:GetRoot()
    local IS=LS.Character
    return IS and IS:FindFirstChild"HumanoidRootPart"
end
function fT:GetHead()
    local NS=LS.Character
    return NS and NS:FindFirstChild"Head"
end
function fT:IsAlive()
    local SS=self:GetHumanoid()
    return SS~=nil and SS.Health>0
end
function fT:Destroy()
    if self._activeWindow then
        pcall(function()
            self._activeWindow:Destroy()
        end)
    end
    for _,XS in ipairs(aT)do
        pcall(function()
            XS:Destroy()
        end)
    end
    for _,_T in ipairs(bT)do
        pcall(function()
            _T:Destroy()
        end)
    end
    table.clear(aT)
    table.clear(bT)
    cT()
end
_G.FluxUI=fT
return fT
