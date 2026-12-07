local FluxUI = {}
FluxUI.__index = FluxUI

local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService      = game:GetService("HttpService")
local CoreGui          = game:GetService("CoreGui")
local Stats            = game:GetService("Stats")
local Lighting         = game:GetService("Lighting")
local TeleportService  = game:GetService("TeleportService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui   = LocalPlayer:WaitForChild("PlayerGui")
local Heartbeat   = RunService.Heartbeat
local RenderStep  = RunService.RenderStepped

local HOVER_SOUND = "rbxassetid://76930511030201"
local CLICK_SOUND = "rbxassetid://87437544236708"

local function create(class, props, parent)
    local inst = Instance.new(class)
    for k, v in pairs(props) do inst[k] = v end
    if parent then inst.Parent = parent end
    return inst
end
local function corner(o, r)
    return create("UICorner", { CornerRadius = UDim.new(0, r) }, o)
end
local function stroke(o, color, thickness, transparency)
    return create("UIStroke", {
        Color = color, Thickness = thickness or 1, Transparency = transparency or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, o)
end
local function safeDestroy(i)
    if i and i.Parent then pcall(function() i:Destroy() end) end
end
local function hexToColor(h)
    h = tostring(h or ""):gsub("#", "")
    if #h ~= 6 then return Color3.new(1, 1, 1) end
    return Color3.fromRGB(
        tonumber(h:sub(1,2), 16) or 255,
        tonumber(h:sub(3,4), 16) or 255,
        tonumber(h:sub(5,6), 16) or 255)
end
local function colorToHex(c) return "#" .. c:ToHex() end

local CFG_FOLDER = "FluxUI"
local CFG_FILE   = CFG_FOLDER .. "/config.json"
local COLOR_FILE = CFG_FOLDER .. "/colors.json"
local SCHEMA     = 4

pcall(function()
    if makefolder and isfolder and not isfolder(CFG_FOLDER) then makefolder(CFG_FOLDER) end
end)

local function readJSON(path)
    local ok, data = pcall(function()
        if isfile and readfile and isfile(path) then return readfile(path) end
    end)
    if not ok or not data then return nil end
    local dok, dec = pcall(HttpService.JSONDecode, HttpService, data)
    return (dok and type(dec) == "table") and dec or nil
end
local function writeJSON(path, tbl)
    local ok, enc = pcall(HttpService.JSONEncode, HttpService, tbl)
    if ok then pcall(function() if writefile then writefile(path, enc) end end) end
end

local Config = { toggles = {}, sliders = {}, dropdowns = {}, inputs = {}, binds = {} }
local function loadConfig()
    local d = readJSON(CFG_FILE)
    if d and (d.__schema == nil or d.__schema == SCHEMA) then
        Config.toggles   = d.toggles   or {}
        Config.sliders   = d.sliders   or {}
        Config.dropdowns = d.dropdowns or {}
        Config.inputs    = d.inputs    or {}
        Config.binds     = d.binds     or {}
    end
end
local function saveConfigNow()
    Config.__schema = SCHEMA
    writeJSON(CFG_FILE, Config)
end
local saveQueued = false
local function queueSave()
    if saveQueued then return end
    saveQueued = true
    task.delay(0.5, function() saveQueued = false saveConfigNow() end)
end
local function setCfg(kind, key, value)
    if not key or key == "" then return end
    Config[kind][key] = value
    queueSave()
end
local function getCfg(kind, key, def)
    if not key then return def end
    local v = Config[kind][key]
    return v ~= nil and v or def
end
loadConfig()

local Colors = {
    ESPColor = "#FF0000", NameColor = "#FFFFFF", TracerColor = "#0000FF",
    SkeletonColor = "#FFFFFF", FOVColor = "#FF0000", BoxColor = "#00FF00",
    HealthBarColor = "#00FF00", DistanceColor = "#FFFFFF",
}
do
    local d = readJSON(COLOR_FILE)
    if d then for k, v in pairs(d) do if Colors[k] then Colors[k] = v end end end
end
local ColorCache = {}
function FluxUI:GetColor(k)
    if ColorCache[k] == nil then ColorCache[k] = hexToColor(Colors[k]) end
    return ColorCache[k]
end
function FluxUI:SetColor(k, hex)
    if not Colors[k] then return end
    Colors[k] = hex
    ColorCache[k] = nil
    writeJSON(COLOR_FILE, Colors)
end

local function c(r,g,b) return Color3.fromRGB(r,g,b) end

local THEMES = {
    Amethyst = {
        Background = c(30,20,40), Panel = c(46,31,64), Topbar = c(40,25,50),
        TabBackground = c(60,40,80), TabBackgroundSelected = c(180,140,200),
        TabBackgroundBright = c(95,70,125), TabBackgroundHoverBright = c(130,100,165),
        TabTextColor = c(230,230,240), SelectedTabTextColor = c(50,20,50),
        ElementBackground = c(45,30,60), ElementBackgroundHover = c(50,35,70),
        ElementStroke = c(70,50,85),
        ToggleBackground = c(45,30,55), ToggleEnabled = c(120,60,150), ToggleDisabled = c(94,47,117),
        ToggleEnabledStroke = c(140,80,170), ToggleDisabledStroke = c(124,71,150),
        ToggleEnabledOuter = c(90,40,120), ToggleDisabledOuter = c(80,50,110),
        TextColor = c(240,240,240), SectionText = c(180,140,200),
        InputBackground = c(35,25,50), InputStroke = c(80,50,110), Placeholder = c(170,150,200),
        DropdownSelected = c(50,35,70), DropdownUnselected = c(35,25,50),
        SliderTrack = c(25,15,35), SliderFill = c(130,70,170),
        SliderKnob = c(220,190,245), SliderKnobStroke = c(180,120,220),
    },
    Midnight = {
        Background = c(14,18,30), Panel = c(24,32,50), Topbar = c(20,26,42),
        TabBackground = c(30,42,66), TabBackgroundSelected = c(120,170,230),
        TabBackgroundBright = c(46,62,94), TabBackgroundHoverBright = c(70,90,130),
        TabTextColor = c(220,230,245), SelectedTabTextColor = c(14,20,34),
        ElementBackground = c(24,32,50), ElementBackgroundHover = c(30,40,62),
        ElementStroke = c(50,66,94),
        ToggleBackground = c(24,30,46), ToggleEnabled = c(60,110,180), ToggleDisabled = c(50,70,110),
        ToggleEnabledStroke = c(90,140,210), ToggleDisabledStroke = c(70,90,130),
        ToggleEnabledOuter = c(40,80,130), ToggleDisabledOuter = c(40,56,84),
        TextColor = c(235,240,250), SectionText = c(140,170,220),
        InputBackground = c(18,24,38), InputStroke = c(54,70,100), Placeholder = c(140,160,195),
        DropdownSelected = c(30,40,62), DropdownUnselected = c(22,30,46),
        SliderTrack = c(14,18,30), SliderFill = c(70,120,190),
        SliderKnob = c(180,210,245), SliderKnobStroke = c(120,160,220),
    },
    Cherry = {
        Background = c(40,14,22), Panel = c(58,22,34), Topbar = c(52,20,30),
        TabBackground = c(78,28,42), TabBackgroundSelected = c(240,140,165),
        TabBackgroundBright = c(118,44,62), TabBackgroundHoverBright = c(160,64,88),
        TabTextColor = c(250,225,230), SelectedTabTextColor = c(60,16,26),
        ElementBackground = c(58,22,34), ElementBackgroundHover = c(68,28,42),
        ElementStroke = c(94,40,56),
        ToggleBackground = c(56,20,30), ToggleEnabled = c(170,50,80), ToggleDisabled = c(120,40,60),
        ToggleEnabledStroke = c(200,80,110), ToggleDisabledStroke = c(150,60,85),
        ToggleEnabledOuter = c(120,34,54), ToggleDisabledOuter = c(90,34,48),
        TextColor = c(250,240,242), SectionText = c(220,140,165),
        InputBackground = c(44,16,26), InputStroke = c(104,44,60), Placeholder = c(200,150,165),
        DropdownSelected = c(68,28,42), DropdownUnselected = c(44,18,28),
        SliderTrack = c(30,10,18), SliderFill = c(180,60,90),
        SliderKnob = c(250,200,210), SliderKnobStroke = c(210,120,145),
    },
    Mono = {
        Background = c(22,22,24), Panel = c(36,36,40), Topbar = c(32,32,36),
        TabBackground = c(46,46,52), TabBackgroundSelected = c(210,210,215),
        TabBackgroundBright = c(72,72,80), TabBackgroundHoverBright = c(100,100,110),
        TabTextColor = c(230,230,235), SelectedTabTextColor = c(24,24,26),
        ElementBackground = c(36,36,40), ElementBackgroundHover = c(44,44,50),
        ElementStroke = c(64,64,72),
        ToggleBackground = c(36,36,40), ToggleEnabled = c(120,120,128), ToggleDisabled = c(80,80,86),
        ToggleEnabledStroke = c(160,160,168), ToggleDisabledStroke = c(110,110,118),
        ToggleEnabledOuter = c(90,90,96), ToggleDisabledOuter = c(70,70,76),
        TextColor = c(240,240,242), SectionText = c(180,180,188),
        InputBackground = c(28,28,32), InputStroke = c(78,78,86), Placeholder = c(150,150,158),
        DropdownSelected = c(44,44,50), DropdownUnselected = c(32,32,36),
        SliderTrack = c(18,18,20), SliderFill = c(130,130,140),
        SliderKnob = c(230,230,235), SliderKnobStroke = c(170,170,180),
    },
}

local C = {}
local ThemeName = "Amethyst"
local ThemeReg  = {}

local function applyThemeTable(t) for k, v in pairs(t) do C[k] = v end end
local function ThemeBind(inst, prop, role)
    if inst and prop and role then ThemeReg[#ThemeReg+1] = { inst = inst, prop = prop, role = role } end
    return inst
end
local function ThemeRefresh()
    local t = THEMES[ThemeName]
    if not t then return end
    local kept = {}
    for _, e in ipairs(ThemeReg) do
        if e.inst and e.inst.Parent then
            local col = t[e.role]
            if col then pcall(function() e.inst[e.prop] = col end) end
            kept[#kept+1] = e
        end
    end
    ThemeReg = kept
    if FluxUI._activeWindow and FluxUI._activeWindow._applyTheme then
        pcall(FluxUI._activeWindow._applyTheme, t)
    end
end
function FluxUI:SetTheme(n)
    if not THEMES[n] then return false end
    ThemeName = n
    applyThemeTable(THEMES[n])
    ThemeRefresh()
    setCfg("dropdowns", "ActiveTheme", n)
    return true
end
function FluxUI:GetTheme() return ThemeName end
function FluxUI:ListThemes() local t = {} for k in pairs(THEMES) do t[#t+1] = k end return t end
do
    local saved = getCfg("dropdowns", "ActiveTheme", "Amethyst")
    ThemeName = THEMES[saved] and saved or "Amethyst"
    applyThemeTable(THEMES[ThemeName])
end

local HoverPool, ClickPool, HoverIdx, ClickIdx = {}, {}, 0, 0
local function buildSoundPools(parent)
    table.clear(HoverPool); table.clear(ClickPool)
    for _ = 1, 4 do
        HoverPool[#HoverPool+1] = create("Sound", { SoundId = HOVER_SOUND, Volume = 0.35 }, parent)
        ClickPool[#ClickPool+1] = create("Sound", { SoundId = CLICK_SOUND, Volume = 0.5 }, parent)
    end
end
local function playHover()
    if #HoverPool == 0 then return end
    HoverIdx = (HoverIdx % #HoverPool) + 1
    local s = HoverPool[HoverIdx]
    if s and s.Parent then s.TimePosition = 0 s:Play() end
end
local function playClick()
    if #ClickPool == 0 then return end
    ClickIdx = (ClickIdx % #ClickPool) + 1
    local s = ClickPool[ClickIdx]
    if s and s.Parent then s.TimePosition = 0 s:Play() end
end

local ELEMENTS = {}

function ELEMENTS.section(parent, text)
    local f = create("Frame", { Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1 }, parent)
    local l = create("TextLabel", {
        Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = text,
        TextColor3 = C.SectionText, Font = Enum.Font.GothamBold, TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, f)
    ThemeBind(l, "TextColor3", "SectionText")
    local line = create("Frame", {
        Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1),
        BackgroundColor3 = C.SectionText, BackgroundTransparency = 0.7, BorderSizePixel = 0,
    }, f)
    ThemeBind(line, "BackgroundColor3", "SectionText")
    return f
end

function ELEMENTS.label(parent, text)
    local f = create("Frame", {
        Size = UDim2.new(1, 0, 0, 22), BackgroundColor3 = C.InputBackground, BorderSizePixel = 0,
    }, parent)
    corner(f, 5); ThemeBind(f, "BackgroundColor3", "InputBackground")
    local l = create("TextLabel", {
        Size = UDim2.new(1, -14, 1, 0), Position = UDim2.new(0, 7, 0, 0), BackgroundTransparency = 1,
        Text = text, TextColor3 = C.TextColor, Font = Enum.Font.Gotham, TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
    }, f)
    ThemeBind(l, "TextColor3", "TextColor")
    return { frame = f, set = function(t) if l.Parent then l.Text = t end end }
end

function ELEMENTS.paragraph(parent, opts)
    local title = opts.Title or ""
    local body = opts.Content or ""
    local f = create("Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = C.ElementBackground, BorderSizePixel = 0,
    }, parent)
    corner(f, 6); stroke(f, C.ElementStroke, 1, 0)
    create("UIPadding", {
        PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8),
        PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12),
    }, f)
    create("UIListLayout", {
        Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder,
    }, f)
    ThemeBind(f, "BackgroundColor3", "ElementBackground")
    if title ~= "" then
        local t = create("TextLabel", {
            Size = UDim2.new(1, 0, 0, 16), LayoutOrder = 1, BackgroundTransparency = 1,
            Text = title, TextColor3 = C.TextColor, Font = Enum.Font.GothamBold,
            TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
        }, f)
        ThemeBind(t, "TextColor3", "TextColor")
    end
    local d = create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = 2, BackgroundTransparency = 1, Text = body,
        TextColor3 = C.Placeholder, Font = Enum.Font.Gotham, TextSize = 12,
        TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
    }, f)
    ThemeBind(d, "TextColor3", "Placeholder")
    return {
        frame = f,
        set = function(b) if d.Parent then d.Text = b end end,
    }
end

function ELEMENTS.button(parent, opts, notify)
    local b = create("TextButton", {
        Size = UDim2.new(1, 0, 0, 32), BackgroundColor3 = C.ElementBackground,
        Text = opts.Name or "Button", TextColor3 = C.TextColor,
        Font = Enum.Font.GothamMedium, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd,
        AutoButtonColor = false, BorderSizePixel = 0,
    }, parent)
    corner(b, 6); stroke(b, C.ElementStroke, 1, 0)
    ThemeBind(b, "BackgroundColor3", "ElementBackground")
    ThemeBind(b, "TextColor3", "TextColor")

    b.MouseEnter:Connect(function()
        playHover()
        TweenService:Create(b, TweenInfo.new(0.2), { BackgroundColor3 = C.ElementBackgroundHover }):Play()
    end)
    b.MouseLeave:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.2), { BackgroundColor3 = C.ElementBackground }):Play()
    end)
    b.MouseButton1Click:Connect(function()
        playClick()
        if opts.Callback then
            local ok, err = pcall(opts.Callback)
            if not ok and notify then notify("Error", tostring(err), 3) end
        end
    end)
    return b
end

function ELEMENTS.toggle(parent, opts, notify)
    local key = opts.ConfigKey or opts.Name
    local saved = getCfg("toggles", key, nil)
    local on = saved ~= nil and saved == true or opts.Default == true

    local frame = create("TextButton", {
        Size = UDim2.new(1, 0, 0, 42), BackgroundColor3 = C.ElementBackground,
        BorderSizePixel = 0, Text = "", AutoButtonColor = false,
    }, parent)
    corner(frame, 6); stroke(frame, C.ElementStroke, 1, 0)
    ThemeBind(frame, "BackgroundColor3", "ElementBackground")

    local label = create("TextLabel", {
        Size = UDim2.new(1, -80, 1, 0), Position = UDim2.new(0, 14, 0, 0),
        BackgroundTransparency = 1, Text = opts.Name, TextColor3 = C.TextColor,
        Font = Enum.Font.Gotham, TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 2,
    }, frame)
    ThemeBind(label, "TextColor3", "TextColor")

    local track = create("Frame", {
        Size = UDim2.new(0, 40, 0, 20), Position = UDim2.new(1, -54, 0.5, -10),
        BackgroundColor3 = C.ToggleBackground, BorderSizePixel = 0, ZIndex = 2,
    }, frame)
    corner(track, 10); stroke(track, C.ToggleDisabledOuter, 1, 0)
    ThemeBind(track, "BackgroundColor3", "ToggleBackground")

    local knob = create("Frame", {
        Size = UDim2.new(0, 16, 0, 16), Position = UDim2.new(0, 2, 0.5, -8),
        BackgroundColor3 = C.ToggleDisabled, BorderSizePixel = 0, ZIndex = 3,
    }, track)
    corner(knob, 8); stroke(knob, C.ToggleDisabledStroke, 1, 0)
    ThemeBind(knob, "BackgroundColor3", "ToggleDisabled")

    local trackStroke = track:FindFirstChildOfClass("UIStroke")
    local knobStroke = knob:FindFirstChildOfClass("UIStroke")

    local function render(animate)
        local ti = TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
        local function ap(inst, goal)
            if animate then TweenService:Create(inst, ti, goal):Play()
            else for p, v in pairs(goal) do inst[p] = v end end
        end
        if on then
            ap(knob, { Position = UDim2.new(1, -18, 0.5, -8), BackgroundColor3 = C.ToggleEnabled })
            ap(knobStroke, { Color = C.ToggleEnabledStroke })
            ap(trackStroke, { Color = C.ToggleEnabledOuter })
        else
            ap(knob, { Position = UDim2.new(0, 2, 0.5, -8), BackgroundColor3 = C.ToggleDisabled })
            ap(knobStroke, { Color = C.ToggleDisabledStroke })
            ap(trackStroke, { Color = C.ToggleDisabledOuter })
        end
    end
    render(false)

    frame.MouseEnter:Connect(function()
        playHover()
        TweenService:Create(frame, TweenInfo.new(0.2), { BackgroundColor3 = C.ElementBackgroundHover }):Play()
    end)
    frame.MouseLeave:Connect(function()
        TweenService:Create(frame, TweenInfo.new(0.2), { BackgroundColor3 = C.ElementBackground }):Play()
    end)
    frame.MouseButton1Click:Connect(function()
        playClick()
        on = not on
        setCfg("toggles", key, on)
        render(true)
        if opts.Callback then
            local ok, err = pcall(opts.Callback, on)
            if not ok and notify then notify("Error", tostring(err), 3) end
        end
    end)

    if saved ~= nil and opts.Callback then
        task.delay(0, function() pcall(opts.Callback, on) end)
    end

    return {
        frame = frame,
        set = function(v) on = v == true setCfg("toggles", key, on) render(true)
            if opts.Callback then pcall(opts.Callback, on) end end,
        get = function() return on end,
    }
end

function ELEMENTS.slider(parent, opts, notify)
    local minV  = opts.Min or 0
    local maxV  = opts.Max or 100
    local inc   = opts.Increment or 1
    local key   = opts.ConfigKey or opts.Name
    local saved = getCfg("sliders", key, nil)
    local value = saved or opts.Default or minV

    local frame = create("Frame", {
        Size = UDim2.new(1, 0, 0, 58), BackgroundColor3 = C.ElementBackground, BorderSizePixel = 0,
    }, parent)
    corner(frame, 6)
    local frameStroke = stroke(frame, C.ElementStroke, 1, 0)
    ThemeBind(frame, "BackgroundColor3", "ElementBackground")

    frame.MouseEnter:Connect(function()
        playHover()
        TweenService:Create(frame, TweenInfo.new(0.2), { BackgroundColor3 = C.ElementBackgroundHover }):Play()
        TweenService:Create(frameStroke, TweenInfo.new(0.2), { Color = C.SliderFill }):Play()
    end)
    frame.MouseLeave:Connect(function()
        TweenService:Create(frame, TweenInfo.new(0.2), { BackgroundColor3 = C.ElementBackground }):Play()
        TweenService:Create(frameStroke, TweenInfo.new(0.2), { Color = C.ElementStroke }):Play()
    end)

    local label = create("TextLabel", {
        Size = UDim2.new(1, -130, 0, 20), Position = UDim2.new(0, 14, 0, 4),
        BackgroundTransparency = 1, Text = opts.Name, TextColor3 = C.TextColor,
        Font = Enum.Font.GothamMedium, TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
    }, frame)
    ThemeBind(label, "TextColor3", "TextColor")

    local valueBox = create("Frame", {
        Size = UDim2.new(0, 108, 0, 22), Position = UDim2.new(1, -122, 0, 4),
        BackgroundColor3 = C.InputBackground, BorderSizePixel = 0,
    }, frame)
    corner(valueBox, 5)
    local valueBoxStroke = stroke(valueBox, C.InputStroke, 1, 0)
    ThemeBind(valueBox, "BackgroundColor3", "InputBackground")

    local valueLabel = create("TextLabel", {
        Size = UDim2.new(1, -8, 1, 0), Position = UDim2.new(0, 4, 0, 0),
        BackgroundTransparency = 1, Text = "", TextColor3 = C.TextColor,
        Font = Enum.Font.GothamBold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Center,
    }, valueBox)
    ThemeBind(valueLabel, "TextColor3", "TextColor")

    local track = create("Frame", {
        Size = UDim2.new(1, -28, 0, 8), Position = UDim2.new(0, 14, 1, -18),
        BackgroundColor3 = C.SliderTrack, BorderSizePixel = 0,
    }, frame)
    corner(track, 4); ThemeBind(track, "BackgroundColor3", "SliderTrack")

    local fill = create("Frame", {
        Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = C.SliderFill, BorderSizePixel = 0,
    }, track)
    corner(fill, 4); ThemeBind(fill, "BackgroundColor3", "SliderFill")
    create("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, C.ToggleEnabledStroke),
            ColorSequenceKeypoint.new(1, C.SliderKnob),
        }),
    }, fill)

    local knob = create("Frame", {
        Size = UDim2.new(0, 14, 0, 14), AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0), BackgroundColor3 = C.SliderKnob,
        BorderSizePixel = 0, ZIndex = 4,
    }, track)
    corner(knob, 7)
    local knobStroke = stroke(knob, C.SliderKnobStroke, 1.5, 0)
    ThemeBind(knob, "BackgroundColor3", "SliderKnob")

    local hit = create("TextButton", {
        Size = UDim2.new(1, 0, 0, 26), Position = UDim2.new(0, 0, 0.5, -13),
        BackgroundTransparency = 1, Text = "",
    }, track)

    local function fmt(v)
        local s
        if inc >= 1 then s = tostring(math.floor(v + 0.5))
        elseif inc >= 0.1 then s = string.format("%.1f", v)
        elseif inc >= 0.01 then s = string.format("%.2f", v)
        else s = string.format("%.3f", v) end
        return s .. (opts.Suffix and (" " .. opts.Suffix) or "")
    end

    local function apply(newV, fire, save)
        value = math.clamp(newV, minV, maxV)
        if inc > 0 then
            value = math.clamp(math.floor(value / inc + 0.5) * inc, minV, maxV)
        end
        local range = maxV - minV
        local alpha = range > 0 and math.clamp((value - minV) / range, 0, 1) or 0
        fill.Size = UDim2.new(alpha, 0, 1, 0)
        knob.Position = UDim2.new(alpha, 0, 0.5, 0)
        valueLabel.Text = fmt(value)
        if save then setCfg("sliders", key, value) end
        if fire and opts.Callback then
            local ok, err = pcall(opts.Callback, value)
            if not ok and notify then notify("Error", tostring(err), 3) end
        end
    end

    local function updateFromX(mx)
        if not track.Parent then return end
        local w = track.AbsoluteSize.X
        if w <= 0 then return end
        local a = math.clamp((mx - track.AbsolutePosition.X) / w, 0, 1)
        apply(minV + a * (maxV - minV), true, true)
    end

    hit.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            playClick()
            updateFromX(input.Position.X)
            FluxUI._activeSlider = {
                update = updateFromX,
                endDrag = function()
                    TweenService:Create(knob, TweenInfo.new(0.15), { Size = UDim2.new(0, 14, 0, 14) }):Play()
                    TweenService:Create(knobStroke, TweenInfo.new(0.15), { Color = C.SliderKnobStroke, Thickness = 1.5 }):Play()
                    TweenService:Create(valueBoxStroke, TweenInfo.new(0.15), { Color = C.InputStroke }):Play()
                end,
            }
            TweenService:Create(knob, TweenInfo.new(0.15), { Size = UDim2.new(0, 18, 0, 18) }):Play()
            TweenService:Create(knobStroke, TweenInfo.new(0.15), {
                Color = Color3.fromRGB(220, 170, 255), Thickness = 2,
            }):Play()
            TweenService:Create(valueBoxStroke, TweenInfo.new(0.15), { Color = C.SliderKnob }):Play()
        end
    end)
    hit.MouseEnter:Connect(function()
        if not FluxUI._activeSlider then
            TweenService:Create(knob, TweenInfo.new(0.15), { Size = UDim2.new(0, 17, 0, 17) }):Play()
        end
    end)
    hit.MouseLeave:Connect(function()
        if not FluxUI._activeSlider then
            TweenService:Create(knob, TweenInfo.new(0.15), { Size = UDim2.new(0, 14, 0, 14) }):Play()
        end
    end)

    apply(value, false, false)
    if saved ~= nil and opts.Callback then
        task.delay(0, function() pcall(opts.Callback, value) end)
    end
    return {
        set = function(v) apply(v, true, true) end,
        get = function() return value end,
    }
