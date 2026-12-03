task.defer(function()
local _degradeEnv = getgenv and getgenv() or _G
if _degradeEnv.BurmaldaDEGRADE and _degradeEnv.BurmaldaDEGRADE.Unload then
	pcall(_degradeEnv.BurmaldaDEGRADE.Unload)
end

local executorName = "unknown"

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local Stats = game:GetService("Stats")
local HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Runtime = {
	Unloaded = false,
	Ready = false,
	ExecutorName = executorName,
	PlaceId = 129437813830973,
	Cleanup = {},
	Drawings = {},
	Guis = {},
	BindApis = {},
	BindDisplay = {},
	ConfigControls = {},
	FeatureHandlers = {},
	SettingHandlers = {},
	Diagnostics = {},
	RaycastBypass = 0,
	DamageLog = {},
	TabNames = {"COMBAT", "VISUALS", "WORLD", "MOVEMENT", "MISC", "CONFIG"},
}
_degradeEnv.BurmaldaDEGRADE = Runtime

local S = {
	Aimbot = false,
	AimFOV = 180,
	AimRange = 1200,
	AimSmoothing = 8,
	AimPart = "Head",
	AimPriority = "Crosshair",
	AimKey = "RMB",
	AimTeamCheck = true,
	AimWallCheck = true,
	AimPrediction = false,
	BulletSpeed = 1000,
	FOVCircle = true,
	TargetLine = false,

	SilentAim = false,
	SilentFOV = 140,
	SilentRange = 1000,
	SilentPart = "Head",
	SilentPriority = "Crosshair",
	SilentTeamCheck = true,
	SilentWallCheck = true,
	SilentPrediction = false,
	AutoFire = false,
	AutoFireDelay = 90,

	TriggerBot = false,
	TriggerDelay = 50,
	HitboxExpander = false,
	HitboxSize = 5,
	RapidFire = false,
	RapidFireDelay = 30,
	NoRecoil = false,
	NoSpread = false,
	InstantHit = false,
	BulletTracer = false,
	ArrowTracer = false,
	DamageIndicator = false,
	HitSound = false,
	KillSound = false,
	AutoReload = false,
	NoSway = false,
	NoBob = false,
	ThirdPerson = false,
	ThirdPersonDistance = 15,
	CameraFOV = 120,
	BowSpeed = false,
	BowInstantDraw = false,

	PlayerESP = false,
	PlayerBox = true,
	BoxStyle = "2D",
	PlayerNames = true,
	PlayerDistance = true,
	PlayerHealth = true,
	PlayerHeldItem = true,
	PlayerTracers = false,
	TracerStart = "Bottom",
	PlayerChams = false,
	PlayerTeamCheck = true,
	PlayerRainbow = false,
	PlayerRange = 1500,
	PlayerTextSize = 13,
	SkeletonESP = false,
	HeadDotESP = false,
	ArmorESP = false,
	NPCESP = false,
	LootESP = false,
	CrateESP = false,
	ToolESP = false,
	VehicleESP = false,
	MaxESPDistance = 2000,
	OutlineESP = false,
	DamageNumbers = true,

	Speed = false,
	SpeedValue = 24,
	Fly = false,
	FlySpeed = 50,
	Noclip = false,
	TeleportMouse = false,
	TeleportDistance = 1000,
	JumpPower = false,
	JumpPowerValue = 50,
	InfiniteJump = false,
	BunnyHop = false,
	NoFallDamage = false,
	FastSwim = false,
	ZoomBind = "None",
	ZoomFOV = 30,

	Godmode = false,
	InfiniteStamina = false,
	NoHunger = false,
	NoRadiation = false,
	AutoHeal = false,
	AutoHealThreshold = 50,
	AntiBleed = false,
	AntiDrown = false,
	AutoLoot = false,
	AutoFarm = false,

	TimeChanger = false,
	TimeValue = 14,
	SkyboxChanger = false,
	SkyboxPreset = "Blood Moon",
	FullBright = false,
	RemoveFog = false,
	RemoveRain = false,
	HideGrass = false,
	RemoveDecals = false,
	RemoveTrees = false,
	RemoveOre = false,
	RemoveDecor = false,
	GlobalShadows = true,

	FPSDisplay = false,
	PingDisplay = false,
	SessionTimer = false,
	PlayerCount = false,
	ServerInfo = false,
	LowPC = false,
	DisableParticles = false,
	AntiAFK = false,
	PanicKey = "End",
	UIAnimations = true,
	Freecam = false,
	FreecamSpeed = 50,

	CrosshairEnabled = false,
	CrosshairStyle = "Cross",
	CrosshairColor = true,
	CrosshairSize = 10,
	CrosshairThickness = 2,
	CrosshairGap = 4,
	CrosshairTransparency = 0.2,
	ShowBindsMenu = true,
}

local Colors = {
	Accent = Color3.fromRGB(255, 255, 255),
	FOV = Color3.fromRGB(90, 175, 255),
	TargetLine = Color3.fromRGB(255, 90, 90),
	Player = Color3.fromRGB(90, 175, 255),
	PlayerText = Color3.fromRGB(240, 240, 240),
	Loot = Color3.fromRGB(255, 215, 0),
	Crate = Color3.fromRGB(255, 165, 0),
	Tool = Color3.fromRGB(0, 255, 127),
	Vehicle = Color3.fromRGB(255, 105, 180),
	NPC = Color3.fromRGB(255, 0, 0),
	Skeleton = Color3.fromRGB(255, 255, 255),
	Damage = Color3.fromRGB(255, 60, 60),
	Crosshair = Color3.fromRGB(255, 255, 255),
	Tracer = Color3.fromRGB(255, 200, 0),
}
Runtime.State = S
Runtime.Colors = Colors

local function onCleanup(fn)
	table.insert(Runtime.Cleanup, fn)
end
Runtime.AddCleanup = onCleanup

local function trackDrawing(object)
	Runtime.Drawings[object] = true
	return object
end
local function releaseDrawing(object)
	if not object then return end
	Runtime.Drawings[object] = nil
	pcall(function() object:Remove() end)
end
Runtime.TrackDrawing = trackDrawing
Runtime.ReleaseDrawing = releaseDrawing

local _drawingNew = Drawing and Drawing.new or nil
local function newDrawing(kind)
	if not _drawingNew then return nil end
	local ok, object = pcall(_drawingNew, kind)
	if not ok or not object then return nil end
	object.Visible = false
	object.Transparency = 1
	return trackDrawing(object)
end
Runtime.NewDrawing = newDrawing

local _instanceNew = Instance.new
local function newScreenGui()
	local gui = _instanceNew("ScreenGui")
	Runtime.Guis[gui] = true
	return gui
end

local uiParent
if type(gethui) == "function" then pcall(function() uiParent = gethui() end) end
if not uiParent then uiParent = LocalPlayer:WaitForChild("PlayerGui") end
for _, name in ipairs({"BurmaldaHookDEGRADE", "BurmaldaHookDEGRADEStats", "QwertyBinds"}) do
	local old = uiParent:FindFirstChild(name)
	if old then old:Destroy() end
end

local sg = newScreenGui()
sg.Name = "BurmaldaHookDEGRADE"
sg.IgnoreGuiInset = true
sg.ResetOnSpawn = false
sg.DisplayOrder = 999998
sg.Parent = uiParent

local function hudMakeDrag(gui)
	local drag, dragInput, dragStart, startPosition
	local changedConnection
	local connections = {}
	table.insert(connections, gui.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			drag = true
			dragStart = input.Position
			startPosition = gui.Position
			if changedConnection then changedConnection:Disconnect() end
			changedConnection = input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					drag = false
					if changedConnection then changedConnection:Disconnect(); changedConnection = nil end
				end
			end)
		end
	end))
	table.insert(connections, gui.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end))
	table.insert(connections, UIS.InputChanged:Connect(function(input)
		if not Runtime.Unloaded and input == dragInput and drag then
			local delta = input.Position - dragStart
			gui.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X,
				startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
		end
	end))
	onCleanup(function()
		drag = false
		if changedConnection then pcall(function() changedConnection:Disconnect() end) end
		for _, connection in ipairs(connections) do pcall(function() connection:Disconnect() end) end
	end)
end

local openBtn = Instance.new("TextButton")
openBtn.Name = "MenuBtn"
openBtn.Text = ""
openBtn.AutoButtonColor = false
openBtn.Size = UDim2.new(0, 32, 0, 32)
openBtn.Position = UDim2.new(0, 20, 0, 100)
openBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
openBtn.BackgroundTransparency = 0.15
openBtn.BorderSizePixel = 0
openBtn.Active = true
openBtn.Parent = sg
Instance.new("UICorner", openBtn).CornerRadius = UDim.new(0, 8)
local btnIco = Instance.new("ImageLabel", openBtn)
btnIco.Size = UDim2.new(1, -8, 1, -8)
btnIco.Position = UDim2.new(0.5, 0, 0.5, 0)
btnIco.AnchorPoint = Vector2.new(0.5, 0.5)
btnIco.BackgroundTransparency = 1
btnIco.Image = "rbxassetid://110686514699024"
btnIco.ScaleType = Enum.ScaleType.Fit
hudMakeDrag(openBtn)

local Library
local okLib, libOrErr = pcall(function()
	local url = "https://raw.githubusercontent.com/qwerty-hub-script/qwerty-hub-menu/refs/heads/main/menu.lua?cb=" .. tostring(os.time())
	local response = game:HttpGet(url)
	if type(response) ~= "string" or #response < 100 then error("menu library response was empty", 0) end
	local loaderFn = loadstring
		or (getrenv and type(getrenv) == "function" and getrenv() and rawget(getrenv(), "loadstring"))
		or load
if type(loaderFn) ~= "function" then error("no loadstring/load available in this environment (executor sandbox?)", 0) end
local chunk, compileErr = loaderFn(response)
	if type(chunk) ~= "function" then error("menu library failed to compile: " .. tostring(compileErr), 0) end
	local lib = chunk()
	if type(lib) ~= "table" then error("menu library did not return a table", 0) end
	return lib
end)
if not okLib then
	error("QWERTY HUB failed to load UI library: " .. tostring(libOrErr), 0)
end
Library = libOrErr
Library:SetDefaultTheme("Rose")
local Theme = setmetatable({}, {
	__index = function(_, key)
		local t = (Library and Library.Theme) or {}
		if key == "Element" then
			return t.Surface2 or t.Surface or Color3.fromRGB(31, 31, 31)
		elseif key == "SubText" then
			return t.Muted or t.Text or Color3.fromRGB(134, 134, 128)
		end
		return t[key]
	end,
})

local function sourceStroke(object)
	local stroke = Instance.new("UIStroke", object)
	stroke.Color = Theme.Stroke or Color3.fromRGB(44, 44, 44)
	stroke.Thickness = 1
	stroke.Transparency = 0
	return stroke
end

local function sourceGradient(object, rotation, topColor)
	local gradient = Instance.new("UIGradient", object)
	gradient.Rotation = rotation or 90
	gradient.Color = ColorSequence.new(topColor or Theme.Text or Color3.new(1, 1, 1), Theme.Element or Color3.fromRGB(31, 31, 31))
	return gradient
end

local function sourceText(parent, text, size, color)
	local label = Instance.new("TextLabel", parent)
	label.BackgroundTransparency = 1
	label.Size = size
	label.Position = UDim2.new(0, 0, 0, 0)
	label.Text = tostring(text or "")
	label.Font = Enum.Font.Gotham
	label.TextSize = 13
	label.TextColor3 = color or Theme.Text or Color3.new(1, 1, 1)
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextYAlignment = Enum.TextYAlignment.Center
	label.TextTruncate = Enum.TextTruncate.AtEnd
	return label
end
Window = Library:CreateWindow({
	Name = "QWERTY HUB",
	LoadingSubtitle = "DEGRADE",
	ToggleUIKeybind = "RightShift",
	ToggleButton = { Platform = "Mobile" },
	ConfigurationSaving = { Enabled = true, FolderName = "ExampleUI", FileName = "default" },
	Home = {
		Title = "Welcome to QWERTY HUB!",
		Tier = "DEGRADE",
		Discord = "https://discord.gg/BrVFDv7est",
		Stats = { "Players", "Session", "FPS", "Ping" },
	},
})
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LPlr = game:GetService("Players").LocalPlayer
if Runtime and type(Runtime.Guis) == "table" and Window then
	pcall(function() Runtime.Guis[Window.Gui] = true end)
end
-- === QWERTY BURMALDA | NEW YEAR EDITION decorations ===
local NewYearTweenService = game:GetService("TweenService")
local NewYearPlayerGui = LPlr:FindFirstChild("PlayerGui") or LPlr:WaitForChild("PlayerGui", 15)
local FolderName = "qwerty_hub_gui_decor"
local HatFileName = "header_hat.png"
local HatFilePath = FolderName .. "/" .. HatFileName
local HatUrl = "https://raw.githubusercontent.com/qwerty-hub-script/carameldance-/main/%D0%97%D0%B8%D0%BC%D0%BD%D0%B8%D0%B9%20%D1%81%D0%BD%D0%B5%D0%B6%D0%BD%D1%8B%D0%B9%20%D0%B1%D0%BE%D1%80%D0%B4%D1%8E%D1%80%20%D1%81%20%D1%88%D0%B0%D0%BF%D0%BA%D0%BE%D0%B9%20%D0%A1%D0%B0%D0%BD%D1%82%D1%8B.png"

local ORDER_SNOW = 1000

local function ensureFolder()
    if makefolder then pcall(makefolder, FolderName) end
end

local function getOrDownload(path, url)
    if not (writefile and isfile and getcustomasset) then
        return nil
    end
    ensureFolder()
    if not isfile(path) then
        local ok, data = pcall(function() return game:HttpGet(url) end)
        if ok and type(data) == "string" and #data > 100 then
            pcall(writefile, path, data)
        else
            return nil
        end
    end
    local ok, asset = pcall(getcustomasset, path)
    if ok and asset then return asset end
    return nil
end

local GOLD = Color3.fromRGB(235, 195, 95)
local SNOW_WHITE = Color3.fromRGB(240, 248, 255)

local Q_SPEED = 1.0
local Q_FLOAT = 0.12
local Q_FLOAT_SPEED = 1.6

local function part(parent, size, cf, color, shape, transparency)
    local p = Instance.new("Part")
    p.Anchored = true
    p.CanCollide = false
    p.CastShadow = false
    p.Material = Enum.Material.Neon
    p.Color = color
    p.Size = size
    p.CFrame = cf
    p.Transparency = transparency or 0
    if shape then p.Shape = shape end
    p.Parent = parent
    return p
end

local function pipeBetween(parent, a, b, radius, color)
    local dist = (b - a).Magnitude
    if dist < 1e-4 then return nil end
    local p = Instance.new("Part")
    p.Shape = Enum.PartType.Cylinder
    p.Anchored = true
    p.CanCollide = false
    p.CastShadow = false
    p.Material = Enum.Material.Neon
    p.Color = color
    p.Size = Vector3.new(dist, radius * 2, radius * 2)
    p.CFrame = CFrame.new((a + b) / 2, b) * CFrame.Angles(0, math.rad(90), 0)
    p.Parent = parent
    return p
end

local function joint(parent, pos, radius, color)
    return part(parent, Vector3.new(radius * 2, radius * 2, radius * 2), CFrame.new(pos), color, Enum.PartType.Ball)
end