end

function ELEMENTS.input(parent, opts, notify)
    local key = opts.ConfigKey or opts.Name
    local saved = getCfg("inputs", key, nil)
    local frame = create("Frame", {
        Size = UDim2.new(1, 0, 0, 46), BackgroundColor3 = C.ElementBackground, BorderSizePixel = 0,
    }, parent)
    corner(frame, 6); stroke(frame, C.ElementStroke, 1, 0)
    ThemeBind(frame, "BackgroundColor3", "ElementBackground")

    local label = create("TextLabel", {
        Size = UDim2.new(1, -20, 0, 16), Position = UDim2.new(0, 12, 0, 3),
        BackgroundTransparency = 1, Text = opts.Name, TextColor3 = C.TextColor,
        Font = Enum.Font.Gotham, TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
    }, frame)
    ThemeBind(label, "TextColor3", "TextColor")

    local box = create("TextBox", {
        Size = UDim2.new(1, -20, 0, 22), Position = UDim2.new(0, 10, 0, 21),
        BackgroundColor3 = C.InputBackground, BorderSizePixel = 0,
        Text = saved or opts.Default or "", PlaceholderText = opts.Placeholder or "",
        PlaceholderColor3 = C.Placeholder, TextColor3 = C.TextColor,
        Font = Enum.Font.Gotham, TextSize = 12, ClearTextOnFocus = false,
    }, frame)
    corner(box, 5); stroke(box, C.InputStroke, 1, 0)
    ThemeBind(box, "BackgroundColor3", "InputBackground")
    ThemeBind(box, "TextColor3", "TextColor")
    ThemeBind(box, "PlaceholderColor3", "Placeholder")

    box.FocusLost:Connect(function()
        setCfg("inputs", key, box.Text)
        if opts.Callback then
            local ok, err = pcall(opts.Callback, box.Text)
            if not ok and notify then notify("Error", tostring(err), 3) end
        end
    end)
    if saved ~= nil and opts.Callback then
        task.delay(0, function() pcall(opts.Callback, saved) end)
    end

    return {
        frame = frame,
        set = function(v)
            if box.Parent then box.Text = tostring(v) setCfg("inputs", key, box.Text) end
        end,
        get = function() return box.Text end,
        clear = function()
            if box.Parent then box.Text = "" setCfg("inputs", key, "") end
        end,
    }
end

function ELEMENTS.dropdown(parent, opts, notify)
    local key = opts.ConfigKey or opts.Name
    local saved = getCfg("dropdowns", key, nil)
    local current = saved or opts.Default or (opts.Options and opts.Options[1]) or ""

    local frame = create("Frame", {
        Size = UDim2.new(1, 0, 0, 42), BackgroundColor3 = C.ElementBackground,
        BorderSizePixel = 0, ClipsDescendants = true,
    }, parent)
    corner(frame, 6); stroke(frame, C.ElementStroke, 1, 0)
    ThemeBind(frame, "BackgroundColor3", "ElementBackground")

    local label = create("TextLabel", {
        Size = UDim2.new(0.5, -10, 0, 42), Position = UDim2.new(0, 12, 0, 0),
        BackgroundTransparency = 1, Text = opts.Name, TextColor3 = C.TextColor,
        Font = Enum.Font.Gotham, TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center,
        ZIndex = 2, TextTruncate = Enum.TextTruncate.AtEnd,
    }, frame)
    ThemeBind(label, "TextColor3", "TextColor")

    local btn = create("TextButton", {
        Size = UDim2.new(0.5, -22, 0, 28), Position = UDim2.new(0.5, 10, 0, 7),
        BackgroundColor3 = C.InputBackground, Text = current, TextColor3 = C.TextColor,
        Font = Enum.Font.Gotham, TextSize = 12, AutoButtonColor = false,
        BorderSizePixel = 0, ZIndex = 2, TextTruncate = Enum.TextTruncate.AtEnd,
    }, frame)
    corner(btn, 5); stroke(btn, C.InputStroke, 1, 0)
    ThemeBind(btn, "BackgroundColor3", "InputBackground")
    ThemeBind(btn, "TextColor3", "TextColor")

    local list = create("Frame", {
        Size = UDim2.new(1, -20, 0, 0), Position = UDim2.new(0, 10, 0, 44),
        BackgroundColor3 = C.DropdownUnselected, BorderSizePixel = 0, Visible = false, ZIndex = 3,
    }, frame)
    corner(list, 5); stroke(list, C.ElementStroke, 1, 0)
    ThemeBind(list, "BackgroundColor3", "DropdownUnselected")

    create("UIListLayout", {
        Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder,
    }, list)
    create("UIPadding", {
        PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4),
        PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4),
    }, list)

    local n = #opts.Options
    local listHeight = n > 0 and ((n * 22) + ((n - 1) * 2) + 8) or 0
    local open = false
    local self_ref
    local function closeSelf()
        if not open then return end
        open = false
        if FluxUI._activeDropdown == self_ref then FluxUI._activeDropdown = nil end
        TweenService:Create(list, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
            { Size = UDim2.new(1, -20, 0, 0) }):Play()
        TweenService:Create(frame, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
            { Size = UDim2.new(1, 0, 0, 42) }):Play()
        task.delay(0.2, function() if not open and list.Parent then list.Visible = false end end)
    end
    self_ref = closeSelf
    local function openSelf()
        open = true
        if FluxUI._activeDropdown and FluxUI._activeDropdown ~= self_ref then
            pcall(FluxUI._activeDropdown)
        end
        FluxUI._activeDropdown = self_ref
        list.Visible = true
        TweenService:Create(list, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
            { Size = UDim2.new(1, -20, 0, listHeight) }):Play()
        TweenService:Create(frame, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
            { Size = UDim2.new(1, 0, 0, 42 + listHeight + 6) }):Play()
    end

    btn.MouseButton1Click:Connect(function()
        playClick()
        if open then closeSelf() else openSelf() end
    end)

    for i, opt in ipairs(opts.Options) do
        local ob = create("TextButton", {
            Size = UDim2.new(1, 0, 0, 22), LayoutOrder = i, BackgroundColor3 = C.DropdownUnselected,
            Text = opt, TextColor3 = C.TextColor, Font = Enum.Font.Gotham, TextSize = 12,
            AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 3,
        }, list)
        corner(ob, 4)
        ThemeBind(ob, "BackgroundColor3", "DropdownUnselected")
        ThemeBind(ob, "TextColor3", "TextColor")
        ob.MouseEnter:Connect(function()
            playHover()
            TweenService:Create(ob, TweenInfo.new(0.15), { BackgroundColor3 = C.DropdownSelected }):Play()
        end)
        ob.MouseLeave:Connect(function()
            TweenService:Create(ob, TweenInfo.new(0.15), { BackgroundColor3 = C.DropdownUnselected }):Play()
        end)
        ob.MouseButton1Click:Connect(function()
            playClick()
            current = opt
            btn.Text = opt
            setCfg("dropdowns", key, opt)
            closeSelf()
            if opts.Callback then
                local ok, err = pcall(opts.Callback, opt)
                if not ok and notify then notify("Error", tostring(err), 3) end
            end
        end)
    end

    if saved and opts.Callback then
        task.delay(0, function() pcall(opts.Callback, saved) end)
    end

    return {
        set = function(v)
            current = v btn.Text = v setCfg("dropdowns", key, v)
            if opts.Callback then pcall(opts.Callback, v) end
        end,
        get = function() return current end,
    }