local function buildTubeArc(parent, centerX, centerY, radius, angleStart, angleEnd, segments, tube, color)
    local points = {}
    for i = 0, segments do
        local a = angleStart + (i / segments) * (angleEnd - angleStart)
        points[#points + 1] = Vector3.new(centerX + math.cos(a) * radius, centerY + math.sin(a) * radius, 0)
    end
    local parts = {}
    for i, pos in ipairs(points) do
        parts[#parts + 1] = joint(parent, pos, tube, color)
        if points[i + 1] then
            parts[#parts + 1] = pipeBetween(parent, pos, points[i + 1], tube, color)
        end
    end
    return parts, points
end

local function buildLetterQB(parent)
    local model = Instance.new("Model")
    model.Name = "LetterQB"
    local pivot = Instance.new("Part")
    pivot.Name = "Pivot"
    pivot.Anchored = true
    pivot.CanCollide = false
    pivot.Transparency = 1
    pivot.Size = Vector3.new(0.1, 0.1, 0.1)
    pivot.CFrame = CFrame.new(0, 0, 0)
    pivot.Parent = model
    model.PrimaryPart = pivot

    local PALETTE = {
        Color3.fromRGB(220, 40, 50),
        Color3.fromRGB(30, 170, 85),
        Color3.fromRGB(255, 210, 70),
        Color3.fromRGB(245, 250, 255),
        Color3.fromRGB(80, 160, 255),
        Color3.fromRGB(255, 120, 60),
    }
    local WIRE = Color3.fromRGB(40, 55, 45)
    local BULB = 0.38
    local WIRE_R = 0.06

    local Q_R = 1.28
    local GAP = 0.38
    local B_R = 0.72
    local Q_X = -(GAP + B_R) / 2
    local SX = Q_X + Q_R + GAP

    local sparks = {}
    local bulbIndex = 0

    local function bulbAt(pos)
        bulbIndex += 1
        local col = PALETTE[((bulbIndex - 1) % #PALETTE) + 1]
        local b = part(model, Vector3.new(BULB, BULB, BULB), CFrame.new(pos), col, Enum.PartType.Ball, 0)
        part(model, Vector3.new(BULB * 0.35, BULB * 0.35, BULB * 0.35),
            CFrame.new(pos + Vector3.new(0.04, 0.05, 0.06)), SNOW_WHITE, Enum.PartType.Ball, 0.35)
        sparks[#sparks + 1] = b
        return b
    end

    local function stringPath(points)
        for i, pos in ipairs(points) do
            bulbAt(pos)
            if points[i + 1] then
                pipeBetween(model, pos, points[i + 1], WIRE_R, WIRE)
            end
        end
    end

    local qPts = {}
    local Q_SEGS = 28
    for i = 0, Q_SEGS do
        local a = (i / Q_SEGS) * math.pi * 2
        qPts[#qPts + 1] = Vector3.new(Q_X + math.cos(a) * Q_R, math.sin(a) * Q_R, 0)
    end
    stringPath(qPts)

    local tailDir = Vector3.new(math.cos(math.rad(-45)), math.sin(math.rad(-45)), 0)
    local tailPts = {}
    for i = 0, 8 do
        local t = i / 8
        local d = Q_R * (0.3 + t * 1.25)
        tailPts[#tailPts + 1] = Vector3.new(Q_X, 0, 0) + tailDir * d
    end
    stringPath(tailPts)

    local stemPts = {
        Vector3.new(SX, B_R * 2.05, 0),
        Vector3.new(SX, B_R, 0),
        Vector3.new(SX, 0, 0),
        Vector3.new(SX, -B_R, 0),
        Vector3.new(SX, -B_R * 2.05, 0),
    }
    stringPath(stemPts)

    local upper = {}
    for i = 0, 14 do
        local a = math.pi / 2 + (i / 14) * (-math.pi)
        upper[#upper + 1] = Vector3.new(SX + math.cos(a) * B_R, B_R + math.sin(a) * B_R, 0)
    end
    stringPath(upper)

    local lower = {}
    for i = 0, 14 do
        local a = math.pi / 2 + (i / 14) * (-math.pi)
        lower[#lower + 1] = Vector3.new(SX + math.cos(a) * B_R, -B_R + math.sin(a) * B_R, 0)
    end
    stringPath(lower)

    local ringR = 2.3
    local halo = select(1, buildTubeArc(model, 0, 0, ringR, 0, math.pi * 2, 40, 0.06, GOLD))
    for _, gp in ipairs(halo) do
        if gp then gp.Transparency = 0.72 end
    end

    part(model, Vector3.new(0.55, 0.3, 0.55), CFrame.new(Q_X, Q_R + 0.08, 0), SNOW_WHITE, Enum.PartType.Ball, 0.15)
    part(model, Vector3.new(0.42, 0.26, 0.42), CFrame.new(SX, B_R * 2 + 0.08, 0), SNOW_WHITE, Enum.PartType.Ball, 0.15)

    model.Parent = parent
    return model, Vector3.new(ringR * 2.35, ringR * 2.35, 0.55), { sparks = sparks }
end

local function replaceHeaderLogo(window)
    if not window or not window.Sidebar then return end
    local header = window.Sidebar:FindFirstChild("Header")
    if not header then return end
    for _, obj in ipairs(header:GetChildren()) do
        if obj:IsA("ImageLabel") and not obj:GetAttribute("IsQViewport") then
            obj.Visible = false
            obj.ImageTransparency = 1
        end
    end
    if header:FindFirstChild("QViewport") then return end

    local container = Instance.new("Frame")
    container.Name = "QViewport"
    container.AnchorPoint = Vector2.new(0, 0.5)
    container.Position = UDim2.new(0, 10, 0.5, 0)
    container.Size = UDim2.fromOffset(44, 44)
    container.BackgroundTransparency = 1
    container.ZIndex = 5
    container:SetAttribute("IsQViewport", true)
    container.Parent = header

    local viewport = Instance.new("ViewportFrame")
    viewport.Name = "Viewport"
    viewport.Size = UDim2.fromScale(1, 1)
    viewport.BackgroundTransparency = 1
    viewport.Ambient = Color3.fromRGB(90, 100, 120)
    viewport.LightColor = Color3.fromRGB(255, 230, 200)
    viewport.LightDirection = Vector3.new(-0.35, -0.75, -1)
    viewport.ZIndex = 5
    viewport.Parent = container

    local world = Instance.new("WorldModel")
    world.Parent = viewport
    local model, size, decor = buildLetterQB(world)
    local maxDim = math.max(size.X, size.Y, size.Z)
    local camera = Instance.new("Camera")
    camera.FieldOfView = 32
    camera.CFrame = CFrame.lookAt(Vector3.new(0, 0, maxDim * 2.0), Vector3.new(0, 0, 0))
    viewport.CurrentCamera = camera

    local angle = 0
    local conn
    conn = RunService.RenderStepped:Connect(function(dt)
        if not container.Parent then conn:Disconnect() return end
        angle += dt * Q_SPEED
        local bob = math.sin(os.clock() * Q_FLOAT_SPEED) * Q_FLOAT
        local sway = math.sin(angle * 0.9) * 0.22
        local tilt = math.sin(os.clock() * 1.1) * 0.05
        local t = os.clock()
        model:PivotTo(CFrame.new(0, bob, 0) * CFrame.Angles(math.sin(angle * 0.6) * 0.12, sway, tilt))
        if decor and decor.sparks then
            for i, s in ipairs(decor.sparks) do
                if s and s.Parent then
                    local pulse = 0.5 + 0.5 * math.sin(t * 3.1 + i * 1.9)
                    s.Transparency = 0.05 + 0.35 * (1 - pulse)
                end
            end
        end
    end)
end

local function qwertyMenuOpen()
    if not Window or Window._destroyed then return false end
    local okO, open = pcall(function() return Window.Open end)
    local okM, min = pcall(function() return Window.Minimized end)
    return okO and open == true and not (okM and min == true)
end

do
    local BIND = "QwertyMenuCursor"
    pcall(RunService.UnbindFromRenderStep, RunService, BIND)
    local savedBehavior, savedIcon, wasOpen, closedAt = nil, nil, false, 0
    local function gameWantsLock()
        if LPlr.CameraMode == Enum.CameraMode.LockFirstPerson then return true end
        local c = workspace.CurrentCamera
        return c ~= nil and (c.CFrame.Position - c.Focus.Position).Magnitude < 1.5
    end
    local function applyClosed()
        local lock = savedBehavior == Enum.MouseBehavior.LockCenter or gameWantsLock()
        if lock then
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
            UserInputService.MouseIconEnabled = false
        else
            UserInputService.MouseBehavior = savedBehavior or Enum.MouseBehavior.Default
            UserInputService.MouseIconEnabled = (savedIcon == nil) and true or savedIcon
        end
    end
    RunService:BindToRenderStep(BIND, Enum.RenderPriority.Last.Value, function()
        if not Window or Window._destroyed then
            if wasOpen then applyClosed(); wasOpen = false end
            pcall(RunService.UnbindFromRenderStep, RunService, BIND)
            return
        end
        if qwertyMenuOpen() then
            if not wasOpen then
                savedBehavior, savedIcon, wasOpen = UserInputService.MouseBehavior, UserInputService.MouseIconEnabled, true
            end
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default
            UserInputService.MouseIconEnabled = true
        elseif wasOpen then
            wasOpen, closedAt = false, os.clock()
            applyClosed()
            savedBehavior, savedIcon = nil, nil
        elseif os.clock() - closedAt < 0.4 then
            applyClosed()
        end
    end)
end

task.delay(0.3, function()
    local okLogo, err = pcall(replaceHeaderLogo, Window)
    if not okLogo then warn("[QWERTY] QB logo: " .. tostring(err)) end
end)

if NewYearPlayerGui then
do
    local snowGui = Instance.new("ScreenGui")
    snowGui.Name = "QwertySnow"
    snowGui.IgnoreGuiInset = true
    snowGui.ResetOnSpawn = false
    snowGui.DisplayOrder = ORDER_SNOW
    snowGui.Enabled = false
    snowGui.Parent = NewYearPlayerGui
    RunService:BindToRenderStep("QwertySnowVisibility", Enum.RenderPriority.Last.Value, function()
        snowGui.Enabled = qwertyMenuOpen()
        if snowGui.DisplayOrder < ORDER_SNOW then snowGui.DisplayOrder = ORDER_SNOW end
    end)
    for i = 1, 26 do
        task.spawn(function()
            task.wait(math.random() * 4)
            while snowGui.Parent do
                while not snowGui.Enabled do task.wait(0.25) end
                local size = math.random(3, 7)
                local flake = Instance.new("Frame")
                flake.Size = UDim2.fromOffset(size, size)
                flake.Position = UDim2.new(math.random(), 0, -0.05, 0)
                flake.BackgroundColor3 = SNOW_WHITE
                flake.BackgroundTransparency = 0.25 + math.random() * 0.4
                flake.BorderSizePixel = 0
                flake.Parent = snowGui
                Instance.new("UICorner", flake).CornerRadius = UDim.new(1, 0)
                local fallTime = 6 + math.random() * 5
                local drift = (math.random() - 0.5) * 0.15
                local tw = NewYearTweenService:Create(flake, TweenInfo.new(fallTime, Enum.EasingStyle.Linear), {
                    Position = UDim2.new(flake.Position.X.Scale + drift, 0, 1.08, 0),
                })
                tw:Play()
                tw.Completed:Wait()
                flake:Destroy()
            end
        end)
    end
end

do
    task.delay(0.5, function()
        local hatAsset = getOrDownload(HatFilePath, HatUrl)
        if not hatAsset then warn("[QWERTY] snow border download failed") return end

        local function resolveRoot()
            local root = Window and Window.Root
            if root and root:IsA("GuiObject") then return root end
            local okH, header = pcall(function() return Window.Sidebar.Header end)
            if okH and header then
                local node = header.Parent
                while node and node.Parent and not node:IsA("ScreenGui") do
                    if node:IsA("GuiObject") and node.AbsoluteSize.X > 200 and node.AbsoluteSize.Y > 100 then
                        return node
                    end
                    node = node.Parent
                end
                return header
            end
            return nil
        end

        local root = resolveRoot()
        if not root then warn("[QWERTY] Window.Root not found") return end

        local oldGui = NewYearPlayerGui:FindFirstChild("QwertyHeaderDecor")
        if oldGui then oldGui:Destroy() end
        local oldBorder = root:FindFirstChild("SnowBorder")
        if oldBorder then oldBorder:Destroy() end

        local border = Instance.new("ImageLabel")
        border.Name = "SnowBorder"
        border.BackgroundTransparency = 1
        border.BorderSizePixel = 0
        border.AnchorPoint = Vector2.new(0.5, 1)
        border.Image = hatAsset
        border.ImageTransparency = 0
        border.ImageColor3 = Color3.fromRGB(255, 255, 255)
        border.ScaleType = Enum.ScaleType.Stretch
        border.ZIndex = 200
        border.Visible = false
        border.Size = UDim2.new(1, 14, 0, 96)
        border.Position = UDim2.new(0.5, 0, 0, 48)
        border.Parent = root

        RunService:BindToRenderStep("QwertyHeaderDecorSync", Enum.RenderPriority.Last.Value, function()
            if not border.Parent then return end
            border.Visible = qwertyMenuOpen()
            if border.ZIndex < 200 then border.ZIndex = 200 end
        end)
    end)
end
end

local qwertyCleanup = onCleanup
local function qwertyConnect(signal, fn)
	local connection = signal:Connect(fn)
	qwertyCleanup(function() pcall(function() connection:Disconnect() end) end)
	return connection
end
local menuFailures = {}
local function recordFail(what, err)
	menuFailures[#menuFailures + 1] = tostring(what) .. (err and (": " .. tostring(err)) or "")
end
local function reportMenuFailures()
	if #menuFailures == 0 then return end
	if Library and Library.Notify then
		pcall(function()
			Library:Notify({
				Title = "QWERTY HUB",
				Content = "Some menu items failed to build: " .. tostring(#menuFailures),
				Type = "Warning",
				Duration = 6,
			})
		end)
	end
end
pcall(function()
	local svc = game:GetService("SoundService")
	for _, child in ipairs(svc:GetChildren()) do
		if child.Name == "QwertyHubGuiSound" then child:Destroy() end
	end
end)
local MUSIC_FOLDER = "qwerty_hub_gui_decor"
local MUSIC_URL = "https://raw.githubusercontent.com/qwerty-hub-script/carameldance-/main/CHRISMAS_GUI_SOUND.mp3"
local MUSIC_FILE = MUSIC_FOLDER .. "/CHRISMAS_GUI_SOUND.mp3"
local MUSIC_START = 0.05
local MUSIC_FADE = 2.5
local MusicEnabled = true
local MusicVolume = 0.35
local menuMusic = nil
local musicEq = nil
local musicTween = nil
local musicPlayingState = nil
local MusicSoundService = game:GetService("SoundService")
local MusicTweenService = game:GetService("TweenService")
local function ensureMusicFolder()
	if type(makefolder) == "function" then pcall(makefolder, MUSIC_FOLDER) end
end
local function musicAsset()
	if not (type(writefile) == "function" and type(isfile) == "function" and type(getcustomasset) == "function") then
		return nil
	end
	ensureMusicFolder()
	if not isfile(MUSIC_FILE) then
		local okHttp, data = pcall(function() return game:HttpGet(MUSIC_URL) end)
		if okHttp and type(data) == "string" and #data > 100 then
			if not pcall(writefile, MUSIC_FILE, data) then return nil end
		else
			return nil
		end
	end
	local okAsset, asset = pcall(getcustomasset, MUSIC_FILE)
	if okAsset and asset then return asset end
	return nil
end
local musicCreating = false
local function ensureMusic()
	if menuMusic then return menuMusic end
	if musicCreating then
		local deadline = os.clock() + 15
		while musicCreating and not menuMusic and os.clock() < deadline do task.wait(0.1) end
		return menuMusic
	end
	musicCreating = true
	local ok, err = pcall(function()
		local sound = Instance.new("Sound")
		sound.Name = "QwertyHubGuiSound"
		sound.Looped = true
		sound.Volume = MUSIC_START
		sound.Parent = MusicSoundService
		local asset = musicAsset()
		if asset then sound.SoundId = asset end
		local eq = Instance.new("EqualizerSoundEffect")
		eq.LowGain = 3
		eq.MidGain = -12
		eq.HighGain = -24
		eq.Enabled = true
		eq.Parent = sound
		menuMusic, musicEq = sound, eq
	end)
	if not ok then
		musicCreating = false
		recordFail("Menu music", err)
		if type(warn) == "function" then pcall(warn, "[Burmalda.hook] Menu music failed: " .. tostring(err)) end
		return nil
	end
	musicCreating = false
	return menuMusic
end
local function musicStopFade()
	if musicTween then pcall(function() musicTween:Cancel() end) musicTween = nil end
end
local function PlayFromStartWithFade()
	task.spawn(function()
	local sound = ensureMusic()
	if not sound then return end
	if sound.SoundId == nil or sound.SoundId == "" then
		recordFail("Menu music", "no playable SoundId (network, writefile or getcustomasset unavailable)")
		if type(warn) == "function" then pcall(warn, "[Burmalda.hook] Menu music unavailable: could not load the SoundId") end
		return
	end
	if not MusicEnabled then return end
	musicStopFade()
	pcall(function()
		sound:Stop()
		sound.TimePosition = 0
		sound.Volume = MUSIC_START
		if musicEq then musicEq.LowGain, musicEq.MidGain, musicEq.HighGain = 3, -12, -24 end
		task.spawn(function()
			pcall(function() if not sound.IsLoaded then sound.Loaded:Wait() end end)
			pcall(function() sound:Play() end)
		end)
		local volTween = MusicTweenService:Create(sound, TweenInfo.new(MUSIC_FADE, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Volume = MusicVolume })
		if musicEq then
			local eqTween = MusicTweenService:Create(musicEq, TweenInfo.new(MUSIC_FADE, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), { LowGain = 0, MidGain = 0, HighGain = 0 })
			eqTween:Play()
		end
		musicTween = volTween
		volTween:Play()
	end)
	end)
end
local function StopSound()
	musicStopFade()
	if menuMusic then
		pcall(function() menuMusic:Stop() end)
		pcall(function() menuMusic.TimePosition = 0 end)
	end
end
qwertyCleanup(function()
	musicStopFade()
	if menuMusic then
		pcall(function() menuMusic:Stop() end)
		pcall(function() menuMusic:Destroy() end)
		menuMusic = nil
	end
end)
local openBtnRef = openBtn
menuOpen = true
local function syncRuntimeMenuOpen()
	local okO, open = pcall(function() return Window.Open end)
	local okM, min = pcall(function() return Window.Minimized end)
	menuOpen = (not okO) or (open == true and not (okM and min == true))
	if Runtime then Runtime.MenuOpen = menuOpen end
	local wantedMusic = menuOpen == true and MusicEnabled == true
	if wantedMusic ~= musicPlayingState then
		musicPlayingState = wantedMusic
		if wantedMusic then PlayFromStartWithFade() else StopSound() end
	end
	if openBtnRef then
		local okVisible, visible = pcall(function() return openBtnRef.Visible end)
		local wanted = not menuOpen
		if okVisible and visible ~= wanted then
			pcall(function() openBtnRef.Visible = wanted end)
		end
	end
end
local hbConn
pcall(function()
	hbConn = RunService.Heartbeat:Connect(syncRuntimeMenuOpen)
end)
qwertyCleanup(function()
	if hbConn then pcall(function() hbConn:Disconnect() end) end
end)
toggleMenu = function(viaSHIFT)
	pcall(function() Window:Toggle() end)
	syncRuntimeMenuOpen()
end

if openBtnRef then
		qwertyConnect(openBtnRef.MouseButton1Click, function()
		toggleMenu()
	end)
end
task.spawn(function() pcall(syncRuntimeMenuOpen) end)
local TABS = {}
local TAB_ALIAS = { VISUAL = "VISUALS", ESP = "VISUALS", HUD = "MISC", SETTINGS = "CONFIG" }
local TAB_ICONS = { COMBAT = "sword", VISUALS = "eye", WORLD = "globe", MOVEMENT = "footprints", MISC = "wrench", CONFIG = "settings", SETTINGS = "settings" }
local TAB_ORDER = { "COMBAT", "VISUALS", "WORLD", "MOVEMENT", "MISC", "CONFIG", "SETTINGS" }
do
	local wanted = {}
	local base = (Runtime and type(Runtime.TabNames) == "table" and Runtime.TabNames) or { "COMBAT", "VISUALS", "WORLD", "MOVEMENT", "MISC", "CONFIG", "SETTINGS" }
	for _, name in ipairs(base) do wanted[tostring(name):upper()] = true end
	local seen = {}
	for _, name in ipairs(TAB_ORDER) do
		if wanted[name] and not seen[name] then
			seen[name] = true
			local icon = TAB_ICONS[name]
			local okTab, tab = pcall(function() return Window:CreateTab({ Name = name, Icon = icon }) end)
			if not okTab or tab == nil then
				local okPlain, plain = pcall(function() return Window:CreateTab({ Name = name }) end)
				tab = okPlain and plain or nil
			end
			if tab then TABS[name] = tab else recordFail("Tab " .. name, tab) end
		end
	end
end
local function canonicalTab(name)
	name = tostring(name or "CONFIG"):upper()
	name = TAB_ALIAS[name] or name
	if not TABS[name] then
		if name == "MISC" and TABS.CONFIG then name = "CONFIG"
		elseif name == "WORLD" and not TABS.WORLD and TABS.MISC then name = "MISC"
		elseif name == "MOVEMENT" and not TABS.MOVEMENT and TABS.MISC then name = "MISC" end
		if not TABS[name] then name = TABS.CONFIG and "CONFIG" or (TABS.COMBAT and "COMBAT" or next(TABS)) end
	end
	return name
end
columnSections, sectionContents, columnTabs, tabColumns = {}, {}, {}, {}
local tabCache = {}
local function makeColumn(name, side)
	local tab = TABS[name]
	local token = { __qwertyColumn = true, Tab = tab, Side = side, Groups = {} }
	columnSections[token] = {}
	columnTabs[token] = name
	return token
end
local function smartCol(left, right)
	if type(left) == "string" then
		local _, lt, rt = getTab(left)
		return smartCol(lt, rt)
	end
	return right
end
function getTab(name)
	local canon = canonicalTab(name)
	if tabCache[canon] then
		local pair = tabCache[canon]
		return pair[1], pair[2], smartCol
	end
	local left = makeColumn(canon, "Left")
	local right = makeColumn(canon, "Right")
	tabColumns[canon] = { left, right }
	tabCache[canon] = { left, right }
	return left, right, smartCol
end
local DEFAULT_SECTIONS = { COMBAT = "Aimbot", VISUALS = "Players", WORLD = "World", MOVEMENT = "Movement", MISC = "Misc", CONFIG = "Configs" }
function defaultSectionName(parent, featureName)
	local existing = sectionContents[parent]
	if existing then return existing.Name end
	local tabName = columnTabs[parent] or "MISC"
	return DEFAULT_SECTIONS[tabName] or "Misc"
end
function getSection(parent, sectionName)
	local existingContent = sectionContents[parent]
	if existingContent and (not sectionName or existingContent.Name == sectionName) then return existingContent end
	local column = existingContent and existingContent.Column or parent
	if type(column) ~= "table" or not column.__qwertyColumn then
		error("QWERTY sections require a tab column or section content", 2)
	end
	sectionName = sectionName or defaultSectionName(column, "")
	local cached = column.Groups[sectionName]
	if cached then return cached end
	local box
	local method = column.Side == "Left" and "AddLeftGroupbox" or "AddRightGroupbox"
	local okBox, result = pcall(function()
		local target = column.Tab
		local fn = target and target[method]
		if type(fn) == "function" then return fn(target, { Name = sectionName }) end
		return target:AddLeftGroupbox({ Name = sectionName })
	end)
	if not okBox then result = nil end
	if not result then recordFail("Groupbox " .. tostring(sectionName), result) end
	local content = result and (result.List or result) or nil
	local record = { Name = sectionName, Frame = result, Content = content, Column = column }
	column.Groups[sectionName] = record
	if content then sectionContents[content] = record end
	return record
end
local function groupboxOf(parent)
	if parent == nil then return nil end
	if type(parent) == "table" and parent.__qwertyEditor then return parent.Groupbox end
	if type(parent) == "table" and parent.__qwertyColumn then
		local rec = getSection(parent, nil)
		return rec and rec.Frame or nil
	end
	local rec = sectionContents[parent]
	if rec then return rec.Frame end
	if type(parent) == "table" and parent.List ~= nil then return parent end
	if type(parent) == "table" and parent.Frame ~= nil then return parent.Frame end
	return nil
end
local featureRecords = {}
_fFS, _fDD = {}, {}
local function unloaded()
	return Runtime and Runtime.Unloaded == true
end
-- FIXED feature layout: toggle on LEFT, bind button on RIGHT in a row
function createFeature(parent, name, default, callback, hasSettings, flag)
	local okSection, section = pcall(function() return getSection(parent, defaultSectionName(parent, name)) end)
	if not okSection then
		recordFail("Feature " .. tostring(name), section)
		local holder = { Name = name, Groupbox = nil, __qwertyEditor = true, SettingsName = name .. "_Settings" }
		_fFS[name] = function(value)
			if callback and not unloaded() then pcall(callback, value == true) end
		end
		return holder
	end
	local groupbox = section and section.Frame or nil
	local state = default == true
	local toggle, bindApi, row

	if groupbox then
		-- Create a horizontal row Frame inside the groupbox
		local listParent = groupbox.List or groupbox
		row = Instance.new("Frame")
		row.Name = name .. "_Row"
		row.BackgroundTransparency = 1
		row.Size = UDim2.new(1, 0, 0, 28)
		row.LayoutOrder = 100
		row.Parent = listParent

		local layout = Instance.new("UIListLayout", row)
		layout.FillDirection = Enum.FillDirection.Horizontal
		layout.HorizontalAlignment = Enum.HorizontalAlignment.Left
		layout.VerticalAlignment = Enum.VerticalAlignment.Center
		layout.SortOrder = Enum.SortOrder.LayoutOrder
		layout.Padding = UDim.new(0, 6)

		-- Toggle container (left, takes most space)
		local toggleHolder = Instance.new("Frame")
		toggleHolder.Name = "ToggleHolder"
		toggleHolder.BackgroundTransparency = 1
		toggleHolder.Size = UDim2.new(1, -110, 1, 0)
		toggleHolder.LayoutOrder = 1
		toggleHolder.Parent = row

		local okToggle, result = pcall(function()
			local oldParent = listParent
			local prevParent
			-- Use library's toggle creation inside the groupbox but re-parent to holder
			local t = groupbox:CreateToggle({
				Name = name,
				CurrentValue = state,
				Flag = flag,
				Callback = function(value)
					state = value == true
					if callback and not unloaded() then pcall(callback, state) end
				end,
			})
			-- Try to re-parent the toggle's Frame into our holder
			pcall(function()
				if type(t) == "table" and t.Frame and t.Frame.Parent then
					t.Frame.Parent = toggleHolder
					t.Frame.Size = UDim2.new(1, 0, 1, 0)
				end
			end)
			return t
		end)
		if okToggle then toggle = result else recordFail("Feature " .. tostring(name), result) end

		-- Bind button (right, compact)
		local bindBtn = Instance.new("TextButton")
		bindBtn.Name = name .. "_Bind"
		bindBtn.Size = UDim2.new(0, 100, 1, 0)
		bindBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
		bindBtn.BorderSizePixel = 0
		bindBtn.AutoButtonColor = false
		bindBtn.Font = Enum.Font.GothamBold
		bindBtn.TextSize = 12
		bindBtn.TextColor3 = Color3.fromRGB(240, 240, 240)
		bindBtn.Text = "BIND: None"
		bindBtn.LayoutOrder = 2
		bindBtn.Parent = row
		Instance.new("UICorner", bindBtn).CornerRadius = UDim.new(0, 6)
		local bStroke = Instance.new("UIStroke", bindBtn)
		bStroke.Color = Color3.fromRGB(70, 70, 70)
		bStroke.Thickness = 1

		local boundKey, boundMouse, picking = nil, nil, false
		local captureConn

		local function keyName()
			if boundKey then return boundKey.Name end
			if boundMouse then return boundMouse == Enum.UserInputType.MouseButton1 and "LMB" or "RMB" end
			return "None"
		end
		local function updateBindLabel()
			local k = keyName()
			bindBtn.Text = "BIND: " .. (k == "None" and "None" or k)
			if k == "None" then
				bStroke.Color = Color3.fromRGB(70, 70, 70)
			else
				bStroke.Color = Colors.Accent
			end
		end
		local function installPress(ignoreInput)
			if captureConn then captureConn:Disconnect() captureConn = nil end
			if not (boundKey or boundMouse) then return end
			captureConn = qwertyConnect(UserInputService.InputBegan, function(input, gameProcessed)
				if picking or input == ignoreInput then return end
				if Runtime.MenuOpen then return end
				if (boundKey and input.KeyCode == boundKey) or (boundMouse and input.UserInputType == boundMouse) then
					if _fFS[name] then _fFS[name](not S[name]) end
				end
			end)
		end

		bindApi = {}
		function bindApi.Get() return keyName() end
		function bindApi.Set(value, ignoreInput)
			value = value or "None"
			boundKey, boundMouse = nil, nil
			if value == "LMB" or value == "RMB" then
				boundMouse = value == "LMB" and Enum.UserInputType.MouseButton1 or Enum.UserInputType.MouseButton2
			elseif value ~= "None" then
				boundKey = Enum.KeyCode[value]
			end
			updateBindLabel()
			installPress(ignoreInput)
		end
		bindBtn.MouseButton1Click:Connect(function()
			if picking then return end
			picking = true
			bindBtn.Text = "PRESS KEY..."
			if captureConn then captureConn:Disconnect() end
			captureConn = qwertyConnect(UserInputService.InputBegan, function(input, gameProcessed)
				if gameProcessed then return end
				if input.UserInputType == Enum.UserInputType.Keyboard then
					if input.KeyCode == Enum.KeyCode.Escape then bindApi.Set("None", input)
					else bindApi.Set(input.KeyCode.Name, input) end
					picking = false
					if captureConn then captureConn:Disconnect() captureConn = nil end
				elseif input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.MouseButton2 then
					bindApi.Set(input.UserInputType == Enum.UserInputType.MouseButton1 and "LMB" or "RMB", input)
					picking = false
					if captureConn then captureConn:Disconnect() captureConn = nil end
				end
			end)
		end)
		updateBindLabel()
		Runtime.BindApis[name] = bindApi
		Runtime.BindDisplay[name] = bindApi
	else
		recordFail("Feature " .. tostring(name), "no groupbox")
	end

	if not state and callback and not unloaded() then pcall(callback, false) end
	local editor = { Name = name, Groupbox = groupbox, __qwertyEditor = true, SettingsName = name .. "_Settings", Row = row }
	featureRecords[editor] = { Name = name, Toggle = toggle, Section = section, Column = section.Column }
	_fFS[name] = function(value)
		state = value == true
		if toggle then pcall(function() toggle:Set(state, true) end) end
		if callback and not unloaded() then pcall(callback, state) end
	end
	return editor
end

function addSlider(p, name, min, max, def, callback, flag)
	local groupbox = groupboxOf(p)
	local function noop(value) return value end
	if not groupbox then
		recordFail("Slider " .. tostring(name), "no groupbox")
		return noop
	end
	local okSlider, slider = pcall(function()
		return groupbox:CreateSlider({
			Name = name,
			Range = { min, max },
			Increment = 1,
			CurrentValue = def,
			Flag = flag,
			Callback = function(value)
				if callback then pcall(callback, value) end
			end,
		})
	end)
	if not okSlider or slider == nil then
		recordFail("Slider " .. tostring(name), slider)
		return noop
	end
	return function(value, silent)
		pcall(function() slider:Set(value, silent == true) end)
	end
end
function addDropdown(p, name, options, defIdx, callback, flag)
	local groupbox = groupboxOf(p)
	local function noop(value) return value end
	if not groupbox then
		recordFail("Dropdown " .. tostring(name), "no groupbox")
		return noop
	end
	options = options or {}
	local defOption = options[defIdx] or options[1]
	local okDropdown, dropdown = pcall(function()
		return groupbox:CreateDropdown({
			Name = name,
			Options = options,
			CurrentOption = defOption,
			AllowNone = false,
			Flag = flag,
			Callback = function(option)
				if callback then pcall(callback, option) end
			end,
		})
	end)
	if not okDropdown or dropdown == nil then
		recordFail("Dropdown " .. tostring(name), dropdown)
		return noop
	end
	local function setValue(value, silent)
		if value == nil then return end
		pcall(function() dropdown:Set(value, silent == true) end)
	end
	local parentKey = type(p) == "table" and (p.SettingsName or p.Name) or nil
	if parentKey and parentKey ~= "" then
		_fDD[parentKey .. "_" .. name] = setValue
	else
		_fDD[name] = setValue
	end
	return setValue
end
function addColor(p, name, callback, defaultColor, flag)
	local groupbox = groupboxOf(p)
	local function noop(value) return value end
	if not groupbox then
		recordFail("Color " .. tostring(name), "no groupbox")
		return noop
	end
	local okColor, picker = pcall(function()
		return groupbox:CreateColorPicker({
			Name = name,
			Color = defaultColor or Color3.new(1, 1, 1),
			Flag = flag,
			Callback = function(c)
				if callback then pcall(callback, c) end
			end,
		})
	end)
	if not okColor or picker == nil then
		recordFail("Color " .. tostring(name), picker)
		return noop
	end
	return function(value, silent)
		pcall(function() picker:Set(value, silent == true) end)
	end
end
function addBind(p, name, def, onPress, onChanged)
	local featureRecord = featureRecords[p]
	local groupbox = groupboxOf(p)
	local parent = groupbox and (groupbox.List or groupbox) or nil
	if not parent then
		recordFail("Bind " .. tostring(name), "no groupbox")
		local api = {}
		function api.Get() return "None" end
		function api.Set() end
		if Runtime and Runtime.BindApis then
			Runtime.BindApis[(featureRecord and featureRecord.Name) or name] = api
		end
		return api
	end
	local button = Instance.new("TextButton")
	button.Name = name
	button.Size = UDim2.new(1, 0, 0, 20)
	button.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
	button.BorderSizePixel = 0
	button.AutoButtonColor = false
	button.Font = Enum.Font.Gotham
	button.TextSize = 13
	button.TextColor3 = Color3.fromRGB(243, 243, 238)
	button.Text = "[" .. tostring(def or "None") .. "]"
	button.LayoutOrder = 1000
	button.Parent = parent
	local corner = Instance.new("UICorner", button)
	corner.CornerRadius = UDim.new(0, 6)
	local boundKey, boundMouse, picking = nil, nil, false
	local pressConn, captureConn
	local function keyName()
		if boundKey then return boundKey.Name end
		if boundMouse then return boundMouse == Enum.UserInputType.MouseButton1 and "LMB" or "RMB" end
		return "None"
	end
	local function installPress(ignoreInput)
		if pressConn then pressConn:Disconnect() pressConn = nil end
		if not (boundKey or boundMouse) then return end
		pressConn = qwertyConnect(UserInputService.InputBegan, function(input, gameProcessed)
			if picking or input == ignoreInput then return end
			if (boundKey and input.KeyCode == boundKey) or (boundMouse and input.UserInputType == boundMouse) then
				if onPress then onPress() end
			end
		end)
	end
	local api = {}
	function api.Get() return keyName() end
	function api.Set(value, ignoreInput)
		value = value or "None"
		boundKey, boundMouse = nil, nil
		if value == "LMB" or value == "RMB" then
			boundMouse = value == "LMB" and Enum.UserInputType.MouseButton1 or Enum.UserInputType.MouseButton2
		elseif value ~= "None" then
			boundKey = Enum.KeyCode[value]
		end
		button.Text = "[" .. tostring(value) .. "]"
		installPress(ignoreInput)
		if onChanged then onChanged(api.Get()) end
	end
	button.MouseButton1Click:Connect(function()
		if picking then return end
		picking = true
		button.Text = "[...]"
		if captureConn then captureConn:Disconnect() end
		captureConn = qwertyConnect(UserInputService.InputBegan, function(input, gameProcessed)
			if gameProcessed then return end
			if input.UserInputType == Enum.UserInputType.Keyboard then
				if input.KeyCode == Enum.KeyCode.Escape then api.Set("None", input)
				else api.Set(input.KeyCode.Name, input) end
				picking = false
				if captureConn then captureConn:Disconnect() captureConn = nil end
			elseif input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.MouseButton2 then
				api.Set(input.UserInputType == Enum.UserInputType.MouseButton1 and "LMB" or "RMB", input)
				picking = false
				if captureConn then captureConn:Disconnect() captureConn = nil end
			end
		end)
	end)
	if def and def ~= "None" then api.Set(def) end
	if Runtime and Runtime.BindApis then
		Runtime.BindApis[(featureRecord and featureRecord.Name) or name] = api
	end
	if Runtime and Runtime.BindDisplay then
		Runtime.BindDisplay[(featureRecord and featureRecord.Name) or name] = api
	end
	return api
end
setMenuAccent = function(c)
	pcall(function()
		if Library and Library.Theme and typeof(Library.Theme) == "table" and typeof(c) == "Color3" then
			Library.Theme.Accent = c
		end
	end)
end
selectTab = function(name)
	local canon = canonicalTab(tostring(name or "CONFIG"))
	local tab = TABS[canon]
	if tab then pcall(function() Window:SelectTab(tab) end) end
end

_G._BURMALDA_getTab = getTab
_G._BURMALDA_getSection = getSection
_G._BURMALDA_createFeature = createFeature
_G._BURMALDA_addSlider = addSlider
_G._BURMALDA_addDropdown = addDropdown
_G._BURMALDA_addColor = addColor
_G._BURMALDA_addBind = addBind
_G._BURMALDA_setMenuAccent = setMenuAccent

-- ============================================================================
-- BINDS OVERLAY (QWERTY BINDS)
-- ============================================================================
local bindsGui = Instance.new("ScreenGui")
bindsGui.Name = "QwertyBinds"
bindsGui.IgnoreGuiInset = true
bindsGui.ResetOnSpawn = false
bindsGui.DisplayOrder = 999997
bindsGui.Enabled = false
bindsGui.Parent = NewYearPlayerGui or uiParent
Runtime.BindsGui = bindsGui

local bindsFrame = Instance.new("Frame")
bindsFrame.Name = "BindsFrame"
bindsFrame.AnchorPoint = Vector2.new(1, 0)
bindsFrame.Position = UDim2.new(1, -20, 0, 120)
bindsFrame.Size = UDim2.new(0, 240, 0, 300)
bindsFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
bindsFrame.BackgroundTransparency = 0.15
bindsFrame.BorderSizePixel = 0
bindsFrame.Parent = bindsGui
Instance.new("UICorner", bindsFrame).CornerRadius = UDim.new(0, 10)
local bindsStroke = Instance.new("UIStroke", bindsFrame)
bindsStroke.Color = Color3.fromRGB(60, 60, 60)
bindsStroke.Thickness = 1

local bindsTitle = Instance.new("TextLabel")
bindsTitle.Size = UDim2.new(1, -20, 0, 30)
bindsTitle.Position = UDim2.new(0, 10, 0, 8)
bindsTitle.BackgroundTransparency = 1
bindsTitle.Font = Enum.Font.GothamBold
bindsTitle.TextSize = 15
bindsTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
bindsTitle.TextXAlignment = Enum.TextXAlignment.Left
bindsTitle.Text = "QWERTY BINDS"
bindsTitle.Parent = bindsFrame

local bindsScroll = Instance.new("ScrollingFrame")
bindsScroll.Size = UDim2.new(1, -16, 1, -48)
bindsScroll.Position = UDim2.new(0, 8, 0, 40)
bindsScroll.BackgroundTransparency = 1
bindsScroll.BorderSizePixel = 0
bindsScroll.ScrollBarThickness = 3
bindsScroll.ScrollBarImageColor3 = Color3.fromRGB(120, 120, 120)
bindsScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
bindsScroll.Parent = bindsFrame
local bindsLayout = Instance.new("UIListLayout", bindsScroll)
bindsLayout.Padding = UDim.new(0, 4)
bindsLayout.SortOrder = Enum.SortOrder.LayoutOrder

local function refreshBindsOverlay()
	for _, child in ipairs(bindsScroll:GetChildren()) do
		if child:IsA("Frame") then child:Destroy() end
	end
	local shown = 0
	for name, api in pairs(Runtime.BindDisplay) do
		local key = api.Get and api.Get() or "None"
		if key and key ~= "None" then
			local row = Instance.new("Frame")
			row.Size = UDim2.new(1, -8, 0, 22)
			row.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
			row.BackgroundTransparency = 0.3
			row.BorderSizePixel = 0
			row.LayoutOrder = shown
			row.Parent = bindsScroll
			Instance.new("UICorner", row).CornerRadius = UDim.new(0, 5)
			local label = Instance.new("TextLabel")
			label.Size = UDim2.new(1, -10, 1, 0)
			label.Position = UDim2.new(0, 6, 0, 0)
			label.BackgroundTransparency = 1
			label.Font = Enum.Font.Gotham
			label.TextSize = 12
			label.TextColor3 = Color3.fromRGB(230, 230, 230)
			label.TextXAlignment = Enum.TextXAlignment.Left
			label.Text = tostring(name) .. "  →  " .. tostring(key)
			label.Parent = row
			shown += 1
		end
	end
	bindsScroll.CanvasSize = UDim2.new(0, 0, 0, math.max(0, shown * 26))
	bindsFrame.Visible = shown > 0
end
Runtime.RefreshBindsOverlay = refreshBindsOverlay
task.spawn(function()
	while not Runtime.Unloaded do
		pcall(refreshBindsOverlay)
		task.wait(1)
	end
end)
RunService.RenderStepped:Connect(function()
	if Runtime.Unloaded then return end
	bindsGui.Enabled = S.ShowBindsMenu and not qwertyMenuOpen()
end)

-- ============================================================================
-- DAMAGE INDICATORS + HIT/KILL SOUNDS
-- ============================================================================
local HitSoundService = game:GetService("SoundService")
local function playSoundEffect(id)
	local s = Instance.new("Sound")
	s.SoundId = "rbxassetid://" .. tostring(id)
	s.Volume = 0.5
	s.Parent = HitSoundService
	s:Play()
	task.delay(2, function() pcall(function() s:Destroy() end) end)
end
Runtime.PlaySoundEffect = playSoundEffect

local damageDrawings = {}
Runtime.DamageNumbers = damageDrawings

local function spawnDamageText(player, amount, position)
	if not S.DamageNumbers then return end
	local text = newDrawing("Text")
	if not text then return end
	text.Text = "-" .. tostring(math.floor(amount))
	text.Size = 18
	text.Font = 2
	text.Center = true
	text.Outline = true
	text.OutlineColor = Color3.new(0, 0, 0)
	text.Color = Colors.Damage
	text.Visible = true
	text.Transparency = 1
	local startX, startY, startZ = Runtime.Shared.Project(position)
	if not startX or startZ <= 0 then releaseDrawing(text); return end
	table.insert(damageDrawings, {
		Text = text,
		Player = player,
		StartTime = os.clock(),
		StartPos = Vector3.new(startX, startY, 0),
		Amount = amount,
	})
end
Runtime.SpawnDamageText = spawnDamageText

RunService.RenderStepped:Connect(function(dt)
	if Runtime.Unloaded then return end
	local now = os.clock()
	for i = #damageDrawings, 1, -1 do
		local item = damageDrawings[i]
		local age = now - item.StartTime
		if age > 1.2 then
			releaseDrawing(item.Text)
			table.remove(damageDrawings, i)
		else
			local yOffset = age * 40
			local alpha = math.clamp(1 - age / 1.2, 0, 1)
			item.Text.Position = Vector2.new(item.StartPos.X, item.StartPos.Y - yOffset)
			item.Text.Transparency = alpha
			item.Text.Size = math.floor(18 + (1 - alpha) * 6)
		end
	end
end)

-- damage detection via health tracking
local healthCache = {}
task.spawn(function()
	while not Runtime.Unloaded do
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer then
				local char = player.Character
				local hum = char and char:FindFirstChildOfClass("Humanoid")
				if hum then
					local prev = healthCache[player]
					if prev and hum.Health < prev then
						local damage = prev - hum.Health
						local root = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Head")
						if root then
							local pos = root.Position + Vector3.new(0, 2.5, 0)
							spawnDamageText(player, damage, pos)
						end
						if S.HitSound then
							playSoundEffect(6895079853)
						end
						if S.KillSound and hum.Health <= 0 then
							playSoundEffect(9118823100)
						end
					end
					healthCache[player] = hum.Health
				else
					healthCache[player] = nil
				end
			end
		end
		task.wait(0.05)
	end
end)

-- ============================================================================
-- BULLET / ARROW TRACERS
-- ============================================================================
local tracerDrawings = {}
Runtime.TracerDrawings = tracerDrawings

local function spawnTracer(from, to)
	if not (S.BulletTracer or S.ArrowTracer) then return end
	local line = newDrawing("Line")
	if not line then return end
	line.From = from
	line.To = to
	line.Color = Colors.Tracer
	line.Thickness = 2
	line.Transparency = 0.1
	line.Visible = true
	table.insert(tracerDrawings, {
		Line = line,
		StartTime = os.clock(),
	})
end
Runtime.SpawnTracer = spawnTracer

RunService.RenderStepped:Connect(function(dt)
	if Runtime.Unloaded then return end
	local now = os.clock()
	for i = #tracerDrawings, 1, -1 do
		local item = tracerDrawings[i]
		local age = now - item.StartTime
		if age > 0.35 then
			releaseDrawing(item.Line)
			table.remove(tracerDrawings, i)
		else
			item.Line.Transparency = math.clamp(age / 0.35, 0, 1)
		end
	end
end)

-- tracer hook on tool activations
do
	local tracerConn
	local function tryHookTracer()
		if tracerConn then return end
		tracerConn = UIS.InputBegan:Connect(function(input, gp)
			if gp then return end
			if input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
			if Runtime.MenuOpen then return end
			if not (S.BulletTracer or S.ArrowTracer) then return end
			local char = LocalPlayer.Character
			local root = char and char:FindFirstChild("HumanoidRootPart")
			if not root then return end
			local target = Runtime.Aim and (Runtime.Aim.CurrentPosition or Runtime.Aim.SilentPosition)
			if not target then
				local look = Camera.CFrame.LookVector
				target = Camera.CFrame.Position + look * 500
			end
			spawnTracer(Camera.CFrame.Position, target)
		end)
		onCleanup(function() if tracerConn then pcall(function() tracerConn:Disconnect() end) end end)
	end
	tryHookTracer()
end

-- ============================================================================
-- CROSSHAIRS (custom styles incl. Kolovrat) with adjustable transparency
-- ============================================================================
local crosshairDrawings = {}
Runtime.CrosshairDrawings = crosshairDrawings

local function clearCrosshair()
	for _, obj in ipairs(crosshairDrawings) do
		releaseDrawing(obj)
	end
	crosshairDrawings = {}
	Runtime.CrosshairDrawings = crosshairDrawings
end
Runtime.ClearCrosshair = clearCrosshair

local function drawCrosshairStyle(style)
	clearCrosshair()
	if not S.CrosshairEnabled then return end
	local cx = Camera.ViewportSize.X * 0.5
	local cy = Camera.ViewportSize.Y * 0.5
	local size = S.CrosshairSize
	local thick = S.CrosshairThickness
	local gap = S.CrosshairGap
	local col = Colors.Crosshair
	local transp = math.clamp(S.CrosshairTransparency, 0, 1)

	local function line(x1, y1, x2, y2)
		local l = newDrawing("Line")
		if not l then return end
		l.From = Vector2.new(x1, y1)
		l.To = Vector2.new(x2, y2)
		l.Color = col
		l.Thickness = thick
		l.Transparency = transp
		l.Visible = true
		table.insert(crosshairDrawings, l)
	end
	local function circle(radius, filled)
		local c = newDrawing("Circle")
		if not c then return end
		c.Position = Vector2.new(cx, cy)
		c.Radius = radius
		c.NumSides = 40
		c.Thickness = thick
		c.Filled = filled or false
		c.Color = col
		c.Transparency = transp
		c.Visible = true
		table.insert(crosshairDrawings, c)
	end

	if style == "Cross" then
		line(cx - size - gap, cy, cx - gap, cy)
		line(cx + gap, cy, cx + size + gap, cy)
		line(cx, cy - size - gap, cx, cy - gap)
		line(cx, cy + gap, cx, cy + size + gap)
	elseif style == "Dot" then
		circle(thick, true)
	elseif style == "Circle" then
		circle(size, false)
	elseif style == "T-Cross" then
		line(cx - size - gap, cy, cx - gap, cy)
		line(cx + gap, cy, cx + size + gap, cy)
		line(cx, cy - size - gap, cx, cy - gap)
	elseif style == "X-Cross" then
		line(cx - size - gap, cy - size - gap, cx - gap, cy - gap)
		line(cx + gap, cy + gap, cx + size + gap, cy + size + gap)
		line(cx - size - gap, cy + size + gap, cx - gap, cy + gap)
		line(cx + gap, cy - gap, cx + size + gap, cy - size - gap)
	elseif style == "Kolovrat" then
		local armLen = size * 1.6
		local armWidth = size * 0.55
		for i = 0, 7 do
			local angle = math.rad(i * 45)
			local dx = math.cos(angle)
			local dy = math.sin(angle)
			line(cx + dx * gap, cy + dy * gap, cx + dx * armLen, cy + dy * armLen)
			local px = -dy
			local py = dx
			line(cx + dx * armLen, cy + dy * armLen,
				 cx + dx * armLen + px * armWidth, cy + dy * armLen + py * armWidth)
		end
		circle(size * 0.25, true)
	elseif style == "Star" then
		local points = {}
		for i = 0, 4 do
			local angle = math.rad(-90 + i * 144)
			points[#points + 1] = Vector2.new(cx + math.cos(angle) * size, cy + math.sin(angle) * size)
		end
		for i = 1, 5 do
			local a = points[i]
			local b = points[(i % 5) + 1]
			line(a.X, a.Y, b.X, b.Y)
		end
	elseif style == "Diamond" then
		line(cx, cy - size, cx + size, cy)
		line(cx + size, cy, cx, cy + size)
		line(cx, cy + size, cx - size, cy)
		line(cx - size, cy, cx, cy - size)
	elseif style == "Chevron" then
		line(cx - size, cy - size, cx, cy)
		line(cx, cy, cx - size, cy + size)
		line(cx + size, cy - size, cx, cy)
		line(cx, cy, cx + size, cy + size)
	end
end
Runtime.DrawCrosshairStyle = drawCrosshairStyle

-- redraw crosshair only when settings change (not every frame) to avoid flicker
RunService.RenderStepped:Connect(function()
	if Runtime.Unloaded then return end
	if not S.CrosshairEnabled then
		if #crosshairDrawings > 0 then clearCrosshair() end
		return
	end
	if #crosshairDrawings == 0 then
		drawCrosshairStyle(S.CrosshairStyle)
	end
end)

-- ============================================================================
-- ZOOM (bind-controlled) - fixed: only active while key held, no auto-enable
-- ============================================================================
local ZoomState = { Active = false, OriginalFOV = nil }
Runtime.ZoomState = ZoomState

local function applyZoom(active)
	if Runtime.Unloaded then return end
	if active then
		if ZoomState.Active then return end
		ZoomState.Active = true
		ZoomState.OriginalFOV = Camera.FieldOfView
		Camera.FieldOfView = S.ZoomFOV
	else
		if not ZoomState.Active then return end
		ZoomState.Active = false
		if ZoomState.OriginalFOV then
			Camera.FieldOfView = ZoomState.OriginalFOV
			ZoomState.OriginalFOV = nil
		end
	end
end
Runtime.ApplyZoom = applyZoom

local function matchesZoomBind(input)
	local bind = S.ZoomBind
	if not bind or bind == "None" then return false end
	if input.UserInputType == Enum.UserInputType.MouseButton1 and bind == "LMB" then return true end
	if input.UserInputType == Enum.UserInputType.MouseButton2 and bind == "RMB" then return true end
	if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode and input.KeyCode.Name == bind then return true end
	return false
end

UIS.InputBegan:Connect(function(input, gp)
	if Runtime.Unloaded or gp then return end
	if Runtime.MenuOpen then return end
	if matchesZoomBind(input) then applyZoom(true) end
end)
UIS.InputEnded:Connect(function(input)
	if Runtime.Unloaded then return end
	if matchesZoomBind(input) then applyZoom(false) end
end)

-- ============================================================================
-- PANIC KEY
-- ============================================================================
UIS.InputBegan:Connect(function(input, gp)
	if gp or Runtime.Unloaded then return end
	if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
	if input.KeyCode.Name == S.PanicKey then
		for key, value in pairs(S) do
			if type(value) == "boolean" and key ~= "UIAnimations" and key ~= "ShowBindsMenu" then
				S[key] = false
				if _fFS[key] then pcall(_fFS[key], false) end
			end
		end
		if Runtime.Aim and Runtime.Aim.Restore then pcall(Runtime.Aim.Restore) end
		if Runtime.Visuals and Runtime.Visuals.Clear then pcall(Runtime.Visuals.Clear) end
		if Runtime.Environment and Runtime.Environment.Restore then pcall(Runtime.Environment.Restore) end
		clearCrosshair()
		if Library and Library.Notify then
			pcall(function()
				Library:Notify({ Title = "QWERTY HUB", Content = "Panic! All features disabled.", Type = "Warning", Duration = 3 })
			end)
		end
	end
end)

-- ============================================================================
-- SHARED
-- ============================================================================
do
	local Shared = {}
	Runtime.Shared = Shared

	function Shared.Character()
		return LocalPlayer and LocalPlayer.Character or nil
	end

	function Shared.Root(character)
		character = character or Shared.Character()
		if not character then return nil end
		return character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso")
	end

	function Shared.Humanoid(character)
		character = character or Shared.Character()
		return character and character:FindFirstChildOfClass("Humanoid") or nil
	end

	function Shared.Project(position)
		if not Camera or not position then return nil end
		local ok, point, onScreen = pcall(Camera.WorldToViewportPoint, Camera, position)
		if not ok or not point then return nil end
		return point.X, point.Y, point.Z, onScreen == nil or onScreen == true
	end

	function Shared.ToolName(character)
		local tool = character and character:FindFirstChildOfClass("Tool")
		return tool and tool.Name or ""
	end

	function Shared.IsTeammate(player)
		if not player then return false end
		if player == LocalPlayer then return true end
		if player.Neutral or LocalPlayer.Neutral then return false end
		return player.Team ~= nil and player.Team == LocalPlayer.Team
	end

	function Shared.WallClear(position, targetModel)
		if not Camera then return false end
		local origin = Camera.CFrame.Position
		local direction = position - origin
		if direction.Magnitude <= 0.01 then return true end
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = {Shared.Character()}
		params.IgnoreWater = true
		Runtime.RaycastBypass += 1
		local ok, result = pcall(workspace.Raycast, workspace, origin, direction, params)
		Runtime.RaycastBypass -= 1
		if not ok then return true end
		if not result or not result.Instance then return true end
		if targetModel and result.Instance:IsDescendantOf(targetModel) then return true end
		return false
	end

	function Shared.KeyDown(key)
		if key == "Always" then return true end
		if key == "RMB" or key == "LMB" then
			local button = key == "RMB" and Enum.UserInputType.MouseButton2 or Enum.UserInputType.MouseButton1
			local ok, down = pcall(UIS.IsMouseButtonPressed, UIS, button)
			return ok and down == true
		end
		local code = key == "LeftAlt" and Enum.KeyCode.LeftAlt
			or key == "LeftControl" and Enum.KeyCode.LeftControl
			or key == "LeftShift" and Enum.KeyCode.LeftShift
			or type(key) == "string" and Enum.KeyCode[key] or nil
		if not code then return false end
		local ok, down = pcall(UIS.IsKeyDown, UIS, code)
		return ok and down == true
	end
end

-- ============================================================================
-- MOVEMENT
-- ============================================================================
local PhysicsService = game:GetService("PhysicsService")

local Movement = {
	SpeedEnabled = false,
	OriginalWalkSpeed = 16,
	FlyEnabled = false,
	FlyCFrame = nil,
	NoclipEnabled = false,
	NoclipPartsCache = {},
	NoclipLastChar = nil,
	Keys = {},
}
Runtime.Movement = Movement

local noclipGroupReady = false
local function ensureNoclipGroup()
	if noclipGroupReady then return true end
	local ok = pcall(function() PhysicsService:CreateCollisionGroup("BurmaldaNC") end)
	if ok or true then
		pcall(function() PhysicsService:CollisionGroupSetCollidable("BurmaldaNC", "Default", false) end)
		noclipGroupReady = true
		return true
	end
	return false
end

local function applyNoclipToCharacter(character)
	if not character then return end
	if Movement.NoclipLastChar == character then return end
	Movement.NoclipLastChar = character
	for _, obj in ipairs(Movement.NoclipPartsCache) do
		if typeof(obj) == "RBXScriptConnection" then pcall(function() obj:Disconnect() end) end
	end
	Movement.NoclipPartsCache = {}
	if not ensureNoclipGroup() then return end
	local flying = Movement.FlyEnabled
	for _, desc in ipairs(character:GetDescendants()) do
		if desc:IsA("BasePart") then
			if flying then
				pcall(function() PhysicsService:SetPartCollisionGroup(desc, "BurmaldaNC") end)
			else
				local name = desc.Name
				if name ~= "HumanoidRootPart" and name ~= "LeftHand" and name ~= "RightHand"
				   and name ~= "LeftFoot" and name ~= "RightFoot" then
					pcall(function() PhysicsService:SetPartCollisionGroup(desc, "BurmaldaNC") end)
				end
			end
		end
	end
	local conn = character.DescendantAdded:Connect(function(desc)
		if Movement.NoclipEnabled and desc:IsA("BasePart") then
			if Movement.FlyEnabled then
				pcall(function() PhysicsService:SetPartCollisionGroup(desc, "BurmaldaNC") end)
			else
				local name = desc.Name
				if name ~= "HumanoidRootPart" and name ~= "LeftHand" and name ~= "RightHand"
				   and name ~= "LeftFoot" and name ~= "RightFoot" then
					pcall(function() PhysicsService:SetPartCollisionGroup(desc, "BurmaldaNC") end)
				end
			end
		end
	end)
	table.insert(Movement.NoclipPartsCache, conn)
end

local function removeNoclipFromCharacter(character)
	if not character then return end
	for _, obj in ipairs(Movement.NoclipPartsCache) do
		if typeof(obj) == "Instance" and obj:IsA("BasePart") then
			pcall(function() PhysicsService:SetPartCollisionGroup(obj, "Default") end)
		elseif typeof(obj) == "RBXScriptConnection" then
			pcall(function() obj:Disconnect() end)
		end
	end
	Movement.NoclipPartsCache = {}
	Movement.NoclipLastChar = nil
end

UIS.InputBegan:Connect(function(input, gp)
	if gp then return end
	if input.UserInputType == Enum.UserInputType.Keyboard then
		Movement.Keys[input.KeyCode] = true
	end
end)
UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Keyboard then
		Movement.Keys[input.KeyCode] = nil
	end
end)

local function updateFly(dt)
	local character = LocalPlayer.Character
	if not character then return end
	local root = character:FindFirstChild("HumanoidRootPart")
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not root or not humanoid then return end
	humanoid.AutoRotate = false
	root.AssemblyLinearVelocity = Vector3.zero
	root.AssemblyAngularVelocity = Vector3.zero
	local camCF = workspace.CurrentCamera.CFrame
	local moveDir = Vector3.zero
	if Movement.Keys[Enum.KeyCode.W] then moveDir = moveDir + camCF.LookVector end
	if Movement.Keys[Enum.KeyCode.S] then moveDir = moveDir - camCF.LookVector end
	if Movement.Keys[Enum.KeyCode.A] then moveDir = moveDir - camCF.RightVector end
	if Movement.Keys[Enum.KeyCode.D] then moveDir = moveDir + camCF.RightVector end
	if Movement.Keys[Enum.KeyCode.E] or Movement.Keys[Enum.KeyCode.Space] then
		moveDir = moveDir + Vector3.new(0, 1, 0)
	end
	if Movement.Keys[Enum.KeyCode.Q] or Movement.Keys[Enum.KeyCode.LeftControl] then
		moveDir = moveDir - Vector3.new(0, 1, 0)
	end
	local speed = S.FlySpeed or 50
	if moveDir.Magnitude > 0 then
		Movement.FlyCFrame = Movement.FlyCFrame + moveDir.Unit * speed * dt
	end
	root.CFrame = Movement.FlyCFrame
end

local function applySpeed()
	local character = LocalPlayer.Character
	if not character then return end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if humanoid and humanoid.WalkSpeed ~= S.SpeedValue then
		humanoid.WalkSpeed = S.SpeedValue
	end
end

Runtime.FeatureHandlers.Fly = function(value)
	if value then
		local character = LocalPlayer.Character
		if not character then return end
		local root = character:FindFirstChild("HumanoidRootPart")
		if not root then return end
		Movement.FlyEnabled = true
		Movement.FlyCFrame = root.CFrame
		Movement.NoclipLastChar = nil
		if Movement.NoclipEnabled then applyNoclipToCharacter(character) end
	else
		Movement.FlyEnabled = false
		local character = LocalPlayer.Character
		if character then
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if humanoid then humanoid.AutoRotate = true end
			Movement.NoclipLastChar = nil
			if Movement.NoclipEnabled then applyNoclipToCharacter(character) end
		end
	end
end

Runtime.FeatureHandlers.Speed = function(value)
	local character = LocalPlayer.Character
	if not character then return end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not humanoid then return end
	if value then
		Movement.SpeedEnabled = true
		Movement.OriginalWalkSpeed = humanoid.WalkSpeed
		humanoid.WalkSpeed = S.SpeedValue or 24
	else
		Movement.SpeedEnabled = false
		humanoid.WalkSpeed = Movement.OriginalWalkSpeed
	end
end
-- crack by insacy
Runtime.FeatureHandlers.SpeedValue = function() if Movement.SpeedEnabled then applySpeed() end end

Runtime.FeatureHandlers.Noclip = function(value)
	if value then
		Movement.NoclipEnabled = true
		applyNoclipToCharacter(LocalPlayer.Character)
	else
		Movement.NoclipEnabled = false
		removeNoclipFromCharacter(LocalPlayer.Character)
	end
end

Runtime.FeatureHandlers.JumpPower = function(value)
	local char = LocalPlayer.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum then
		if value then
			Movement.OriginalJumpPower = hum.JumpPower
			hum.JumpPower = S.JumpPowerValue
			hum.UseJumpPower = true
		else
			hum.JumpPower = Movement.OriginalJumpPower or 50
		end
	end
end

Runtime.FeatureHandlers.InfiniteJump = function(value)
	if value then
		Movement.InfiniteJumpConn = RunService.Heartbeat:Connect(function()
			local char = LocalPlayer.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if hum and hum:GetState() ~= Enum.HumanoidStateType.Jumping and hum:GetState() ~= Enum.HumanoidStateType.Freefall then
				hum:ChangeState(Enum.HumanoidStateType.Jumping)
			end
		end)
	else
		if Movement.InfiniteJumpConn then
			pcall(function() Movement.InfiniteJumpConn:Disconnect() end)
			Movement.InfiniteJumpConn = nil
		end
	end
end

Runtime.FeatureHandlers.BunnyHop = function(value)
	if value then
		Movement.BunnyHopConn = RunService.Heartbeat:Connect(function()
			local char = LocalPlayer.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if hum and hum:GetState() == Enum.HumanoidStateType.Landed then
				hum:ChangeState(Enum.HumanoidStateType.Jumping)
			end
		end)
	else
		if Movement.BunnyHopConn then
			pcall(function() Movement.BunnyHopConn:Disconnect() end)
			Movement.BunnyHopConn = nil
		end
	end
end

Runtime.FeatureHandlers.NoFallDamage = function(value)
	if value then
		Movement.FallConn = RunService.Heartbeat:Connect(function()
			local char = LocalPlayer.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if hum and hum:GetState() == Enum.HumanoidStateType.Freefall then
				hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
			end
		end)
	else
		if Movement.FallConn then
			pcall(function() Movement.FallConn:Disconnect() end)
			Movement.FallConn = nil
		end
		local char = LocalPlayer.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if hum then hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true) end
	end
end

Runtime.FeatureHandlers.ThirdPerson = function(value)
	LocalPlayer.CameraMode = value and Enum.CameraMode.Classic or Enum.CameraMode.LockFirstPerson
	if value then
		LocalPlayer.CameraMaxZoomDistance = S.ThirdPersonDistance
	else
		LocalPlayer.CameraMaxZoomDistance = 0
	end
end

function Movement.TeleportToMouse()
	local character = LocalPlayer.Character
	if not character then return false end
	local root = character:FindFirstChild("HumanoidRootPart")
	if not root then return false end
	local camera = workspace.CurrentCamera
	if not camera then return false end
	local rayOrigin = camera.CFrame.Position
	local rayDirection = camera.CFrame.LookVector * 1000
	local result = workspace:Raycast(rayOrigin, rayDirection)
	if result then
		root.CFrame = CFrame.new(result.Position + Vector3.new(0, 3, 0))
	else
		root.CFrame = CFrame.new(rayOrigin + camera.CFrame.LookVector * 100)
	end
	return true
end

local tpKey = Enum.KeyCode.T
UIS.InputBegan:Connect(function(input, gp)
	if gp then return end
	if S.TeleportMouse and input.KeyCode == tpKey then
		Movement.TeleportToMouse()
	end
end)

function Movement.Update(dt)
	if Movement.FlyEnabled then updateFly(dt) end
	if Movement.SpeedEnabled then applySpeed() end
end

Players.LocalPlayer.CharacterAdded:Connect(function(character)
	character:WaitForChild("HumanoidRootPart")
	task.wait(0.5)
	if Movement.NoclipEnabled then applyNoclipToCharacter(character) end
end)

function Movement.Restore()
	Movement.FlyEnabled = false
	Movement.SpeedEnabled = false
	Movement.NoclipEnabled = false
	Movement.Keys = {}
	local character = LocalPlayer.Character
	if character then
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if humanoid then
			humanoid.AutoRotate = true
			humanoid.WalkSpeed = 16
		end
	end
	removeNoclipFromCharacter(character)
end

onCleanup(Movement.Restore)

-- ============================================================================
-- ENVIRONMENT (WORLD)
-- ============================================================================
do
	local Environment = {Captured = false, NextApply = 0}
	Runtime.Environment = Environment
	local Terrain = workspace.Terrain or workspace:FindFirstChildOfClass("Terrain")
	local lightingProperties = {
		"Brightness", "ClockTime", "TimeOfDay", "Ambient", "OutdoorAmbient",
		"ExposureCompensation", "FogEnd", "FogStart", "FogColor", "GlobalShadows",
		"EnvironmentDiffuseScale", "EnvironmentSpecularScale",
	}
	local savedLighting = {}
	local savedEffects = setmetatable({}, {__mode = "k"})
	local savedTerrainDecoration
	local savedSky
	local fullBrightValues = {
		Brightness = 2,
		ClockTime = 14,
		TimeOfDay = "14:00:00",
		Ambient = Color3.fromRGB(200, 200, 200),
		OutdoorAmbient = Color3.fromRGB(200, 200, 200),
		ExposureCompensation = 0,
		FogColor = Color3.fromRGB(210, 210, 210),
		EnvironmentDiffuseScale = 1,
		EnvironmentSpecularScale = 0,
	}
	local fogValues = {FogStart = 100000, FogEnd = 1000000}
	local effectProperties = {
		Atmosphere = {"Density", "Haze", "Glare", "Offset"},
		BloomEffect = {"Enabled"},
		ColorCorrectionEffect = {"Enabled"},
		SunRaysEffect = {"Enabled"},
		DepthOfFieldEffect = {"Enabled"},
	}

	local SkyPresets = {
		["Default"] = nil,
		["Blood Moon"] = {
			SkyboxBk = "rbxassetid://7660551750",
			SkyboxDn = "rbxassetid://7660551750",
			SkyboxFt = "rbxassetid://7660551750",
			SkyboxLf = "rbxassetid://7660551750",
			SkyboxRt = "rbxassetid://7660551750",
			SkyboxUp = "rbxassetid://7660551750",
		},
		["Night"] = {
			SkyboxBk = "rbxassetid://159454299",
			SkyboxDn = "rbxassetid://159454296",
			SkyboxFt = "rbxassetid://159454293",
			SkyboxLf = "rbxassetid://159454286",
			SkyboxRt = "rbxassetid://159454300",
			SkyboxUp = "rbxassetid://159454288",
		},
		["Purple Nebula"] = {
			SkyboxBk = "rbxassetid://12064107",
			SkyboxDn = "rbxassetid://12064152",
			SkyboxFt = "rbxassetid://12064121",
			SkyboxLf = "rbxassetid://12063984",
			SkyboxRt = "rbxassetid://12064115",
			SkyboxUp = "rbxassetid://12064147",
		},
		["Ocean"] = {
			SkyboxBk = "rbxassetid://4631731291",
			SkyboxDn = "rbxassetid://4631731493",
			SkyboxFt = "rbxassetid://4631731113",
			SkyboxLf = "rbxassetid://4631730895",
			SkyboxRt = "rbxassetid://4631730635",
			SkyboxUp = "rbxassetid://4631730415",
		},
	}

	local function active()
		return S.FullBright or S.RemoveFog or S.HideGrass or S.LowPC or S.RemoveTrees or S.RemoveOre or S.RemoveDecor or S.SkyboxChanger or S.TimeChanger
	end
	local function read(object, property)
		local ok, value = pcall(function() return object[property] end)
		if ok then return true, value end
		return false, nil
	end
	local function write(object, property, value)
		pcall(function() object[property] = value end)
	end
	local function capture()
		if Environment.Captured then return end
		Environment.Captured = true
		for _, property in ipairs(lightingProperties) do
			local ok, value = read(Lighting, property)
			if ok then savedLighting[property] = value end
		end
		if Terrain then
			local ok, value = read(Terrain, "Decoration")
			if ok then savedTerrainDecoration = value end
		end
		local existingSky = Lighting:FindFirstChildOfClass("Sky")
		if existingSky then savedSky = existingSky end
	end
	local function captureEffect(effect)
		if savedEffects[effect] then return end
		local properties = effectProperties[effect.ClassName]
		if not properties then return end
		local values = {}
		for _, property in ipairs(properties) do
			local ok, value = read(effect, property)
			if ok then values[property] = value end
		end
		savedEffects[effect] = values
	end
	local function applyLighting()
		for property, original in pairs(savedLighting) do
			local value = original
			if S.FullBright and fullBrightValues[property] ~= nil then value = fullBrightValues[property] end
			if (S.FullBright or S.RemoveFog) and fogValues[property] ~= nil then value = fogValues[property] end
			if (S.FullBright or S.LowPC) and property == "GlobalShadows" then value = false end
			if S.TimeChanger and (property == "ClockTime" or property == "TimeOfDay") then
				value = S.TimeValue
			end
			write(Lighting, property, value)
		end
	end
	local function applyEffects()
		for _, effect in ipairs(Lighting:GetChildren()) do
			local properties = effectProperties[effect.ClassName]
			if properties then
				captureEffect(effect)
				local values = savedEffects[effect]
				for _, property in ipairs(properties) do
					local value = values[property]
					if S.FullBright and effect.ClassName == "Atmosphere" then value = 0 end
					if S.LowPC and property == "Enabled" and effect.ClassName ~= "Atmosphere" then value = false end
					if value ~= nil then write(effect, property, value) end
				end
			end
		end
	end
	local function applySkybox()
		if not S.SkyboxChanger then
			local sky = Lighting:FindFirstChildOfClass("Sky")
			if sky and sky ~= savedSky then pcall(function() sky:Destroy() end) end
			return
		end
		local preset = SkyPresets[S.SkyboxPreset]
		if not preset then return end
		local sky = Lighting:FindFirstChildOfClass("Sky")
		if not sky then
			sky = Instance.new("Sky")
			sky.Parent = Lighting
		end
		for k, v in pairs(preset) do
			pcall(function() sky[k] = v end)
		end
	end

	-- WORLD: Remove trees, ore, decorations
	local worldRemovals = {}
	Runtime.WorldRemovals = worldRemovals

	local function isTreeOrDecor(instance)
		local name = string.lower(instance.Name)
		for _, pattern in ipairs({"tree", "palm", "pine", "birch", "willow", "oak", "bush", "leaf", "leaves", "branch"}) do
			if string.find(name, pattern) then return "tree" end
		end
		for _, pattern in ipairs({"ore", "mineral", "crystal", "vein", "rock", "stone", "deposit", "node"}) do
			if string.find(name, pattern) then return "ore" end
		end
		for _, pattern in ipairs({"decor", "decoration", "prop", "ornament", "fountain", "lamp", "sign", "flag", "banner", "statue", "plant", "flower"}) do
			if string.find(name, pattern) then return "decor" end
		end
		return nil
	end

	local function hideWorldObjects()
		if not (S.RemoveTrees or S.RemoveOre or S.RemoveDecor) then
			for obj, _ in pairs(worldRemovals) do
				pcall(function() obj.Transparency = 0 end)
			end
			worldRemovals = {}
			Runtime.WorldRemovals = worldRemovals
			return
		end
		local localChar = LocalPlayer.Character
		for _, obj in ipairs(workspace:GetDescendants()) do
			if obj:IsA("BasePart") and obj.Parent and obj.Parent.Name ~= "Terrain" then
				if localChar and obj:IsDescendantOf(localChar) then
					continue
				end
				local category = isTreeOrDecor(obj)
				if category == "tree" and S.RemoveTrees then
					if obj.Transparency ~= 1 then worldRemovals[obj] = true; obj.Transparency = 1 end
				elseif category == "ore" and S.RemoveOre then
					if obj.Transparency ~= 1 then worldRemovals[obj] = true; obj.Transparency = 1 end
				elseif category == "decor" and S.RemoveDecor then
					if obj.Transparency ~= 1 then worldRemovals[obj] = true; obj.Transparency = 1 end
				end
			end
		end
	end

	function Environment.Apply()
		if not active() then
			Environment.Restore()
			return
		end
		capture()
		applyLighting()
		applyEffects()
		applySkybox()
		if Terrain and savedTerrainDecoration ~= nil then
			local decoration = savedTerrainDecoration
			if S.HideGrass or S.LowPC then decoration = false end
			write(Terrain, "Decoration", decoration)
		end
		if S.RemoveTrees or S.RemoveOre or S.RemoveDecor then
			hideWorldObjects()
		else
			for obj in pairs(worldRemovals) do
				pcall(function() obj.Transparency = 0 end)
			end
			worldRemovals = {}
		end
		Environment.NextApply = os.clock() + 0.5
	end

	function Environment.Restore()
		if not Environment.Captured then return end
		for property, value in pairs(savedLighting) do write(Lighting, property, value) end
		for effect, values in pairs(savedEffects) do
			for property, value in pairs(values) do write(effect, property, value) end
		end
		if Terrain and savedTerrainDecoration ~= nil then write(Terrain, "Decoration", savedTerrainDecoration) end
		for obj in pairs(worldRemovals) do
			pcall(function() obj.Transparency = 0 end)
		end
		worldRemovals = {}
		local sky = Lighting:FindFirstChildOfClass("Sky")
		if sky and savedSky ~= sky then pcall(function() sky:Destroy() end) end
		savedLighting = {}
		savedEffects = setmetatable({}, {__mode = "k"})
		savedTerrainDecoration = nil
		savedSky = nil
		Environment.Captured = false
		Environment.NextApply = 0
	end

	function Environment.Update()
		if active() and os.clock() >= Environment.NextApply then Environment.Apply() end
	end
	onCleanup(Environment.Restore)
end

-- ============================================================================
-- AIMBOT / SILENT AIM
-- ============================================================================
do
	local Shared = Runtime.Shared
	local Aim = {
		CurrentTarget = nil,
		CurrentPosition = nil,
		SilentTarget = nil,
		SilentPosition = nil,
		HookStatus = "not installed",
		NextAutoFire = 0,
		NextTriggerFire = 0,
	}
	Runtime.Aim = Aim

	local boneSets = {
		Head = {"Head"},
		Body = {"UpperTorso", "Torso", "LowerTorso", "HumanoidRootPart"},
		Root = {"HumanoidRootPart", "Torso", "UpperTorso"},
		Closest = {"Head", "UpperTorso", "Torso", "LowerTorso", "HumanoidRootPart"},
	}
	local aimOptions = {}
	local silentOptions = {}
	local aimBest, silentBest = {}, {}
	local fovCircle = newDrawing("Circle")
	local targetLine = newDrawing("Line")
	if fovCircle then
		fovCircle.NumSides = 40
		fovCircle.Thickness = 2
		fovCircle.Filled = false
		fovCircle.Transparency = 0.4
	end
	if targetLine then
		targetLine.Thickness = 2
		targetLine.Transparency = 0.4
	end

	local function resetBest(best)
		best.Score = math.huge
		best.Target = nil
		best.Part = nil
		best.Position = nil
		best.ScreenX = nil
		best.ScreenY = nil
	end

	local function consider(player, options, best)
		if player == LocalPlayer then return end
		local character = player.Character
		local humanoid = Shared.Humanoid(character)
		local root = Shared.Root(character)
		if not character or not humanoid or not root or humanoid.Health <= 0 then return end
		if options.TeamCheck and Shared.IsTeammate(player) then return end
		local origin = Camera.CFrame.Position
		local parts = boneSets[options.PartMode] or boneSets.Head
		for _, name in ipairs(parts) do
			local part = character:FindFirstChild(name)
			if part and part:IsA("BasePart") then
				local position = part.Position
				local distance = (position - origin).Magnitude
				if distance <= options.Range then
					local x, y, z = Shared.Project(position)
					if x and z > 0 then
						local dx = x - Camera.ViewportSize.X * 0.5
						local dy = y - Camera.ViewportSize.Y * 0.5
						local screenDistance = math.sqrt(dx * dx + dy * dy)
						if screenDistance <= options.FOV then
							local score = screenDistance
							if options.Priority == "Distance" then
								score = distance + screenDistance * 0.0001
							elseif options.Priority == "Low HP" then
								score = humanoid.Health + screenDistance * 0.0001
							end
							if score < best.Score then
								if not options.WallCheck or Shared.WallClear(position, character) then
									best.Score = score
									best.Target = {
										Model = character,
										Root = root,
										Humanoid = humanoid,
										Player = player,
									}
									best.Part = part
									best.Position = position
									best.ScreenX = x
									best.ScreenY = y
								end
							end
						end
					end
				end
			end
		end
	end

	local function selectTarget(options, best)
		resetBest(best)
		for _, player in ipairs(Players:GetPlayers()) do consider(player, options, best) end
		return best.Target and best or nil
	end
	Aim.SelectTarget = selectTarget

	local function predictedPosition(best, enabled)
		local position = best.Position
		if not enabled or not Camera then return position end
		local speed = math.max(1, tonumber(S.BulletSpeed) or 1000)
		local travel = math.clamp((position - Camera.CFrame.Position).Magnitude / speed, 0, 0.5)
		local velocity = best.Target.Root.AssemblyLinearVelocity or Vector3.zero
		return position + velocity * travel
	end
	Aim.PredictedPosition = predictedPosition

	local originalRaycast, wrappedRaycast
	local hookInstalled = false
	local function raycastReplacement(self, origin, direction, params, ...)
		if not originalRaycast then return nil end
		if Runtime.Unloaded or not S.SilentAim or Runtime.MenuOpen or Runtime.RaycastBypass > 0 or self ~= workspace then
			return originalRaycast(self, origin, direction, params, ...)
		end
		if type(checkcaller) == "function" then
			local ok, executor = pcall(checkcaller)
			if ok and executor == true then return originalRaycast(self, origin, direction, params, ...) end
		end
		local position = Aim.SilentPosition
		if typeof(position) ~= "Vector3" or typeof(origin) ~= "Vector3" or typeof(direction) ~= "Vector3" then
			return originalRaycast(self, origin, direction, params, ...)
		end
		local redirected = position - origin
		if redirected.Magnitude <= 0.01 then return originalRaycast(self, origin, direction, params, ...) end
		Runtime.Diagnostics.SilentRedirects = (Runtime.Diagnostics.SilentRedirects or 0) + 1
		return originalRaycast(self, origin, redirected, params, ...)
	end

	function Aim.InstallRaycast()
		if hookInstalled then return true end
		if type(hookfunction) ~= "function" or type(workspace.Raycast) ~= "function" then
			Aim.HookStatus = "unavailable"
			return false
		end
		originalRaycast = workspace.Raycast
		wrappedRaycast = raycastReplacement
		local ok, previous = pcall(hookfunction, workspace.Raycast, wrappedRaycast)
		if not ok then
			Aim.HookStatus = "failed"
			originalRaycast = nil
			return false
		end
		if type(previous) == "function" then originalRaycast = previous end
		hookInstalled = true
		Aim.HookStatus = "installed"
		return true
	end

	function Aim.RestoreRaycast()
		if not hookInstalled then return end
		if type(hookfunction) == "function" and originalRaycast then
			pcall(hookfunction, workspace.Raycast, originalRaycast)
		end
		hookInstalled = false
		Aim.HookStatus = "restored"
		Aim.SilentTarget = nil
		Aim.SilentPosition = nil
	end
	Aim.IsRaycastInstalled = function() return hookInstalled end

	local inputDown = false
	local virtualInput
	local function inputService()
		if virtualInput == nil then
			local ok, service = pcall(game.GetService, game, "VirtualInputManager")
			virtualInput = ok and service or false
		end
		return virtualInput
	end
	local function release()
		if not inputDown then return end
		inputDown = false
		if type(mouse1release) == "function" then
			pcall(mouse1release)
		else
			local service = inputService()
			if service and Camera then
				pcall(service.SendMouseButtonEvent, service, Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y * 0.5, 0, false, game, 0)
			end
		end
	end
	local function click()
		if type(mouse1press) == "function" and type(mouse1release) == "function" then
			local ok = pcall(mouse1press)
			if not ok then return false end
			inputDown = true
			task.delay(0.025, release)
			return true
		end
		local service = inputService()
		if not service or not Camera then return false end
		local ok = pcall(service.SendMouseButtonEvent, service, Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y * 0.5, 0, true, game, 0)
		if not ok then return false end
		inputDown = true
		task.delay(0.025, release)
		return true
	end

	local function fillOptions(options, silent)
		options.FOV = silent and S.SilentFOV or S.AimFOV
		options.Range = silent and S.SilentRange or S.AimRange
		options.PartMode = silent and S.SilentPart or S.AimPart
		options.Priority = silent and S.SilentPriority or S.AimPriority
		options.TeamCheck = silent and S.SilentTeamCheck or S.AimTeamCheck
		options.WallCheck = silent and S.SilentWallCheck or S.AimWallCheck
	end

	function Aim.Update(dt)
		Aim.CurrentTarget = nil
		Aim.CurrentPosition = nil
		Aim.SilentTarget = nil
		Aim.SilentPosition = nil
		if targetLine then targetLine.Visible = false end
		local center = Vector2.new(Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y * 0.5)
		if fovCircle then
			fovCircle.Position = center
			fovCircle.Radius = S.Aimbot and S.AimFOV or S.SilentFOV
			fovCircle.Color = Colors.FOV
			fovCircle.Visible = S.FOVCircle and (S.Aimbot or S.SilentAim) and not Runtime.MenuOpen
		end
		if Runtime.MenuOpen then
			release()
			return
		end
		if S.Aimbot and Shared.KeyDown(S.AimKey) then
			fillOptions(aimOptions, false)
			local best = selectTarget(aimOptions, aimBest)
			if best then
				Aim.CurrentTarget = best.Target
				Aim.CurrentPosition = predictedPosition(best, S.AimPrediction)
				local smoothing = math.max(1, S.AimSmoothing)
				local alpha = math.clamp(1 - math.exp(-dt * 60 / smoothing), 0, 1)
				Camera.CFrame = Camera.CFrame:Lerp(CFrame.lookAt(Camera.CFrame.Position, Aim.CurrentPosition), alpha)
			end
		end
		if S.SilentAim and hookInstalled then
			fillOptions(silentOptions, true)
			local best = selectTarget(silentOptions, silentBest)
			if best then
				Aim.SilentTarget = best.Target
				Aim.SilentPosition = predictedPosition(best, S.SilentPrediction)
			end
		end
		local linePosition = Aim.CurrentPosition or Aim.SilentPosition
		if targetLine and S.TargetLine and linePosition then
			local x, y, z = Shared.Project(linePosition)
			if x and z > 0 then
				targetLine.Visible = true
				targetLine.From = center
				targetLine.To = Vector2.new(x, y)
				targetLine.Color = Colors.TargetLine
			end
		end
		if S.AutoFire and linePosition and not inputDown then
			local now = os.clock()
			if now >= Aim.NextAutoFire and click() then
				Aim.NextAutoFire = now + math.max(20, S.AutoFireDelay) / 1000
			end
		end
		if S.TriggerBot then
			local now = os.clock()
			if now >= Aim.NextTriggerFire then
				fillOptions(aimOptions, false)
				local best = selectTarget(aimOptions, aimBest)
				if best then
					local x, y = best.ScreenX, best.ScreenY
					if x and y then
						local centerX, centerY = Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y * 0.5
						local dist = math.sqrt((x - centerX)^2 + (y - centerY)^2)
						if dist < 15 then
							if click() then
								Aim.NextTriggerFire = now + math.max(20, S.TriggerDelay) / 1000
							end
						end
					end
				end
			end
		end
	end

	function Aim.Restore()
		release()
		Aim.RestoreRaycast()
		Aim.CurrentTarget = nil
		Aim.CurrentPosition = nil
		Aim.SilentTarget = nil
		Aim.SilentPosition = nil
		if fovCircle then fovCircle.Visible = false end
		if targetLine then targetLine.Visible = false end
	end
	onCleanup(Aim.Restore)
end

-- ============================================================================
-- VISUALS (ESP)
-- ============================================================================
do
	local Shared = Runtime.Shared
	local Visuals = {Rigs = {}, Accumulator = 0}
	Runtime.Visuals = Visuals
	local edges = {{1, 2}, {1, 3}, {1, 5}, {2, 4}, {2, 6}, {3, 4}, {3, 7}, {4, 8}, {5, 6}, {5, 7}, {6, 8}, {7, 8}}

	local function hide(entry)
		for _, object in pairs(entry.Objects) do object.Visible = false end
		if entry.Highlight then entry.Highlight.Enabled = false end
	end

	local function remove(player)
		local entry = Visuals.Rigs[player]
		if not entry then return end
		for _, object in pairs(entry.Objects) do releaseDrawing(object) end
		if entry.Highlight then pcall(function() entry.Highlight:Destroy() end) end
		Visuals.Rigs[player] = nil
	end

	function Visuals.Clear()
		for player in pairs(Visuals.Rigs) do remove(player) end
		Runtime.Diagnostics.PlayerESPCount = 0
	end

	local function ensure(entry, kind, key)
		local object = entry.Objects[key]
		if object then return object end
		if entry.Missing[key] then return nil end
		object = newDrawing(kind)
		if not object then
			entry.Missing[key] = true
			return nil
		end
		entry.Objects[key] = object
		object.Visible = false
		object.Transparency = 1
		if kind == "Text" then
			object.Font = 2
			object.Center = true
			object.Outline = true
			object.OutlineColor = Color3.new(0, 0, 0)
		elseif kind == "Square" then
			object.Filled = false
			object.Thickness = 1
		elseif kind == "Line" then
			object.Thickness = 1
		end
		return object
	end

	local function text(entry, key, value, position, color)
		local object = ensure(entry, "Text", key)
		if not object then return end
		object.Visible = true
		object.Text = value
		object.Position = position
		object.Size = S.PlayerTextSize
		object.Color = color
		object.Transparency = 1
	end

	local function line(entry, key, from, to, color, thickness)
		local object = ensure(entry, "Line", key)
		if not object then return end
		object.Visible = true
		object.From = from
		object.To = to
		object.Color = color
		object.Thickness = thickness or 1
		object.Transparency = 1
	end

	local function bounds(model, root)
		local ok, cf, size = pcall(model.GetBoundingBox, model)
		if not ok or not cf or not size then
			cf = root.CFrame
			size = Vector3.new(4, 6, 2)
		end
		local points = {}
		local minX, minY = math.huge, math.huge
		local maxX, maxY = -math.huge, -math.huge
		for x = -1, 1, 2 do
			for y = -1, 1, 2 do
				for z = -1, 1, 2 do
					local world = cf:PointToWorldSpace(Vector3.new(size.X * x * 0.5, size.Y * y * 0.5, size.Z * z * 0.5))
					local sx, sy, sz = Shared.Project(world)
					if not sx or sz <= 0 then return nil end
					points[#points + 1] = Vector2.new(sx, sy)
					minX = math.min(minX, sx)
					minY = math.min(minY, sy)
					maxX = math.max(maxX, sx)
					maxY = math.max(maxY, sy)
				end
			end
		end
		local width, height = Camera.ViewportSize.X, Camera.ViewportSize.Y
		if maxX < 0 or minX > width or maxY < 0 or minY > height then return nil end
		local left = math.clamp(minX, 0, width)
		local right = math.clamp(maxX, 0, width)
		local top = math.clamp(minY, 0, height)
		local bottom = math.clamp(maxY, 0, height)
		if right - left < 2 or bottom - top < 2 then return nil end
		return points, left, right, top, bottom
	end

	local function drawBox(entry, style, points, left, right, top, bottom, color)
		if style == "3D" then
			for index, edge in ipairs(edges) do
				line(entry, "D" .. index, points[edge[1]], points[edge[2]], color)
			end
			return
		end
		if style == "Corners" then
			local length = math.max(3, math.min(right - left, bottom - top) * 0.25)
			line(entry, "C1", Vector2.new(left, top), Vector2.new(left + length, top), color)
			line(entry, "C2", Vector2.new(left, top), Vector2.new(left, top + length), color)
			line(entry, "C3", Vector2.new(right, top), Vector2.new(right - length, top), color)
			line(entry, "C4", Vector2.new(right, top), Vector2.new(right, top + length), color)
			line(entry, "C5", Vector2.new(left, bottom), Vector2.new(left + length, bottom), color)
			line(entry, "C6", Vector2.new(left, bottom), Vector2.new(left, bottom - length), color)
			line(entry, "C7", Vector2.new(right, bottom), Vector2.new(right - length, bottom), color)
			line(entry, "C8", Vector2.new(right, bottom), Vector2.new(right, bottom - length), color)
			return
		end
		local object = ensure(entry, "Square", "Box")
		if object then
			object.Visible = true
			object.Position = Vector2.new(left, top)
			object.Size = Vector2.new(right - left, bottom - top)
			object.Color = color
			object.Transparency = 1
		end
	end

	local function updateChams(entry, character, color)
		if not S.PlayerChams then return end
		if not entry.Highlight then
			local highlight = Instance.new("Highlight")
			highlight.Name = "BurmaldaChams"
			highlight.Parent = sg
			highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			entry.Highlight = highlight
		end
		entry.Highlight.Adornee = character
		entry.Highlight.FillColor = color
		entry.Highlight.OutlineColor = color
		entry.Highlight.FillTransparency = 0.75
		entry.Highlight.OutlineTransparency = 0
		entry.Highlight.Enabled = true
	end

	local function drawSkeleton(entry, character, color)
		if not S.SkeletonESP then return end
		local parts = {
			Head = character:FindFirstChild("Head"),
			UpperTorso = character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso"),
			LowerTorso = character:FindFirstChild("LowerTorso"),
			LeftUpperArm = character:FindFirstChild("LeftUpperArm") or character:FindFirstChild("Left Arm"),
			RightUpperArm = character:FindFirstChild("RightUpperArm") or character:FindFirstChild("Right Arm"),
			LeftLowerArm = character:FindFirstChild("LeftLowerArm") or character:FindFirstChild("Left Arm"),
			RightLowerArm = character:FindFirstChild("RightLowerArm") or character:FindFirstChild("Right Arm"),
			LeftUpperLeg = character:FindFirstChild("LeftUpperLeg") or character:FindFirstChild("Left Leg"),
			RightUpperLeg = character:FindFirstChild("RightUpperLeg") or character:FindFirstChild("Right Leg"),
			LeftLowerLeg = character:FindFirstChild("LeftLowerLeg") or character:FindFirstChild("Left Leg"),
			RightLowerLeg = character:FindFirstChild("RightLowerLeg") or character:FindFirstChild("Right Leg"),
		}
		local boneConnections = {
			{"Head", "UpperTorso"},
			{"UpperTorso", "LowerTorso"},
			{"UpperTorso", "LeftUpperArm"},
			{"UpperTorso", "RightUpperArm"},
			{"LeftUpperArm", "LeftLowerArm"},
			{"RightUpperArm", "RightLowerArm"},
			{"LowerTorso", "LeftUpperLeg"},
			{"LowerTorso", "RightUpperLeg"},
			{"LeftUpperLeg", "LeftLowerLeg"},
			{"RightUpperLeg", "RightLowerLeg"},
		}
		for i, pair in ipairs(boneConnections) do
			local a = parts[pair[1]]
			local b = parts[pair[2]]
			if a and b then
				local ax, ay, az = Shared.Project(a.Position)
				local bx, by, bz = Shared.Project(b.Position)
				if ax and bx and az > 0 and bz > 0 then
					line(entry, "SK" .. i, Vector2.new(ax, ay), Vector2.new(bx, by), color, 1)
				end
			end
		end
	end

	local function renderPlayer(player, seen, color)
		if player == LocalPlayer then return end
		seen[player] = true
		local entry = Visuals.Rigs[player]
		if not entry then
			entry = {Objects = {}, Missing = {}, Highlight = nil}
			Visuals.Rigs[player] = entry
		end
		hide(entry)
		local character = player.Character
		local humanoid = Shared.Humanoid(character)
		local root = Shared.Root(character)
		if not character or not humanoid or not root or humanoid.Health <= 0 then return end
		if S.PlayerTeamCheck and Shared.IsTeammate(player) then return end
		local distance = (root.Position - Camera.CFrame.Position).Magnitude
		if distance > S.PlayerRange then return end
		updateChams(entry, character, color)
		if S.SkeletonESP then
			drawSkeleton(entry, character, Colors.Skeleton)
		end
		if not (S.PlayerESP or S.PlayerTracers or S.HeadDotESP or S.ArmorESP) then return end
		local points, left, right, top, bottom = bounds(character, root)
		if not points then return end
		local centerX = (left + right) * 0.5
		if S.HeadDotESP then
			local head = character:FindFirstChild("Head")
			if head then
				local hx, hy, hz = Shared.Project(head.Position)
				if hx and hz > 0 then
					local dot = ensure(entry, "Circle", "HeadDot")
					if dot then
						dot.Visible = true
						dot.Position = Vector2.new(hx, hy - 25)
						dot.Radius = 3
						dot.NumSides = 12
						dot.Filled = true
						dot.Color = color
						dot.Transparency = 0.1
					end
				end
			end
		end
		if S.PlayerESP then
			Runtime.Diagnostics.PlayerESPCount += 1
			if S.PlayerBox then drawBox(entry, S.BoxStyle, points, left, right, top, bottom, color) end
			if S.PlayerNames then
				text(entry, "Name", player.DisplayName or player.Name, Vector2.new(centerX, top - 17), Colors.PlayerText)
			end
			local below = bottom + 2
			if S.PlayerDistance then
				text(entry, "Distance", tostring(math.floor(distance + 0.5)) .. "m", Vector2.new(centerX, below), Colors.PlayerText)
				below += S.PlayerTextSize + 2
			end
			if S.PlayerHeldItem then
				local tool = Shared.ToolName(character)
				if tool ~= "" then text(entry, "Tool", tool, Vector2.new(centerX, below), Colors.PlayerText) end
			end
			if S.PlayerHealth then
				local fraction = math.clamp(humanoid.Health / math.max(1, humanoid.MaxHealth), 0, 1)
				local x = left - 5
				line(entry, "HealthBack", Vector2.new(x, top), Vector2.new(x, bottom), Color3.new(0, 0, 0), 3)
				line(entry, "HealthFill", Vector2.new(x, bottom), Vector2.new(x, bottom - (bottom - top) * fraction),
					Color3.fromRGB(math.floor(255 * (1 - fraction)), math.floor(255 * fraction), 60), 2)
			end
		end
		if S.PlayerTracers then
			local from
			if S.TracerStart == "Center" then
				from = Vector2.new(Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y * 0.5)
			elseif S.TracerStart == "Mouse" then
				from = UIS:GetMouseLocation()
			else
				from = Vector2.new(Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y)
			end
			line(entry, "Tracer", from, Vector2.new(centerX, bottom), color)
		end
	end

	function Visuals.Update(dt)
		Visuals.Accumulator += dt
		local interval = S.LowPC and 0.05 or 1 / 30
		if Visuals.Accumulator < interval then return end
		Visuals.Accumulator = 0
		if not (S.PlayerESP or S.PlayerChams or S.PlayerTracers or S.SkeletonESP or S.HeadDotESP) then
			if next(Visuals.Rigs) then Visuals.Clear() end
			Runtime.Diagnostics.PlayerESPCount = 0
			return
		end
		Runtime.Diagnostics.PlayerESPCount = 0
		local seen = {}
		local color = S.PlayerRainbow and Color3.fromHSV((os.clock() * 0.15) % 1, 0.8, 1) or Colors.Player
		for _, player in ipairs(Players:GetPlayers()) do renderPlayer(player, seen, color) end
		for player in pairs(Visuals.Rigs) do
			if not seen[player] then remove(player) end
		end
	end

	local removingConnection = Players.PlayerRemoving:Connect(function(player) remove(player) end)
	onCleanup(function()
		if removingConnection then pcall(function() removingConnection:Disconnect() end) end
		Visuals.Clear()
	end)
end

-- ============================================================================
-- HITBOX EXPANDER
-- ============================================================================
do
	local HitboxState = {ModifiedParts = {}, LastChar = nil}
	Runtime.HitboxState = HitboxState

	local function applyHitbox(character)
		if not character then return end
		if HitboxState.LastChar == character and S.HitboxExpander then return end
		for part, origSize in pairs(HitboxState.ModifiedParts) do
			if part and part.Parent then
				pcall(function() part.Size = origSize end)
			end
		end
		HitboxState.ModifiedParts = {}
		HitboxState.LastChar = character
		if not S.HitboxExpander then return end
		local scale = S.HitboxSize or 5
		for _, part in ipairs(character:GetDescendants()) do
			if part:IsA("BasePart") and (part.Name == "Head" or part.Name == "UpperTorso" or part.Name == "Torso" or part.Name == "HumanoidRootPart") then
				HitboxState.ModifiedParts[part] = part.Size
				pcall(function() part.Size = part.Size * scale end)
			end
		end
	end
	Runtime.ApplyHitboxExpander = applyHitbox

	Runtime.FeatureHandlers.HitboxExpander = function(value)
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer and player.Character then
				applyHitbox(player.Character)
			end
		end
		if not value then
			for part, origSize in pairs(HitboxState.ModifiedParts) do
				if part and part.Parent then
					pcall(function() part.Size = origSize end)
				end
			end
			HitboxState.ModifiedParts = {}
		end
	end
	Runtime.FeatureHandlers.HitboxSize = function() applyHitbox(LocalPlayer.Character) end

	task.spawn(function()
		while not Runtime.Unloaded do
			if S.HitboxExpander then
				for _, player in ipairs(Players:GetPlayers()) do
					if player ~= LocalPlayer and player.Character then
						applyHitbox(player.Character)
					end
				end
			end
			task.wait(1)
		end
	end)
end

-- ============================================================================
-- HUD OVERLAY
-- ============================================================================
do
	local hudGui = Instance.new("ScreenGui")
	hudGui.Name = "QwertyHUD"
	hudGui.IgnoreGuiInset = true
	hudGui.ResetOnSpawn = false
	hudGui.DisplayOrder = 999996
	hudGui.Parent = NewYearPlayerGui or uiParent

	local hudFrame = Instance.new("Frame")
	hudFrame.AnchorPoint = Vector2.new(0, 0)
	hudFrame.Position = UDim2.new(0, 20, 0, 140)
	hudFrame.Size = UDim2.new(0, 200, 0, 100)
	hudFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
	hudFrame.BackgroundTransparency = 0.3
	hudFrame.BorderSizePixel = 0
	hudFrame.Parent = hudGui
	Instance.new("UICorner", hudFrame).CornerRadius = UDim.new(0, 8)

	local hudTitle = Instance.new("TextLabel")
	hudTitle.Size = UDim2.new(1, -10, 0, 22)
	hudTitle.Position = UDim2.new(0, 5, 0, 4)
	hudTitle.BackgroundTransparency = 1
	hudTitle.Font = Enum.Font.GothamBold
	hudTitle.TextSize = 13
	hudTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
	hudTitle.TextXAlignment = Enum.TextXAlignment.Left
	hudTitle.Text = "QWERTY STATS"
	hudTitle.Parent = hudFrame

	local hudContent = Instance.new("TextLabel")
	hudContent.Size = UDim2.new(1, -10, 1, -30)
	hudContent.Position = UDim2.new(0, 5, 0, 26)
	hudContent.BackgroundTransparency = 1
	hudContent.Font = Enum.Font.Gotham
	hudContent.TextSize = 12
	hudContent.TextColor3 = Color3.fromRGB(220, 220, 220)
	hudContent.TextXAlignment = Enum.TextXAlignment.Left
	hudContent.TextYAlignment = Enum.TextYAlignment.Top
	hudContent.Text = ""
	hudContent.Parent = hudFrame

	local sessionStart = os.clock()
	local fpsCache = 60
	local fpsAccum = 0
	local fpsFrames = 0

	RunService.Heartbeat:Connect(function(dt)
		fpsAccum += dt
		fpsFrames += 1
		if fpsAccum >= 1 then
			fpsCache = math.floor(fpsFrames / fpsAccum + 0.5)
			fpsAccum = 0
			fpsFrames = 0
		end
	end)

	RunService.RenderStepped:Connect(function()
		if Runtime.Unloaded then return end
		local active = S.FPSDisplay or S.PingDisplay or S.SessionTimer or S.PlayerCount or S.ServerInfo
		hudFrame.Visible = active
		if not active then return end
		local lines = {}
		if S.FPSDisplay then lines[#lines + 1] = "FPS: " .. fpsCache end
		if S.PingDisplay then
			local ping = 0
			pcall(function() ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue()) end)
			lines[#lines + 1] = "Ping: " .. ping .. " ms"
		end
		if S.SessionTimer then
			local elapsed = math.floor(os.clock() - sessionStart)
			local m = math.floor(elapsed / 60)
			local s = elapsed % 60
			lines[#lines + 1] = "Session: " .. m .. "m " .. s .. "s"
		end
		if S.PlayerCount then
			lines[#lines + 1] = "Players: " .. #Players:GetPlayers()
		end
		if S.ServerInfo then
			lines[#lines + 1] = "Server: " .. tostring(game.JobId):sub(1, 8)
		end
		hudContent.Text = table.concat(lines, "\n")
	end)
end

-- ============================================================================
-- MENU BUILDING
-- ============================================================================
do
	local getSection = _G._BURMALDA_getSection
	local getTab = _G._BURMALDA_getTab
	local createFeature = _G._BURMALDA_createFeature
	local addSlider = _G._BURMALDA_addSlider
	local addDropdown = _G._BURMALDA_addDropdown
	local addColor = _G._BURMALDA_addColor
	local addBind = _G._BURMALDA_addBind
	local setMenuAccent = _G._BURMALDA_setMenuAccent

	local function section(parent, name)
		return getSection(parent, name).Content
	end
	local function changed(key)
		local handler = Runtime.SettingHandlers[key]
		if handler then pcall(handler) end
		handler = Runtime.FeatureHandlers[key]
		if handler then pcall(handler, S[key]) end
	end
	local function feature(parent, name, key)
		local editor = createFeature(parent, name, S[key], function(value)
			S[key] = value
			local handler = Runtime.FeatureHandlers[key]
			if handler then pcall(handler, value) end
		end)
		Runtime.ConfigControls[key] = {Kind = "feature", Feature = name}
		return editor
	end
	local function slider(editor, name, min, max, key)
		local setter = addSlider(editor, name, min, max, S[key], function(value)
			S[key] = value
			changed(key)
		end)
		Runtime.ConfigControls[key] = {Kind = "slider", Set = setter}
		return setter
	end
	local function dropdown(editor, name, options, key)
		local defaultIndex = 1
		for index, value in ipairs(options) do if value == S[key] then defaultIndex = index; break end end
		local setter = addDropdown(editor, name, options, defaultIndex, function(value)
			S[key] = value
			changed(key)
		end)
		Runtime.ConfigControls[key] = {Kind = "dropdown", Set = setter}
		return setter
	end
	local function onOff(editor, name, key)
		local setter = addDropdown(editor, name, {"Off", "On"}, S[key] and 2 or 1, function(value)
			S[key] = value == "On"
			changed(key)
		end)
		Runtime.ConfigControls[key] = {Kind = "dropdown", Set = function(value, silent)
			if type(value) == "boolean" then value = value and "On" or "Off" end
			return setter(value, silent)
		end}
		return setter
	end
	local function color(editor, name, key)
		local setter = addColor(editor, name, function(value)
			Colors[key] = value
			if key == "Accent" then setMenuAccent(value) end
			if key == "Crosshair" then if S.CrosshairEnabled then Runtime.ClearCrosshair(); Runtime.DrawCrosshairStyle(S.CrosshairStyle) end end
		end, Colors[key])
		Runtime.ConfigControls["color:" .. key] = {Kind = "color", Set = setter, ColorKey = key}
		return setter
	end

	Runtime.FeatureHandlers.PlayerESP = function(value)
		if not value and not (S.PlayerChams or S.PlayerTracers or S.SkeletonESP or S.HeadDotESP) then Runtime.Visuals.Clear() end
	end
	Runtime.FeatureHandlers.PlayerChams = function(value)
		if not value then
			for _, entry in pairs(Runtime.Visuals.Rigs) do
				if entry.Highlight then entry.Highlight.Enabled = false end
			end
		end
	end
	for _, key in ipairs({"FullBright", "RemoveFog", "HideGrass", "LowPC", "RemoveTrees", "RemoveOre", "RemoveDecor", "SkyboxChanger", "SkyboxPreset", "TimeChanger", "TimeValue"}) do
		Runtime.FeatureHandlers[key] = function() if Runtime.Environment and Runtime.Environment.Apply then Runtime.Environment.Apply() end end
	end
	Runtime.FeatureHandlers.SilentAim = function(value)
		if value and not Runtime.Aim.InstallRaycast() then
			S.SilentAim = false
			if _fFS["Silent Aim"] then _fFS["Silent Aim"](false) end
		end
	end
	Runtime.FeatureHandlers.UIAnimations = function(value) UIAnimations = value end
	Runtime.FeatureHandlers.CrosshairEnabled = function(value)
		if not value then Runtime.ClearCrosshair() else Runtime.DrawCrosshairStyle(S.CrosshairStyle) end
	end
	Runtime.FeatureHandlers.CrosshairStyle = function(value)
		Runtime.DrawCrosshairStyle(value)
	end
	Runtime.FeatureHandlers.CrosshairTransparency = function(value)
		if S.CrosshairEnabled then
			Runtime.ClearCrosshair()
			Runtime.DrawCrosshairStyle(S.CrosshairStyle)
		end
	end
	Runtime.FeatureHandlers.ShowBindsMenu = function(value)
		bindsGui.Enabled = value and not qwertyMenuOpen()
	end

	-- COMBAT
	do
		local lc, rc = getTab("COMBAT")
		local editor = feature(section(lc, "Aimbot"), "Aimbot", "Aimbot")
		slider(editor, "FOV", 10, 900, "AimFOV")
		slider(editor, "Range", 20, 2000, "AimRange")
		slider(editor, "Smoothing", 1, 50, "AimSmoothing")
		slider(editor, "Bullet Speed", 50, 5000, "BulletSpeed")
		dropdown(editor, "Target Part", {"Head", "Body", "Root", "Closest"}, "AimPart")
		dropdown(editor, "Priority", {"Crosshair", "Distance", "Low HP"}, "AimPriority")
		dropdown(editor, "Hold Key", {"RMB", "LMB", "LeftAlt", "LeftControl", "Always"}, "AimKey")
		onOff(editor, "Team Check", "AimTeamCheck")
		onOff(editor, "Wall Check", "AimWallCheck")
		onOff(editor, "Prediction", "AimPrediction")
		onOff(editor, "FOV Circle", "FOVCircle")
		onOff(editor, "Target Line", "TargetLine")
		color(editor, "FOV Color", "FOV")
		color(editor, "Line Color", "TargetLine")

		editor = feature(section(rc, "Silent Aim"), "Silent Aim", "SilentAim")
		slider(editor, "FOV", 10, 900, "SilentFOV")
		slider(editor, "Range", 20, 2000, "SilentRange")
		dropdown(editor, "Target Part", {"Head", "Body", "Root", "Closest"}, "SilentPart")
		dropdown(editor, "Priority", {"Crosshair", "Distance", "Low HP"}, "SilentPriority")
		onOff(editor, "Team Check", "SilentTeamCheck")
		onOff(editor, "Wall Check", "SilentWallCheck")
		onOff(editor, "Prediction", "SilentPrediction")
		onOff(editor, "Auto Fire", "AutoFire")
		slider(editor, "Click Delay", 20, 500, "AutoFireDelay")

		editor = feature(section(lc, "Weapon Mods"), "No Recoil", "NoRecoil")
		editor = feature(section(lc, "Weapon Mods"), "No Spread", "NoSpread")
		editor = feature(section(lc, "Weapon Mods"), "Rapid Fire", "RapidFire")
		slider(editor, "Delay", 10, 200, "RapidFireDelay")
		editor = feature(section(lc, "Weapon Mods"), "Instant Hit", "InstantHit")
		editor = feature(section(lc, "Weapon Mods"), "Auto Reload", "AutoReload")
		editor = feature(section(lc, "Weapon Mods"), "No Sway", "NoSway")
		editor = feature(section(lc, "Weapon Mods"), "No Bob", "NoBob")
		editor = feature(section(lc, "Weapon Mods"), "Bow Speed", "BowSpeed")
		editor = feature(section(lc, "Weapon Mods"), "Bow Instant Draw", "BowInstantDraw")

		editor = feature(section(rc, "Trigger Bot"), "Trigger Bot", "TriggerBot")
		slider(editor, "Delay", 10, 500, "TriggerDelay")

		editor = feature(section(rc, "Hitbox"), "Hitbox Expander", "HitboxExpander")
		slider(editor, "Size", 1, 20, "HitboxSize")

		editor = feature(section(rc, "Effects"), "Bullet Tracer", "BulletTracer")
		editor = feature(section(rc, "Effects"), "Arrow Tracer", "ArrowTracer")
		color(editor, "Tracer", "Tracer")
		editor = feature(section(rc, "Effects"), "Damage Numbers", "DamageNumbers")
		color(editor, "Damage", "Damage")
		editor = feature(section(rc, "Effects"), "Hit Sound", "HitSound")
		editor = feature(section(rc, "Effects"), "Kill Sound", "KillSound")

		editor = feature(section(lc, "Camera"), "Third Person", "ThirdPerson")
		slider(editor, "Distance", 5, 50, "ThirdPersonDistance")
		editor = feature(section(lc, "Camera"), "Camera FOV", "CameraFOV")
		slider(editor, "Value", 60, 120, "CameraFOV")

		local crossSection = section(rc, "Crosshair")
		local crossEditor = feature(crossSection, "Crosshair", "CrosshairEnabled")
		dropdown(crossEditor, "Style", {"Cross", "Dot", "Circle", "T-Cross", "X-Cross", "Kolovrat", "Star", "Diamond", "Chevron"}, "CrosshairStyle")
		slider(crossEditor, "Size", 3, 30, "CrosshairSize")
		slider(crossEditor, "Thickness", 1, 6, "CrosshairThickness")
		slider(crossEditor, "Gap", 0, 20, "CrosshairGap")
		slider(crossEditor, "Transparency", 0, 100, "CrosshairTransparency")
		color(crossEditor, "Color", "Crosshair")
	end

	-- VISUALS
	do
		local lc, rc = getTab("VISUALS")
		local editor = feature(section(lc, "Players"), "Player ESP", "PlayerESP")
		slider(editor, "Range", 50, 2000, "PlayerRange")
		slider(editor, "Text Size", 9, 18, "PlayerTextSize")
		dropdown(editor, "Box Style", {"2D", "Corners", "3D"}, "BoxStyle")
		onOff(editor, "Box", "PlayerBox")
		onOff(editor, "Names", "PlayerNames")
		onOff(editor, "Distance", "PlayerDistance")
		onOff(editor, "Health Bar", "PlayerHealth")
		onOff(editor, "Held Item", "PlayerHeldItem")
		onOff(editor, "Team Check", "PlayerTeamCheck")
		onOff(editor, "Rainbow", "PlayerRainbow")
		color(editor, "Player Color", "Player")
		color(editor, "Text Color", "PlayerText")

		editor = feature(section(lc, "Skeleton"), "Skeleton ESP", "SkeletonESP")
		color(editor, "Skeleton Color", "Skeleton")
		editor = feature(section(lc, "Head Dot"), "Head Dot ESP", "HeadDotESP")

		editor = feature(section(rc, "Chams"), "Chams", "PlayerChams")
		editor = feature(section(rc, "Tracers"), "Tracers", "PlayerTracers")
		dropdown(editor, "Start", {"Bottom", "Center", "Mouse"}, "TracerStart")

		editor = feature(section(rc, "World Items"), "Loot ESP", "LootESP")
		color(editor, "Loot", "Loot")
		editor = feature(section(rc, "World Items"), "Crate ESP", "CrateESP")
		color(editor, "Crate", "Crate")
		editor = feature(section(rc, "World Items"), "Tool ESP", "ToolESP")
		color(editor, "Tool", "Tool")
		editor = feature(section(rc, "World Items"), "Vehicle ESP", "VehicleESP")
		color(editor, "Vehicle", "Vehicle")
	end

	-- WORLD
	do
		local lc, rc = getTab("WORLD")
		local editor = feature(section(lc, "Lighting"), "FullBright", "FullBright")
		editor = feature(section(lc, "Lighting"), "Remove Fog", "RemoveFog")

		editor = feature(section(lc, "Terrain"), "Hide Grass", "HideGrass")
		editor = feature(section(lc, "Terrain"), "Remove Trees", "RemoveTrees")
		editor = feature(section(lc, "Terrain"), "Remove Ore", "RemoveOre")
		editor = feature(section(lc, "Terrain"), "Remove Decor", "RemoveDecor")

		editor = feature(section(rc, "Time"), "Time Changer", "TimeChanger")
		slider(editor, "Hour", 0, 24, "TimeValue")

		editor = feature(section(rc, "Skybox"), "Skybox Changer", "SkyboxChanger")
		dropdown(editor, "Preset", {"Default", "Blood Moon", "Night", "Purple Nebula", "Ocean"}, "SkyboxPreset")
	end

	-- MOVEMENT
	do
		local lc, rc = getTab("MOVEMENT")
		local editor = feature(section(lc, "Speed"), "Speed", "Speed")
		slider(editor, "Value", 16, 200, "SpeedValue")
		editor = feature(section(lc, "Fly"), "Fly", "Fly")
		slider(editor, "Speed", 16, 250, "FlySpeed")
		editor = feature(section(lc, "Jump"), "Jump Power", "JumpPower")
		slider(editor, "Value", 16, 200, "JumpPowerValue")
		editor = feature(section(lc, "Jump"), "Infinite Jump", "InfiniteJump")
		editor = feature(section(lc, "Jump"), "Bunny Hop", "BunnyHop")
		editor = feature(section(lc, "Jump"), "No Fall Damage", "NoFallDamage")

		editor = feature(section(rc, "Collision"), "Noclip", "Noclip")
		editor = feature(section(rc, "Camera"), "Freecam", "Freecam")
		slider(editor, "Speed", 10, 200, "FreecamSpeed")
		editor = feature(section(rc, "Camera"), "Zoom", "ZoomBind")
		addBind(editor, "Zoom Bind", "None", function() end, function(v) S.ZoomBind = v end)
		slider(editor, "Zoom FOV", 10, 60, "ZoomFOV")

		editor = feature(section(rc, "Teleport"), "Teleport To Mouse", "TeleportMouse")
		slider(editor, "Distance", 100, 5000, "TeleportDistance")
	end

	-- MISC
	do
		local lc, rc = getTab("MISC")
		local editor = feature(section(lc, "HUD"), "FPS Display", "FPSDisplay")
		editor = feature(section(lc, "HUD"), "Ping Display", "PingDisplay")
		editor = feature(section(lc, "HUD"), "Session Timer", "SessionTimer")
		editor = feature(section(lc, "HUD"), "Player Count", "PlayerCount")
		editor = feature(section(lc, "HUD"), "Server Info", "ServerInfo")

		editor = feature(section(lc, "Performance"), "Low PC", "LowPC")
		editor = feature(section(lc, "Performance"), "Disable Particles", "DisableParticles")
		editor = feature(section(lc, "Performance"), "UI Animations", "UIAnimations")

		editor = feature(section(rc, "Utility"), "Anti AFK", "AntiAFK")
		editor = feature(section(rc, "Utility"), "Show Binds Menu", "ShowBindsMenu")
		editor = feature(section(rc, "Utility"), "Panic Key", "PanicKey")
		addBind(editor, "Panic Bind", "End", function() end, function(v) S.PanicKey = v end)
	end

	-- CONFIG
	do
		local lc, rc = getTab("CONFIG")
		local interfaceSection = section(lc, "Interface")
		local musicSection = section(lc, "Music")
		local musicToggle = createFeature(musicSection, "Enable Music", true, function(v)
			MusicEnabled = v == true
			if not MusicEnabled then StopSound() elseif menuOpen == true then PlayFromStartWithFade() end
		end)
		addSlider(musicToggle, "Volume", 0, 100, 35, function(v)
			MusicVolume = math.clamp(v, 0, 100) / 100
			if menuMusic and menuMusic.IsPlaying then pcall(function() menuMusic.Volume = MusicVolume end) end
		end)
		local editor = feature(interfaceSection, "UI Animations", "UIAnimations")
		local accentSetter = color(editor, "Menu Accent", "Accent")
		addDropdown(editor, "Accent Preset", {"White", "Blue", "Silver", "Graphite"}, 1, function(value)
			local preset = value == "Blue" and Color3.fromRGB(0, 82, 255)
				or value == "Silver" and Color3.fromRGB(190, 190, 190)
				or value == "Graphite" and Color3.fromRGB(105, 105, 105)
				or Color3.fromRGB(255, 255, 255)
			Colors.Accent = preset
			accentSetter(preset, true)
			setMenuAccent(preset)
		end)
		createFeature(interfaceSection, "Unload Burmalda.hook", false, function(value)
			if value then task.defer(Runtime.Unload) end
		end)

		local Config = {Folder = "Burmalda.hook/DEGRADE", Session = {}}
		Runtime.Config = Config
		_degradeEnv.BurmaldaDEGRADEConfigs = type(_degradeEnv.BurmaldaDEGRADEConfigs) == "table" and _degradeEnv.BurmaldaDEGRADEConfigs or {}
		Config.Session = _degradeEnv.BurmaldaDEGRADEConfigs
		pcall(function()
			if type(makefolder) == "function" then
				makefolder("Burmalda.hook")
				makefolder(Config.Folder)
			end
		end)

		function Config.BuildTable()
			local state = {}
			for key, value in pairs(S) do
				local kind = type(value)
				if kind == "boolean" or kind == "number" or kind == "string" then state[key] = value end
			end
			local colors = {}
			for key, value in pairs(Colors) do
				colors[key] = {
					math.floor(value.R * 255 + 0.5),
					math.floor(value.G * 255 + 0.5),
					math.floor(value.B * 255 + 0.5),
				}
			end
			local binds = {}
			for name, api in pairs(Runtime.BindApis) do binds[name] = api.Get() end
			return {Version = 1, State = state, Colors = colors, Binds = binds}
		end

		function Config.Apply(data)
			if type(data) ~= "table" or type(data.State) ~= "table" then return false end
			local accepted = {}
			for key, value in pairs(data.State) do
				local current = S[key]
				if current ~= nil and type(current) == type(value) and (type(value) == "boolean" or type(value) == "number" or type(value) == "string") then
					S[key] = value
					accepted[key] = true
				end
			end
			if type(data.Colors) == "table" then
				for key, rgb in pairs(data.Colors) do
					if Colors[key] and type(rgb) == "table" and tonumber(rgb[1]) and tonumber(rgb[2]) and tonumber(rgb[3]) then
						Colors[key] = Color3.fromRGB(rgb[1], rgb[2], rgb[3])
					end
				end
			end
			for key, control in pairs(Runtime.ConfigControls) do
				if control.Kind == "color" then
					local colorKey = control.ColorKey
					control.Set(Colors[colorKey], true)
					if colorKey == "Accent" then setMenuAccent(Colors.Accent) end
				elseif control.Kind ~= "feature" and accepted[key] then
					control.Set(S[key], false)
				end
			end
			for key in pairs(accepted) do
				local control = Runtime.ConfigControls[key]
				if control and control.Kind == "feature" and _fFS[control.Feature] then
					_fFS[control.Feature](S[key])
				end
			end
			if type(data.Binds) == "table" then
				for name, value in pairs(data.Binds) do
					local api = Runtime.BindApis[name]
					if api and type(value) == "string" then api.Set(value) end
				end
			end
			return true
		end

		function Config.Save(name)
			local ok, encoded = pcall(HttpService.JSONEncode, HttpService, Config.BuildTable())
			if not ok or type(encoded) ~= "string" then return false end
			Config.Session[name] = encoded
			pcall(function() if type(writefile) == "function" then writefile(Config.Folder .. "/" .. name .. ".cfg", encoded) end end)
			return true
		end

		function Config.Load(name)
			local encoded = Config.Session[name]
			pcall(function()
				if type(readfile) == "function" and type(isfile) == "function" and isfile(Config.Folder .. "/" .. name .. ".cfg") then
					encoded = readfile(Config.Folder .. "/" .. name .. ".cfg")
				end
			end)
			if type(encoded) ~= "string" then return false end
			local ok, data = pcall(HttpService.JSONDecode, HttpService, encoded)
			return ok and Config.Apply(data) or false
		end

		function Config.Delete(name)
			Config.Session[name] = nil
			pcall(function() if type(delfile) == "function" then delfile(Config.Folder .. "/" .. name .. ".cfg") end end)
		end

		function Config.List()
			local found, result = {}, {}
			for name in pairs(Config.Session) do found[name] = true; table.insert(result, name) end
			pcall(function()
				if type(listfiles) == "function" then
					for _, path in ipairs(listfiles(Config.Folder)) do
						local name = string.match(path, "([^/\\]+)%.cfg$")
						if name and not found[name] then found[name] = true; table.insert(result, name) end
					end
				end
			end)
			table.sort(result)
			return result
		end

		local configsRecord = getSection(lc, "Configs")
		local savedRecord = getSection(rc, "Saved Configs")
		local configsBox = configsRecord and configsRecord.Frame
		local savedBox = savedRecord and savedRecord.Frame

		local function cleanName(value)
			return string.sub(string.gsub(tostring(value or ""), "[^%w%-_]", "_"), 1, 24)
		end

		local nameInput = nil
		local statusLabel = nil
		local selectDropdown = nil
		local selectedName = nil
		local loadedConfig = nil

		local function refreshList()
			local files = Config.List()
			if statusLabel then
				pcall(function()
					statusLabel:Set(#files == 0 and "No saved configs"
						or (#files .. " saved · loaded: " .. tostring(loadedConfig or "none")))
				end)
			end
			if selectDropdown then
				local options = #files > 0 and files or { "(none)" }
				pcall(function() selectDropdown:SetOptions(options) end)
				pcall(function() selectDropdown:Set(options[1], true) end)
				selectedName = #files > 0 and options[1] or nil
			end
		end

		local function typedName()
			local value = nameInput and nameInput:Get() or ""
			return cleanName(value)
		end
		local function actionName()
			local typed = typedName()
			if typed ~= "" then return typed end
			return selectedName or ""
		end

		if configsBox then
			pcall(function()
				nameInput = configsBox:CreateInput({ Name = "Config Name", Placeholder = "config name...", Default = "", Callback = function() end })
			end)
			pcall(function()
				configsBox:CreateButtonRow({ Buttons = {
					{ Name = "Save", Style = "Primary", Callback = function()
						local name = typedName()
						if name ~= "" then Config.Save(name); loadedConfig = name; refreshList() end
					end },
					{ Name = "Load", Callback = function()
						local name = actionName()
						if name ~= "" and Config.Load(name) then loadedConfig = name; refreshList() end
					end },
					{ Name = "Delete", Style = "Danger", Callback = function()
						local name = actionName()
						if name ~= "" then
							Config.Delete(name)
							if loadedConfig == name then loadedConfig = nil end
							refreshList()
						end
					end },
				} })
			end)
		else
			recordFail("Configs panel", "no groupbox")
		end

		if savedBox then
			pcall(function() statusLabel = savedBox:CreateLabel({ Text = "No saved configs" }) end)
			pcall(function()
				selectDropdown = savedBox:CreateDropdown({ Name = "Selected", Description = "saved configs", Options = { "(none)" }, CurrentOption = "(none)", AllowNone = false, Callback = function(value)
					local choice = type(value) == "table" and value[1] or value
					selectedName = (choice ~= "(none)") and choice or nil
				end })
			end)
			pcall(function()
				savedBox:CreateButtonRow({ Buttons = {
					{ Name = "Load", Style = "Primary", Callback = function()
						if selectedName and Config.Load(selectedName) then loadedConfig = selectedName; refreshList() end
					end },
					{ Name = "Delete", Style = "Danger", Callback = function()
						if selectedName then
							Config.Delete(selectedName)
							if loadedConfig == selectedName then loadedConfig = nil end
							refreshList()
						end
					end },
				} })
			end)
		else
			recordFail("Saved Configs panel", "no groupbox")
		end

		refreshList()
	end
end

-- ============================================================================
-- FREECAM
-- ============================================================================
local Freecam = {
	Active = false,
	OriginalCamera = nil,
	Offset = CFrame.new(),
	Keys = {},
	MouseDelta = Vector2.new(),
}
Runtime.Freecam = Freecam

local keys = {
	[Enum.KeyCode.W] = Vector3.new(0, 0, -1),
	[Enum.KeyCode.S] = Vector3.new(0, 0, 1),
	[Enum.KeyCode.A] = Vector3.new(-1, 0, 0),
	[Enum.KeyCode.D] = Vector3.new(1, 0, 0),
	[Enum.KeyCode.Q] = Vector3.new(0, -1, 0),
	[Enum.KeyCode.E] = Vector3.new(0, 1, 0),
}

local keyDown, keyUp, mouseMoved

function Freecam.Enable()
	if Freecam.Active then return end
	Freecam.Active = true
	Freecam.OriginalCamera = Camera.CFrame
	Freecam.Offset = CFrame.new()
	table.clear(Freecam.Keys)
	keyDown = UIS.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Keyboard then
			Freecam.Keys[input.KeyCode] = true
		end
	end)
	keyUp = UIS.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Keyboard then
			Freecam.Keys[input.KeyCode] = nil
		end
	end)
	mouseMoved = UIS.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement then
			Freecam.MouseDelta = input.Delta
		end
	end)
end

function Freecam.Disable()
	if not Freecam.Active then return end
	Freecam.Active = false
	if keyDown then keyDown:Disconnect() end
	if keyUp then keyUp:Disconnect() end
	if mouseMoved then mouseMoved:Disconnect() end
	keyDown, keyUp, mouseMoved = nil, nil, nil
end

Runtime.FeatureHandlers.Freecam = function(value)
	if value then Freecam.Enable() else Freecam.Disable() end
end

RunService.RenderStepped:Connect(function(dt)
	if Runtime.Unloaded or not Freecam.Active then return end
	local speed = S.FreecamSpeed or 50
	local moveDir = Vector3.new()
	for keyCode, dir in pairs(keys) do
		if Freecam.Keys[keyCode] then moveDir = moveDir + dir end
	end
	local rotation = CFrame.Angles(0, -Freecam.MouseDelta.X * 0.002, 0) * CFrame.Angles(-Freecam.MouseDelta.Y * 0.002, 0, 0)
	Freecam.Offset = Freecam.Offset * rotation
	Freecam.MouseDelta = Vector2.new()
	local camPos = Freecam.Offset.Position + (Freecam.Offset.LookVector * moveDir.Z + Freecam.Offset.RightVector * moveDir.X) * speed * dt
	Freecam.Offset = CFrame.new(camPos) * Freecam.Offset.Rotation
	Camera.CFrame = Freecam.OriginalCamera * Freecam.Offset
end)


RunService.RenderStepped:Connect(function(dt)
	if Runtime.Unloaded then return end
	if Runtime.Aim and Runtime.Aim.Update then pcall(Runtime.Aim.Update, dt) end
	if Runtime.Visuals and Runtime.Visuals.Update then pcall(Runtime.Visuals.Update, dt) end
	if Runtime.Environment and Runtime.Environment.Update then pcall(Runtime.Environment.Update) end
	if Runtime.Movement and Runtime.Movement.Update then pcall(Runtime.Movement.Update, dt) end
end)

function Runtime.Unload()
	if Runtime.Unloaded then return end
	Runtime.Unloaded = true
	for _, fn in ipairs(Runtime.Cleanup) do pcall(fn) end
	for _, gui in pairs(Runtime.Guis) do
		pcall(function() gui:Destroy() end)
	end
	for _, drawing in pairs(Runtime.Drawings) do
		pcall(function() drawing:Remove() end)
	end
	if Runtime.BindsGui then pcall(function() Runtime.BindsGui:Destroy() end) end
	if Library and Library.Destroy then pcall(function() Library:Destroy() end) end
	if openBtn then pcall(function() openBtn:Destroy() end) end
	if sg then pcall(function() sg:Destroy() end) end
	_degradeEnv.BurmaldaDEGRADE = nil
end

Runtime.Ready = true
end)