end

function ELEMENTS.keybind(parent, opts, notify)
    local key = opts.ConfigKey or opts.Name
    local saved = getCfg("binds", key, nil)
    local defaultKey = opts.Default or Enum.KeyCode.Unknown
    local current = saved and Enum.KeyCode[saved] or defaultKey
    local listening = false
    local conn = nil

    local frame = create("Frame", {
        Size = UDim2.new(1, 0, 0, 42), BackgroundColor3 = C.ElementBackground, BorderSizePixel = 0,
    }, parent)
    corner(frame, 6); stroke(frame, C.ElementStroke, 1, 0)
    ThemeBind(frame, "BackgroundColor3", "ElementBackground")

    local label = create("TextLabel", {
        Size = UDim2.new(1, -110, 1, 0), Position = UDim2.new(0, 14, 0, 0),
        BackgroundTransparency = 1, Text = opts.Name, TextColor3 = C.TextColor,
        Font = Enum.Font.Gotham, TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
    }, frame)
    ThemeBind(label, "TextColor3", "TextColor")

    local btn = create("TextButton", {
        Size = UDim2.new(0, 82, 0, 26), Position = UDim2.new(1, -96, 0.5, -13),
        BackgroundColor3 = C.InputBackground, Text = current.Name,
        TextColor3 = C.TextColor, Font = Enum.Font.GothamBold, TextSize = 12,
        AutoButtonColor = false, BorderSizePixel = 0,
    }, frame)
    corner(btn, 5)
    local btnStroke = stroke(btn, C.InputStroke, 1, 0)
    ThemeBind(btn, "BackgroundColor3", "InputBackground")
    ThemeBind(btn, "TextColor3", "TextColor")

    local function stopListening()
        listening = false
        btn.Text = current.Name
        TweenService:Create(btnStroke, TweenInfo.new(0.2), { Color = C.InputStroke }):Play()
        TweenService:Create(btn, TweenInfo.new(0.2), { BackgroundColor3 = C.InputBackground }):Play()
        if conn then conn:Disconnect() conn = nil end
    end

    local function startListening()
        listening = true
        btn.Text = "Press..."
        TweenService:Create(btnStroke, TweenInfo.new(0.2), { Color = C.SliderKnob }):Play()
        TweenService:Create(btn, TweenInfo.new(0.2), { BackgroundColor3 = C.ElementBackgroundHover }):Play()
        conn = UserInputService.InputBegan:Connect(function(input, gp)
            if gp then return end
            if input.UserInputType == Enum.UserInputType.Keyboard then
                if input.KeyCode == Enum.KeyCode.Escape then
                    stopListening()
                else
                    current = input.KeyCode
                    setCfg("binds", key, input.KeyCode.Name)
                    stopListening()
                    if opts.Callback then
                        local ok, err = pcall(opts.Callback, input.KeyCode)
                        if not ok and notify then notify("Error", tostring(err), 3) end
                    end
                end
            end
        end)
    end

    btn.MouseButton1Click:Connect(function()
        playClick()
        if listening then stopListening() else startListening() end
    end)
    btn.MouseEnter:Connect(playHover)

    local bindConn = UserInputService.InputBegan:Connect(function(input, gp)
        if gp or listening then return end
        if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == current then
            if opts.OnPressed then pcall(opts.OnPressed) end
        end
    end)
    local bindEndConn = UserInputService.InputEnded:Connect(function(input, gp)
        if gp or listening then return end
        if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == current then
            if opts.OnReleased then pcall(opts.OnReleased) end
        end
    end)

    return {
        frame = frame,
        _cleanup = function()
            if conn then conn:Disconnect() end
            if bindConn then bindConn:Disconnect() end
            if bindEndConn then bindEndConn:Disconnect() end
        end,
        set = function(k)
            current = k or defaultKey
            setCfg("binds", key, current.Name)
            btn.Text = current.Name
        end,
        get = function() return current end,
        stopListening = stopListening,
    }
end

local function attachSafe(gui)
    local ok, _ = pcall(function()
        if type(syn) == "table" and type(syn.protect_gui) == "function" then
            syn.protect_gui(gui); gui.Parent = CoreGui; return true
        end
    end)
    if gui.Parent then return end
    pcall(function()
        if type(gethui) == "function" then
            local h = gethui()
            if h then gui.Parent = h end
        end
    end)
    if gui.Parent then return end
    pcall(function()
        if type(protect_gui) == "function" then protect_gui(gui); gui.Parent = CoreGui end
    end)
    if not gui.Parent then pcall(function() gui.Parent = CoreGui end) end
    if not gui.Parent then gui.Parent = PlayerGui end
end

local WINDOW_METHODS = {}
local TAB_METHODS    = {}

function FluxUI:CreateWindow(opts)
    opts = opts or {}
    if self._activeWindow then pcall(function() self._activeWindow:Destroy() end) end

    local name      = opts.Name or "FluxUI"
    local toggleKey = opts.ToggleKey or Enum.KeyCode.RightControl
    local showHud   = opts.ShowProfileHud ~= false
    local hudHeight = 220

    local conns    = {}
    local cleanups = {}
    local function track(c) if c then conns[#conns+1] = c end return c end
    local function onCleanup(fn) if fn then cleanups[#cleanups+1] = fn end end

    local hudGui = create("ScreenGui", {
        Name = name, ResetOnSpawn = false, IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 2147483646,
    })
    attachSafe(hudGui)
    buildSoundPools(hudGui)
    onCleanup(function() safeDestroy(hudGui) end)

    local container = create("Frame", {
        Name = "Container", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, -80),
        Size = UDim2.fromOffset(52, 52), BackgroundColor3 = C.Panel,
        BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 1,
    }, hudGui)
    create("UIGradient", {
        Rotation = 90,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(168, 156, 192)),
        }),
    }, container)
    local containerCorner = corner(container, 26)
    local containerStroke = stroke(container, C.ElementStroke, 1.5, 0.15)

    local iconHolder = create("CanvasGroup", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(20, 14), BackgroundTransparency = 1, ZIndex = 3,
    }, container)
    local iconScale = create("UIScale", { Scale = 1 }, iconHolder)
    for i, spec in ipairs({ {-6, 20}, {0, 14}, {6, 20} }) do
        local line = create("Frame", {
            Name = "Line" .. i, AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, spec[1]),
            Size = UDim2.fromOffset(spec[2], 2), BackgroundColor3 = C.TextColor, BorderSizePixel = 0,
        }, iconHolder)
        corner(line, 10)
    end

    local toggle = create("TextButton", {
        Name = "Toggle", Size = UDim2.new(1, 0, 0, 145), BackgroundTransparency = 1,
        Text = "", AutoButtonColor = false, Selectable = false, ZIndex = 10,
    }, container)

    local content = create("CanvasGroup", {
        Name = "Content", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
        GroupTransparency = 1, Visible = false, ZIndex = 3,
    }, container)

    local avatarHolder = create("Frame", {
        AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromOffset(18, 44),
        Size = UDim2.fromOffset(56, 56), BackgroundTransparency = 1,
    }, content)
    local avatarRing = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(56, 56), BackgroundColor3 = C.TabBackgroundSelected,
        BorderSizePixel = 0, ZIndex = 1,
    }, avatarHolder)
    corner(avatarRing, 28)
    local ringGrad = create("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, C.TabBackgroundSelected),
            ColorSequenceKeypoint.new(0.35, C.TabBackgroundBright),
            ColorSequenceKeypoint.new(0.6, C.Background),
            ColorSequenceKeypoint.new(1, C.TabBackgroundSelected),
        }),
    }, avatarRing)
    create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(50, 50), BackgroundColor3 = C.Background,
        BorderSizePixel = 0, ZIndex = 2,
    }, avatarHolder).Name = "Mask"
    do
        local mask = avatarHolder:FindFirstChild("Mask")
        if mask then corner(mask, 25) end
    end
    local avatar = create("ImageLabel", {
        Name = "Avatar", AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(46, 46),
        BackgroundColor3 = C.ElementBackground, BorderSizePixel = 0, ZIndex = 3,
        Image = "rbxthumb://type=AvatarHeadShot&id=" .. LocalPlayer.UserId .. "&w=150&h=150",
    }, avatarHolder)
    corner(avatar, 23)

    local tw = UDim2.new(1, -234, 0, 0)
    local greetLabel = create("TextLabel", {
        Position = UDim2.fromOffset(84, 20), Size = UDim2.new(tw.X.Scale, tw.X.Offset, 0, 14),
        BackgroundTransparency = 1, Text = "Welcome,", TextSize = 12,
        TextColor3 = C.Placeholder, Font = Enum.Font.GothamMedium, TextXAlignment = Enum.TextXAlignment.Left,
    }, content)
    ThemeBind(greetLabel, "TextColor3", "Placeholder")
    create("TextLabel", {
        Position = UDim2.fromOffset(84, 34), Size = UDim2.new(tw.X.Scale, tw.X.Offset, 0, 24),
        BackgroundTransparency = 1, Text = LocalPlayer.DisplayName, Font = Enum.Font.GothamBold,
        TextSize = 20, TextColor3 = C.TextColor, TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, content)
    create("TextLabel", {
        Position = UDim2.fromOffset(84, 58), Size = UDim2.new(tw.X.Scale, tw.X.Offset, 0, 14),
        BackgroundTransparency = 1, Text = "@" .. LocalPlayer.Name, TextSize = 11,
        TextColor3 = C.Placeholder, Font = Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
    }, content)
    local clockLabel = create("TextLabel", {
        AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -18, 0, 22),
        Size = UDim2.fromOffset(130, 26), BackgroundTransparency = 1, RichText = true,
        Text = "", Font = Enum.Font.GothamBold, TextSize = 24,
        TextColor3 = C.TabBackgroundSelected, TextXAlignment = Enum.TextXAlignment.Right,
    }, content)
    local dateLabel = create("TextLabel", {
        AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -18, 0, 50),
        Size = UDim2.fromOffset(130, 14), BackgroundTransparency = 1, Text = "",
        TextSize = 11, TextColor3 = C.Placeholder, Font = Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Right,
    }, content)
    create("Frame", {
        Position = UDim2.fromOffset(18, 86), Size = UDim2.new(1, -36, 0, 1),
        BackgroundColor3 = C.ElementStroke, BorderSizePixel = 0,
    }, content)

    local statsRow = create("Frame", {
        Position = UDim2.fromOffset(18, 98), Size = UDim2.new(1, -36, 0, 46),
        BackgroundTransparency = 1,
    }, content)
    create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 9),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, statsRow)

    local GREEN, YELLOW, RED = c(90,225,130), c(245,205,85), c(245,100,100)

    local function makeCard(order, title, color)
        local card = create("Frame", {
            LayoutOrder = order, Size = UDim2.new(1/3, -6, 1, 0),
            BackgroundColor3 = C.ElementBackground, BackgroundTransparency = 0.2, BorderSizePixel = 0,
        }, statsRow)
        corner(card, 10); stroke(card, C.ElementStroke, 1, 0.4)
        local dot = create("Frame", {
            AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromOffset(10, 13),
            Size = UDim2.fromOffset(6, 6), BackgroundColor3 = color, BorderSizePixel = 0,
        }, card)
        corner(dot, 3)
        local titleLbl = create("TextLabel", {
            Position = UDim2.fromOffset(21, 7), Size = UDim2.new(1, -28, 0, 12),
            BackgroundTransparency = 1, Text = title, TextColor3 = C.Placeholder,
            Font = Enum.Font.GothamBold, TextSize = 10,
        }, card)
        ThemeBind(titleLbl, "TextColor3", "Placeholder")
        local val = create("TextLabel", {
            Position = UDim2.fromOffset(10, 19), Size = UDim2.new(1, -20, 0, 16),
            BackgroundTransparency = 1, RichText = true, Text = "",
            TextColor3 = C.Placeholder, Font = Enum.Font.Gotham, TextSize = 14,
        }, card)
        local track = create("Frame", {
            AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 10, 1, -6),
            Size = UDim2.new(1, -20, 0, 3), BackgroundColor3 = C.ElementStroke,
            BackgroundTransparency = 0.35, BorderSizePixel = 0,
        }, track and nil or card)
        if track.Parent == card then corner(track, 2) end
        local fill = create("Frame", {
            Size = UDim2.fromScale(0, 1), BackgroundColor3 = color, BorderSizePixel = 0,
        }, track)
        corner(fill, 2)
        return { value = val, fill = fill, color = color, text = "", ratio = -1 }
    end

    local pingCard    = makeCard(1, "PING",    GREEN)
    local fpsCard     = makeCard(2, "FPS",     GREEN)
    local playersCard = makeCard(3, "PLAYERS", C.TabBackgroundSelected)

    local function setCard(card, txt, col, ratio)
        if card.text ~= txt then card.text = txt card.value.Text = txt end
        if card.color ~= col then
            card.color = col
            TweenService:Create(card.fill, TweenInfo.new(0.4), { BackgroundColor3 = col }):Play()
        end
        ratio = math.clamp(ratio, 0.04, 1)
        if math.abs(card.ratio - ratio) > 0.01 then
            card.ratio = ratio
            TweenService:Create(card.fill, TweenInfo.new(0.4), { Size = UDim2.fromScale(ratio, 1) }):Play()
        end
    end

    local frames, elapsed, fpsValue = 0, 0, 0
    local function refreshHud()
        local now = os.date("*t")
        clockLabel.Text = string.format("%02d:%02d", now.hour, now.min)
        dateLabel.Text = string.format("%s %d", os.date("%a, %b"), now.day)
        greetLabel.Text = now.hour < 5 and "Up late," or now.hour < 12 and "Good morning,"
            or now.hour < 18 and "Good afternoon," or "Good evening,"
        local ping = 0
        pcall(function()
            local n = Stats:FindFirstChild("Network")
            local s = n and n:FindFirstChild("ServerStatsItem")
            local i = s and s:FindFirstChild("Data Ping")
            if i then ping = math.floor(i:GetValue() + 0.5) end
        end)
        local pc = ping <= 80 and GREEN or ping <= 160 and YELLOW or RED
        setCard(pingCard,
            string.format('<font color="%s"><b>%d</b></font><font color="%s"> ms</font>',
                colorToHex(pc), ping, colorToHex(C.Placeholder)),
            pc, 1 - math.clamp(ping / 250, 0, 1))
        local fc = fpsValue >= 55 and GREEN or fpsValue >= 30 and YELLOW or RED
        setCard(fpsCard,
            string.format('<font color="%s"><b>%s</b></font>',
                colorToHex(fc), fpsValue > 0 and tostring(fpsValue) or "--"),
            fc, math.clamp(fpsValue / 60, 0, 1))
        local count = #Players:GetPlayers()
        local mx = math.max(Players.MaxPlayers, count, 1)
        setCard(playersCard,
            string.format('<font color="%s"><b>%d</b></font><font color="%s"> / %d</font>',
                colorToHex(C.TextColor), count, colorToHex(C.Placeholder), mx),
            C.TabBackgroundSelected, count / mx)
    end

    local tabStrip = create("Frame", {
        Name = "TabStrip", Position = UDim2.new(0, 14, 0, 152), Size = UDim2.new(1, -28, 0, 56),
        BackgroundTransparency = 1, ZIndex = 4,
    }, content)
    create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 5),
        SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }, tabStrip)

    local popupHolder = create("Frame", {
        Name = "PopupHolder", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, hudHeight + 20),
        Size = UDim2.fromOffset(360, 460), BackgroundTransparency = 1, Visible = false, ZIndex = 2,
    }, hudGui)

    local isOpen = false
    local hovering = false
    local activeTab = nil
    local tabs = {}

    local function expandedWidth()
        local avail = hudGui.AbsoluteSize.X - 24
        local mn = math.min(300, avail)
        local mx = math.min(460, avail)
        return math.clamp(avail, mn, mx)
    end

    local function openPanel()
        if isOpen then return end
        isOpen = true
        refreshHud()
        content.Visible = true
        TweenService:Create(container, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
            { Size = UDim2.fromOffset(expandedWidth(), hudHeight) }):Play()
        TweenService:Create(containerCorner, TweenInfo.new(0.3), { CornerRadius = UDim.new(0, 22) }):Play()
        TweenService:Create(containerStroke, TweenInfo.new(0.3), { Transparency = 0, Thickness = 2 }):Play()
        TweenService:Create(content, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            { GroupTransparency = 0 }):Play()
        TweenService:Create(iconHolder, TweenInfo.new(0.16), { GroupTransparency = 1 }):Play()
        TweenService:Create(iconScale, TweenInfo.new(0.16), { Scale = 0.5 }):Play()
    end

    local function closePanel()
        if not isOpen then return end
        isOpen = false
        if activeTab then
            activeTab:SetActive(false)
            activeTab = nil
        end
        popupHolder.Visible = false
        TweenService:Create(container, TweenInfo.new(0.28, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut),
            { Size = UDim2.fromOffset(52, 52) }):Play()
        TweenService:Create(containerCorner, TweenInfo.new(0.28), { CornerRadius = UDim.new(1, 0) }):Play()
        TweenService:Create(containerStroke, TweenInfo.new(0.28), { Transparency = 0.15, Thickness = 1.5 }):Play()
        TweenService:Create(content, TweenInfo.new(0.16), { GroupTransparency = 1 }):Play()
        TweenService:Create(iconHolder, TweenInfo.new(0.16), { GroupTransparency = 0 }):Play()
        TweenService:Create(iconScale, TweenInfo.new(0.16), { Scale = 1 }):Play()
        task.delay(0.18, function() if not isOpen then content.Visible = false end end)
    end

    local function togglePanel()
        if isOpen then closePanel() else openPanel() end
    end

    local function popupRootFor(tab)
        return popupHolder
    end

    local function buildPopup()
        local root = create("ScrollingFrame", {
            Name = "Popup", Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = C.Panel, BorderSizePixel = 0,
            ScrollBarThickness = 4, CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollBarImageColor3 = C.ElementStroke, ScrollBarImageTransparency = 0.2,
            ZIndex = 2,
        }, popupHolder)
        corner(root, 12); stroke(root, C.ElementStroke, 1, 0)
        create("UIPadding", {
            PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10),
            PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10),
        }, root)
        create("UIListLayout", {
            Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder,
        }, root)
        return root
    end

    local function hideActivePopup()
        if self._activeSlider then
            pcall(function() self._activeSlider.endDrag() end)
            self._activeSlider = nil
        end
        if self._activeDropdown then
            pcall(self._activeDropdown)
            self._activeDropdown = nil
        end
        popupHolder.Visible = false
    end

    onCleanup(hideActivePopup)

    local notifyHolder = create("Frame", {
        Name = "Notifications", Size = UDim2.new(0, 300, 1, -40),
        Position = UDim2.new(1, -320, 0, 20), BackgroundTransparency = 1, ZIndex = 200,
    }, hudGui)
    create("UIListLayout", {
        Padding = UDim.new(0, 8), VerticalAlignment = Enum.VerticalAlignment.Bottom,
        HorizontalAlignment = Enum.HorizontalAlignment.Right, SortOrder = Enum.SortOrder.LayoutOrder,
    }, notifyHolder)

    local notifyTweens = {}
    onCleanup(function()
        for _, t in ipairs(notifyTweens) do pcall(function() t:Cancel() end) end
    end)

    local notifyOrder = 0
    local function Notify(title, content, duration)
        if not notifyHolder.Parent then return end
        notifyOrder += 1
        local n = create("Frame", {
            Size = UDim2.new(0, 280, 0, 0), BackgroundColor3 = C.Topbar,
            BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 200,
            LayoutOrder = notifyOrder, ClipsDescendants = true,
        }, notifyHolder)
        corner(n, 8)
        local nStroke = stroke(n, C.ElementStroke, 1, 1)
        ThemeBind(n, "BackgroundColor3", "Topbar")
        local t = create("TextLabel", {
            Size = UDim2.new(1, -20, 0, 22), Position = UDim2.new(0, 10, 0, 6),
            BackgroundTransparency = 1, Text = title or "", TextColor3 = C.TextColor,
            TextTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 13,
            TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 201,
        }, n)
        ThemeBind(t, "TextColor3", "TextColor")
        local d = create("TextLabel", {
            Size = UDim2.new(1, -20, 0, 26), Position = UDim2.new(0, 10, 0, 26),
            BackgroundTransparency = 1, Text = content or "", TextColor3 = C.TextColor,
            TextTransparency = 1, Font = Enum.Font.Gotham, TextSize = 12, TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, ZIndex = 201,
        }, n)
        ThemeBind(d, "TextColor3", "TextColor")
        local function ntween(inst, info, goal)
            local tt = TweenService:Create(inst, info, goal)
            notifyTweens[#notifyTweens+1] = tt
            tt:Play()
        end
        ntween(n, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
            { Size = UDim2.new(0, 280, 0, 60), BackgroundTransparency = 0 })
        ntween(nStroke, TweenInfo.new(0.3), { Transparency = 0 })
        ntween(t, TweenInfo.new(0.3), { TextTransparency = 0 })
        ntween(d, TweenInfo.new(0.3), { TextTransparency = 0.3 })
        task.delay(math.max(0, duration or 3), function()
            if not n.Parent then return end
            ntween(n, TweenInfo.new(0.25), { Size = UDim2.new(0, 280, 0, 0), BackgroundTransparency = 1 })
            ntween(nStroke, TweenInfo.new(0.25), { Transparency = 1 })
            ntween(t, TweenInfo.new(0.2), { TextTransparency = 1 })
            ntween(d, TweenInfo.new(0.2), { TextTransparency = 1 })
            task.delay(0.35, function() safeDestroy(n) end)
        end)
    end

    track(UserInputService.InputChanged:Connect(function(input)
        if self._activeSlider and input.UserInputType == Enum.UserInputType.MouseMovement then
            pcall(function() self._activeSlider.update(input.Position.X) end)
        end
    end))
    track(UserInputService.InputEnded:Connect(function(input)
        if self._activeSlider and input.UserInputType == Enum.UserInputType.MouseButton1 then
            pcall(function() self._activeSlider.endDrag() end)
            self._activeSlider = nil
        end
    end))

    toggle.Activated:Connect(function() playClick() togglePanel() end)
    toggle.MouseEnter:Connect(function() hovering = true playHover() end)
    toggle.MouseLeave:Connect(function() hovering = false end)
    track(UserInputService.InputBegan:Connect(function(input, gp)
        if gp then return end
        if input.KeyCode == toggleKey then playClick() togglePanel() end
    end))
    track(RenderStep:Connect(function(dt)
        frames += 1
        elapsed += dt
        if elapsed >= 0.5 then
            fpsValue = math.floor(frames / elapsed + 0.5)
            frames = 0
            elapsed = 0
            if isOpen then refreshHud() end
        end
        if isOpen and ringGrad then
            ringGrad.Rotation = (ringGrad.Rotation + dt * 45) % 360
        end
    end))
    track(hudGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        if isOpen then
            TweenService:Create(container, TweenInfo.new(0.2),
                { Size = UDim2.fromOffset(expandedWidth(), hudHeight) }):Play()
        end
        local availW = math.min(360, hudGui.AbsoluteSize.X - 24)
        local availH = math.min(460, hudGui.AbsoluteSize.Y - hudHeight - 40)
        popupHolder.Size = UDim2.fromOffset(availW, availH)
    end))

    local window = setmetatable({}, WINDOW_METHODS)
    window._name = name
    window._hudGui = hudGui
    window._container = container
    window._content = content
    window._tabStrip = tabStrip
    window._popupHolder = popupHolder
    window._buildPopup = buildPopup
    window._hidePopup = hideActivePopup
    window._notify = Notify
    window._tabs = tabs
    window._connections = conns
    window._cleanups = cleanups
    window._getActiveTab = function() return activeTab end
    window._setActiveTab = function(t)
        if activeTab then activeTab:SetActive(false) end
        activeTab = t
        if t then t:SetActive(true) end
    end
    window._getIsOpen = function() return isOpen end
    window._applyTheme = function(theme)
        pcall(function()
            container.BackgroundColor3 = theme.Panel or theme.Background
            containerStroke.Color = theme.ElementStroke or containerStroke.Color
        end)
    end

    if not showHud then
        container.Visible = false
        tabStrip.Visible = false
    end

    self._activeWindow = window

    function window:Notify(title, content, duration) Notify(title, content, duration) end
    function window:GetTabs() return tabs end
    function window:GetActiveTab() return activeTab end
    function window:OnClose(fn) if fn then cleanups[#cleanups+1] = fn end end
    function window:ShowHud() container.Visible = true end
    function window:HideHud() container.Visible = false end
    function window:SetToggleKey(key) toggleKey = key end
    function window:ResetLayout()
        for _, t in ipairs(tabs) do t:Reset() end
        if activeTab then activeTab:SetActive(false) activeTab = nil end
        popupHolder.Visible = false
        Notify("Layout", "Reset. Reopen a tab to apply.", 3)
    end
    function window:Destroy()
        if window._destroyed then return end
        window._destroyed = true
        for _, fn in ipairs(cleanups) do pcall(fn) end
        for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
        safeDestroy(hudGui)
        if FluxUI._activeWindow == window then FluxUI._activeWindow = nil end
    end

    TweenService:Create(container, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
        { Position = UDim2.new(0.5, 0, 0, 12) }):Play()

    if opts.Discord then
        task.spawn(function() FluxUI:_ShowDiscordPopup(opts.Discord) end)
    end

    return window
end

function WINDOW_METHODS:CreateTab(opts)
    opts = opts or {}
    local tabName = opts.Name or "Tab"
    local tabIcon = opts.Icon

    local btn = create("TextButton", {
        Name = tabName, Size = UDim2.new(1 / math.max(#self._tabs + 1, 1), -5, 1, 0),
        BackgroundColor3 = C.TabBackgroundBright, BackgroundTransparency = 0.4,
        Text = "", AutoButtonColor = false, BorderSizePixel = 0,
        LayoutOrder = #self._tabs + 1, ZIndex = 4,
    }, self._tabStrip)
    corner(btn, 6)
    local btnStroke = stroke(btn, C.ElementStroke, 1, 0.3)
    ThemeBind(btn, "BackgroundColor3", "TabBackgroundBright")

    local iconLbl = create("ImageLabel", {
        Size = UDim2.new(0, 20, 0, 20), Position = UDim2.new(0.5, -10, 0, 6),
        BackgroundTransparency = 1, Image = tabIcon or "",
        ImageColor3 = C.TabTextColor, ImageTransparency = 0.1, ZIndex = 5,
    }, btn)
    ThemeBind(iconLbl, "ImageColor3", "TabTextColor")

    local textLbl = create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 14), Position = UDim2.new(0, 0, 1, -17),
        BackgroundTransparency = 1, Text = tabName, TextColor3 = C.TabTextColor,
        TextTransparency = 0.1, Font = Enum.Font.GothamMedium, TextSize = 10, ZIndex = 5,
    }, btn)
    ThemeBind(textLbl, "TextColor3", "TabTextColor")

    local tab = setmetatable({}, TAB_METHODS)
    tab._window = self
    tab._btn = btn
    tab._btnStroke = btnStroke
    tab._icon = iconLbl
    tab._text = textLbl
    tab._popup = nil
    tab._elements = {}
    tab._active = false
    self._tabs[#self._tabs + 1] = tab

    local function relayout()
        local count = #self._tabs
        for i, t in ipairs(self._tabs) do
            t._btn.Size = UDim2.new(1 / count, -5, 1, 0)
            t._btn.LayoutOrder = i
        end
    end
    relayout()

    btn.MouseEnter:Connect(function()
        if tab._active then return end
        playHover()
        TweenService:Create(btn, TweenInfo.new(0.3, Enum.EasingStyle.Exponential),
            { BackgroundColor3 = C.TabBackgroundHoverBright, BackgroundTransparency = 0 }):Play()
        TweenService:Create(btnStroke, TweenInfo.new(0.3), { Transparency = 0 }):Play()
        TweenService:Create(iconLbl, TweenInfo.new(0.3), { ImageTransparency = 0 }):Play()
        TweenService:Create(textLbl, TweenInfo.new(0.3), { TextTransparency = 0 }):Play()
    end)
    btn.MouseLeave:Connect(function()
        if tab._active then return end
        TweenService:Create(btn, TweenInfo.new(0.3, Enum.EasingStyle.Exponential),
            { BackgroundColor3 = C.TabBackgroundBright, BackgroundTransparency = 0.4 }):Play()
        TweenService:Create(btnStroke, TweenInfo.new(0.3), { Transparency = 0.3 }):Play()
        TweenService:Create(iconLbl, TweenInfo.new(0.3), { ImageTransparency = 0.1 }):Play()
        TweenService:Create(textLbl, TweenInfo.new(0.3), { TextTransparency = 0.1 }):Play()
    end)
    btn.MouseButton1Click:Connect(function()
        playClick()
        if not self._getIsOpen() then return end
        if tab._active then
            self._hidePopup()
            self._setActiveTab(nil)
            return
        end
        self._hidePopup()
        self._setActiveTab(tab)
        tab:_ensurePopup()
        self._popupHolder.Visible = true
    end)

    function tab:SetActive(on)
        tab._active = on == true
        local ti = TweenInfo.new(0.35, Enum.EasingStyle.Exponential)
        if on then
            TweenService:Create(btn, ti, { BackgroundColor3 = C.TabBackgroundSelected, BackgroundTransparency = 0 }):Play()
            TweenService:Create(btnStroke, ti, { Transparency = 0 }):Play()
            TweenService:Create(iconLbl, ti, { ImageColor3 = C.SelectedTabTextColor, ImageTransparency = 0 }):Play()
            TweenService:Create(textLbl, ti, { TextColor3 = C.SelectedTabTextColor, TextTransparency = 0 }):Play()
        else
            TweenService:Create(btn, ti, { BackgroundColor3 = C.TabBackgroundBright, BackgroundTransparency = 0.4 }):Play()
            TweenService:Create(btnStroke, ti, { Transparency = 0.3 }):Play()
            TweenService:Create(iconLbl, ti, { ImageColor3 = C.TabTextColor, ImageTransparency = 0.1 }):Play()
            TweenService:Create(textLbl, ti, { TextColor3 = C.TabTextColor, TextTransparency = 0.1 }):Play()
        end
    end

    function tab:_ensurePopup()
        if not tab._popup or not tab._popup.Parent then
            for _, child in ipairs(self._popupHolder:GetChildren()) do
                if child:IsA("ScrollingFrame") then child:Destroy() end
            end
            tab._popup = self._buildPopup()
        end
        return tab._popup
    end

    function tab:Select()
        if not self._getIsOpen() then return end
        self._hidePopup()
        self._setActiveTab(tab)
        tab:_ensurePopup()
        self._popupHolder.Visible = true
    end

    function tab:Reset()
        for _, e in ipairs(tab._elements) do
            if e._cleanup then pcall(e._cleanup) end
            if e.frame then safeDestroy(e.frame) end
        end
        table.clear(tab._elements)
        if tab._popup then
            tab._popup:Destroy()
            tab._popup = nil
        end
    end

    function tab:Clear() tab:Reset() end

    function tab:SetLabel(newName)
        textLbl.Text = newName
        tabName = newName
    end
    function tab:SetIcon(imageId)
        iconLbl.Image = imageId
        tabIcon = imageId
    end
    function tab:GetPopup() return tab:_ensurePopup() end

    function tab:CreateSection(text)
        local el = ELEMENTS.section(tab:_ensurePopup(), text)
        tab._elements[#tab._elements+1] = { frame = el }
        return el
    end
    function tab:CreateLabel(text)
        local el = ELEMENTS.label(tab:_ensurePopup(), text)
        tab._elements[#tab._elements+1] = { frame = el.frame }
        return el
    end
    function tab:CreateParagraph(o)
        local el = ELEMENTS.paragraph(tab:_ensurePopup(), o)
        tab._elements[#tab._elements+1] = { frame = el.frame }
        return el
    end
    function tab:CreateButton(o)
        local el = ELEMENTS.button(tab:_ensurePopup(), o, self._notify)
        tab._elements[#tab._elements+1] = { frame = el }
        return el
    end
    function tab:CreateToggle(o)
        local el = ELEMENTS.toggle(tab:_ensurePopup(), o, self._notify)
        tab._elements[#tab._elements+1] = { frame = el.frame, _cleanup = nil }
        return el
    end
    function tab:CreateSlider(o)
        local el = ELEMENTS.slider(tab:_ensurePopup(), o, self._notify)
        tab._elements[#tab._elements+1] = { frame = el }
        return el
    end
    function tab:CreateInput(o)
        local el = ELEMENTS.input(tab:_ensurePopup(), o, self._notify)
        tab._elements[#tab._elements+1] = { frame = el.frame }
        return el
    end
    function tab:CreateDropdown(o)
        local el = ELEMENTS.dropdown(tab:_ensurePopup(), o, self._notify)
        tab._elements[#tab._elements+1] = { frame = el }
        return el
    end
    function tab:CreateKeybind(o)
        local el = ELEMENTS.keybind(tab:_ensurePopup(), o, self._notify)
        tab._elements[#tab._elements+1] = { frame = el.frame, _cleanup = el._cleanup }
        return el
    end
    function tab:CreateDivider()
        local f = create("Frame", {
            Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = C.ElementStroke,
            BackgroundTransparency = 0.5, BorderSizePixel = 0,
        }, tab:_ensurePopup())
        tab._elements[#tab._elements+1] = { frame = f }
        return f
    end

    return tab
end

function FluxUI:_ShowDiscordPopup(url)
    local gui = create("ScreenGui", {
        Name = "FluxUI_DiscordPopup", ResetOnSpawn = false, IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 2147483647,
    })
    pcall(function()
        if type(syn) == "table" and type(syn.protect_gui) == "function" then
            syn.protect_gui(gui)
        end
    end)
    gui.Parent = PlayerGui

    local overlay = create("Frame", {
        Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0),
        BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 1,
    }, gui)
    local popup = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.fromOffset(0, 0), BackgroundColor3 = C.Background,
        BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 2,
    }, gui)
    corner(popup, 12)
    local popStroke = stroke(popup, C.ElementStroke, 1.5, 1)
    local header = create("Frame", {
        Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = C.Topbar,
        BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 3,
    }, popup)
    corner(header, 12)
    local title = create("TextLabel", {
        Size = UDim2.new(1, -80, 1, 0), Position = UDim2.new(0, 46, 0, 0),
        BackgroundTransparency = 1, Text = "Join our Discord!", TextColor3 = C.TextColor,
        Font = Enum.Font.GothamBold, TextSize = 16, TextTransparency = 1,
        TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 4,
    }, header)
    local message = create("TextLabel", {
        Size = UDim2.new(1, -28, 0, 70), Position = UDim2.new(0, 14, 0, 54),
        BackgroundTransparency = 1, Text = "Join the Discord server to see updates in real time!",
        TextColor3 = C.TextColor, Font = Enum.Font.Gotham, TextSize = 13,
        TextWrapped = true, TextTransparency = 1,
        TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center, ZIndex = 4,
    }, popup)
    local btnRow = create("Frame", {
        Size = UDim2.new(1, -28, 0, 40), Position = UDim2.new(0, 14, 1, -54),
        BackgroundTransparency = 1, ZIndex = 3,
    }, popup)
    create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 10),
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
    }, btnRow)
    local copy = create("TextButton", {
        Size = UDim2.new(0.5, -5, 1, 0), BackgroundColor3 = C.TabBackgroundSelected,
        Text = "Copy Link", TextColor3 = C.Background, Font = Enum.Font.GothamBold,
        TextSize = 13, AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 4,
    }, btnRow)
    corner(copy, 6); stroke(copy, C.TabBackgroundHoverBright, 1, 0.3)
    local no = create("TextButton", {
        Size = UDim2.new(0.5, -5, 1, 0), BackgroundColor3 = C.ElementBackground,
        Text = "No thanks", TextColor3 = C.TextColor, Font = Enum.Font.GothamMedium,
        TextSize = 13, AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 4,
    }, btnRow)
    corner(no, 6); stroke(no, C.ElementStroke, 1, 0)
    local function close()
        TweenService:Create(popup, TweenInfo.new(0.3), { Size = UDim2.fromOffset(0, 0), BackgroundTransparency = 1 }):Play()
        TweenService:Create(overlay, TweenInfo.new(0.3), { BackgroundTransparency = 1 }):Play()
        TweenService:Create(popStroke, TweenInfo.new(0.3), { Transparency = 1 }):Play()
        task.delay(0.35, function() safeDestroy(gui) end)
    end
    copy.MouseButton1Click:Connect(function()
        pcall(function() if setclipboard then setclipboard(url) end end)
        copy.Text = "Copied!"
        task.delay(0.4, close)
    end)
    no.MouseButton1Click:Connect(close)
    task.spawn(function()
        TweenService:Create(overlay, TweenInfo.new(0.3), { BackgroundTransparency = 0.5 }):Play()
        TweenService:Create(popup, TweenInfo.new(0.4, Enum.EasingStyle.Back), {
            Size = UDim2.fromOffset(340, 200), BackgroundTransparency = 0,
        }):Play()
        TweenService:Create(popStroke, TweenInfo.new(0.4), { Transparency = 0 }):Play()
        TweenService:Create(header, TweenInfo.new(0.3), { BackgroundTransparency = 0 }):Play()
        TweenService:Create(title, TweenInfo.new(0.3), { TextTransparency = 0 }):Play()
        TweenService:Create(message, TweenInfo.new(0.3), { TextTransparency = 0 }):Play()
    end)
end

function FluxUI:SetFpsCap(n)
    if type(setfpscap) ~= "function" then return false end
    return (pcall(setfpscap, n))
end
function FluxUI:ServerHop()
    local ok, resp = pcall(function()
        return game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100")
    end)
    if not ok then return false, "fetch failed" end
    local dok, data = pcall(HttpService.JSONDecode, HttpService, resp)
    if not dok or not data or not data.data then return false, "invalid data" end
    local pool = {}
    for _, s in ipairs(data.data) do
        if s.id ~= game.JobId and s.playing < s.maxPlayers then pool[#pool+1] = s end
    end
    if #pool == 0 then return false, "no servers" end
    local pick = pool[math.random(1, #pool)]
    TeleportService:TeleportToPlaceInstance(game.PlaceId, pick.id, LocalPlayer)
    return true
end
function FluxUI:Rejoin()
    pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer) end)
    return true
end
function FluxUI:GetCharacter() return LocalPlayer.Character end
function FluxUI:GetHumanoid()
    local c = LocalPlayer.Character
    return c and c:FindFirstChildOfClass("Humanoid")
end
function FluxUI:GetRoot()
    local c = LocalPlayer.Character
    return c and c:FindFirstChild("HumanoidRootPart")
end
function FluxUI:GetHead()
    local c = LocalPlayer.Character
    return c and c:FindFirstChild("Head")
end
function FluxUI:IsAlive()
    local h = self:GetHumanoid()
    return h ~= nil and h.Health > 0
end
function FluxUI:Destroy()
    if self._activeWindow then pcall(function() self._activeWindow:Destroy() end) end
    for _, s in ipairs(HoverPool) do pcall(function() s:Destroy() end) end
    for _, s in ipairs(ClickPool) do pcall(function() s:Destroy() end) end
    table.clear(HoverPool); table.clear(ClickPool)
    saveConfigNow()
end

_G.FluxUI = FluxUI
return FluxUI
