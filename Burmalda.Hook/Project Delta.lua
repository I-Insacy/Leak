task.defer(function()
local _pdEnv = (getgenv and getgenv()) or _G
if not _pdEnv then _pdEnv = _G end
if _pdEnv.BurmaldaProjectDelta and _pdEnv.BurmaldaProjectDelta.UnloadAll then
	pcall(_pdEnv.BurmaldaProjectDelta.UnloadAll)
end

local executorName = "unknown"

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local S = {
	SilentAim = false,
	SilentFOV = 20,
	SilentRange = 1000,
	SilentPart = "Head",
	SilentPriority = "Distance",
	SilentTeamCheck = false,
	SilentWallCheck = false,
	SilentPrediction = false,
	SilentHitChance = 100,
	SilentSticky = false,
	SilentRandomPart = false,
	SilentAutoShoot = false,
	SilentMagicBullet = false,
	SilentInstantHit = false,
	SilentWallbang = false,
	SilentHoldKey = "None",
	SilentHoldMode = false,
	SilentKeybindOnly = false,
	SilentTargetNPC = true,
	SilentTargetHeli = false,
	SilentTargetPlayers = true,
	SilentFOVCircle = false,
	SilentFOVColor = Color3.fromRGB(129, 210, 255),
	SilentFOVThickness = 2,
	SilentTracer = false,
	SilentTracerThickness = 0.25,
	SilentTracerLifetime = 0.5,
	SilentTracerTextureSpeed = 0,
	SilentPitchResolver = false,
	SilentCurve = false,
	SilentCurveAmount = 6,
	SilentCurveSegments = 12,
	SilentCurveRandom = true,
	SilentHSR = false,
	SilentSticky = false,

	Aimbot = false,
	AimbotFOV = 120,
	AimbotSmooth = 40,
	AimbotPrediction = false,
	AimbotWallCheck = false,
	AimbotTeamCheck = false,
	AimbotNearestCursor = false,
	AbTargetPlayers = true,
	AbTargetAI = false,
	RageBot = false,
	RageAutoFire = true,
	RageHitChance = 100,
	RageMinHealth = 0,
	RageShotDelay = 120,
	AimbotKey = "MouseButton2",
	AimbotPart = "Head",

	TriggerBot = false,
	TriggerKey = "None",
	TriggerDelay = 50,
	TriggerPart = "Head",

	NoSpread = false,
	NoRecoil = false,
	InstantADS = false,
	MultiBullet = false,
	DoubleTap = false,
	RemoveSandboxing = false,
	RemoveRechamber = false,
	MeleeReach = false,
	MeleeReachAmount = 2.0,
	InstantLean = false,
	NoBob = false,
	InstantBullet = false,
	RangeMult = false,
	RangeAmount = 5,
	RPMEnabled = false,
	RPMMultiplier = 1,
	HeadshotSound = false,
	BodySound = false,

	HitsoundEnabled = false,
	HitsoundSound = "Minecraft",
	HitsoundVolume = 100,
	HitNotify = true,
	HitLogs = false,
	HitLogValidColor = Color3.fromRGB(150, 255, 150),
	HitLogInvalidColor = Color3.fromRGB(255, 150, 150),
	HitLogTextSize = 14,
	HitLogY = 500,
	DamageNumbers = false,
	DamageNumberColor = Color3.fromRGB(255, 75, 75),
	DamageRandomDirection = false,
	DamageSpread = 100,
	HitStars = false,
	HitStarsAmount = 100,
	CustomHitSound = false,
	CustomHitSoundName = "never lose",
	CustomHitSoundVolume = 100,
	OverrideHeadshot = false,
	OverrideHeadshotSound = "never lose",
	OverrideHeadshotVolume = 100,
	OverrideHeadshotPitch = 100,
	OverrideBody = false,
	OverrideBodySound = "never lose",
	OverrideBodyVolume = 100,
	OverrideBodyPitch = 100,
	OverrideKill = false,
	OverrideKillSound = "never lose",
	OverrideKillVolume = 100,
	OverrideKillPitch = 100,
	CustomGunSound = false,
	CustomGunSoundName = "oof",
	CustomGunVolume = 100,
	HitmarkerVolume = 100,
	GunVolume = 100,
	BossTracker = false,
	BossNotify = true,
	BossHideDead = false,
	Exploits = false,
	MineMode = "All",
	UAZType = "Nearest",
	TraderChoice = "Blaze",
	TraderCircleRadius = 7,
	TrashTalkType = "Casual",
	TrashTalkOnKill = false,
	StatsPanel = false,
	StatsMode = "Session",
	StatsField = "K/D",
	StatsPanelX = -1,
	StatsPanelY = -1,
	StatsTextSize = 13,
	ItemFinder = false,
	ItemFinderName = "",
	ItemFinderGlow = 3,
	HideUI = "None",
	HideChatName = false,
	HighKD = false,
	NotifyAirdrop = false,
	ObjectLabelSize = 11,
	ContainerFilter = "",
	HeadshotSound = false,
	BodySound = false,
	ShootSoundEnabled = false,
	ShootSoundVolume = 100,
	TracerEnabled = false,
	TracerStyle = "Default",
	TracerColor = Color3.fromRGB(100, 255, 150),
	TracerDuration = 0.5,
	TracerThickness = 0.15,

	Speed = false,
	SpeedValue = 50,
	Fly = false,
	FlySpeed = 10,
	FlyVSpeed = 10,
	Noclip = false,
	NoclipSpeed = 2,
	NoclipLayers = 1,
	BunnyHop = false,
	LongJump = false,
	LongJumpPower = 50,
	Spiderman = false,
	SpidermanSpeed = 30,
	TeleportDown = false,
	CarSpeed = false,
	CarSpeedAmount = 2,

	FakeLag = false,
	FakeLagAmount = 5,
	FloorClip = false,
	FloorClipOffset = 5,
	AnimSpoof = false,
	AnimSpoofSpeed = 0,
	Spinbot = false,
	SpinbotSpeed = 6,
	Underworld = false,
	PeekBlink = false,
	TPKill = false,
	SkyPeek = false,
	LongJumpPower = 50,
	NoFall = false,
	WalkOnWater = false,
	CarSpeedAmount = 2,
	FakeLagAmount = 5,

	PlayerESP = false,
	ESPBox = true,
	ESPBoxType = "Corner",
	ESPBoxColor = Color3.fromRGB(255, 255, 255),
	ESPSkeleton = false,
	ESPSkeletonColor = Color3.fromRGB(255, 255, 255),
	ESPHealthBar = true,
	ESPName = true,
	ESPDistance = false,
	ESPWeapon = false,
	ESPInvisible = false,
	ESPInvisibleColor = Color3.fromRGB(255, 120, 255),
	ESPChams = false,
	ESPChamsColor = Color3.fromRGB(255, 255, 255),
	ESPBodyChams = false,
	ESPBodyChamsColor = Color3.fromRGB(255, 255, 255),
	ESPMaxDist = 500,
	ESPTeamCheck = false,
	ESPFont = "Code",
	ESPFontSize = 13,
	ESPInfiniteDistance = false,
	ESPInfiniteOpacity = 30,
	ESPBoxFill = false,
	ESPBoxFillColor = Color3.fromRGB(255, 255, 255),
	ESPBoxFillTransparency = 70,
	ESPBoxTransparency = 0,
	ESPBoxOutlineVisColor = Color3.fromRGB(180, 180, 180),
	ESPNameTransparency = 0,
	ESPNameOutlineColor = Color3.fromRGB(0, 0, 0),
	ESPDisplayName = false,
	ESPDisplayNameColor = Color3.fromRGB(120, 220, 255),
	ESPDisplayNameTransparency = 0,
	ESPDistanceColor = Color3.fromRGB(200, 200, 200),
	ESPDistanceTransparency = 0,
	ESPDistanceOutlineColor = Color3.fromRGB(0, 0, 0),
	ESPWeaponColor = Color3.fromRGB(255, 200, 100),
	ESPWeaponTransparency = 0,
	ESPWeaponOutlineColor = Color3.fromRGB(0, 0, 0),
	ESPHealthColorTop = Color3.fromRGB(0, 255, 0),
	ESPHealthColorBottom = Color3.fromRGB(255, 0, 0),
	ESPHealthThickness = 3,
	ESPSkeletonThickness = 1,
	ESPSkeletonTransparency = 0,
	ESPVisibilityStatus = false,
	ESPVisibleColor = Color3.fromRGB(0, 255, 0),
	ESPHiddenColor = Color3.fromRGB(255, 120, 0),
	ESPChamsRainbow = false,
	ESPChamsPulse = false,
	ESPChamsStrobe = false,
	ESPChamsOccludedColor = Color3.fromRGB(120, 60, 220),
	ESPChamsVisibleSplit = false,
	ESPUpdateRate = 100,

	AIESP = false,
	AIBox = false,
	AIBoxColor = Color3.fromRGB(255, 255, 0),
	AIName = true,
	AIDistance = false,
	AIChams = false,
	AIChamsColor = Color3.fromRGB(255, 0, 0),
	AIRange = 300,

	DroppedESP = false,
	DroppedColor = Color3.fromRGB(255, 100, 0),
	ContainerESP = false,
	ContainerColor = Color3.fromRGB(0, 255, 255),
	VehicleESP = false,
	VehicleColor = Color3.fromRGB(150, 60, 40),
	QuestESP = false,
	QuestColor = Color3.fromRGB(45, 150, 99),
	AirdropNotify = false,
	ObjectESPMaxDist = 500,

	GrenadeESP = false,
	GrenadeAutoThrow = false,

	PurpleSky = false,
	PurpleColor = Color3.fromRGB(150, 0, 230),
	TimeOn = false,
	TimeValue = 14,
	AmbientOn = false,
	AmbientColor1 = Color3.fromRGB(255, 170, 60),
	AmbientColor2 = Color3.fromRGB(60, 120, 255),
	NoScreenEffects = false,
	NoClouds = false,
	NoTrees = false,
	NoFoliage = false,
	NoLeaves = false,
	CustomFogOn = false,
	FogStartM = 100,
	FogEndM = 5000,
	AtmoOn = false,
	AtmoDensity = 38,
	AtmoHaze = 22,
	AtmoGlare = 30,
	AtmoOffset = 0,
	AtmoColor = Color3.fromRGB(199, 199, 199),
	AtmoDecay = Color3.fromRGB(106, 112, 125),
	BloomOn = false,
	BloomIntensity = 10,
	BloomSize = 8,
	BloomThreshold = 100,
	ColorGradeOn = false,
	ColorGradeTint = Color3.fromRGB(255, 255, 255),
	ColorGradeSaturation = 0,
	ColorGradeContrast = 0,
	TerrainColorOn = false,
	TerrainMaterial = "Grass",
	TerrainMaterialColor = Color3.fromRGB(106, 127, 63),
	ExtremePotato = false,
	MuteBreathing = false,
	Snaplines = false,
	SnaplineColor = Color3.fromRGB(255, 255, 255),
	SnapMaxDist = 500,

	Radar = false,
	RadarColor = Color3.fromRGB(255, 60, 60),
	RadarAI = false,
	RadarAIColor = Color3.fromRGB(255, 180, 80),
	RadarRotate = true,
	RadarSize = 160,
	RadarRange = 250,
	RadarDotSize = 3,
	RadarCorner = "Bottom Left",
	FlagKD = false,
	FlagKDColor = Color3.fromRGB(255, 215, 80),
	FlagInvisible = false,
	FlagInvisibleColor = Color3.fromRGB(220, 120, 255),
	FlagDesync = false,
	FlagDesyncColor = Color3.fromRGB(120, 255, 120),
	FlagDesyncThreshold = 30,
	FlagWeapon = false,
	FlagWeaponColor = Color3.fromRGB(120, 200, 255),
	FlagTextSize = 11,
	PlayerFlags = true,
	CorpseESP = false,
	CorpseColor = Color3.fromRGB(200, 200, 200),
	CorpseName = true,
	CorpseDistance = true,
	CorpseOutline = true,
	CorpseOutlineColor = Color3.fromRGB(0, 0, 0),
	CorpseMaxDist = 300,
	SnapOrigin = "Bottom",
	SnapThickness = 1,
	SnaplineOutline = false,
	SnaplineOutlineColor = Color3.fromRGB(0, 0, 0),

	HitChams = false,
	HitChamsColor = Color3.fromRGB(255, 60, 60),
	HitChamsTime = 0.6,
	TargetChams = false,
	TargetChamsColor = Color3.fromRGB(255, 60, 60),

	FullBright = false,
	NoFog = false,
	NoShadows = false,
	CustomSky = false,

	AmbienceEnabled = false,
	AmbienceBrightness = 12,
	AmbienceIndoor = 4,
	AmbienceColor = Color3.fromRGB(80, 255, 140),
	ThirdPerson = false,
	ThirdPersonDist = 10,
	ThirdPersonFadeSpeed = 14,
	ForceRender = false,
	FreeCam = false,
	FreeCamSpeed = 9,
	FOVChanger = false,
	FOVAmount = 100,
	ZoomEnabled = false,
	ZoomAmount = 30,
	ZoomAnimSpeed = 8,
	CrosshairEnabled = false,
	CrosshairPreset = "Custom",
	CrosshairColor = Color3.fromRGB(255, 255, 255),
	CrosshairSides = 4,
	CrosshairLength = 10,
	CrosshairWidth = 2,
	CrosshairGap = 6,
	CrosshairTransparency = 0,
	CrosshairOutline = true,
	CrosshairOutlineColor = Color3.fromRGB(0, 0, 0),
	CrosshairSpin = false,
	CrosshairSpinSpeed = 1,
	CrosshairRainbow = false,
	CrosshairSussy = false,
	CrosshairTargetColor = Color3.fromRGB(255, 80, 80),
	TargetPanel = false,
	TargetPanelFOV = 350,
	TargetPanelCrossDrop = 60,
	TargetPanelLabels = false,
	TargetPanelHPAnim = false,
	TargetPanelStatus = false,
	TargetPanelVis = false,
	TargetIndicator = false,
	TargetIndicatorColor = Color3.fromRGB(255, 60, 60),
	TargetIndicatorSize = 18,
	TargetLine = false,
	TargetLineColor = Color3.fromRGB(255, 255, 255),
	TargetLineOrigin = "Mouse",
	TargetLineThickness = 1,
	TargetLineOpacityScale = 10,
	TargetChams = false,
	TargetChamsColor = Color3.fromRGB(255, 60, 60),
	ESPInvisible = false,
	ESPInvisibleColor = Color3.fromRGB(255, 120, 255),
	ESPBodyChams = false,
	ESPBodyChamsColor = Color3.fromRGB(255, 255, 255),
	AIESP = false,
	AIBox = false,
	AIBoxColor = Color3.fromRGB(255, 255, 0),
	AIName = true,
	AIDistance = false,
	AIChams = false,
	AIChamsColor = Color3.fromRGB(255, 0, 0),
	AIRange = 300,
	DroppedESP = false,
	DroppedColor = Color3.fromRGB(255, 100, 0),
	ContainerESP = false,
	ContainerColor = Color3.fromRGB(0, 255, 255),
	VehicleESP = false,
	VehicleColor = Color3.fromRGB(150, 60, 40),
	QuestESP = false,
	QuestColor = Color3.fromRGB(45, 150, 99),
	AirdropNotify = false,
	GrenadeESP = false,
	GrenadeAutoThrow = false,
	GrenadePredict = false,
	GrenadeBeamColor = Color3.fromRGB(255, 80, 80),
	GrenadeRingColor = Color3.fromRGB(255, 200, 50),
	GrenadeLine = false,
	GrenadeLineColor = Color3.fromRGB(80, 220, 255),
	GrenadeBounces = 3,
	GrenadeMode = "Auto",
	SnaplineColor = Color3.fromRGB(255, 255, 255),
	SnapMaxDist = 500,
	ObjectESPMaxDist = 500,
	CustomSky = false,
	ThirdPersonDist = 10,
	ThirdPersonFadeSpeed = 14,
	VisFlag = false,
	TrashTalk = false,
	ModDetector = false,
	FPSCap = 0,
	ShowKeybinds = false,
	CheaterDetector = false,
	JoinLogs = false,
	LeaveLogs = false,
	HideGrass = false,
	LowPC = false,
	UIAnimations = true,
	GunChams = false,
	GunChamsColor = Color3.fromRGB(255, 255, 255),
	ArmChams = false,
	ArmChamsColor = Color3.fromRGB(255, 255, 255),
}

local Colors = {
	Accent = Color3.fromRGB(50, 220, 110),
}

local Runtime = {
	State = S,
	Colors = Colors,
	Diagnostics = {Errors = {}, LastError = nil},
	Unloaded = false,
	MenuOpen = false,
	Ready = false,
	PlaceId = 3765739,
	Cleanup = {},
	Drawings = {},
	Guis = {},
	BindApis = {},
	ConfigControls = {},
	FeatureHandlers = {},
	SettingHandlers = {},
	TabNames = {"COMBAT", "VISUALS", "MOVEMENT", "MISC", "CONFIG"},
	ExecutorName = executorName,
	Boxes = {},
	Tracers = {},
	HealthBars = {},
	NameTags = {},
	Visuals = {Rigs = {}, Clear = function() end},
}
_pdEnv.BurmaldaProjectDelta = Runtime

local _instanceNew = Instance.new
local function newScreenGui()
	local gui = _instanceNew("ScreenGui")
	Runtime.Guis[gui] = true
	return gui
end

local uiParent
if type(gethui) == "function" then pcall(function() uiParent = gethui() end) end
if not uiParent then uiParent = LocalPlayer:WaitForChild("PlayerGui") end
for _, name in ipairs({"BurmaldaHookPD", "BurmaldaHookPDStats"}) do
	local old = uiParent:FindFirstChild(name)
	if old then old:Destroy() end
end

local sg = newScreenGui()
sg.Name = "BurmaldaHookPD"
sg.IgnoreGuiInset = true
sg.ResetOnSpawn = false
sg.DisplayOrder = 999998
sg.Parent = uiParent

local openBtn = Instance.new("TextButton")
openBtn.Name = "OpenBtn"
openBtn.Size = UDim2.new(0, 80, 0, 30)
openBtn.Position = UDim2.new(0, 10, 0, 10)
openBtn.Text = "Menu"
openBtn.Visible = true
openBtn.Parent = sg

local env = {
	S = S,
	Colors = Colors,
	Runtime = Runtime,
	Players = Players,
	Workspace = Workspace,
	Lighting = Lighting,
	UIS = UIS,
	TS = TS,
	HttpService = HttpService,
	LocalPlayer = LocalPlayer,
	newDrawing = function(t) return Drawing and Drawing.new(t) or nil end,
	newHighlight = function() return Instance.new("Highlight") end,
}

local function onCleanup(fn)
	table.insert(Runtime.Cleanup, fn)
end
env.onCleanup = onCleanup

setmetatable(env, {__index = function(_, key)
	if key == "Camera" then return Workspace.CurrentCamera end
	return _G[key]
end})

local newDrawing = env.newDrawing
local newHighlight = env.newHighlight

local function guardedStep(name, fn, ...)
	local ok, err = pcall(fn, ...)
	if not ok then
		table.insert(Runtime.Diagnostics.Errors, {name, err, os.clock()})
		Runtime.Diagnostics.LastError = string.format("[%s] %s", name, tostring(err))
	end
end

local Config = {Folder = "BurmaldaPD", Session = {}}
Runtime.Config = Config
_pdEnv.BurmaldaPDConfigs = type(_pdEnv.BurmaldaPDConfigs) == "table" and _pdEnv.BurmaldaPDConfigs or {}
Config.Session = _pdEnv.BurmaldaPDConfigs

function Config.BuildTable()
	local state = {}
	for key, value in pairs(S) do
		local kind = type(value)
		if kind == "boolean" or kind == "number" or kind == "string" then state[key] = value end
	end
	local colors = {}
	for key, value in pairs(Colors) do
		if type(value) == "table" and value.R then
			colors[key] = {math.floor(value.R * 255 + 0.5), math.floor(value.G * 255 + 0.5), math.floor(value.B * 255 + 0.5)}
		end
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
			if colorKey == "Accent" and setMenuAccent then setMenuAccent(Colors.Accent) end
		elseif control.Kind ~= "feature" and accepted[key] then
			control.Set(S[key], false)
		end
	end
	for key in pairs(accepted) do
		local control = Runtime.ConfigControls[key]
		if control and control.Kind == "feature" then
			local handler = Runtime.FeatureHandlers[key]
			if handler then pcall(handler, S[key]) end
			if _fFS and _fFS[control.Feature] then
				_fFS[control.Feature](S[key])
			end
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

local renderConnection = RunService.RenderStepped:Connect(function(dt)
	if Runtime.Unloaded or not Runtime.Ready then return end
	Camera = Workspace.CurrentCamera or Camera
	if not Camera then return end
	guardedStep("Aim", Runtime.Aim and Runtime.Aim.Update, dt)
	guardedStep("Movement", Runtime.Movement and Runtime.Movement.Update, dt)
	guardedStep("Visuals", Runtime.Visuals and Runtime.Visuals.Update, dt)
	guardedStep("BossTracker", Runtime.BossTracker and Runtime.BossTracker.Update, dt)
	guardedStep("StatsPanel", Runtime.StatsPanel and Runtime.StatsPanel.Update, dt)
	guardedStep("ItemFinder", Runtime.ItemFinder and Runtime.ItemFinder.Update, dt)
	guardedStep("HideUI", Runtime.HideUI and Runtime.HideUI.Update, dt)
	guardedStep("ViewModel", Runtime.ViewModel and Runtime.ViewModel.Update, dt)
	guardedStep("TargetPanel", Runtime.TargetPanel and Runtime.TargetPanel.Update, dt)
	guardedStep("GrenadePredict", Runtime.GrenadePredict and Runtime.GrenadePredict.Update, dt)
	guardedStep("HitFeedback", Runtime.HitFeedback and Runtime.HitFeedback.Update, dt)
	guardedStep("Crosshair", Runtime.Crosshair and Runtime.Crosshair.Update, dt)
	guardedStep("Misc", Runtime.Misc and Runtime.Misc.Update, dt)
	guardedStep("Environment", Runtime.Environment and Runtime.Environment.Update, dt)
	guardedStep("WorldFx", Runtime.WorldFx and Runtime.WorldFx.Update, dt)
end)

onCleanup(function()
	if renderConnection then pcall(function() renderConnection:Disconnect() end); renderConnection = nil end
end)

function Runtime.UnloadAll()
	if Runtime.Unloaded then return end
	Runtime.Unloaded = true
	if renderConnection then renderConnection:Disconnect() end
	for _, fn in ipairs(Runtime.Cleanup) do pcall(fn) end
	Runtime.Cleanup = {}
	for gui in pairs(Runtime.Guis) do pcall(function() gui:Destroy() end) end
	Runtime.Guis = {}
	if _pdEnv.BurmaldaProjectDelta == Runtime then _pdEnv.BurmaldaProjectDelta = nil end
end

Runtime.Environment = env
Runtime.Ready = true

local AimKeyApi, TriggerKeyApi, AutoShootKeyApi

local function wipeStatistics()
	local ok, value = pcall(function()
		local rs = game:GetService("ReplicatedStorage")
		local store = rs:FindFirstChild("Players")
		local localEntry = store and store:FindFirstChild(LocalPlayer.Name)
		local status = localEntry and localEntry:FindFirstChild("Status")
		local journey = status and status:FindFirstChild("Journey")
		return journey and journey:FindFirstChild("WipeStatistics") or nil
	end)
	return ok and value or nil
end
local sessionBaseKills, sessionBaseDeaths = nil, nil
local function snapshotSessionBaseline()
	local stats = wipeStatistics()
	if stats then
		sessionBaseKills = tonumber(stats:GetAttribute("Kills")) or 0
		sessionBaseDeaths = tonumber(stats:GetAttribute("Deaths")) or 0
	end
end
pcall(snapshotSessionBaseline)

do
	local Aim = {
		HookStatus = "not installed",
		CurrentTarget = nil,
		StickyTarget = nil,
		LastFireTime = 0,
		HSRUsingTorso = false,
		CurveBend = nil,
	}
	Runtime.Aim = Aim
	Runtime.Whitelist = Runtime.Whitelist or {}

	local originalRaycast = nil
	local wrappedRaycast = nil
	local hookInstalled = false

	local function bindIsDown(api)
		if not api then return true end
		local ok, key = pcall(function() return api.Get() end)
		if not ok or type(key) ~= "string" or key == "None" then return true end
		if key == "LMB" then return UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) end
		if key == "RMB" then return UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) end
		if key == "MMB" then return UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton3) end
		local keyOk, code = pcall(function() return Enum.KeyCode[key] end)
		if keyOk and code then return UIS:IsKeyDown(code) end
		return false
	end

	local function virtualClick()
		local x, y = 0, 0
		if Camera then x, y = Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2 end
		local ok, vim = pcall(game.GetService, game, "VirtualInputManager")
		if ok and vim then
			pcall(vim.SendMouseButtonEvent, vim, x, y, 0, true, game, 0)
			pcall(vim.SendMouseButtonEvent, vim, x, y, 0, false, game, 0)
		end
	end

	local function getAimbotTarget()
		local cam = Camera
		if not cam then return nil end
		local center = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
		local fovPx = tonumber(S.AimbotFOV) or 120
		local best, bestScore = nil, math.huge
		if S.AbTargetPlayers ~= false then
		for _, player in ipairs(Players:GetPlayers()) do
			if player == LocalPlayer then continue end
			if Runtime.Whitelist and Runtime.Whitelist[player.Name] then continue end
			if S.AimbotTeamCheck then
				local localTeam = LocalPlayer.Team
				if localTeam and player.Team == localTeam then continue end
			end
			local char = player.Character
			local humanoid = char and char:FindFirstChildOfClass("Humanoid")
			if not char or not humanoid or humanoid.Health <= 0 then continue end
			local part = findPart(char, S.AimbotPart or "Head")
			if not part then continue end
			if S.AimbotWallCheck then
				if not canSeeTarget(cam.CFrame.Position, part.Position, {LocalPlayer.Character}) then continue end
			end
			local screen, onScreen = cam:WorldToViewportPoint(part.Position)
			if not onScreen then continue end
			local delta = (Vector2.new(screen.X, screen.Y) - center).Magnitude
			if delta > fovPx then continue end
			local score = S.AimbotNearestCursor and delta or (part.Position - cam.CFrame.Position).Magnitude
			if score < bestScore then best, bestScore = player, score end
		end
		end

		if S.AbTargetAI then
			pcall(function()
				for _, model in ipairs(allTargetModels()) do
					local humanoid = model:FindFirstChildOfClass("Humanoid")
					if humanoid and humanoid.Health > 0 then
						if Runtime.Whitelist and Runtime.Whitelist[model.Name] then continue end
						local root = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso") or model:FindFirstChild("UpperTorso")
						local part = findPart(model, S.AimbotPart or "Head") or root
						if root and part then
							if S.AimbotWallCheck then
								if not canSeeTarget(cam.CFrame.Position, part.Position, {LocalPlayer.Character}) then continue end
							end
							local screen, onScreen = cam:WorldToViewportPoint(part.Position)
							if onScreen then
								local delta = (Vector2.new(screen.X, screen.Y) - center).Magnitude
								if delta <= fovPx then
									local score = S.AimbotNearestCursor and delta or (part.Position - cam.CFrame.Position).Magnitude
									if score < bestScore then
										best = {Name = model.Name, Character = model, Team = nil, __NPC = true}
										bestScore = score
									end
								end
							end
						end
					end
				end
			end)
		end
		return best
	end

	local function applyAimbot(dt)
		if not S.Aimbot then return end
		if not bindIsDown(AimKeyApi) then return end
		local target = getAimbotTarget()
		if not target then return end
		local cam = Camera
		local part = findPart(target.Character, S.AimbotPart or "Head")
		if not cam or not part then return end
		local targetPos = part.Position
		if S.AimbotPrediction then
			local root = getTargetRoot(target)
			local vel = root and (root.AssemblyLinearVelocity or root.Velocity) or Vector3.new()
			local dist = (targetPos - cam.CFrame.Position).Magnitude
			targetPos = targetPos + vel * (dist / 500)
		end
		local smooth = math.clamp(tonumber(S.AimbotSmooth) or 40, 1, 100)
		local alpha = math.clamp(3 / smooth, 0.05, 1)
		local look = CFrame.lookAt(cam.CFrame.Position, targetPos)
		cam.CFrame = cam.CFrame:Lerp(look, alpha)
	end

	local triggerState = { Target = nil, ReadyAt = 0, Held = false, PressTime = 0 }
	local rageState = { ReadyAt = 0 }
	local autoShootState = { ReadyAt = 0 }

	local function fireClickOnce()
		local gv = (getgenv and getgenv()) or _G
		if type(gv.mouse1press) == "function" and type(gv.mouse1release) == "function" then
			pcall(gv.mouse1press)
			task.delay(0.05, function() pcall(gv.mouse1release) end)
			return
		end
		virtualClick()
	end

	local function applyRageBot(dt)
		if not S.RageBot then return end
		if not S.SilentAim then return end
		if S.RageAutoFire == false then return end
		local now = os.clock()
		if now < rageState.ReadyAt then return end
		local target = Aim.CurrentTarget or Aim.StickyTarget
		if not target or not target.Character then target = getBestTarget() end
		if not target or not target.Character then return end
		local humanoid = target.Character:FindFirstChildOfClass("Humanoid")
		if humanoid and humanoid.Health < (tonumber(S.RageMinHealth) or 0) then return end
		if math.random(1, 100) > (tonumber(S.RageHitChance) or 100) then
			rageState.ReadyAt = now + 0.05
			return
		end
		fireClickOnce()
		rageState.ReadyAt = now + (tonumber(S.RageShotDelay) or 120) / 1000
	end

	local function applyAutoShoot(dt)
		if not S.SilentAutoShoot then return end
		if not S.SilentAim then return end
		if not bindIsDown(AutoShootKeyApi) then return end
		local now = os.clock()
		if now < autoShootState.ReadyAt then return end
		local target = Aim.CurrentTarget or Aim.StickyTarget
		if not target or not target.Character then return end
		fireClickOnce()
		autoShootState.ReadyAt = now + 0.06
	end

	local function triggerTargetCharacter()
		local cam = Camera
		local char = LocalPlayer.Character
		if not cam then return nil end
		local vp = cam.ViewportSize
		local ray = cam:ViewportPointToRay(vp.X / 2, vp.Y / 2)
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = char and {char} or {}
		local result = Workspace:Raycast(ray.Origin, ray.Direction * 2000, params)
		if not result then return nil end
		local model = result.Instance:FindFirstAncestorOfClass("Model")
		if not model then return nil end
		local player = Players:GetPlayerFromCharacter(model)
		if not player or player == LocalPlayer then return nil end
		local hum = model:FindFirstChildOfClass("Humanoid")
		if not hum or hum.Health <= 0 then return nil end
		return model
	end

	local function applyTriggerBot(dt)
		local gv = (getgenv and getgenv()) or _G
		local mouse1press, mouse1release = gv.mouse1press, gv.mouse1release
		if not S.TriggerBot then
			if triggerState.Held then
				triggerState.Held = false
				if type(mouse1release) == "function" then pcall(mouse1release) end
			end
			triggerState.Target = nil
			return
		end
		local now = os.clock()
		local target = triggerTargetCharacter()
		if target then
			if triggerState.Target ~= target then
				triggerState.Target = target
				triggerState.ReadyAt = now + (tonumber(S.TriggerDelay) or 50) / 1000
			end
			if now >= triggerState.ReadyAt and not triggerState.Held then
				triggerState.Held = true
				triggerState.PressTime = now
				if type(mouse1press) == "function" then
					pcall(mouse1press)
				else
					virtualClick()
					triggerState.Held = false
				end
			end
		else
			if triggerState.Held and now - triggerState.PressTime >= 0.1 then
				triggerState.Held = false
				if type(mouse1release) == "function" then pcall(mouse1release) end
			end
			triggerState.Target = nil
		end
	end

	local fovCircle = newDrawing("Circle")
	local tracerLine = newDrawing("Line")
	local curveLine = newDrawing("Line")
	local hitChamsActive = false
	local hitChamsTimer = 0
	local hitChamsPlayer = nil

	if fovCircle then
		fovCircle.NumSides = 64
		fovCircle.Thickness = 2
		fovCircle.Filled = false
		fovCircle.Transparency = 0.3
		fovCircle.ZIndex = 999
	end
	if tracerLine then
		tracerLine.Thickness = 2
		tracerLine.Transparency = 0.3
		tracerLine.ZIndex = 999
		tracerLine.Visible = false
	end
	if curveLine then
		curveLine.Thickness = 2
		curveLine.Transparency = 0.3
		curveLine.ZIndex = 999
		curveLine.Visible = false
	end

	local function findPart(char, partName)
		if not char then return nil end
		local part = char:FindFirstChild(partName)
		if part then return part end
		local root = char:FindFirstChild("HumanoidRootPart")
		if root then return root end
		local torso = char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso")
		if torso then return torso end
		return nil
	end

	local function getTargetRoot(player)
		local char = player and player.Character
		if not char then return nil end
		return char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")
			or char:FindFirstChild("UpperTorso") or char:FindFirstChild("AimPart")
			or char.PrimaryPart or char:FindFirstChildWhichIsA("BasePart", true)
	end

	local function getTargetPos(player)
		if not player or not player.Character then return nil end
		local partName = S.SilentPart or "Head"

		if S.SilentHSR and partName == "Head" then
			if Aim.HSRUsingTorso then
				if math.random() < 0.6 then
					Aim.HSRUsingTorso = false
				end
			else
				if math.random() < 0.3 then
					Aim.HSRUsingTorso = true
				end
			end
			if Aim.HSRUsingTorso then
				partName = "UpperTorso"
			end
		end

		if S.SilentRandomPart then
			local parts = {"Head", "HumanoidRootPart", "UpperTorso", "LowerTorso", "LeftArm", "RightArm", "LeftLeg", "RightLeg"}
			partName = parts[math.random(1, #parts)]
		end

		local root = getTargetRoot(player)
		if not root then return nil end

		local part = findPart(player.Character, partName)
		if not part then return root.Position end

		Aim.LastHitPart = partName
		if S.SilentPrediction then
			local vel = root.AssemblyLinearVelocity or root.Velocity or Vector3.new()
			local camPos = Camera and Camera.CFrame.Position or Vector3.new()
			local dist = (root.Position - camPos).Magnitude
			local bulletSpeed = 500
			local travelTime = dist / bulletSpeed
			return part.Position + vel * travelTime
		end

		return part.Position
	end

	local function canSeeTarget(origin, targetPos, ignoreList)
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = ignoreList or {}
		local direction = (targetPos - origin).Unit * 5000
		local result = Workspace:Raycast(origin, direction, params)
		if not result then return true end
		local hitChar = result.Instance
		local hitPlayer = nil
		for _, p in ipairs(Players:GetPlayers()) do
			if p.Character and (hitChar == p.Character or hitChar:IsDescendantOf(p.Character)) then
				hitPlayer = p
				break
			end
		end
		return hitPlayer == nil
	end

	local function canWallbang(origin, targetPos, ignoreList)
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = ignoreList or {}
		local direction = (targetPos - origin).Unit * 5000
		local result = Workspace:Raycast(origin, direction, params)
		if not result then return true end
		local material = result.Material
		if material == Enum.Material.Glass or material == Enum.Material.Wood or
		   material == Enum.Material.WoodPlanks or material == Enum.Material.Metal or
		   material == Enum.Material.Plastic or material == Enum.Material.Concrete then
			return true
		end
		return false
	end

	local aiModelCache = {}
	local aiModelScanAt = 0
	local heliCache = {}
	local heliScanAt = 0

	local function allTargetModels()
		local now = os.clock()
		if now - aiModelScanAt < 0.5 then return aiModelCache end
		aiModelScanAt = now
		local models = {}
		pcall(function()
			for _, obj in ipairs(Workspace:GetDescendants()) do
				if obj:IsA("Model") then
					local humanoid = obj:FindFirstChildOfClass("Humanoid")
					if humanoid and Players:GetPlayerFromCharacter(obj) == nil then
						models[#models + 1] = obj
					end
				end
			end
		end)
		aiModelCache = models
		return models
	end

	local function nameLooksHeli(name)
		local lower = string.lower(name or "")
		for _, pattern in ipairs({"heli", "chopper", "helicopter", "btr", "apc", "tank", "mrap", "ztz", "brdm"}) do
			if string.find(lower, pattern, 1, true) then return true end
		end
		return false
	end

	local function findHeliPart(model)
		local aimPart = model:FindFirstChild("AimPart")
		if aimPart and aimPart:IsA("BasePart") then return aimPart end
		if model.PrimaryPart then return model.PrimaryPart end
		return model:FindFirstChildWhichIsA("BasePart", true)
	end

	local function getBestTarget()
		local best, bestDist, bestHealth = nil, S.SilentRange or 2000, nil
		local camPos = Camera and Camera.CFrame.Position or Vector3.new()
		local localChar = LocalPlayer.Character
		local ignoreList = {localChar}
		local range = S.SilentRange or 2000
		local partName = S.SilentPart or "Head"

		local function scoreBest(candidate, dist, health)
			if S.SilentPriority == "Distance" then
				if dist < bestDist then best, bestDist, bestHealth = candidate, dist, health end
			elseif S.SilentPriority == "Health" then
				if not best or (health or math.huge) < (bestHealth or math.huge) then best, bestDist, bestHealth = candidate, dist, health end
			else
				best, bestDist, bestHealth = candidate, dist, health
			end
		end

		local function tryEntity(entity, rootPos, targetPartPos, health)
			local dist = (rootPos - camPos).Magnitude
			if dist > range then return end
			if S.SilentWallCheck and not S.SilentWallbang then
				if not canSeeTarget(camPos, targetPartPos, ignoreList) then return end
			end
			if S.SilentWallbang then
				if not canWallbang(camPos, targetPartPos, ignoreList) then return end
			end
			scoreBest(entity, dist, health)
		end

		if S.SilentTargetPlayers ~= false then
			for _, player in ipairs(Players:GetPlayers()) do
				if player == LocalPlayer then continue end
				if Runtime.Whitelist and Runtime.Whitelist[player.Name] then continue end

				if S.SilentTeamCheck then
					local localTeam = LocalPlayer.Team
					if localTeam and player.Team == localTeam then continue end
				end

				local char = player.Character
				if not char then continue end
				local humanoid = char:FindFirstChildOfClass("Humanoid")
				if not humanoid or humanoid.Health <= 0 then continue end

				local root = getTargetRoot(player)
				if not root then continue end

				local targetPart = findPart(char, partName)
				if not targetPart then continue end

				tryEntity(player, root.Position, targetPart.Position, humanoid.Health)
			end
		end

		if S.SilentTargetNPC then
			for _, model in ipairs(allTargetModels()) do
				if Runtime.Whitelist and Runtime.Whitelist[model.Name] then continue end
				local humanoid = model:FindFirstChildOfClass("Humanoid")
				if humanoid and humanoid.Health > 0 then
					local root = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso") or model:FindFirstChild("UpperTorso")
					local targetPart = findPart(model, partName) or root
					if root and targetPart then
						tryEntity({Name = model.Name, Character = model, Team = nil, __NPC = true}, root.Position, targetPart.Position, humanoid.Health)
					end
				end
			end
		end

		if S.SilentTargetHeli then
			local now = os.clock()
			if now - heliScanAt > 1 then
				heliScanAt = now
				heliCache = {}
				pcall(function()
					for _, obj in ipairs(Workspace:GetDescendants()) do
						if obj:IsA("Model") and nameLooksHeli(obj.Name) then
							heliCache[#heliCache + 1] = obj
						end
					end
				end)
			end
			for _, model in ipairs(heliCache) do
				if Runtime.Whitelist and Runtime.Whitelist[model.Name] then continue end
				local part = findHeliPart(model)
				if part then
					tryEntity({Name = model.Name, Character = model, Team = nil, __Heli = true}, part.Position, part.Position, nil)
				end
			end
		end

		return best
	end

	local function drawFOV()
		if not fovCircle then return end
		local center = Camera and Camera.ViewportSize / 2 or Vector2.new(960, 540)
		fovCircle.Position = center
		fovCircle.Radius = S.SilentFOV or 20
		fovCircle.Color = S.SilentFOVColor or Color3.fromRGB(129, 210, 255)
		fovCircle.Thickness = S.SilentFOVThickness or 2
		fovCircle.Visible = S.SilentFOVCircle and S.SilentAim and not Runtime.MenuOpen
	end

	local function drawCurveTracer(originPos, targetPos)
		if not curveLine or not S.SilentCurve then
			if curveLine then curveLine.Visible = false end
			return
		end
		local cam = Camera
		if not cam then return end

		local originScreen, onScreen1 = cam:WorldToViewportPoint(originPos)
		local targetScreen, onScreen2 = cam:WorldToViewportPoint(targetPos)
		if not onScreen1 or not onScreen2 then
			curveLine.Visible = false
			return
		end

		local segments = S.SilentCurveSegments or 12
		local curveAmount = S.SilentCurveAmount or 6
		local bend = Aim.CurveBend
		if not bend or S.SilentCurveRandom then
			bend = Vector2.new(
				math.random(-curveAmount * 50, curveAmount * 50),
				math.random(-curveAmount * 50, curveAmount * 50)
			)
			Aim.CurveBend = bend
		end

		local mid = (originScreen + targetScreen) / 2 + bend
		curveLine.From = originScreen
		curveLine.To = targetScreen
		curveLine.Color = S.TracerColor or Color3.fromRGB(100, 255, 150)
		curveLine.Thickness = (S.SilentTracerThickness or 25) / 100
		curveLine.Visible = true
	end

	local function drawTracer(targetPos)
		if not tracerLine or not S.SilentTracer or S.SilentCurve then
			if tracerLine then tracerLine.Visible = false end
			return
		end
		local center = Camera and Camera.ViewportSize / 2 or Vector2.new(960, 540)
		local screenPos, onScreen = Camera:WorldToViewportPoint(targetPos)
		if not onScreen then
			tracerLine.Visible = false
			return
		end
		tracerLine.From = center
		tracerLine.To = Vector2.new(screenPos.X, screenPos.Y)
		tracerLine.Color = S.TracerColor or Color3.fromRGB(100, 255, 150)
		tracerLine.Thickness = (S.SilentTracerThickness or 25) / 100
		tracerLine.Visible = true
	end

	function Aim.InstallRaycast()
		if hookInstalled then return true end
		if type(hookfunction) ~= "function" or type(Workspace.Raycast) ~= "function" then
			Aim.HookStatus = "unavailable"
			return false
		end
		originalRaycast = Workspace.Raycast
		wrappedRaycast = function(self, origin, direction, params)
			if S.SilentAim then
				local hitChance = S.SilentHitChance or 100
				if math.random(1, 100) > hitChance then
					return originalRaycast(self, origin, direction, params)
				end

				if S.SilentHoldMode then
					local holdKey = S.SilentHoldKey or "None"
					if holdKey == "None" or not UIS:IsKeyDown(Enum.KeyCode[holdKey]) then
						return originalRaycast(self, origin, direction, params)
					end
				end

				if S.SilentKeybindOnly then
					return originalRaycast(self, origin, direction, params)
				end

				local target = Aim.CurrentTarget or Aim.StickyTarget
				if target and target.Character then
					local targetPos = getTargetPos(target)
					if targetPos then
						local char = target.Character
						local root = getTargetRoot(target)
						pcall(function()
							if Runtime.HitFeedback and Runtime.HitFeedback.NoteHit then
								Runtime.HitFeedback.NoteHit(target, Aim.LastHitPart, (targetPos - origin).Magnitude)
							end
						end)

						if S.SilentPitchResolver then
							local head = char:FindFirstChild("Head")
							if head and root then
								local headOffset = head.Position - root.Position
								if headOffset.Y > 3 or headOffset.Y < -1 then
									return originalRaycast(self, origin, direction, params)
								end
							end
						end

						if S.SilentWallbang then
							if S.SilentMagicBullet then
								pcall(function()
									if Runtime.HitFeedback and Runtime.HitFeedback.NoteHit then
										Runtime.HitFeedback.NoteHit(target, Aim.LastHitPart, (targetPos - origin).Magnitude)
									end
								end)
								drawTracer(targetPos)
								if S.SilentCurve then drawCurveTracer(origin, targetPos) end
								return {
									Instance = root,
									Position = targetPos,
									Normal = Vector3.new(0, 1, 0),
									Material = Enum.Material.Plastic,
									Distance = (targetPos - origin).Magnitude,
								}
							end
						end

						local newDirection = (targetPos - origin).Unit * direction.Magnitude

						if S.SilentCurve then
							drawCurveTracer(origin, targetPos)
						else
							drawTracer(targetPos)
						end

						return {
							Instance = root,
							Position = targetPos,
							Normal = Vector3.new(0, 1, 0),
							Material = Enum.Material.Plastic,
							Distance = (targetPos - origin).Magnitude,
						}
					end
				end
			end
			return originalRaycast(self, origin, direction, params)
		end

		local ok, previous = pcall(hookfunction, Workspace.Raycast, wrappedRaycast)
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
		hookInstalled = false
		Aim.HookStatus = "restored"
		Aim.CurrentTarget = nil
		if not S.SilentSticky then Aim.StickyTarget = nil end
		if fovCircle then fovCircle.Visible = false end
		if tracerLine then tracerLine.Visible = false end
		if curveLine then curveLine.Visible = false end
	end

	function Aim.EnableAimbot()
		aimbotRunning = true
	end

	function Aim.Update(dt)
		pcall(applyAimbot, dt)
		pcall(applyTriggerBot, dt)
		pcall(applyRageBot, dt)
		pcall(applyAutoShoot, dt)
		if S.SilentAim then
			local target = getBestTarget()

			if S.SilentSticky then
				if not Aim.StickyTarget then
					Aim.StickyTarget = target
				end
				if Aim.StickyTarget and Aim.StickyTarget.Character then
					local hum = Aim.StickyTarget.Character:FindFirstChildOfClass("Humanoid")
					if not hum or hum.Health <= 0 then
						Aim.StickyTarget = nil
						target = getBestTarget()
					end
				else
					Aim.StickyTarget = nil
					target = getBestTarget()
				end
			else
				Aim.StickyTarget = nil
			end

			Aim.CurrentTarget = target
			drawFOV()

			if S.SilentAutoShoot and target then
				local now = os.clock()
				if now - Aim.LastFireTime > 0.1 then
					pcall(function() UIS:MouseClick(1) end)
					Aim.LastFireTime = now
				end
			end
		else
			Aim.CurrentTarget = nil
			if not S.SilentSticky then Aim.StickyTarget = nil end
			if fovCircle then fovCircle.Visible = false end
			if tracerLine then tracerLine.Visible = false end
			if curveLine then curveLine.Visible = false end
		end
	end

	onCleanup(function()
		Aim.RestoreRaycast()
	end)
end


local function localRootPart()
	local char = LocalPlayer.Character
	return char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")) or nil
end

local function teleportNearestVehicle()
	local root = localRootPart()
	local humanoid = localHumanoid()
	if not root or not humanoid then
		notify("No local character", 3)
		return
	end
	local vehicles = Workspace:FindFirstChild("Vehicles")
	if not vehicles then
		notify("Vehicles folder not found", 3)
		return
	end
	local bestModel, bestSeat, bestDist = nil, nil, math.huge
	for _, model in ipairs(vehicles:GetChildren()) do
		if model:IsA("Model") then
			local seat = model:FindFirstChild("VehicleSeat", true) or model:FindFirstChildWhichIsA("VehicleSeat", true)
			if seat then
				local dist = (seat.Position - root.Position).Magnitude
				if dist < bestDist then
					bestModel, bestSeat, bestDist = model, seat, dist
				end
			end
		end
	end
	if not bestModel then
		notify("No vehicle with a seat found", 3)
		return
	end
	local home = root.CFrame
	pcall(function() root.CFrame = bestSeat.CFrame * CFrame.new(0, 1, 0) end)
	task.wait(0.1)
	pcall(function() bestSeat:Sit(humanoid) end)
	notify("Teleporting " .. tostring(bestModel.Name), 3)
	task.spawn(function()
		local deadline = os.clock() + 2.5
		while os.clock() < deadline do
			if humanoid.SeatPart == bestSeat then break end
			task.wait(0.05)
		end
		if humanoid.SeatPart ~= bestSeat then
			pcall(function() root.CFrame = home end)
			notify("Seating failed", 3)
			return
		end
		task.wait(0.2)
		pcall(function() bestModel:PivotTo(home * CFrame.new(0, 3, 0)) end)
		for _, desc in ipairs(bestModel:GetDescendants()) do
			if desc:IsA("BasePart") then
				pcall(function()
					desc.AssemblyLinearVelocity = Vector3.zero
					desc.AssemblyAngularVelocity = Vector3.zero
				end)
			end
		end
		notify(tostring(bestModel.Name) .. " teleported", 3)
	end)
end

local function localHumanoid()
	local char = LocalPlayer.Character
	return char and char:FindFirstChildOfClass("Humanoid") or nil
end

local ExploitActions = {}

function ExploitActions.ExplodeLandmines()
	pcall(function()
		local minesRoot = Workspace:FindFirstChild("AiZones")
		local folder = minesRoot and minesRoot:FindFirstChild("OutpostLandmines")
		if not folder then notify("Couldn't find the landmine folder", 3) return end
		local root = localRootPart()
		if not root then notify("No local character", 3) return end
		if type(firetouchinterest) ~= "function" then notify("firetouchinterest is unavailable in this executor", 3) return end
		local count = 0
		for _, obj in ipairs(folder:GetChildren()) do
			local trigger = obj:FindFirstChild("Trigger")
			if trigger and trigger:IsA("BasePart") then
				pcall(function()
					firetouchinterest(root, trigger, 0)
					task.wait(0.03)
					firetouchinterest(root, trigger, 1)
				end)
				count = count + 1
				if S.MineMode == "One" then break end
			end
		end
		if count == 0 then notify("Couldn't find any landmines", 3) else notify("Exploded " .. count .. " landmine" .. (count == 1 and "" or "s"), 3) end
	end)
end

function ExploitActions.SpawnUAZ()
	task.spawn(function()
		local ok, err = pcall(function()
			local root = localRootPart()
			local humanoid = localHumanoid()
			if not root or not humanoid then notify("No local character", 3) return end
			local vehicles = Workspace:FindFirstChild("Vehicles")
			if not vehicles then notify("Couldn't find the vehicles folder", 3) return end
			local list = {}
			for _, vehicle in ipairs(vehicles:GetChildren()) do
				local body = vehicle:FindFirstChild("Body")
				if body and body:FindFirstChildOfClass("MeshPart") then
					list[#list + 1] = vehicle
				end
			end
			if #list == 0 then notify("Couldn't find a UAZ", 4) return end
			local mode = S.UAZType or "Nearest"
			local chosen = nil
			if mode == "Random" then
				chosen = list[math.random(1, #list)]
			else
				local best = mode == "Nearest" and math.huge or -math.huge
				for _, vehicle in ipairs(list) do
					local mesh = vehicle:FindFirstChild("Body") and vehicle.Body:FindFirstChildOfClass("MeshPart")
					if mesh then
						local distance = (mesh.Position - root.Position).Magnitude
						if (mode == "Nearest" and distance < best) or (mode == "Farthest" and distance > best) then
							best = distance
							chosen = vehicle
						end
					end
				end
			end
			if not chosen then notify("Couldn't select a UAZ", 4) return end
			local function findChild(node, name)
				return node and node:FindFirstChild(name) or nil
			end
			local body = findChild(chosen, "Body")
			local door = body and findChild(findChild(body, "FRdoor"), "FR_Door")
			local chassis = findChild(chosen, "Chassis")
			local seat = chassis and findChild(chassis, "SeatFR")
			if seat and type(seat.Sit) == "function" then pcall(function() seat:Sit(humanoid) end) end
			local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
			local interactions = remotes and remotes:FindFirstChild("VehicleInteractions")
			if interactions then
				local function interact(action) pcall(function() interactions:FireServer({ Vehicle = chosen, Action = action, Door = door }) end) end
				local exitSeat = chosen:FindFirstChild("Remotes") and chosen.Remotes:FindFirstChild("ExitSeat")
				interact("Enter")
				task.wait(0.2)
				interact("Enter")
				task.wait(0.2)
				if exitSeat then pcall(function() exitSeat:FireServer() end) end
				task.wait(0.1)
				interact("Exit")
				if exitSeat then pcall(function() exitSeat:FireServer() end) end
				task.wait(1)
				pcall(function() humanoid:Move(Vector3.new(0, 10, 0)) end)
			end
			notify("Spawned a UAZ (" .. mode .. ")", 4)
		end)
		if not ok then notify("UAZ spawn failed: " .. tostring(err):sub(1, 60), 4) end
	end)
end

local TRADER_NAMES = {
	Seryozha = true, Tarmo = true, Anna = true, Blaze = true, Mihkel = true,
	Boss = true, Nurse = true, Designer = true, FoodMachine = true, WaterMachine = true,
}

local function traderCandidates()
	local ch = LocalPlayer.Character
	local az = Workspace:FindFirstChild("AiZones")
	local found, seen = {}, {}
	for _, obj in ipairs(Workspace:GetDescendants()) do
		if TRADER_NAMES[obj.Name] and not seen[obj] then
			if obj:IsA("Model") or obj:IsA("BasePart") then
				if not (ch and obj:IsDescendantOf(ch)) and not (az and obj:IsDescendantOf(az)) and not Players:GetPlayerFromCharacter(obj) then
					seen[obj] = true
					found[#found + 1] = obj
				end
			end
		end
	end
	table.sort(found, function(a, b) return a.Name < b.Name end)
	return found
end

local function circleTeleport(list)
	local root = localRootPart()
	if not root then notify("No local character", 3) return end
	if #list == 0 then notify("No traders found (lobby only)", 3) return end
	local radius = tonumber(S.TraderCircleRadius) or 7
	local position = root.Position
	local step = math.pi * 2 / #list
	for index, obj in ipairs(list) do
		local angle = (index - 1) * step
		local target = Vector3.new(position.X + math.cos(angle) * radius, position.Y, position.Z + math.sin(angle) * radius)
		pcall(function()
			local lookAt = CFrame.lookAt(target, Vector3.new(position.X, target.Y, position.Z))
			if obj:IsA("Model") then obj:PivotTo(lookAt) else obj.CFrame = lookAt end
			for _, part in ipairs(obj:GetDescendants()) do
				if part:IsA("BasePart") then
					part.CanCollide = false
					pcall(function() part.Massless = true end)
				end
			end
		end)
	end
end

function ExploitActions.TeleportSelectedTrader()
	pcall(function()
		local wanted = S.TraderChoice or "Blaze"
		local filtered = {}
		for _, obj in ipairs(traderCandidates()) do
			if obj.Name == wanted then filtered[#filtered + 1] = obj end
		end
		if #filtered == 0 then notify("No traders found (lobby only)", 3) return end
		circleTeleport(filtered)
		notify("Teleported " .. wanted, 3)
	end)
end

function ExploitActions.TeleportAllTraders()
	pcall(function()
		local found = traderCandidates()
		circleTeleport(found)
		notify("Teleported " .. #found .. " object" .. (#found == 1 and "" or "s"), 3)
	end)
end

ExploitActions.TeleportNearestVehicle = teleportNearestVehicle
Runtime.ExploitActions = ExploitActions

do
	local Movement = {
		FlyEnabled = false,
		FlyCFrame = nil,
		NoclipActive = false,
		FakeLagActive = false,
		FakeLagCounter = 0,
		SpidermanCooldown = 0,
		SavedHumanoidState = nil,
		UnderworldActive = false,
		PeekBlinkPos = nil,
		TPKillActive = false,
		SkyPeekActive = false,
		SkyPeekTimer = 0,
	}
	Runtime.Movement = Movement

	local flyConnection = nil
	local noclipConnection = nil
	local bhopConnection = nil
	local fakeLagConnection = nil
	local spidermanConnection = nil
	local underworldConnection = nil
	local animSpoofConnection = nil
	local spinbotConnection = nil

	local function getRoot()
		local char = LocalPlayer.Character
		if not char then return nil end
		return char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")
	end

	local function getHumanoid()
		local char = LocalPlayer.Character
		if not char then return nil end
		return char:FindFirstChildOfClass("Humanoid")
	end

	local function startFly()
		if flyConnection then return end
		Movement.FlyEnabled = true
		local root = getRoot()
		if root then Movement.FlyCFrame = root.CFrame end

		flyConnection = RunService.RenderStepped:Connect(function(dt)
			if not S.Fly or Runtime.Unloaded then Movement.RestoreFly(); return end
			local root = getRoot()
			if not root then return end
			local cam = Camera
			if not cam then return end

			local speed = S.FlySpeed or 10
			local vSpeed = S.FlyVSpeed or 10
			local moveDir = Vector3.new()

			if UIS:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + cam.CFrame.LookVector end
			if UIS:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - cam.CFrame.LookVector end
			if UIS:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - cam.CFrame.RightVector end
			if UIS:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + cam.CFrame.RightVector end
			if UIS:IsKeyDown(Enum.KeyCode.Space) then moveDir = moveDir + Vector3.new(0, 1, 0) end
			if UIS:IsKeyDown(Enum.KeyCode.LeftControl) or UIS:IsKeyDown(Enum.KeyCode.C) then moveDir = moveDir - Vector3.new(0, 1, 0) end

			if moveDir.Magnitude > 0 then
				moveDir = moveDir.Unit
				local newPos = root.Position + moveDir * speed * (dt or 0.016) * 60
				root.CFrame = CFrame.new(newPos) * cam.CFrame.Rotation
			end
		end)
	end

	function Movement.RestoreFly()
		Movement.FlyEnabled = false
		Movement.FlyCFrame = nil
		if flyConnection then flyConnection:Disconnect() flyConnection = nil end
	end

	local function startNoclip()
		if noclipConnection then return end
		Movement.NoclipActive = true
		local layers = S.NoclipLayers or 1
		local speed = S.NoclipSpeed or 2

		noclipConnection = RunService.Stepped:Connect(function()
			if not S.Noclip or Runtime.Unloaded then Movement.RestoreNoclip(); return end
			local char = LocalPlayer.Character
			if not char then return end

			for _, part in ipairs(char:GetDescendants()) do
				if part:IsA("BasePart") then
					part.CanCollide = false
				end
			end

			local root = getRoot()
			if root and UIS:IsKeyDown(Enum.KeyCode.W) then
				local cam = Camera
				if cam then
					local dir = cam.CFrame.LookVector * speed
					root.CFrame = root.CFrame + dir * 0.1
				end
			end
		end)
	end

	function Movement.RestoreNoclip()
		Movement.NoclipActive = false
		if noclipConnection then noclipConnection:Disconnect() noclipConnection = nil end
		local char = LocalPlayer.Character
		if char then
			for _, part in ipairs(char:GetDescendants()) do
				if part:IsA("BasePart") then
					pcall(function() part.CanCollide = true end)
				end
			end
		end
	end

	local function startFakeLag()
		if fakeLagConnection then return end
		Movement.FakeLagActive = true
		Movement.FakeLagCounter = 0

		fakeLagConnection = RunService.Heartbeat:Connect(function()
			if not S.FakeLag or Runtime.Unloaded then Movement.RestoreFakeLag(); return end
			local amount = S.FakeLagAmount or 5
			Movement.FakeLagCounter = Movement.FakeLagCounter + 1
			if Movement.FakeLagCounter >= amount then
				Movement.FakeLagCounter = 0
				local root = getRoot()
				if root then
					pcall(function() root.CFrame = root.CFrame end)
				end
			end
		end)
	end

	function Movement.RestoreFakeLag()
		Movement.FakeLagActive = false
		Movement.FakeLagCounter = 0
		if fakeLagConnection then fakeLagConnection:Disconnect() fakeLagConnection = nil end
	end

	function Movement.ApplyFloorClip()
		local root = getRoot()
		if not root then return end
		local offset = S.FloorClipOffset or 5
		local cam = Camera
		if cam then
			local spoofedCFrame = CFrame.new(root.Position - Vector3.new(0, offset, 0)) * cam.CFrame.Rotation
			pcall(function() root.CFrame = spoofedCFrame end)
		end
	end

	function Movement.ApplyAnimSpoof()
		local char = LocalPlayer.Character
		if not char then return end
		local humanoid = getHumanoid()
		if humanoid then
			humanoid.AutoRotate = false
		end
	end

	function Movement.RestoreAnimSpoof()
		local humanoid = getHumanoid()
		if humanoid then
			humanoid.AutoRotate = true
		end
	end

	function Movement.ApplySpinbot()
		local root = getRoot()
		if not root then return end
		local speed = S.SpinbotSpeed or 6
		local angle = (os.clock() * speed * 60) % 360
		local cam = Camera
		if cam then
			root.CFrame = CFrame.new(root.Position) * CFrame.Angles(0, math.rad(angle), 0)
		end
	end

	local function startUnderworld()
		if underworldConnection then return end
		Movement.UnderworldActive = true

		underworldConnection = RunService.Stepped:Connect(function()
			if not S.Underworld or Runtime.Unloaded then
				Movement.UnderworldActive = false
				if underworldConnection then underworldConnection:Disconnect() underworldConnection = nil end
				return
			end
			local root = getRoot()
			if not root then return end
			local cam = Camera
			if cam then
				local dir = Vector3.new()
				if UIS:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.CFrame.LookVector end
				if UIS:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.CFrame.LookVector end
				if UIS:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.CFrame.RightVector end
				if UIS:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.CFrame.RightVector end
				if dir.Magnitude > 0 then
					dir = dir.Unit * 0.5
					root.CFrame = CFrame.new(root.Position + dir)
				end
			end
		end)
	end

	function Movement.RestoreUnderworld()
		Movement.UnderworldActive = false
		if underworldConnection then underworldConnection:Disconnect() underworldConnection = nil end
	end

	local function doBunnyHop()
		local humanoid = getHumanoid()
		if not humanoid then return end
		if humanoid.FloorMaterial ~= Enum.FloorMaterial.Air then
			humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end

	local function doLongJump()
		local root = getRoot()
		local humanoid = getHumanoid()
		if not root or not humanoid then return end
		local power = S.LongJumpPower or 50
		local cam = Camera
		if cam then
			local dir = cam.CFrame.LookVector
			root.AssemblyLinearVelocity = dir * power + Vector3.new(0, power * 0.5, 0)
		end
	end

	local function doSpiderman(dt)
		if Movement.SpidermanCooldown > 0 then
			Movement.SpidermanCooldown = Movement.SpidermanCooldown - dt
			return
		end

		local root = getRoot()
		local cam = Camera
		if not root or not cam then return end

		local speed = S.SpidermanSpeed or 30
		local dir = cam.CFrame.LookVector
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = {LocalPlayer.Character}
		local result = Workspace:Raycast(root.Position, dir * 5, params)

		if result then
			root.CFrame = root.CFrame + Vector3.new(0, speed * (dt or 0.016), 0)
			Movement.SpidermanCooldown = 0
		else
			Movement.SpidermanCooldown = 3
		end
	end

	local function doTeleportDown()
		local root = getRoot()
		if not root then return end
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = {LocalPlayer.Character}
		local result = Workspace:Raycast(root.Position, Vector3.new(0, -1000, 0), params)
		if result then
			root.CFrame = CFrame.new(result.Position + Vector3.new(0, 2, 0))
		end
	end

	local function doPeekBlink()
		local root = getRoot()
		if not root then return end
		if not Movement.PeekBlinkPos then
			Movement.PeekBlinkPos = root.Position
		end
		local cam = Camera
		if cam then
			local dir = cam.CFrame.LookVector * 10
			root.CFrame = CFrame.new(root.Position + dir)
		end
	end

	function Movement.RestorePeekBlink()
		local root = getRoot()
		if root and Movement.PeekBlinkPos then
			root.CFrame = CFrame.new(Movement.PeekBlinkPos)
		end
		Movement.PeekBlinkPos = nil
	end

	local function doTPKill(target)
		local root = getRoot()
		if not root or not target or not target.Character then return end
		local targetRoot = getTargetRoot(target)
		if not targetRoot then return end
		local pos = targetRoot.Position + Vector3.new(0, 50, 0)
		root.CFrame = CFrame.new(pos)
	end

	function Movement.RestoreTPKill()
	end

	local function doSkyPeek()
		local root = getRoot()
		if not root then return end
		Movement.SkyPeekActive = true
		Movement.SkyPeekTimer = 2
		root.CFrame = CFrame.new(root.Position + Vector3.new(0, 100, 0))
	end

	local waterPlatform = nil
	local waterLastUpdate = 0

	local function findWaterY(root)
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		local char = LocalPlayer.Character
		params.FilterDescendantsInstances = char and {char} or {}
		for _, offset in ipairs({6, 30, 80}) do
			local result = Workspace:Raycast(root.Position + Vector3.new(0, offset, 0), Vector3.new(0, -200, 0), params)
			if result then
				local hitWater = result.Material == Enum.Material.Water
				if not hitWater then
					local lower = string.lower(result.Instance.Name or "")
					hitWater = string.find(lower, "water", 1, true) or string.find(lower, "ocean", 1, true) or string.find(lower, "lake", 1, true)
				end
				if hitWater then return result.Position.Y end
			end
		end
		return nil
	end

	local function clearWaterPlatform()
		if waterPlatform then
			pcall(function() waterPlatform:Destroy() end)
			waterPlatform = nil
		end
	end

	local function updateWalkOnWater()
		local root = getRoot()
		if not root then clearWaterPlatform() return end
		local waterY = findWaterY(root)
		if not waterY or root.Position.Y > waterY + 14 then
			if waterPlatform then waterPlatform.Parent = nil end
			return
		end
		if not waterPlatform then
			local part = Instance.new("Part")
			part.Name = "PDWaterPlatform"
			part.Anchored = true
			part.CanCollide = true
			part.CanQuery = false
			part.CanTouch = false
			part.Transparency = 1
			part.CastShadow = false
			part.Size = Vector3.new(14, 0.5, 14)
			part.Parent = Workspace
			waterPlatform = part
		else
			waterPlatform.Parent = Workspace
		end
		waterPlatform.CFrame = CFrame.new(root.Position.X, waterY + 0.15, root.Position.Z)
	end

	function Movement.UpdateSkyPeek(dt)
		if Movement.SkyPeekActive then
			Movement.SkyPeekTimer = Movement.SkyPeekTimer - dt
			if Movement.SkyPeekTimer <= 0 then
				Movement.SkyPeekActive = false
				local root = getRoot()
				if root then
					root.CFrame = CFrame.new(root.Position - Vector3.new(0, 100, 0))
				end
			end
		end
	end

	function Movement.Update(dt)
		dt = dt or 0.016

		if S.Speed then
			local humanoid = getHumanoid()
			if humanoid and humanoid.WalkSpeed ~= S.SpeedValue then
				humanoid.WalkSpeed = S.SpeedValue
			end
		else
			local humanoid = getHumanoid()
			if humanoid and humanoid.WalkSpeed ~= 16 then
				humanoid.WalkSpeed = 16
			end
		end

		if S.Fly and not Movement.FlyEnabled then
			startFly()
		elseif not S.Fly and Movement.FlyEnabled then
			Movement.RestoreFly()
		end

		if S.Noclip and not Movement.NoclipActive then
			startNoclip()
		elseif not S.Noclip and Movement.NoclipActive then
			Movement.RestoreNoclip()
		end

		if S.FakeLag and not Movement.FakeLagActive then
			startFakeLag()
		elseif not S.FakeLag and Movement.FakeLagActive then
			Movement.RestoreFakeLag()
		end

		if S.FloorClip then
			Movement.ApplyFloorClip()
		end

		if S.AnimSpoof then
			Movement.ApplyAnimSpoof()
		else
			Movement.RestoreAnimSpoof()
		end

		if S.Spinbot then
			Movement.ApplySpinbot()
		end

		if S.Underworld and not Movement.UnderworldActive then
			startUnderworld()
		elseif not S.Underworld and Movement.UnderworldActive then
			Movement.RestoreUnderworld()
		end

		if S.BunnyHop and UIS:IsKeyDown(Enum.KeyCode.Space) then
			doBunnyHop()
		end

		if S.LongJump then
		end

		if S.Spiderman then
			doSpiderman(dt)
		end

		if S.NoFall then
			local humanoid = getHumanoid()
			local root = getRoot()
			if humanoid and root then
				pcall(function()
					if humanoid:GetState() == Enum.HumanoidStateType.Freefall and root.AssemblyLinearVelocity.Y < -12.5 then
						humanoid:ChangeState(Enum.HumanoidStateType.Landed)
					end
				end)
			end
		elseif not S.NoFall and Movement.WasNoFall then
			Movement.WasNoFall = nil
		end
		if S.NoFall then Movement.WasNoFall = true end

		if S.WalkOnWater then
			local now = os.clock()
			if now - waterLastUpdate >= 0.1 then
				waterLastUpdate = now
				pcall(updateWalkOnWater)
			end
		else
			clearWaterPlatform()
		end

		if S.CarSpeed then
			local char = LocalPlayer.Character
			if char then
				local vehicle = char:FindFirstChildOfClass("VehicleSeat")
				if vehicle then
					vehicle.MaxSpeed = S.CarSpeedAmount * 50
				end
			end
		end

		Movement.UpdateSkyPeek(dt)
	end

	onCleanup(function()
		Movement.RestoreFly()
		Movement.RestoreNoclip()
		Movement.RestoreFakeLag()
		Movement.RestoreUnderworld()
		Movement.RestorePeekBlink()
		Movement.RestoreAnimSpoof()
		clearWaterPlatform()
	end)
end


do
	local BossTracker = {Alive = {}, LastScan = 0, Initialized = false}
	Runtime.BossTracker = BossTracker

	local DEFS = {
		{ Name = "Anton", Color = Color3.fromRGB(255, 170, 50) },
		{ Name = "Dozer", Color = Color3.fromRGB(255, 90, 90) },
		{ Name = "Whisper", Color = Color3.fromRGB(180, 100, 255) },
		{ Name = "ScavKing", Color = Color3.fromRGB(255, 200, 50) },
		{ Name = "Grif", Color = Color3.fromRGB(90, 190, 255) },
		{ Name = "BTR80", Color = Color3.fromRGB(100, 255, 150) },
		{ Name = "MI24V", Color = Color3.fromRGB(100, 255, 150) },
	}
	local gui, rootFrame, rows

	local function build()
		if gui and gui.Parent then return end
		pcall(function()
			local coreGui = game:GetService("CoreGui")
			local old = coreGui:FindFirstChild("PD_BossTracker")
			if old then old:Destroy() end
			gui = Instance.new("ScreenGui")
			gui.Name = "PD_BossTracker"
			gui.ResetOnSpawn = false
			gui.IgnoreGuiInset = true
			gui.Enabled = false
			gui.Parent = coreGui
			rootFrame = Instance.new("Frame")
			rootFrame.Name = "BossTrackerRoot"
			rootFrame.Size = UDim2.fromOffset(230, 34 + #DEFS * 32)
			rootFrame.Position = UDim2.fromOffset(24, 82)
			rootFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 16)
			rootFrame.BackgroundTransparency = 0.08
			rootFrame.BorderSizePixel = 0
			rootFrame.Active = true
			rootFrame.Parent = gui
			local corner = Instance.new("UICorner")
			corner.CornerRadius = UDim.new(0, 7)
			corner.Parent = rootFrame
			local stroke = Instance.new("UIStroke")
			stroke.Color = Color3.fromRGB(58, 58, 72)
			stroke.Thickness = 1
			stroke.Parent = rootFrame
			local header = Instance.new("Frame")
			header.Size = UDim2.new(1, 0, 0, 27)
			header.BackgroundColor3 = Color3.fromRGB(20, 20, 27)
			header.BorderSizePixel = 0
			header.Active = true
			header.Parent = rootFrame
			local title = Instance.new("TextLabel")
			title.BackgroundTransparency = 1
			title.Position = UDim2.fromOffset(10, 0)
			title.Size = UDim2.new(1, -18, 1, 0)
			title.Font = Enum.Font.GothamBold
			title.TextSize = 11
			title.TextColor3 = Color3.fromRGB(235, 235, 245)
			title.TextXAlignment = Enum.TextXAlignment.Left
			title.Text = "BOSS TRACKER"
			title.Parent = header
			local dragging, dragStart, frameStart = false, Vector2.zero, Vector2.zero
			header.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					dragging = true
					dragStart = Vector2.new(input.Position.X, input.Position.Y)
					frameStart = Vector2.new(rootFrame.Position.X.Offset, rootFrame.Position.Y.Offset)
				end
			end)
			header.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
			end)
			header.InputChanged:Connect(function(input)
				if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
					local delta = Vector2.new(input.Position.X, input.Position.Y) - dragStart
					rootFrame.Position = UDim2.fromOffset(frameStart.X + delta.X, frameStart.Y + delta.Y)
				end
			end)
			rows = {}
			for index, def in ipairs(DEFS) do
				local row = Instance.new("Frame")
				row.Size = UDim2.new(1, -16, 0, 26)
				row.Position = UDim2.fromOffset(8, 30 + (index - 1) * 32)
				row.BackgroundTransparency = 1
				row.BorderSizePixel = 0
				row.Parent = rootFrame
				local dot = Instance.new("Frame")
				dot.Size = UDim2.fromOffset(10, 10)
				dot.Position = UDim2.fromOffset(2, 8)
				dot.BackgroundColor3 = def.Color
				dot.BorderSizePixel = 0
				dot.Parent = row
				local dotCorner = Instance.new("UICorner")
				dotCorner.CornerRadius = UDim.new(1, 0)
				dotCorner.Parent = dot
				local name = Instance.new("TextLabel")
				name.BackgroundTransparency = 1
				name.Position = UDim2.fromOffset(20, 0)
				name.Size = UDim2.new(1, -90, 1, 0)
				name.Font = Enum.Font.Gotham
				name.TextSize = 12
				name.TextColor3 = Color3.fromRGB(230, 230, 240)
				name.TextXAlignment = Enum.TextXAlignment.Left
				name.Text = def.Name
				name.Parent = row
				local status = Instance.new("TextLabel")
				status.BackgroundTransparency = 1
				status.Position = UDim2.new(1, -80, 0, 0)
				status.Size = UDim2.new(0, 76, 1, 0)
				status.Font = Enum.Font.GothamBold
				status.TextSize = 11
				status.TextColor3 = Color3.fromRGB(120, 120, 130)
				status.TextXAlignment = Enum.TextXAlignment.Right
				status.Text = "NOT SPAWNED"
				status.Parent = row
				rows[def.Name] = { Row = row, Status = status }
			end
		end)
	end

	local function scanBosses()
		local alive = {}
		pcall(function()
			for _, obj in ipairs(Workspace:GetDescendants()) do
				if obj:IsA("Model") then
					for _, def in ipairs(DEFS) do
						if obj.Name == def.Name then alive[def.Name] = true break end
					end
				end
			end
		end)
		return alive
	end

	function BossTracker.Update(dt)
		if not S.BossTracker then
			if gui then gui.Enabled = false end
			return
		end
		build()
		if gui then gui.Enabled = true end
		local now = os.clock()
		if now - (BossTracker.LastScan or 0) < 2 then return end
		BossTracker.LastScan = now
		local alive = scanBosses()
		for _, def in ipairs(DEFS) do
			local entry = rows and rows[def.Name]
			local isAlive = alive[def.Name] == true
			local wasAlive = BossTracker.Alive[def.Name] == true
			if entry then
				entry.Status.Text = isAlive and "ALIVE" or "NOT SPAWNED"
				entry.Status.TextColor3 = isAlive and Color3.fromRGB(120, 255, 120) or Color3.fromRGB(120, 120, 130)
				entry.Row.Visible = not (S.BossHideDead and not isAlive)
			end
			if isAlive and not wasAlive and S.BossNotify and BossTracker.Initialized then
				notify("Boss spawned: " .. def.Name, 4)
			end
		end
		BossTracker.Alive = alive
		BossTracker.Initialized = true
	end

	function BossTracker.Destroy()
		if gui then pcall(function() gui:Destroy() end) end
		gui = nil
	end

	onCleanup(BossTracker.Destroy)
end


do
	local HitFeedback = {}
	Runtime.HitFeedback = HitFeedback

	local HIT_MAIN = {
		["rbxassetid://4585382589"] = true,
		["rbxassetid://4585351098"] = true,
		["rbxassetid://4585382046"] = true,
		["rbxassetid://4585364605"] = true,
	}
	local HIT_ALL = {
		["rbxassetid://9120454415"] = true,
		["rbxassetid://4504226333"] = true,
		["rbxassetid://6668102812"] = true,
		["rbxassetid://9119166195"] = true,
		["rbxassetid://4581728529"] = true,
	}
	for id in pairs(HIT_MAIN) do HIT_ALL[id] = true end
	local GUN_FIRE = { FireSound = true, FireFarSound = true, FireSoundSupressed = true }
	local hitSounds = {
		["never lose"] = "rbxassetid://6607204501", rust = "rbxassetid://4764109000",
		gamesense = "rbxassetid://4817809188", fatalety = "rbxassetid://94204395881101",
		fahhhh = "rbxassetid://134512042804789", ["csgo kill"] = "rbxassetid://7269900245",
		["csgo headshot"] = "rbxassetid://6937353691", ["minecraft bow"] = "rbxassetid://1053296915",
		["fortnite headshot"] = "rbxassetid://2513174484", ["arsenal headshot"] = "rbxassetid://8522515167",
		["fallen headshot"] = "rbxassetid://988593556", ["game hit 1"] = "rbxassetid://9120454415",
		["game hit 2"] = "rbxassetid://4504226333", ["game hit 3"] = "rbxassetid://6668102812",
		["game hit 4"] = "rbxassetid://9119166195", ["game hit 5"] = "rbxassetid://4581728529",
		["awp hit"] = "rbxassetid://2753888131", ["deagle hit"] = "rbxassetid://82286818216627",
	}
	local gunSounds = {
		["minecraft bow"] = "rbxassetid://3442683707", oof = "rbxassetid://3060494212",
		fart = "rbxassetid://3068648094", ["hee hee"] = "rbxassetid://3048623108",
		["this is sparta"] = "rbxassetid://130781067", godzilla = "rbxassetid://130783046",
		["roger that"] = "rbxassetid://135308704", ["fallen pkm"] = "rbxassetid://4803858563",
		["CS:GO Scar-20"] = "rbxassetid://91510933153450", ["CS:GO SSG-08"] = "rbxassetid://2476571739",
		["CS:GO AWP"] = "rbxassetid://2753888131", ["CS:GO AK-47"] = "rbxassetid://2476570846",
		G3SG1 = "rbxassetid://18512294165", Deagle = "rbxassetid://82286818216627",
		["USP-S"] = "rbxassetid://4108910200", USP = "rbxassetid://2515499360",
		HK416 = "rbxassetid://8241511326", M4A1 = "rbxassetid://9057685835",
		SKS = "rbxassetid://8660502251", ["SKS silenced"] = "rbxassetid://8660503874",
		["Five-SeveN"] = "rbxassetid://9057668558", ["AK-47 Tarkov"] = "rbxassetid://122655160661494",
		["AK-47 Rust"] = "rbxassetid://7011577038", Arrow = "rbxassetid://76555891505373",
	}
	local HitSoundOptions = {}
	for name in pairs(hitSounds) do HitSoundOptions[#HitSoundOptions + 1] = name end
	table.sort(HitSoundOptions)
	local GunSoundOptions = {}
	for name in pairs(gunSounds) do GunSoundOptions[#GunSoundOptions + 1] = name end
	table.sort(GunSoundOptions)
	HitFeedback.HitSoundOptions = HitSoundOptions
	HitFeedback.GunSoundOptions = GunSoundOptions

	local pending = {}
	local logs = {}
	local hpMap = setmetatable({}, {__mode = "k"})
	local modelCache = {}
	local modelScanAt = 0
	local accum = 0

	function HitFeedback.NoteHit(player, part, dist)
		local record = {
			name = player and player.Name or "Target",
			part = part or "Head",
			dist = tonumber(dist) or 0,
			t = os.clock(),
			model = player and player.Character,
		}
		pending[#pending + 1] = record
		HitFeedback.LastNote = record
	end

	local function allModels()
		local now = os.clock()
		if now - modelScanAt < 0.5 then return modelCache end
		modelScanAt = now
		local result = {}
		for _, player in ipairs(Players:GetPlayers()) do
			if player.Character then result[#result + 1] = player.Character end
		end
		pcall(function()
			for _, obj in ipairs(Workspace:GetDescendants()) do
				if obj:IsA("Model") and obj:FindFirstChildOfClass("Humanoid") and obj:FindFirstChild("Head") then
					if Players:GetPlayerFromCharacter(obj) == nil then
						result[#result + 1] = obj
					end
				end
			end
		end)
		modelCache = result
		return result
	end

	local function playHitSound(assetId, volume, pitchPercent)
		if type(assetId) ~= "string" then return end
		local soundService = game:GetService("SoundService")
		local debris = game:GetService("Debris")
		pcall(function()
			local sound = Instance.new("Sound")
			sound.SoundId = assetId
			sound.Volume = math.clamp(tonumber(volume) or 100, 0, 500) / 100
			sound.PlaybackSpeed = math.clamp((tonumber(pitchPercent) or 100) / 100, 0.05, 4)
			sound.Parent = soundService
			sound:Play()
			debris:AddItem(sound, 4)
		end)
	end

	local function logText(record)
		return string.format("%s hit %s on %dm", tostring(record.name or "Target"), tostring(record.part or "?"), math.max(0, math.floor((tonumber(record.dist) or 0) + 0.5)))
	end

	local function releaseLog(entry)
		pcall(function() if entry.Bg then entry.Bg:Remove() end end)
		pcall(function() if entry.Ln then entry.Ln:Remove() end end)
		pcall(function() entry.Tx:Remove() end)
	end

	local function pushLog(text, color)
		local tx = newDrawing("Text")
		if not tx then return end
		local bg = newDrawing("Square")
		local ln = newDrawing("Square")
		tx.Text = tostring(text or "")
		tx.Size = tonumber(S.HitLogTextSize) or 14
		tx.Center = false
		tx.Outline = true
		tx.Color = Color3.new(1, 1, 1)
		tx.Visible = true
		if bg then
			bg.Filled = true
			bg.Color = Color3.fromRGB(20, 20, 20)
			bg.Size = Vector2.new(0, 0)
			bg.Position = Vector2.new(-400, tonumber(S.HitLogY) or 500)
			bg.Visible = true
		end
		if ln then
			ln.Filled = true
			ln.Color = color or Color3.fromRGB(255, 255, 255)
			ln.Size = Vector2.new(3, 0)
			ln.Position = Vector2.new(-400, tonumber(S.HitLogY) or 500)
			ln.Visible = true
		end
		logs[#logs + 1] = {Bg = bg, Ln = ln, Tx = tx, T = os.clock(), X = -400}
		while #logs > 6 do
			local oldest = table.remove(logs, 1)
			releaseLog(oldest)
		end
	end

	local function updateLogs(dt)
		local now = os.clock()
		local y0 = tonumber(S.HitLogY) or 500
		local textSize = tonumber(S.HitLogTextSize) or 14
		for i = #logs, 1, -1 do
			local entry = logs[i]
			local age = now - entry.T
			if age > 5 or not S.HitLogs then
				releaseLog(entry)
				table.remove(logs, i)
			else
				if entry.X < 20 then entry.X = entry.X + (20 - entry.X) * 0.15 end
				local width = 160
				pcall(function()
					local bounds = entry.Tx.TextBounds
					if bounds and bounds.X then width = bounds.X + 16 end
				end)
				local height = textSize + 10
				local slot = #logs - i
				local ty = y0 + slot * (height + 4)
				local alpha = age > 4 and math.max(0, 1 - (age - 4)) or 1
				entry.Tx.Size = textSize
				entry.Tx.Position = Vector2.new(entry.X + 8, ty + 4)
				entry.Tx.Transparency = alpha
				if entry.Bg then
					entry.Bg.Position = Vector2.new(entry.X, ty)
					entry.Bg.Size = Vector2.new(width, height)
					entry.Bg.Transparency = alpha
				end
				if entry.Ln then
					entry.Ln.Position = Vector2.new(entry.X, ty)
					entry.Ln.Size = Vector2.new(3, height)
					entry.Ln.Transparency = alpha
				end
			end
		end
	end

	local function starBurst(position)
		pcall(function()
			local part = Instance.new("Part")
			part.Anchored = true
			part.CanCollide = false
			part.Transparency = 1
			part.Position = position
			part.Parent = Workspace.Terrain
			local emitter = Instance.new("ParticleEmitter")
			emitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
			emitter.Lifetime = NumberRange.new(1, 2)
			emitter.Rate = 0
			emitter.Speed = NumberRange.new(15, 40)
			emitter.SpreadAngle = Vector2.new(360, 360)
			emitter.Drag = 2
			emitter.LightEmission = 1
			emitter.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5), NumberSequenceKeypoint.new(1, 0)})
			emitter.Parent = part
			emitter:Emit(math.floor(tonumber(S.HitStarsAmount) or 100))
			game:GetService("Debris"):AddItem(part, 3)
		end)
	end

	local function damageNumber(worldPos, amount)
		local spread = math.clamp((tonumber(S.DamageSpread) or 100) / 100, 0, 3)
		local randomDir = S.DamageRandomDirection == true
		local baseOffsetX, baseOffsetY = math.random(-15, 15) * spread, math.random(-8, 8) * spread
		local vx, vy, gravity = 0, -50, 0
		if randomDir then
			local angle = math.random() * math.pi * 2
			local magnitude = math.random(55, 95) * spread
			vx = math.cos(angle) * magnitude
			vy = math.sin(angle) * magnitude * 0.6 - math.random(35, 70) * math.clamp(spread, 0.2, 3)
			gravity = 140
			baseOffsetX, baseOffsetY = 0, 0
		end
		pcall(function()
			local text = newDrawing("Text")
			if not text then return end
			text.Text = "-" .. tostring(math.floor((tonumber(amount) or 0) + 0.5))
			text.Size = 16
			text.Center = true
			text.Outline = true
			text.Color = S.DamageNumberColor or Color3.fromRGB(255, 75, 75)
			text.Visible = false
			local start = os.clock()
			local connection
			connection = RunService.RenderStepped:Connect(function()
				local age = os.clock() - start
				if age >= 1.2 or Runtime.Unloaded then
					if connection then connection:Disconnect() end
					pcall(function() text:Remove() end)
					return
				end
				local screenPos, onScreen = Camera and Camera:WorldToViewportPoint(worldPos)
				if not screenPos or not onScreen then text.Visible = false return end
				text.Position = Vector2.new(screenPos.X + baseOffsetX + vx * age, screenPos.Y + baseOffsetY + vy * age + 0.5 * gravity * age * age)
				text.Transparency = age > 0.6 and 1 - (age - 0.6) / 0.6 or 1
				text.Visible = true
			end)
		end)
	end

	local function consumePending()
		if HitFeedback._lastNote then
			local record = HitFeedback._lastNote
			for i = #pending, 1, -1 do
				if pending[i] == record then table.remove(pending, i) end
			end
			HitFeedback._lastNote = nil
			return record
		end
		return nil
	end

	function HitFeedback.Update(dt)
		updateLogs(dt)
		accum = accum + (dt or 0.016)
		if accum < 0.1 then return end
		accum = 0
		local now = os.clock()
		for i = #pending, 1, -1 do
			local record = pending[i]
			if now - record.t > 0.4 then
				table.remove(pending, i)
				if S.HitLogs then pushLog(logText(record), S.HitLogInvalidColor) end
			end
		end
		local lastNote = HitFeedback._lastNote
		if not (S.DamageNumbers or S.HitStars or S.HitLogs or S.OverrideKill) then return end
		for _, model in ipairs(allModels()) do
			local humanoid = model and model:FindFirstChildOfClass("Humanoid")
			local head = model and model:FindFirstChild("Head")
			if humanoid and head then
				local current = humanoid.Health
				local previous = hpMap[humanoid]
				if previous and current < previous and lastNote and (now - lastNote.t) < 0.3 then
					if S.HitStars then pcall(starBurst, head.Position) end
					if S.DamageNumbers then pcall(damageNumber, head.Position, previous - current) end
					if S.HitLogs then pushLog(logText(lastNote), S.HitLogValidColor) end
					if current <= 0 and S.OverrideKill then
						playHitSound(hitSounds[S.OverrideKillSound], S.OverrideKillVolume, S.OverrideKillPitch)
					end
					if current <= 0 and Runtime.TrashTalk then
						pcall(Runtime.TrashTalk.OnKill)
					end
					consumePending()
					lastNote = nil
				else
					HitFeedback._lastNote = lastNote
				end
				hpMap[humanoid] = current
			end
		end
	end

	local okConnect, soundConnection = pcall(function()
		return game.DescendantAdded:Connect(function(instance)
			if not instance:IsA("Sound") then return end
			local soundId = instance.SoundId
			local isMain = HIT_MAIN[soundId] == true
			local isHit = HIT_ALL[soundId] == true
			local isGun = GUN_FIRE[instance.Name] == true
			if isHit then
				if not isMain and S.HitLogs and #pending > 0 then
					pushLog(logText(table.remove(pending, 1)), S.HitLogValidColor)
				end
			end
			if isMain and (S.OverrideHeadshot or S.OverrideBody) then
				local last = HitFeedback._lastNote
				local fresh = last and (os.clock() - last.t) < 0.6
				local headshot = fresh and last.part == "Head"
				if headshot then
					if S.OverrideHeadshot then
						instance.SoundId = hitSounds[S.OverrideHeadshotSound] or instance.SoundId
						instance.Volume = math.clamp(tonumber(S.OverrideHeadshotVolume) or 100, 0, 500) / 100
						pcall(function() instance.PlaybackSpeed = math.clamp((tonumber(S.OverrideHeadshotPitch) or 100) / 100, 0.05, 4) end)
						return
					end
				elseif S.OverrideBody then
					instance.SoundId = hitSounds[S.OverrideBodySound] or instance.SoundId
					instance.Volume = math.clamp(tonumber(S.OverrideBodyVolume) or 100, 0, 500) / 100
					pcall(function() instance.PlaybackSpeed = math.clamp((tonumber(S.OverrideBodyPitch) or 100) / 100, 0.05, 4) end)
					return
				end
			end
			if isMain and S.CustomHitSound then
				instance.SoundId = hitSounds[S.CustomHitSoundName] or instance.SoundId
				instance.Volume = math.clamp(tonumber(S.CustomHitSoundVolume) or 100, 0, 500) / 100
				return
			end
			if isGun and S.CustomGunSound then
				instance.SoundId = gunSounds[S.CustomGunSoundName] or instance.SoundId
				instance.Volume = math.clamp(tonumber(S.CustomGunVolume) or 100, 0, 500) / 100
				return
			end
			if isHit then
				local vol = math.clamp(tonumber(S.HitmarkerVolume) or 100, 0, 100)
				if vol < 100 then
					if not instance:GetAttribute("OV") then instance:SetAttribute("OV", instance.Volume) end
					instance.Volume = instance:GetAttribute("OV") * vol / 100
				end
			elseif isGun then
				local vol = math.clamp(tonumber(S.GunVolume) or 100, 0, 100)
				if vol < 100 then
					if not instance:GetAttribute("OV") then instance:SetAttribute("OV", instance.Volume) end
					instance.Volume = instance:GetAttribute("OV") * vol / 100
				end
			end
		end)
	end)
	if okConnect and soundConnection then
		onCleanup(function() pcall(function() soundConnection:Disconnect() end) end)
	end

	onCleanup(function()
		for _, entry in ipairs(logs) do releaseLog(entry) end
		table.clear(logs)
		pending = {}
		hpMap = setmetatable({}, {__mode = "k"})
	end)
end


do
	local Visuals = {
		Rigs = {},
		ObjectLabels = {},
		Snaplines = {},
		RadarDots = {},
		HitChamsList = {},
		TargetChamsRigs = {},
		WorldLabels = {},
		Clear = function() end,
	}
	Runtime.Visuals = Visuals

	local function getRoot(char)
		return char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")
	end

	local function getOrCreateRig(player)
		if not Visuals.Rigs[player] then
			Visuals.Rigs[player] = {
				Box = nil,
				NameTag = nil,
				Distance = nil,
				HealthBar = nil,
				WeaponTag = nil,
				SkeletonParts = {},
				Highlight = nil,
				BodyHighlight = nil,
				LastSeen = 0,
				Visible = false,
			}
		end
		return Visuals.Rigs[player]
	end

	local function drawBox(rig, pos, size, color)
		if S.ESPBoxFill then
			if not rig.BoxFill then
				rig.BoxFill = newDrawing("Square")
				if rig.BoxFill then
					rig.BoxFill.Filled = true
					rig.BoxFill.Thickness = 1
				end
			end
			if rig.BoxFill then
				rig.BoxFill.Position = pos
				rig.BoxFill.Size = size
				rig.BoxFill.Color = S.ESPBoxFillColor or Color3.fromRGB(255, 255, 255)
				rig.BoxFill.Transparency = (tonumber(S.ESPBoxFillTransparency) or 70) / 100
				rig.BoxFill.Visible = S.ESPBox and rig.Visible
			end
		elseif rig.BoxFill then
			rig.BoxFill.Visible = false
		end
		if not rig.Box then
			rig.Box = newDrawing("Square")
			if rig.Box then
				rig.Box.Thickness = 1
				rig.Box.Filled = false
			end
		end
		if rig.Box then
			rig.Box.Position = pos
			rig.Box.Size = size
			rig.Box.Color = color or S.ESPBoxColor or Color3.fromRGB(255, 255, 255)
			rig.Box.Transparency = (tonumber(S.ESPBoxTransparency) or 0) / 100
			rig.Box.Visible = S.ESPBox and rig.Visible
		end
	end

	local function drawCornerBox(rig, pos, size, color)
		if not rig.CornerBox then
			rig.CornerBox = {}
			for i = 1, 4 do
				local line = newDrawing("Line")
				if line then
					line.Thickness = 1
					line.Transparency = 0
				end
				rig.CornerBox[i] = line
			end
		end
		local x, y = pos.X, pos.Y
		local w, h = size.X, size.Y
		local cornerLen = math.min(w, h) * 0.3
		local corners = {
			{Vector2.new(x, y), Vector2.new(x + cornerLen, y)},
			{Vector2.new(x, y), Vector2.new(x, y + cornerLen)},
			{Vector2.new(x + w, y), Vector2.new(x + w - cornerLen, y)},
			{Vector2.new(x + w, y), Vector2.new(x + w, y + cornerLen)},
			{Vector2.new(x, y + h), Vector2.new(x + cornerLen, y + h)},
			{Vector2.new(x, y + h), Vector2.new(x, y + h - cornerLen)},
			{Vector2.new(x + w, y + h), Vector2.new(x + w - cornerLen, y + h)},
			{Vector2.new(x + w, y + h), Vector2.new(x + w, y + h - cornerLen)},
		}
		for i, line in ipairs(rig.CornerBox) do
			if line and corners[i] then
				line.From = corners[i][1]
				line.To = corners[i][2]
				line.Color = color or S.ESPBoxColor or Color3.fromRGB(255, 255, 255)
				line.Visible = S.ESPBox and rig.Visible and S.ESPBoxType == "Corner"
			end
		end
	end

	local function espFontObject()
		local fonts = Drawing.Fonts
		local wanted = S.ESPFont or "Code"
		if fonts and fonts[wanted] then return fonts[wanted] end
		return (fonts and (fonts.Code or fonts.Monospace)) or nil
	end

	local function styledText(d, size, transparency)
		d.Size = size
		d.Center = true
		d.Outline = true
		local font = espFontObject()
		if font then pcall(function() d.Font = font end) end
		d.Transparency = transparency
	end

	local function drawNameTag(rig, player, pos)
		local text = player and player.Name or ""
		if S.ESPDisplayName and player then
			local ok, dn = pcall(function() return player.DisplayName end)
			if ok and dn and dn ~= "" then text = dn end
		end
		local fontSize = tonumber(S.ESPFontSize) or 13
		local transparency = (tonumber(S.ESPDisplayName and S.ESPDisplayNameTransparency or S.ESPNameTransparency) or 0) / 100
		if not rig.NameTag then
			rig.NameTag = newDrawing("Text")
			if rig.NameTag then styledText(rig.NameTag, fontSize, transparency) end
		end
		if rig.NameTag then
			rig.NameTag.Text = text
			rig.NameTag.Position = pos
			rig.NameTag.Size = fontSize
			local font = espFontObject()
			if font then pcall(function() rig.NameTag.Font = font end) end
			rig.NameTag.OutlineColor = S.ESPNameOutlineColor or Color3.fromRGB(0, 0, 0)
			rig.NameTag.Color = S.ESPDisplayName and (S.ESPDisplayNameColor or Color3.fromRGB(120, 220, 255)) or (S.ESPBoxColor or Color3.fromRGB(255, 255, 255))
			rig.NameTag.Transparency = transparency
			rig.NameTag.Visible = (S.ESPName or S.ESPDisplayName) and rig.Visible
		end
	end

	local function drawDistance(rig, dist, pos)
		if not rig.Distance then
			rig.Distance = newDrawing("Text")
			if rig.Distance then
				rig.Distance.Size = 11
				rig.Distance.Center = true
				rig.Distance.Outline = true
			end
		end
		if rig.Distance then
			local size = math.max(10, (tonumber(S.ESPFontSize) or 13) - 2)
			rig.Distance.Size = size
			local font = espFontObject()
			if font then pcall(function() rig.Distance.Font = font end) end
			rig.Distance.Text = string.format("%dm", math.floor(dist))
			rig.Distance.Position = pos
			rig.Distance.Color = S.ESPDistanceColor or Color3.fromRGB(200, 200, 200)
			rig.Distance.Transparency = (tonumber(S.ESPDistanceTransparency) or 0) / 100
			rig.Distance.OutlineColor = S.ESPDistanceOutlineColor or Color3.fromRGB(0, 0, 0)
			rig.Distance.Visible = S.ESPDistance and rig.Visible
		end
	end

	local function drawWeapon(rig, weaponName, pos)
		if not rig.WeaponTag then
			rig.WeaponTag = newDrawing("Text")
			if rig.WeaponTag then
				rig.WeaponTag.Size = 11
				rig.WeaponTag.Center = true
				rig.WeaponTag.Outline = true
			end
		end
		if rig.WeaponTag then
			local size = math.max(10, (tonumber(S.ESPFontSize) or 13) - 2)
			rig.WeaponTag.Size = size
			local font = espFontObject()
			if font then pcall(function() rig.WeaponTag.Font = font end) end
			rig.WeaponTag.Text = weaponName or ""
			rig.WeaponTag.Position = pos
			rig.WeaponTag.Color = S.ESPWeaponColor or Color3.fromRGB(255, 200, 100)
			rig.WeaponTag.Transparency = (tonumber(S.ESPWeaponTransparency) or 0) / 100
			rig.WeaponTag.OutlineColor = S.ESPWeaponOutlineColor or Color3.fromRGB(0, 0, 0)
			rig.WeaponTag.Visible = S.ESPWeapon and rig.Visible and weaponName ~= ""
		end
	end

	local function drawHealthBar(rig, health, maxHealth, startPos, boxHeight)
		if not rig.HealthBar then
			rig.HealthBar = newDrawing("Square")
			if rig.HealthBar then
				rig.HealthBar.Thickness = 1
				rig.HealthBar.Filled = true
			end
		end
		if rig.HealthBar then
			local barHeight = type(boxHeight) == "number" and boxHeight > 1 and boxHeight or 40
			local ratio = math.clamp((maxHealth and maxHealth > 0) and health / maxHealth or 1, 0, 1)
			local h = ratio * barHeight
			local thickness = math.clamp(tonumber(S.ESPHealthThickness) or 3, 1, 8)
			rig.HealthBar.Position = Vector2.new(startPos.X - thickness - 2, startPos.Y + barHeight - h)
			rig.HealthBar.Size = Vector2.new(thickness, h)
			local top = S.ESPHealthColorTop or Color3.fromRGB(0, 255, 0)
			local bottom = S.ESPHealthColorBottom or Color3.fromRGB(255, 0, 0)
			rig.HealthBar.Color = bottom:Lerp(top, ratio)
			rig.HealthBar.Visible = S.ESPHealthBar and rig.Visible
		end
	end

	local function drawSnapline(rig, rootPos, dist)
		local cam = Camera
		if not cam then return end
		if not rig.Snapline then
			rig.Snapline = newDrawing("Line")
			if rig.Snapline then
				rig.Snapline.Transparency = 0
			end
		end
		if S.SnaplineOutline and not rig.SnaplineOut then
			rig.SnaplineOut = newDrawing("Line")
			if rig.SnaplineOut then
				rig.SnaplineOut.Thickness = 3
				rig.SnaplineOut.Transparency = 0
			end
		end
		if rig.Snapline then
			local vp = cam.ViewportSize
			local origin
			local originMode = S.SnapOrigin or "Bottom"
			if originMode == "Top" then
				origin = Vector2.new(vp.X / 2, 0)
			elseif originMode == "Crosshair" then
				origin = vp / 2
			elseif originMode == "Mouse" then
				local ok, mouse = pcall(function() return UIS:GetMouseLocation() end)
				origin = ok and mouse or vp / 2
			else
				origin = Vector2.new(vp.X / 2, vp.Y)
			end
			local screenPos, onScreen = cam:WorldToViewportPoint(rootPos)
			local withinRange = (dist or 0) <= (tonumber(S.SnapMaxDist) or 500)
			local thickness = math.clamp(tonumber(S.SnapThickness) or 1, 1, 4)
			if onScreen and withinRange then
				local target = Vector2.new(screenPos.X, screenPos.Y)
				rig.Snapline.From = origin
				rig.Snapline.To = target
				rig.Snapline.Color = S.SnaplineColor or Color3.fromRGB(255, 255, 255)
				rig.Snapline.Thickness = thickness
				rig.Snapline.Visible = S.Snaplines and rig.Visible
				if rig.SnaplineOut then
					rig.SnaplineOut.From = origin
					rig.SnaplineOut.To = target
					rig.SnaplineOut.Color = S.SnaplineOutlineColor or Color3.fromRGB(0, 0, 0)
					rig.SnaplineOut.Visible = S.Snaplines and S.SnaplineOutline and rig.Visible
				end
			else
				rig.Snapline.Visible = false
				if rig.SnaplineOut then rig.SnaplineOut.Visible = false end
			end
		end
	end

	local function applyHighlight(rig, char, color, wallVisible)
		local chamColor = color
		local strobeOn = true
		if S.ESPChamsRainbow and Color3 and Color3.fromHSV then
			chamColor = Color3.fromHSV((tick() * 0.5) % 1, 0.8, 1)
		end
		if S.ESPChamsVisibleSplit then
			chamColor = wallVisible and (chamColor or Color3.fromRGB(255, 255, 255)) or (S.ESPChamsOccludedColor or Color3.fromRGB(120, 60, 220))
		end
		if S.ESPChamsStrobe then
			strobeOn = math.floor(tick() * 6) % 2 == 0
		end
		if S.ESPChams then
			if not rig.Highlight then
				rig.Highlight = newHighlight()
				if rig.Highlight then
					rig.Highlight.Parent = char
					rig.Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				end
			end
			if rig.Highlight then
				local fillTrans = 0.4
				if S.ESPChamsPulse then
					fillTrans = 0.25 + 0.35 * (0.5 + 0.5 * math.sin(tick() * 4))
				end
				rig.Highlight.Enabled = strobeOn
				rig.Highlight.FillColor = chamColor or S.ESPChamsColor or Color3.fromRGB(255, 255, 255)
				rig.Highlight.OutlineColor = chamColor or S.ESPChamsColor or Color3.fromRGB(255, 255, 255)
				rig.Highlight.FillTransparency = fillTrans
				rig.Highlight.OutlineTransparency = 0
			end
		else
			if rig.Highlight then rig.Highlight.Enabled = false end
		end

		if S.ESPBodyChams then
			if not rig.BodyHighlight then
				rig.BodyHighlight = newHighlight()
				if rig.BodyHighlight then
					rig.BodyHighlight.Parent = char
					rig.BodyHighlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				end
			end
			if rig.BodyHighlight then
				rig.BodyHighlight.Enabled = true
				rig.BodyHighlight.FillColor = S.ESPBodyChamsColor or Color3.fromRGB(255, 255, 255)
				rig.BodyHighlight.OutlineColor = S.ESPBodyChamsColor or Color3.fromRGB(255, 255, 255)
				rig.BodyHighlight.FillTransparency = 0.4
				rig.BodyHighlight.OutlineTransparency = 0
			end
		else
			if rig.BodyHighlight then rig.BodyHighlight.Enabled = false end
		end
	end

	local function getWeaponName(char)
		if not char then return "" end
		for _, child in ipairs(char:GetChildren()) do
			if child:IsA("Tool") then return child.Name end
		end
		return ""
	end

	function Visuals.ForceRenderAll()
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer and player.Character then
				for _, part in ipairs(player.Character:GetDescendants()) do
					if part:IsA("BasePart") then
						pcall(function() part.LocalTransparencyModifier = 0 end)
					end
				end
			end
		end
	end

	function Visuals.Clear()
		for player, rig in pairs(Visuals.Rigs) do
			if rig.Box then rig.Box:Remove() rig.Box = nil end
			if rig.CornerBox then
				for _, line in ipairs(rig.CornerBox) do if line then line:Remove() end end
				rig.CornerBox = nil
			end
			if rig.NameTag then rig.NameTag:Remove() rig.NameTag = nil end
			if rig.Distance then rig.Distance:Remove() rig.Distance = nil end
			if rig.HealthBar then rig.HealthBar:Remove() rig.HealthBar = nil end
			if rig.WeaponTag then rig.WeaponTag:Remove() rig.WeaponTag = nil end
			if rig.Snapline then rig.Snapline:Remove() rig.Snapline = nil end
			if rig.SnaplineOut then rig.SnaplineOut:Remove() rig.SnaplineOut = nil end
			if rig.Flag then rig.Flag:Remove() rig.Flag = nil end
			if rig.Visibility then rig.Visibility:Remove() rig.Visibility = nil end
			if rig.BoxFill then rig.BoxFill:Remove() rig.BoxFill = nil end
			if rig.Skeleton then
				for _, line in ipairs(rig.Skeleton) do if line then line:Remove() end end
				rig.Skeleton = nil
			end
			if rig.Highlight then pcall(function() rig.Highlight:Destroy() end) rig.Highlight = nil end
			if rig.BodyHighlight then pcall(function() rig.BodyHighlight:Destroy() end) rig.BodyHighlight = nil end
		end
		Visuals.Rigs = {}
	end

	local function espWallVisible(targetChar, targetPos)
		local cam = Camera
		local char = LocalPlayer.Character
		if not cam or not targetChar or not targetPos then return true end
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = char and {char} or {}
		local ok, result = pcall(Workspace.Raycast, Workspace, cam.CFrame.Position, targetPos - cam.CFrame.Position, params)
		if not ok or not result then return true end
		local hitModel = result.Instance and result.Instance:FindFirstAncestorOfClass("Model")
		local hitChar = result.Instance and result.Instance:FindFirstAncestorWhichIsA("Model")
		return (result.Instance ~= nil) and (result.Instance:IsDescendantOf(targetChar))
	end

	local skeletonBones = {
		{"Head", "UpperTorso"}, {"Head", "Torso"},
		{"UpperTorso", "LowerTorso"}, {"Torso", "HumanoidRootPart"},
		{"UpperTorso", "LeftUpperArm"}, {"LeftUpperArm", "LeftLowerArm"}, {"LeftLowerArm", "LeftHand"},
		{"UpperTorso", "RightUpperArm"}, {"RightUpperArm", "RightLowerArm"}, {"RightLowerArm", "RightHand"},
		{"LowerTorso", "LeftUpperLeg"}, {"LeftUpperLeg", "LeftLowerLeg"}, {"LeftLowerLeg", "LeftFoot"},
		{"LowerTorso", "RightUpperLeg"}, {"RightUpperLeg", "RightLowerLeg"}, {"RightLowerLeg", "RightFoot"},
		{"Torso", "Left Arm"}, {"Torso", "Right Arm"}, {"Torso", "Left Leg"}, {"Torso", "Right Leg"},
	}

	local function drawSkeleton(rig, char)
		if not rig.Skeleton then rig.Skeleton = {} end
		if not S.ESPSkeleton then
			for _, line in ipairs(rig.Skeleton) do
				if line then line.Visible = false end
			end
			return
		end
		local cam = Camera
		if not cam then return end
		local thickness = tonumber(S.ESPSkeletonThickness) or 1
		local transparency = (tonumber(S.ESPSkeletonTransparency) or 0) / 100
		local color = S.ESPSkeletonColor or Color3.fromRGB(255, 255, 255)
		local index = 0
		for _, bone in ipairs(skeletonBones) do
			local a = char:FindFirstChild(bone[1])
			local b = char:FindFirstChild(bone[2])
			if a and b and a:IsA("BasePart") and b:IsA("BasePart") then
				index = index + 1
				local line = rig.Skeleton[index]
				if not line then
					line = newDrawing("Line")
					if line then
						line.Thickness = thickness
						line.Transparency = transparency
						rig.Skeleton[index] = line
					end
				end
				if line then
					local pa, ona = cam:WorldToViewportPoint(a.Position)
					local pb, onb = cam:WorldToViewportPoint(b.Position)
					if ona and onb then
						line.From = Vector2.new(pa.X, pa.Y)
						line.To = Vector2.new(pb.X, pb.Y)
						line.Color = color
						line.Thickness = thickness
						line.Transparency = transparency
						line.Visible = rig.Visible
					else
						line.Visible = false
					end
				end
			end
		end
		for i = index + 1, #rig.Skeleton do
			if rig.Skeleton[i] then rig.Skeleton[i].Visible = false end
		end
	end

	local function drawVisibilityStatus(rig, visible, pos)
		if not rig.Visibility then
			rig.Visibility = newDrawing("Text")
			if rig.Visibility then
				rig.Visibility.Size = 10
				rig.Visibility.Center = true
				rig.Visibility.Outline = true
			end
		end
		if rig.Visibility then
			rig.Visibility.Text = visible and "VISIBLE" or "HIDDEN"
			rig.Visibility.Position = pos
			rig.Visibility.Color = visible and (S.ESPVisibleColor or Color3.fromRGB(0, 255, 0)) or (S.ESPHiddenColor or Color3.fromRGB(255, 120, 0))
			rig.Visibility.Visible = S.ESPVisibilityStatus and rig.Visible
		end
	end

	local function drawAIEsp()
		if not S.AIESP then return end
		local camPos = Camera and Camera.CFrame.Position or Vector3.new()
		local range = tonumber(S.AIRange) or 300
		local seen = {}
		local playerChars = {}
		for _, player in ipairs(Players:GetPlayers()) do
			if player.Character then playerChars[player.Character] = true end
		end
		for _, obj in ipairs(Workspace:GetDescendants()) do
			if not obj:IsA("Model") then continue end
			if playerChars[obj] then continue end
			local humanoid = obj:FindFirstChildOfClass("Humanoid")
			if not humanoid or humanoid.Health <= 0 then continue end
			local root = obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChild("Torso") or obj:FindFirstChild("UpperTorso")
			if not root then continue end
			local dist = (root.Position - camPos).Magnitude
			if dist > range then continue end
			local screenPos, onScreen = Camera:WorldToViewportPoint(root.Position)
			if not onScreen then continue end
			local rig = getOrCreateRig(obj)
			rig.LastSeen = os.clock()
			rig.Visible = true
			seen[obj] = true
			local height = 30
			local width = 16
			local center = Vector2.new(screenPos.X, screenPos.Y)
			local boxPos = center - Vector2.new(width / 2, height / 2)
			local boxSize = Vector2.new(width, height)
			local color = S.AIBoxColor or Color3.fromRGB(255, 255, 0)
			if S.AIBox then
				drawBox(rig, boxPos, boxSize, color)
			else
				if rig.Box then rig.Box.Visible = false end
				if rig.BoxFill then rig.BoxFill.Visible = false end
			end
			drawNameTag(rig, obj, center - Vector2.new(0, height / 2 + 10))
			if rig.NameTag then
				rig.NameTag.Text = obj.Name
				rig.NameTag.Color = color
				rig.NameTag.Visible = S.AIName and rig.Visible
			end
			if S.AIDistance then
				drawDistance(rig, dist, center + Vector2.new(0, height / 2 + 8))
				if rig.Distance then rig.Distance.Visible = true end
			else
				if rig.Distance then rig.Distance.Visible = false end
			end
			if rig.HealthBar then rig.HealthBar.Visible = false end
			if rig.WeaponTag then rig.WeaponTag.Visible = false end
			if rig.Snapline then rig.Snapline.Visible = false end
			if S.AIChams then
				applyHighlight(rig, obj, S.AIChamsColor)
			else
				if rig.Highlight then rig.Highlight.Enabled = false end
				if rig.BodyHighlight then rig.BodyHighlight.Enabled = false end
			end
		end
	end

	local desyncMap = {}
	local kdCache, kdScanAt = {}, 0

	local function playerKD(playerName)
		local now = os.clock()
		if now - kdScanAt < 1 then return kdCache[playerName] end
		kdScanAt = now
		pcall(function()
			local rs = game:GetService("ReplicatedStorage")
			local store = rs:FindFirstChild("Players")
			local remote = store and store:FindFirstChild(playerName)
			local stats = remote and remote:FindFirstChild("Status") and remote.Status:FindFirstChild("Journey") and remote.Status.Journey:FindFirstChild("WipeStatistics")
			if stats then
				local kills = tonumber(stats:GetAttribute("Kills")) or 0
				local deaths = tonumber(stats:GetAttribute("Deaths")) or 0
				kdCache[playerName] = { Kills = kills, Deaths = deaths, KD = deaths > 0 and kills / deaths or kills }
			end
		end)
		return kdCache[playerName]
	end

	local function desyncState(player, rootPos)
		local now = os.clock()
		local entry = desyncMap[player]
		if not entry then
			desyncMap[player] = { LastPos = rootPos, LastTime = now, DesyncUntil = 0 }
			return false
		end
		local dt = math.max(now - entry.LastTime, 0.001)
		local moved = (rootPos - entry.LastPos).Magnitude
		local threshold = math.max(10, tonumber(S.FlagDesyncThreshold) or 30)
		if dt < 0.2 and moved > threshold then
			entry.DesyncUntil = now + 2
		end
		entry.LastPos = rootPos
		entry.LastTime = now
		return now < (entry.DesyncUntil or 0)
	end

	local function drawPlayerFlags(rig, player, char, rootPos, screenPos, height)
		local flags, flagColor = {}, nil
		local function addFlag(text, color)
			flags[#flags + 1] = text
			flagColor = flagColor or color
		end
		if S.FlagDesync and desyncState(player, rootPos) then
			addFlag("DESYNC", S.FlagDesyncColor or Color3.fromRGB(120, 255, 120))
		end
		local head = char:FindFirstChild("Head")
		if S.FlagInvisible and head and head.Transparency > 0.9 then
			addFlag("INVISIBLE", S.FlagInvisibleColor or Color3.fromRGB(220, 120, 255))
		end
		if S.FlagKD then
			local kd = playerKD(player.Name)
			if kd then
				addFlag(string.format("K/D %.1f", kd.KD or 0), S.FlagKDColor or Color3.fromRGB(255, 215, 80))
			end
		end
		if S.FlagWeapon then
			local weapon = ""
			for _, child in ipairs(char:GetChildren()) do
				if child:IsA("Tool") then weapon = child.Name break end
			end
			if weapon ~= "" then
				addFlag(weapon, S.FlagWeaponColor or Color3.fromRGB(120, 200, 255))
			end
		end
		if not rig.Flag then
			rig.Flag = newDrawing("Text")
			if rig.Flag then
				rig.Flag.Center = true
				rig.Flag.Outline = true
			end
		end
		if rig.Flag then
			if #flags > 0 then
				rig.Flag.Text = table.concat(flags, "  |  ")
				rig.Flag.Size = tonumber(S.FlagTextSize) or 11
				local font = espFontObject()
				if font then pcall(function() rig.Flag.Font = font end) end
				rig.Flag.Color = flagColor or Color3.fromRGB(255, 255, 255)
				rig.Flag.Position = Vector2.new(screenPos.X, screenPos.Y - height / 2 - 30)
				rig.Flag.Visible = rig.Visible
			else
				rig.Flag.Visible = false
			end
		end
	end

	local corpseLabels = {}
	local corpseScanAt = 0

	local function drawCorpseESP()
		local now = os.clock()
		if now - corpseScanAt < 0.75 then
			for _, entry in pairs(corpseLabels) do
				if entry.Tx then entry.Tx.Visible = S.CorpseESP and entry.Visible end
			end
			return
		end
		corpseScanAt = now
		local camPos = Camera and Camera.CFrame.Position or Vector3.new()
		local range = tonumber(S.CorpseMaxDist) or 300
		local seen = {}
		pcall(function()
			for _, obj in ipairs(Workspace:GetDescendants()) do
				if not obj:IsA("Model") then continue end
				if Players:GetPlayerFromCharacter(obj) then continue end
				local humanoid = obj:FindFirstChildOfClass("Humanoid")
				if not humanoid or humanoid.Health > 0 then continue end
				local root = obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChild("Torso") or obj:FindFirstChild("UpperTorso")
				if not root then continue end
				local dist = (root.Position - camPos).Magnitude
				if dist > range then continue end
				local screenPos, onScreen = Camera:WorldToViewportPoint(root.Position)
				if not onScreen then continue end
				seen[obj] = true
				local entry = corpseLabels[obj]
				if not entry then
					local tx = newDrawing("Text")
					if tx then
						tx.Center = true
						tx.Outline = true
						corpseLabels[obj] = { Tx = tx }
						entry = corpseLabels[obj]
					end
				end
				if entry and entry.Tx then
					local parts = {}
					if S.CorpseName then parts[#parts + 1] = obj.Name end
					if S.CorpseDistance then parts[#parts + 1] = string.format("%dm", math.floor(dist)) end
					entry.Tx.Text = #parts > 0 and table.concat(parts, "  |  ") or "CORPSE"
					entry.Tx.Size = 11
					entry.Tx.Position = Vector2.new(screenPos.X, screenPos.Y)
					entry.Tx.Color = S.CorpseColor or Color3.fromRGB(200, 200, 200)
					if S.CorpseOutline then
						entry.Tx.Outline = true
						pcall(function() entry.Tx.OutlineColor = S.CorpseOutlineColor or Color3.fromRGB(0, 0, 0) end)
					else
						entry.Tx.Outline = false
					end
					entry.Visible = true
					entry.Tx.Visible = S.CorpseESP
				end
				if #seen > 40 then break end
			end
		end)
		for model, entry in pairs(corpseLabels) do
			local alive = model.Parent ~= nil
			if not seen[model] or not alive then
				if entry.Tx then entry.Tx.Visible = false end
				if not alive then
					pcall(function() entry.Tx:Remove() end)
					corpseLabels[model] = nil
				end
			else
				entry.Visible = true
			end
		end
	end

	local objectLabels = {}
	local objectNextScan = 0

	local function objectPartOf(obj)
		if obj:IsA("BasePart") then return obj end
		if obj:IsA("Model") then
			local primary = obj.PrimaryPart
			if primary then return primary end
			return obj:FindFirstChildWhichIsA("BasePart", true)
		end
		return obj:FindFirstChildWhichIsA("BasePart", true)
	end

	local function objectLabel(key)
		local label = objectLabels[key]
		if not label then
			label = newDrawing("Text")
			if label then
				label.Size = tonumber(S.ObjectLabelSize) or 11
				label.Center = true
				label.Outline = true
				objectLabels[key] = label
			end
		end
		return label
	end

	local function objectSweep()
		local size = tonumber(S.ObjectLabelSize) or 11
		for key, label in pairs(objectLabels) do
			label.Visible = false
			pcall(function() label.Size = size end)
		end
	end

	local function containerMatches(name)
		local filter = string.lower(tostring(S.ContainerFilter or ""))
		if filter == "" then return true end
		local lower = string.lower(name or "")
		for piece in string.gmatch(filter, "[^,]+") do
			piece = string.gsub(piece, "^%s+", "")
			piece = string.gsub(piece, "%s+$", "")
			if piece ~= "" and string.find(lower, piece, 1, true) then return true end
		end
		return false
	end

	local function drawObjectESP()
		local cam = Camera
		if not cam then return end
		local camPos = cam.CFrame.Position
		local maxDist = S.ObjectESPMaxDist or 500
		local now = os.clock()
		if now - objectNextScan < 0.75 then return end
		objectNextScan = now
		objectSweep()

		local function place(key, obj, text, color, yOffset)
			local part = objectPartOf(obj)
			if not part then return end
			local pos = part.Position + Vector3.new(0, yOffset or 1.75, 0)
			if (pos - camPos).Magnitude > maxDist then return end
			local screenPos, onScreen = cam:WorldToViewportPoint(pos)
			if not onScreen then return end
			local label = objectLabel(key)
			if not label then return end
			label.Text = text
			label.Position = Vector2.new(screenPos.X, screenPos.Y)
			label.Color = color
			label.Visible = true
		end

		pcall(function()
			local dropped = Workspace:FindFirstChild("DroppedItems")
			if dropped and S.DroppedESP then
				for _, child in ipairs(dropped:GetChildren()) do
					if not child:FindFirstChildOfClass("Humanoid") then
						local props = child:FindFirstChild("ItemProperties")
						local amount = props and tonumber(props:GetAttribute("Amount")) or 1
						place("dropped:" .. child:GetFullName(), child, child.Name .. " " .. tostring(amount) .. "X | Item", S.DroppedColor or Color3.fromRGB(255, 100, 0), 1.5)
					end
				end
			end
		end)

		pcall(function()
			local containers = Workspace:FindFirstChild("Containers")
			if containers and S.ContainerESP then
				for _, desc in ipairs(containers:GetDescendants()) do
					if desc:IsA("Model") and containerMatches(desc.Name) then
						place("container:" .. desc:GetFullName(), desc, desc.Name .. " | Container", S.ContainerColor or Color3.fromRGB(0, 255, 255), 2)
					end
				end
			end
		end)

		pcall(function()
			local quests = Workspace:FindFirstChild("QuestItems")
			if quests and S.QuestESP then
				for _, child in ipairs(quests:GetChildren()) do
					if child:GetAttribute("Hidden") == false then
						place("quest:" .. child:GetFullName(), child, child.Name .. " | Quest", S.QuestColor or Color3.fromRGB(45, 150, 99), 2.25)
					end
				end
			end
		end)

		pcall(function()
			local vehicles = Workspace:FindFirstChild("Vehicles")
			if vehicles and S.VehicleESP then
				for _, child in ipairs(vehicles:GetChildren()) do
					if child:IsA("Model") then
						place("vehicle:" .. child:GetFullName(), child, child.Name .. " | Vehicle", S.VehicleColor or Color3.fromRGB(150, 60, 40), 2.25)
					end
				end
			end
		end)
	end

	local radarDraw = nil
	local radarDots = {}
	local radarAiCache, radarAiScanAt = {}, 0

	local function radarAiModels()
		local now = os.clock()
		if now - radarAiScanAt < 1 then return radarAiCache end
		radarAiScanAt = now
		local list = {}
		pcall(function()
			for _, obj in ipairs(Workspace:GetDescendants()) do
				if obj:IsA("Model") and obj:FindFirstChildOfClass("Humanoid") and Players:GetPlayerFromCharacter(obj) == nil then
					list[#list + 1] = obj
				end
			end
		end)
		radarAiCache = list
		return list
	end

	local function drawRadarFrame(center, radius)
		if not radarDraw then
			local background = newDrawing("Circle")
			local outline = newDrawing("Circle")
			if not background or not outline then return nil end
			background.Filled = true
			background.Color = Color3.fromRGB(20, 20, 26)
			background.Transparency = 0.25
			background.NumSides = 48
			outline.Filled = false
			outline.Color = Color3.fromRGB(80, 80, 100)
			outline.Thickness = 1.5
			outline.NumSides = 48
			radarDraw = { Bg = background, Outline = outline }
		end
		radarDraw.Bg.Position = center
		radarDraw.Bg.Radius = radius
		radarDraw.Bg.Visible = true
		radarDraw.Outline.Position = center
		radarDraw.Outline.Radius = radius
		radarDraw.Outline.Visible = true
		return radarDraw
	end

	local function radarDot(index)
		local dot = radarDots[index]
		if not dot then
			dot = newDrawing("Circle")
			if not dot then return nil end
			dot.Filled = true
			dot.NumSides = 16
			radarDots[index] = dot
		end
		return dot
	end

	local function drawRadar()
		local cam = Camera
		if not cam then return end
		if not S.Radar then
			if radarDraw then
				radarDraw.Bg.Visible = false
				radarDraw.Outline.Visible = false
			end
			for _, dot in ipairs(radarDots) do dot.Visible = false end
			return
		end
		local viewport = cam.ViewportSize
		local size = tonumber(S.RadarSize) or 160
		local radius = size / 2
		local margin = 18
		local cornerName = S.RadarCorner or "Bottom Left"
		local centerX = string.find(cornerName, "Right", 1, true) and (viewport.X - radius - margin) or (radius + margin)
		local centerY = string.find(cornerName, "Top", 1, true) and (radius + margin) or (viewport.Y - radius - margin)
		local center = Vector2.new(centerX, centerY)
		if not drawRadarFrame(center, radius) then return end
		local yaw = 0
		if S.RadarRotate then
			local look = cam.CFrame.LookVector
			yaw = math.atan2(look.X, look.Z)
		end
		local cosR, sinR = math.cos(-yaw), math.sin(-yaw)
		local range = math.max(25, tonumber(S.RadarRange) or 250)
		local character = LocalPlayer.Character
		local rootPart = character and (character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso"))
		local myPos = rootPart and rootPart.Position or cam.CFrame.Position
		local dotSize = math.clamp(tonumber(S.RadarDotSize) or 3, 1, 8)
		local index = 0
		local function placeDot(worldPos, color)
			local rel = worldPos - myPos
			local flatDist = math.sqrt(rel.X * rel.X + rel.Z * rel.Z)
			if flatDist > range then return end
			index = index + 1
			local dot = radarDot(index)
			if not dot then return end
			local rotatedX = rel.X * cosR - rel.Z * sinR
			local rotatedZ = rel.X * sinR + rel.Z * cosR
			local scale = radius / range
			dot.Position = Vector2.new(center.X + rotatedX * scale, center.Y - rotatedZ * scale)
			dot.Radius = dotSize
			dot.Color = color
			dot.Visible = true
		end
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer then
				local skip = false
				if S.ESPTeamCheck and LocalPlayer.Team and player.Team == LocalPlayer.Team then skip = true end
				if not skip then
					local root = player.Character and (player.Character:FindFirstChild("HumanoidRootPart") or player.Character:FindFirstChild("Torso"))
					if root then placeDot(root.Position, S.RadarColor or Color3.fromRGB(255, 60, 60)) end
				end
			end
		end
		if S.RadarAI then
			for _, model in ipairs(radarAiModels()) do
				local root = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso") or model:FindFirstChild("UpperTorso")
				if root then placeDot(root.Position, S.RadarAIColor or Color3.fromRGB(255, 180, 80)) end
			end
		end
		for i = index + 1, #radarDots do
			if radarDots[i] then radarDots[i].Visible = false end
		end
	end

	function Visuals.Update(dt)
		Camera = Workspace.CurrentCamera or Camera
		if not Camera then return end

		local camPos = Camera.CFrame.Position
		local maxDist = tonumber(S.ESPMaxDist) or 500
		local espDtAccum = Visuals._espAccum or 0
		Visuals._espAccum = espDtAccum
		local updateRate = math.clamp(tonumber(S.ESPUpdateRate) or 100, 1, 100)
		espDtAccum = espDtAccum + (dt or 0.016)
		local espInterval = (100 - updateRate) / 100 * 0.5
		local espDue = updateRate >= 100 or espDtAccum >= espInterval
		if espDue then Visuals._espAccum = 0 end

		if espDue and (S.PlayerESP or S.ESPChams or S.ESPBodyChams or S.Snaplines) then
			for _, player in ipairs(Players:GetPlayers()) do
				if player == LocalPlayer then continue end

				if S.ESPTeamCheck then
					local localTeam = LocalPlayer.Team
					if localTeam and player.Team == localTeam then continue end
				end

				local char = player.Character
				if not char then continue end
				local root = getRoot(char)
				if not root then continue end
				local humanoid = char:FindFirstChildOfClass("Humanoid")
				if not humanoid or humanoid.Health <= 0 then continue end

				local dist = (root.Position - camPos).Magnitude
				local beyondFar = dist > maxDist
				if beyondFar and not S.ESPInfiniteDistance then continue end

				-- TridentSurvival-style vertical extent: box is measured from the
				-- head top to the root bottom and scales with distance instead of
				-- using a fixed 50x30 rectangle centered on the root.
				local head = char:FindFirstChild("Head")
				local topPosition = (head and head.Position or root.Position) + Vector3.new(0, 0.75, 0)
				local bottomPosition = root.Position - Vector3.new(0, 2, 0)
				local top, topOnScreen = Camera:WorldToViewportPoint(topPosition)
				local bottom, bottomOnScreen = Camera:WorldToViewportPoint(bottomPosition)
				local maxDepth = math.max(top.Z, bottom.Z)
				if (top.Z <= 0 and bottom.Z <= 0) or not (topOnScreen or bottomOnScreen) or maxDepth <= 0 then continue end

				local rig = getOrCreateRig(player)
				rig.LastSeen = os.clock()
				rig.Visible = true
				rig.BeyondFar = beyondFar

				local height = math.max(8, math.abs(bottom.Y - top.Y))
				local width = math.max(6, height * 0.62)
				local centerX = (top.X + bottom.X) * 0.5
				local topY = math.min(top.Y, bottom.Y)
				local screenPos = Vector2.new(centerX, topY + height / 2)
				local boxPos = Vector2.new(centerX - width / 2, topY)
				local boxSize = Vector2.new(width, height)

				local isInvisible = false
				if head and head.Transparency > 0.9 then isInvisible = true end
				local wallVisible = espWallVisible(char, root.Position)

				if isInvisible and S.ESPInvisible then
					drawBox(rig, boxPos, boxSize, S.ESPInvisibleColor or Color3.fromRGB(255, 120, 255))
				else
					if S.ESPBoxType == "Corner" then
						drawCornerBox(rig, boxPos, boxSize, S.ESPBoxColor)
					else
						drawBox(rig, boxPos, boxSize, S.ESPBoxColor)
					end
				end

				if beyondFar and rig.Box then
					local opacity = math.clamp(tonumber(S.ESPInfiniteOpacity) or 30, 0, 100)
					local alpha = 1 - opacity / 100
					rig.Box.Transparency = math.clamp(alpha, 0, 1)
				end

				local centerX2 = screenPos.X
				drawSkeleton(rig, char)
				drawNameTag(rig, player, Vector2.new(centerX2, screenPos.Y - height / 2 - 15))
				drawDistance(rig, dist, Vector2.new(centerX2, screenPos.Y + height / 2 + 15))
				drawHealthBar(rig, humanoid.Health, humanoid.MaxHealth, boxPos, height)
				drawWeapon(rig, getWeaponName(char), Vector2.new(centerX2, screenPos.Y + height / 2 + 30))
				drawVisibilityStatus(rig, wallVisible, Vector2.new(centerX2, screenPos.Y + height / 2 + 44))
				drawSnapline(rig, root.Position, dist)
				drawPlayerFlags(rig, player, char, root.Position, screenPos, height)
				applyHighlight(rig, char, S.ESPChamsColor, wallVisible)
			end
		end

		if espDue and S.AIESP then drawAIEsp() end
		if S.CorpseESP then drawCorpseESP() end

		if S.DroppedESP or S.ContainerESP or S.VehicleESP or S.QuestESP then
			drawObjectESP()
		end

		local now = os.clock()
		drawRadar()
		for player, rig in pairs(Visuals.Rigs) do
			if now - rig.LastSeen > 3 then
				rig.Visible = false
				if rig.Box then rig.Box.Visible = false end
				if rig.NameTag then rig.NameTag.Visible = false end
				if rig.Distance then rig.Distance.Visible = false end
				if rig.HealthBar then rig.HealthBar.Visible = false end
				if rig.WeaponTag then rig.WeaponTag.Visible = false end
				if rig.Snapline then rig.Snapline.Visible = false end
				if rig.Highlight then rig.Highlight.Enabled = false end
				if rig.BodyHighlight then rig.BodyHighlight.Enabled = false end
			end
		end
	end

	onCleanup(function()
		Visuals.Clear()
		for _, entry in pairs(corpseLabels) do
			if entry.Tx then pcall(function() entry.Tx:Remove() end) end
		end
		table.clear(corpseLabels)
		for player, entry in pairs(desyncMap) do
			desyncMap[player] = nil
		end
		for _, dot in ipairs(radarDots) do
			pcall(function() dot:Remove() end)
		end
		table.clear(radarDots)
		if radarDraw then
			pcall(function() radarDraw.Bg:Remove() end)
			pcall(function() radarDraw.Outline:Remove() end)
			radarDraw = nil
		end
		for obj, label in pairs(Visuals.WorldLabels) do
			if label then label:Remove() end
		end
		Visuals.WorldLabels = {}
		if objectLabels then
			for _, label in pairs(objectLabels) do
				pcall(function() label:Remove() end)
			end
			table.clear(objectLabels)
		end
	end)
end


do
	local Misc = {}
	Runtime.Misc = Misc

	local savedLighting = {}
	local lightingCaptured = false
	local savedCameraFOV = nil
	local thirdPersonConnection = nil
	local forceRenderConnection = nil
	local freeCamActive = false
	local freeCamCFrame = nil
	local freeCamInputState = {
		Forward = false, Backward = false, Left = false, Right = false,
		Up = false, Down = false,
	}

	local lightingProps = {
		"Brightness", "ClockTime", "TimeOfDay", "Ambient", "OutdoorAmbient",
		"ExposureCompensation", "FogEnd", "FogStart", "FogColor", "GlobalShadows",
		"EnvironmentDiffuseScale", "EnvironmentSpecularScale",
	}

	local function captureLighting()
		if lightingCaptured then return end
		lightingCaptured = true
		for _, prop in ipairs(lightingProps) do
			local ok, val = pcall(function() return Lighting[prop] end)
			if ok then savedLighting[prop] = val end
		end
	end

	local function restoreLighting()
		for prop, val in pairs(savedLighting) do
			pcall(function() Lighting[prop] = val end)
		end
		lightingCaptured = false
		savedLighting = {}
	end

	local function applyCustomSky()
		if not S.CustomSky then return end
		local sky = Lighting:FindFirstChild("CustomSky")
		if not sky then
			sky = Instance.new("Sky")
			sky.Name = "CustomSky"
			sky.Parent = Lighting
		end
		sky.SkyboxBk = "rbxassetid://159452228"
		sky.SkyboxDn = "rbxassetid://159452223"
		sky.SkyboxFt = "rbxassetid://159452226"
		sky.SkyboxLf = "rbxassetid://159452224"
		sky.SkyboxRt = "rbxassetid://159452227"
		sky.SkyboxUp = "rbxassetid://159452225"
		sky.StarCount = 3000
	end

	local function startThirdPerson()
		if thirdPersonConnection then return end
		thirdPersonConnection = RunService.RenderStepped:Connect(function()
			if not S.ThirdPerson or Runtime.Unloaded then
				Misc.RestoreThirdPerson()
				return
			end
			local cam = Camera
			if not cam then return end
			local dist = S.ThirdPersonDist or 10
			local fadeSpeed = S.ThirdPersonFadeSpeed or 14
			local char = LocalPlayer.Character
			if char then
				local root = char:FindFirstChild("HumanoidRootPart")
				if root then
					local offset = cam.CFrame.LookVector * -dist
					cam.CFrame = CFrame.new(root.Position + offset + Vector3.new(0, 3, 0), root.Position)
				end
			end
		end)
	end

	function Misc.RestoreThirdPerson()
		if thirdPersonConnection then thirdPersonConnection:Disconnect() thirdPersonConnection = nil end
	end

	local function startForceRender()
		if forceRenderConnection then return end
		forceRenderConnection = RunService.RenderStepped:Connect(function()
			if not S.ForceRender or Runtime.Unloaded then
				if forceRenderConnection then forceRenderConnection:Disconnect() forceRenderConnection = nil end
				return
			end
			for _, player in ipairs(Players:GetPlayers()) do
				if player ~= LocalPlayer and player.Character then
					for _, part in ipairs(player.Character:GetDescendants()) do
						if part:IsA("BasePart") then
							pcall(function() part.LocalTransparencyModifier = 0 end)
						end
					end
				end
			end
		end)
	end

	function Misc.RestoreForceRender()
		if forceRenderConnection then forceRenderConnection:Disconnect() forceRenderConnection = nil end
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer and player.Character then
				for _, part in ipairs(player.Character:GetDescendants()) do
					if part:IsA("BasePart") then
						pcall(function() part.LocalTransparencyModifier = 1 end)
					end
				end
			end
		end
	end

	local function startFreeCam()
		if freeCamActive then return end
		freeCamActive = true
		local cam = Camera
		if not cam then return end
		freeCamCFrame = cam.CFrame
		cam.CameraType = Enum.CameraType.Scriptable

		local inputBeganConn = UIS.InputBegan:Connect(function(input, processed)
			if processed then return end
			if input.KeyCode == Enum.KeyCode.W then freeCamInputState.Forward = true
			elseif input.KeyCode == Enum.KeyCode.S then freeCamInputState.Backward = true
			elseif input.KeyCode == Enum.KeyCode.A then freeCamInputState.Left = true
			elseif input.KeyCode == Enum.KeyCode.D then freeCamInputState.Right = true
			elseif input.KeyCode == Enum.KeyCode.Space or input.KeyCode == Enum.KeyCode.E then freeCamInputState.Up = true
			elseif input.KeyCode == Enum.KeyCode.Q or input.KeyCode == Enum.KeyCode.LeftShift then freeCamInputState.Down = true
			end
		end)

		local inputEndedConn = UIS.InputEnded:Connect(function(input)
			if input.KeyCode == Enum.KeyCode.W then freeCamInputState.Forward = false
			elseif input.KeyCode == Enum.KeyCode.S then freeCamInputState.Backward = false
			elseif input.KeyCode == Enum.KeyCode.A then freeCamInputState.Left = false
			elseif input.KeyCode == Enum.KeyCode.D then freeCamInputState.Right = false
			elseif input.KeyCode == Enum.KeyCode.Space or input.KeyCode == Enum.KeyCode.E then freeCamInputState.Up = false
			elseif input.KeyCode == Enum.KeyCode.Q or input.KeyCode == Enum.KeyCode.LeftShift then freeCamInputState.Down = false
			end
		end)

		local renderConn = RunService.RenderStepped:Connect(function(dt)
			if not S.FreeCam or not freeCamCFrame then
				Misc.RestoreFreeCam()
				return
			end
			local speed = S.FreeCamSpeed or 9
			local moveDir = Vector3.new()
			if freeCamInputState.Forward then moveDir = moveDir + freeCamCFrame.LookVector end
			if freeCamInputState.Backward then moveDir = moveDir - freeCamCFrame.LookVector end
			if freeCamInputState.Left then moveDir = moveDir - freeCamCFrame.RightVector end
			if freeCamInputState.Right then moveDir = moveDir + freeCamCFrame.RightVector end
			if freeCamInputState.Up then moveDir = moveDir + Vector3.new(0, 1, 0) end
			if freeCamInputState.Down then moveDir = moveDir - Vector3.new(0, 1, 0) end

			if moveDir.Magnitude > 0 then
				freeCamCFrame = freeCamCFrame + moveDir.Unit * speed * (dt or 0.016) * 60
				cam.CFrame = freeCamCFrame
			end

			local mouseDelta = UIS:GetMouseDelta()
			if mouseDelta.Magnitude > 0 then
				local yaw = -mouseDelta.X * 0.1
				local pitch = -mouseDelta.Y * 0.1
				freeCamCFrame = freeCamCFrame * CFrame.Angles(math.rad(pitch), math.rad(yaw), 0)
				cam.CFrame = freeCamCFrame
			end
		end)

		table.insert(Runtime.Cleanup, function()
			if inputBeganConn then inputBeganConn:Disconnect() end
			if inputEndedConn then inputEndedConn:Disconnect() end
			if renderConn then renderConn:Disconnect() end
		end)
	end

	function Misc.RestoreFreeCam()
		freeCamActive = false
		freeCamCFrame = nil
		freeCamInputState = {
			Forward = false, Backward = false, Left = false, Right = false,
			Up = false, Down = false,
		}
		local cam = Camera
		if cam then
			cam.CameraType = Enum.CameraType.Custom
		end
	end


	function Misc.TeleportAllTraders()
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer and player.Character then
				local root = player.Character:FindFirstChild("HumanoidRootPart")
				local localRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				if root and localRoot then
					pcall(function()
						root.CFrame = localRoot.CFrame + Vector3.new(math.random(-5, 5), 0, math.random(-5, 5))
					end)
				end
			end
		end
	end

	local function isUnderwater()
		local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not root then return false end
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = {LocalPlayer.Character}
		local result = Workspace:Raycast(root.Position + Vector3.new(0, 2, 0), Vector3.new(0, -200, 0), params)
		return result and result.Material == Enum.Material.Water
	end

	function Misc.Update(dt)
		if S.FullBright or S.NoFog or S.NoShadows or S.HideGrass or S.LowPC or S.AmbienceEnabled or S.CustomSky then
			captureLighting()

			if S.FullBright then
				Lighting.Brightness = 2
				Lighting.ClockTime = 14
				Lighting.TimeOfDay = "14:00:00"
				Lighting.Ambient = Color3.fromRGB(200, 200, 200)
				Lighting.OutdoorAmbient = Color3.fromRGB(200, 200, 200)
				Lighting.ExposureCompensation = 0
				Lighting.FogEnd = 1000000
				Lighting.GlobalShadows = false
			else
				restoreLighting()
			end

			if S.NoFog then
				Lighting.FogStart = 100000
				Lighting.FogEnd = 1000000
			end

			if S.NoShadows then
				Lighting.GlobalShadows = false
			end

			if S.AmbienceEnabled then
				Lighting.Brightness = (S.AmbienceBrightness or 12) / 100
				Lighting.Ambient = S.AmbienceColor or Color3.fromRGB(80, 255, 140)
			end

			if S.CustomSky then
				applyCustomSky()
			end
		else
			if lightingCaptured then restoreLighting() end
		end

		if S.FOVChanger then
			local cam = Camera
			if cam then
				local targetFOV = S.FOVAmount or 100
				cam.FieldOfView = targetFOV
			end
		elseif savedCameraFOV then
			local cam = Camera
			if cam then
				cam.FieldOfView = savedCameraFOV
			end
			savedCameraFOV = nil
		end

		if S.ZoomEnabled then
			local cam = Camera
			if cam then
				local targetFOV = 90 - (S.ZoomAmount or 30)
				cam.FieldOfView = math.max(cam.FieldOfView - 1, targetFOV)
			end
		end

		if S.ThirdPerson then
			startThirdPerson()
		else
			Misc.RestoreThirdPerson()
		end

		if S.ForceRender then
			startForceRender()
		else
			Misc.RestoreForceRender()
		end

		if S.FreeCam and not freeCamActive then
			startFreeCam()
		elseif not S.FreeCam and freeCamActive then
			Misc.RestoreFreeCam()
		end

		if S.HideGrass then
			local terrain = Workspace:FindFirstChild("Terrain")
			if terrain then
				terrain.Decoration = false
			end
		end

		if S.LowPC then
			Lighting.GlobalShadows = false
			Lighting.FogEnd = 1000000
		end
	end

	function Misc.Restore()
		if lightingCaptured then restoreLighting() end
		Misc.RestoreThirdPerson()
		Misc.RestoreForceRender()
		Misc.RestoreFreeCam()

		if savedCameraFOV then
			local cam = Camera
			if cam then cam.FieldOfView = savedCameraFOV end
			savedCameraFOV = nil
		end

		local terrain = Workspace:FindFirstChild("Terrain")
		if terrain then
			terrain.Decoration = true
		end
	end

	onCleanup(function()
		Misc.Restore()
	end)
end


do
	local TargetPanel = {HpSmooth = 1, Next = 0}
	Runtime.TargetPanel = TargetPanel
	local drawings = nil
	local function ensure()
		if drawings then return drawings end
		drawings = {}
		local function d(kind)
			local ok, obj = pcall(newDrawing, kind)
			if ok and obj then obj.Visible = false return obj end
			return nil
		end
		drawings.Background = d("Square")
		drawings.Name = d("Text")
		drawings.HealthBG = d("Square")
		drawings.HealthFill = d("Square")
		drawings.Status = d("Text")
		drawings.Indicator = d("Triangle")
		drawings.TargetLine = d("Line")
		return drawings
	end
	function TargetPanel.Update(dt)
		if not S.TargetPanel or Runtime.Unloaded then
			if drawings then
				for _, obj in pairs(drawings) do pcall(function() obj.Visible = false end) end
			end
			return
		end
		local target = Aim and (Aim.CurrentTarget or Aim.StickyTarget) or nil
		local char = target and target.Character or nil
		if not target or not char then
			if drawings then
				for _, obj in pairs(drawings) do pcall(function() obj.Visible = false end) end
			end
			TargetPanel.HpSmooth = 1
			return
		end
		local hum = char:FindFirstChildOfClass("Humanoid")
		if not hum or hum.Health <= 0 then
			if drawings then
				for _, obj in pairs(drawings) do pcall(function() obj.Visible = false end) end
			end
			return
		end
		local root = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso")
		local cam = Camera
		if not root or not cam then return end
		local screenPos, onScreen = cam:WorldToViewportPoint(root.Position)
		if not onScreen then
			if drawings then
				for _, obj in pairs(drawings) do pcall(function() obj.Visible = false end) end
			end
			return
		end
		local dist = (cam.CFrame.Position - root.Position).Magnitude
		if dist > (tonumber(S.TargetPanelFOV) or 350) then
			if drawings then
				for _, obj in pairs(drawings) do pcall(function() obj.Visible = false end) end
			end
			return
		end

		local ui = ensure()
		if not ui then return end
		local drop = tonumber(S.TargetPanelCrossDrop) or 60
		local baseX = screenPos.X
		local baseY = screenPos.Y + drop

		local panelW, panelH = 150, 46
		local bg = ui.Background
		if bg then
			bg.Size = Vector2.new(panelW, panelH)
			bg.Position = Vector2.new(baseX - panelW / 2, baseY)
			bg.Color = Color3.fromRGB(12, 12, 18)
			bg.Filled = true
			bg.Transparency = 0.55
			bg.Visible = true
		end

		local label = target.DisplayName or target.Name or "Target"
		if S.TargetPanelLabels then
			label = tostring(label) .. "  ·  " .. tostring(math.floor(dist)) .. "m"
		end
		if ui.Name then
			ui.Name.Text = label
			ui.Name.Size = 13
			ui.Name.Center = true
			ui.Name.Outline = true
			if Drawing and Drawing.Fonts then
				ui.Name.Font = Drawing.Fonts.SystemBold or 0
			end
			ui.Name.Color = Color3.fromRGB(240, 240, 245)
			ui.Name.Position = Vector2.new(baseX, baseY + 4)
			ui.Name.Visible = true
		end
		-- crack by insacy
		local ind = ui.Indicator
		if ind then
			local show = S.TargetIndicator and onScreen
			if show then
				local size = math.clamp(tonumber(S.TargetIndicatorSize) or 18, 10, 40)
				local topPos = cam:WorldToViewportPoint(root.Position + Vector3.new(0, 2.4, 0))
				local half = size / 2
				ind.PointA = Vector2.new(topPos.X, topPos.Y)
				ind.PointB = Vector2.new(topPos.X - half, topPos.Y - size)
				ind.PointC = Vector2.new(topPos.X + half, topPos.Y - size)
				ind.Color = S.TargetIndicatorColor or Color3.fromRGB(255, 60, 60)
				ind.Filled = true
				ind.Transparency = 0.9
				ind.Visible = true
			else
				ind.Visible = false
			end
		end

		local line = ui.TargetLine
		if line then
			if S.TargetLine then
				local vp = cam.ViewportSize
				local center = vp / 2
				local origin = S.TargetLineOrigin or "Mouse"
				local from
				if origin == "Crosshair" then
					from = center
				elseif origin == "Bottom" then
					from = Vector2.new(center.X, vp.Y)
				else
					local okMouse, mousePos = pcall(function()
						local gv = (getgenv and getgenv()) or _G
						local m = gv.mouse or LocalPlayer:GetMouse()
						return m and Vector2.new(m.X, m.Y) or center
					end)
					from = (okMouse and mousePos) or center
				end
				local edge = Vector2.new(screenPos.X, screenPos.Y)
				if not onScreen or screenPos.Z <= 0 then
					local d = edge - center
					if screenPos.Z and screenPos.Z < 0 then d = -d end
					if d.Magnitude > 0.001 then
						local u = d.Unit
						local kx = (vp.X / 2 - 20) / math.max(math.abs(u.X), 0.001)
						local ky = (vp.Y / 2 - 20) / math.max(math.abs(u.Y), 0.001)
						local k = math.min(kx, ky)
						edge = center + u * k
					end
				end
				line.From = from
				line.To = edge
				line.Color = S.TargetLineColor or Color3.fromRGB(255, 255, 255)
				line.Thickness = math.clamp(tonumber(S.TargetLineThickness) or 1, 0.5, 8)
				line.Transparency = math.clamp((tonumber(S.TargetLineOpacityScale) or 10) / 10, 0.1, 1)
				line.Visible = true
			else
				line.Visible = false
			end
		end

		pcall(function()
			if S.TargetChams then
				local hl = char:FindFirstChild("PD_TargetCham")
				if not hl then
					hl = Instance.new("Highlight")
					hl.Name = "PD_TargetCham"
					hl.Parent = char
				end
				local col = S.TargetChamsColor or Color3.fromRGB(255, 60, 60)
				hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				hl.FillColor = col
				hl.OutlineColor = col
				hl.FillTransparency = 0.25
			else
				local stale = char:FindFirstChild("PD_TargetCham")
				if stale then stale:Destroy() end
			end
		end)

		local maxHp = math.max(1, hum.MaxHealth)
		local ratio = math.clamp(hum.Health / maxHp, 0, 1)
		if S.TargetPanelHPAnim then
			TargetPanel.HpSmooth = TargetPanel.HpSmooth + (ratio - TargetPanel.HpSmooth) * math.clamp((dt or 0.016) * 8, 0, 1)
		else
			TargetPanel.HpSmooth = ratio
		end
		local barW = panelW - 16
		if ui.HealthBG then
			ui.HealthBG.Size = Vector2.new(barW, 6)
			ui.HealthBG.Position = Vector2.new(baseX - barW / 2, baseY + 24)
			ui.HealthBG.Color = Color3.fromRGB(40, 40, 48)
			ui.HealthBG.Filled = true
			ui.HealthBG.Transparency = 0.2
			ui.HealthBG.Visible = true
		end
		if ui.HealthFill then
			local fillW = math.max(0.001, barW * TargetPanel.HpSmooth)
			ui.HealthFill.Size = Vector2.new(fillW, 6)
			ui.HealthFill.Position = Vector2.new(baseX - barW / 2, baseY + 24)
			local low = Color3.fromRGB(220, 70, 70)
			local high = Color3.fromRGB(90, 220, 130)
			ui.HealthFill.Color = low:Lerp(high, TargetPanel.HpSmooth)
			ui.HealthFill.Filled = true
			ui.HealthFill.Transparency = 0.1
			ui.HealthFill.Visible = true
		end

		if S.TargetPanelStatus and ui.Status then
			local status
			if S.TargetPanelVis then
				local ok, visible = pcall(function()
					local params = RaycastParams.new()
					params.FilterType = Enum.RaycastFilterType.Exclude
					params.FilterDescendantsInstances = LocalPlayer.Character and {LocalPlayer.Character} or {}
					local from = cam.CFrame.Position
					local to = root.Position
					local result = Workspace:Raycast(from, (to - from).Unit * (to - from).Magnitude, params)
					return not result or (result.Instance and result.Instance:IsDescendantOf(char))
				end)
				status = (ok and visible) and "VISIBLE" or "HIDDEN"
			else
				status = string.format("HP %d / %d", math.floor(hum.Health), math.floor(maxHp))
			end
			ui.Status.Text = status
			ui.Status.Size = 11
			ui.Status.Center = true
			ui.Status.Outline = true
			if Drawing and Drawing.Fonts then
				ui.Status.Font = Drawing.Fonts.System or 0
			end
			ui.Status.Color = (status == "VISIBLE") and Color3.fromRGB(150, 235, 170) or ((status == "HIDDEN" and Color3.fromRGB(235, 150, 150)) or Color3.fromRGB(210, 210, 220))
			ui.Status.Position = Vector2.new(baseX, baseY + 33)
			ui.Status.Visible = true
		elseif ui.Status then
			ui.Status.Visible = false
		end
	end

	function TargetPanel.Clear()
		if drawings then
			for _, obj in pairs(drawings) do pcall(function() obj:Remove() end) end
			drawings = nil
		end
		local gvTarget = Aim and (Aim.CurrentTarget or Aim.StickyTarget)
		pcall(function()
			local char = gvTarget and gvTarget.Character
			if char then
				local stale = char:FindFirstChild("PD_TargetCham")
				if stale then stale:Destroy() end
			end
		end)
		TargetPanel.HpSmooth = 1
	end

	onCleanup(TargetPanel.Clear)
end


do
	local ViewModel = {Next = 0, Stashed = {}}
	Runtime.ViewModel = ViewModel

	local armPatterns = {"arm", "hand", "glove", "sleeve", "wrist", "forearm"}

	local function nameIsArm(name)
		local lower = string.lower(name or "")
		for _, pattern in ipairs(armPatterns) do
			if string.find(lower, pattern, 1, true) then return true end
		end
		return false
	end

	local function viewModelParts()
		local camera = Workspace.CurrentCamera or Camera
		if not camera then return nil end
		for _, child in ipairs(camera:GetChildren()) do
			if child:IsA("Model") then return child end
		end
		return nil
	end

	local function applyCham(part, color)
		local stash = ViewModel.Stashed[part]
		if not stash then
			local okColor, color = pcall(function() return part.Color end)
			local okMat, material = pcall(function() return part.Material end)
			local okTrans, trans = pcall(function() return part.Transparency end)
			stash = { Color = okColor and color or nil, Material = okMat and material or nil, Transparency = okTrans and trans or nil }
			ViewModel.Stashed[part] = stash
		end
		pcall(function() part.Color = color end)
		pcall(function() part.Material = Enum.Material.Neon end)
	end

	local function restoreStash()
		for part, stash in pairs(ViewModel.Stashed) do
			pcall(function()
				if stash.Color then part.Color = stash.Color end
				if stash.Material then part.Material = stash.Material end
				if stash.Transparency ~= nil then part.Transparency = stash.Transparency end
			end)
		end
		ViewModel.Stashed = {}
	end

	function ViewModel.Update(dt)
		ViewModel.Next = ViewModel.Next + (dt or 0.016)
		if ViewModel.Next < 0.5 then return end
		ViewModel.Next = 0
		if not (S.GunChams or S.ArmChams) then
			if next(ViewModel.Stashed) ~= nil then restoreStash() end
			return
		end
		local model = viewModelParts()
		if not model then return end
		pcall(function()
			local live = {}
			for _, obj in ipairs(model:GetDescendants()) do
				if obj:IsA("BasePart") then
					local isArm = nameIsArm(obj.Name)
					if isArm and S.ArmChams then
						applyCham(obj, S.ArmChamsColor or Color3.fromRGB(255, 255, 255))
						live[obj] = true
					elseif not isArm and S.GunChams then
						applyCham(obj, S.GunChamsColor or Color3.fromRGB(255, 255, 255))
						live[obj] = true
					end
				end
			end
			for part in pairs(ViewModel.Stashed) do
				if not live[part] then
					pcall(function()
						local stash = ViewModel.Stashed[part]
						if stash.Color then part.Color = stash.Color end
						if stash.Material then part.Material = stash.Material end
					end)
					ViewModel.Stashed[part] = nil
				end
			end
		end)
	end

	function ViewModel.Restore()
		restoreStash()
	end

	onCleanup(ViewModel.Restore)
end


do
	local GrenadePredict = {Next = 0, Folder = nil, PartsA = {}, PartsB = {}, Ball = nil, Ring = nil, Label = nil, Label2 = nil, LastPaint = 0, LastSolve = 0, Solved = nil, SolvedErr = nil}
	Runtime.GrenadePredict = GrenadePredict

	local GRENADES = {
		F1 = {name = "F1", o = 92, u = 40, f = 3, imp = false, r = 8.5, b = 0.3},
		RGD5 = {name = "RGD-5", o = 108, u = 46, f = 3, imp = false, r = 8.5, b = 0.38},
		RGO = {name = "RGO", o = 98, u = 42, f = 3.2, imp = true, r = 17, b = 0.25},
		M84 = {name = "M84", o = 116, u = 50, f = 1.2, imp = false, r = 4.5, b = 0.45},
		Snowball = {name = "Snowball", o = 122, u = 54, f = 2.5, imp = true, r = 3, b = 0.05},
	}

	local rayParams = RaycastParams.new()
	rayParams.FilterType = Enum.RaycastFilterType.Exclude

	local function ensureFolder()
		if GrenadePredict.Folder and GrenadePredict.Folder.Parent then return GrenadePredict.Folder end
		local folder = Instance.new("Folder")
		folder.Name = "PDGrenadePredict"
		pcall(function() folder.Parent = Workspace.Terrain end)
		if not folder.Parent then pcall(function() folder.Parent = Workspace end) end
		GrenadePredict.Folder = folder
		local function seg(sz, bucket)
			local part = Instance.new("Part")
			part.Name = "PDGSegment"
			part.Anchored = true
			part.CanCollide = false
			part.CanTouch = false
			part.CanQuery = false
			part.CastShadow = false
			part.Material = Enum.Material.Neon
			part.Transparency = 1
			part.Size = Vector3.new(sz, sz, 1)
			part.Parent = folder
			bucket[#bucket + 1] = part
			return part
		end
		for i = 1, 120 do seg(0.12, GrenadePredict.PartsA) end
		for i = 1, 80 do seg(0.09, GrenadePredict.PartsB) end
		local ball = Instance.new("Part")
		ball.Shape = Enum.PartType.Ball
		ball.Size = Vector3.new(1, 1, 1)
		ball.Anchored = true
		ball.CanCollide = false
		ball.CanQuery = false
		ball.Material = Enum.Material.Neon
		ball.Transparency = 1
		ball.Parent = folder
		GrenadePredict.Ball = ball
		local ring = Instance.new("Part")
		ring.Shape = Enum.PartType.Cylinder
		ring.Anchored = true
		ring.CanCollide = false
		ring.CanQuery = false
		ring.Material = Enum.Material.Neon
		ring.Transparency = 1
		ring.Parent = folder
		GrenadePredict.Ring = ring
		return folder
	end

	local function ensureLabels()
		if not GrenadePredict.Label then
			local ok, label = pcall(newDrawing, "Text")
			if ok and label then
				label.Size = 13
				label.Center = true
				label.Outline = true
				label.Visible = false
				GrenadePredict.Label = label
			end
		end
		if not GrenadePredict.Label2 then
			local ok, label = pcall(newDrawing, "Text")
			if ok and label then
				label.Size = 13
				label.Center = true
				label.Outline = true
				label.Visible = false
				GrenadePredict.Label2 = label
			end
		end
	end

	local function chainChildren(o, ...)
		for _, n in ipairs({...}) do
			o = o and o:FindFirstChild(n)
		end
		return o
	end

	local function equippedTool()
		local ok, value = pcall(function()
			local rs = game:GetService("ReplicatedStorage")
			local entry = rs:FindFirstChild("Players") and rs.Players:FindFirstChild(LocalPlayer.Name)
			local gameplay = entry and chainChildren(entry, "Status", "GameplayVariables")
			local equipped = gameplay and gameplay:FindFirstChild("EquippedTool")
			return equipped and equipped.Value or nil
		end)
		return (ok and value) or nil
	end

	local function grenadeStats()
		local tool = equippedTool()
		if not tool then return nil end
		local def = GRENADES[string.upper(tostring(tool.Name))] or GRENADES[tool.Name]
		if def then return {name = def.name, fuse = def.f, imp = def.imp, r = def.r, o = def.o, u = def.u, b = def.b} end
		local props = tool:FindFirstChild("ItemProperties") or tool
		local itemType = props:GetAttribute("ItemType") or props:GetAttribute("SlotType") or ""
		if itemType ~= "Grenade" and not string.find(string.lower(tostring(tool.Name or "")), "grenade", 1, true) then return nil end
		local desc = tostring(props:GetAttribute("Description") or "")
		local fuse = tonumber(desc:match("Fuze length is set to%s*(%d+%.?%d*)%s*sec")) or 3
		local impact = string.find(string.lower(desc), "impact", 1, true) ~= nil
		return {name = tostring(props:GetAttribute("ItemName") or tool.Name), fuse = fuse, imp = impact, r = 8.5, o = 100, u = 44, b = 0.35}
	end

	local function simulateArc(origin, velocity, fuse, maxBounces, bounciness, impact)
		local folder = GrenadePredict.Folder
		local char = LocalPlayer.Character
		local filter = char and {char, folder} or {folder}
		rayParams.FilterDescendantsInstances = filter
		local points = {origin}
		local normal = Vector3.yAxis
		local gravity = Vector3.new(0, -(Workspace.Gravity or 80), 0)
		local t, bounces, pos = 0, 0, origin
		local vel = velocity
		while t < fuse and bounces <= maxBounces and #points < 120 do
			local stepDt = 0.035
			local nextPos = pos + vel * stepDt + 0.5 * gravity * stepDt * stepDt
			local nextVel = (vel + gravity * stepDt) * 0.995
			local delta = nextPos - pos
			if delta.Magnitude < 0.01 then break end
			local hit = Workspace:Raycast(pos, delta, rayParams)
			if not hit then
				pos, vel = nextPos, nextVel
				points[#points + 1] = pos
			else
				normal = hit.Normal
				points[#points + 1] = hit.Position
				if impact then break end
				local mat = hit.Material and hit.Material.Name or ""
				local friction, restitution = 1, 0.75
				if mat == "Grass" or mat == "Ground" or mat == "Mud" or mat == "Sand" or mat == "Terrain" then friction, restitution = 0.7, 0.5
				elseif string.find(mat, "Metal", 1, true) or mat == "DiamondPlate" then friction, restitution = 1.15, 0.85
				elseif string.find(mat, "Wood", 1, true) then friction, restitution = 0.9, 0.65
				end
				local dot = vel:Dot(normal)
				if dot < 0 then
					local proj = normal * dot
					vel = (vel - proj) * restitution - proj * (bounciness * friction)
				end
				bounces = bounces + 1
				if vel.Magnitude < 6 or (normal.Y > 0.5 and math.abs(dot) < 4 and vel.Magnitude < 10) then break end
				pos = hit.Position + normal * 0.08
			end
			t = t + 0.035
		end
		return points, normal
	end

	local function hideAll()
		for _, part in ipairs(GrenadePredict.PartsA) do pcall(function() part.Transparency = 1 end) end
		for _, part in ipairs(GrenadePredict.PartsB) do pcall(function() part.Transparency = 1 end) end
		pcall(function() GrenadePredict.Ball.Transparency = 1 end)
		pcall(function() GrenadePredict.Ring.Transparency = 1 end)
		if GrenadePredict.Label then GrenadePredict.Label.Visible = false end
		if GrenadePredict.Label2 then GrenadePredict.Label2.Visible = false end
	end

	local function gtarget()
		local target = Aim and (Aim.CurrentTarget or Aim.StickyTarget)
		local char = target and target.Character
		if char then
			local root = char:FindFirstChild("HumanoidRootPart")
			if root then return root, tostring(target.Name or "Target") end
		end
		return nil
	end

	local function solveArc(origin, goal, speed, vel, fuse, bounciness, impact, mode)
		local delta = goal - origin
		local flat = Vector3.new(delta.X, 0, delta.Z)
		if flat.Magnitude <= 0.5 then return nil end
		local flatUnit = flat.Unit
		local lo, hi = -10, 75
		if mode == "Low Arc" then hi = 38 elseif mode == "High Arc" then lo = 38 elseif mode == "Airburst" then lo = 5 end
		local best, bestErr
		for angle = lo, hi, 2.5 do
			local rad = math.rad(angle)
			local dir = flatUnit * math.cos(rad) + Vector3.yAxis * math.sin(rad)
			local aim = (dir * speed - vel * 0.45)
			aim = aim.Magnitude > 0.001 and aim.Unit or dir
			local pts = simulateArc(origin, aim * speed + vel * 0.45, fuse, 3, bounciness, impact)
			local err = (pts[#pts] - goal).Magnitude
			if not bestErr or err < bestErr then bestErr = err best = aim end
		end
		return best, bestErr
	end

	local function modeCode()
		local m = S.GrenadeMode or "Auto"
		if m == "Low Arc" or m == "High Arc" or m == "Airburst" then return m end
		return "Auto"
	end

	function GrenadePredict.Update(dt)
		local pred, line = S.GrenadePredict, S.GrenadeLine
		if not pred and not line then hideAll() return end
		local targetChar = LocalPlayer.Character
		if not targetChar then hideAll() return end
		ensureFolder()
		ensureLabels()
		local now = os.clock()
		if now - GrenadePredict.LastPaint < 0.066 then return end
		GrenadePredict.LastPaint = now

		local stats = grenadeStats()
		if not stats then hideAll() return end
		local cam = Camera
		if not cam then hideAll() return end
		local cm = cam.CFrame
		local origin = cm.Position + cm.LookVector * 1.3
		local char = LocalPlayer.Character
		local humRoot = char:FindFirstChild("HumanoidRootPart")
		local pv = humRoot and humRoot.AssemblyLinearVelocity or Vector3.zero
		local speed = UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) and stats.u or stats.o
		local bounces = math.clamp(tonumber(S.GrenadeBounces) or 3, 1, 10)

		if pred then
			local points = simulateArc(origin, cm.LookVector * speed + pv * 0.45, stats.fuse, bounces, stats.b, stats.imp)
			local color = S.GrenadeBeamColor or Color3.fromRGB(255, 80, 80)
			local k = 1
			for i = 1, #points - 1 do
				if k > 120 then break end
				local a, b = points[i], points[i + 1]
				local m = (b - a).Magnitude
				if m > 0.001 then
					local p = GrenadePredict.PartsA[k]
					p.Size = Vector3.new(0.12, 0.12, m)
					p.CFrame = CFrame.lookAt((a + b) / 2, b)
					p.Color = color
					p.Transparency = 0.1
					k = k + 1
				end
			end
			for i = k, 120 do GrenadePredict.PartsA[i].Transparency = 1 end
			local last = points[#points]
			local n = Vector3.yAxis
			local ringCol = S.GrenadeRingColor or Color3.fromRGB(255, 200, 50)
			GrenadePredict.Ball.CFrame = CFrame.new(last + n * 0.55)
			GrenadePredict.Ball.Color = ringCol
			GrenadePredict.Ball.Transparency = 0.05
			GrenadePredict.Ring.Size = Vector3.new(0.08, stats.r * 2, stats.r * 2)
			GrenadePredict.Ring.CFrame = CFrame.new(last + n * 0.08) * CFrame.Angles(0, 0, math.pi / 2)
			GrenadePredict.Ring.Color = ringCol
			GrenadePredict.Ring.Transparency = 0.75
			local label = GrenadePredict.Label
			if label then
				local sp, onScreen = cam:WorldToViewportPoint(last)
				if onScreen and sp.Z > 0 then
					local kind = stats.imp and "Impact" or string.format("%.1fs", stats.fuse)
					label.Text = string.format("%s [%s | Lethal %.1fm | %dm]", stats.name, kind, stats.r / 2.8, math.floor((last - cm.Position).Magnitude / 2.8))
					label.Color = ringCol
					label.Position = Vector2.new(sp.X, sp.Y - 20)
					label.Visible = true
				else
					label.Visible = false
				end
			end
		else
			for _, p in ipairs(GrenadePredict.PartsA) do p.Transparency = 1 end
			if GrenadePredict.Ball then GrenadePredict.Ball.Transparency = 1 end
			if GrenadePredict.Ring then GrenadePredict.Ring.Transparency = 1 end
			if GrenadePredict.Label then GrenadePredict.Label.Visible = false end
		end

		if line then
			local tRoot, tName = gtarget()
			if tRoot then
				if os.clock() - GrenadePredict.LastSolve > 0.15 then
					GrenadePredict.LastSolve = os.clock()
					GrenadePredict.Solved, GrenadePredict.SolvedErr = solveArc(origin, tRoot.Position - Vector3.new(0, 1.2, 0), speed, pv, stats.fuse, stats.b, stats.imp, modeCode())
				end
				local solved, solvedErr = GrenadePredict.Solved, GrenadePredict.SolvedErr
				if solved then
					local pts = simulateArc(origin, solved * speed + pv * 0.45, stats.fuse, 3, stats.b, stats.imp)
					local lcolor = S.GrenadeLineColor or Color3.fromRGB(80, 220, 255)
					local k = 1
					for i = 1, #pts - 1 do
						if k > 80 then break end
						local a, b = pts[i], pts[i + 1]
						local m = (b - a).Magnitude
						if m > 0.001 then
							local p = GrenadePredict.PartsB[k]
							p.Size = Vector3.new(0.09, 0.09, m)
							p.CFrame = CFrame.lookAt((a + b) / 2, b)
							p.Color = lcolor
							p.Transparency = 0.15
							k = k + 1
						end
					end
					for i = k, 80 do GrenadePredict.PartsB[i].Transparency = 1 end
					local label = GrenadePredict.Label2
					if label then
						local sp, onScreen = cam:WorldToViewportPoint(cm.Position + solved * 100)
						if onScreen and sp.Z > 0 then
							local okHit = solvedErr and solvedErr < stats.r
							label.Text = okHit and string.format("[AIM HERE] %s (%dm | err %.1fm)", tName, math.floor((tRoot.Position - origin).Magnitude / 2.8), (solvedErr or 0) / 2.8) or string.format("[OUT OF REACH] %s", tName)
							label.Color = okHit and lcolor or Color3.fromRGB(255, 120, 80)
							label.Position = Vector2.new(sp.X, sp.Y - 18)
							label.Visible = true
						else
							label.Visible = false
						end
					end
				end
			else
				for _, p in ipairs(GrenadePredict.PartsB) do p.Transparency = 1 end
				if GrenadePredict.Label2 then GrenadePredict.Label2.Visible = false end
			end
		else
			for _, p in ipairs(GrenadePredict.PartsB) do p.Transparency = 1 end
			if GrenadePredict.Label2 then GrenadePredict.Label2.Visible = false end
		end
	end

	function GrenadePredict.Clear()
		hideAll()
		if GrenadePredict.Folder then
			pcall(function() GrenadePredict.Folder:Destroy() end)
			GrenadePredict.Folder = nil
		end
		table.clear(GrenadePredict.PartsA)
		table.clear(GrenadePredict.PartsB)
		GrenadePredict.Ball = nil
		GrenadePredict.Ring = nil
		if GrenadePredict.Label then pcall(function() GrenadePredict.Label:Remove() end) GrenadePredict.Label = nil end
		if GrenadePredict.Label2 then pcall(function() GrenadePredict.Label2:Remove() end) GrenadePredict.Label2 = nil end
	end

	onCleanup(GrenadePredict.Clear)
end


do
	local WorldFx = {Captured = false, NextApply = 0, Parts = {}, Sounds = {}}
	Runtime.WorldFx = WorldFx

	local savedLighting = nil
	local ambientDriven = false

	local function captureDefaults()
		if savedLighting then return end
		savedLighting = {}
		pcall(function()
			savedLighting.Brightness = Lighting.Brightness
			savedLighting.ClockTime = Lighting.ClockTime
			savedLighting.Ambient = Lighting.Ambient
			savedLighting.OutdoorAmbient = Lighting.OutdoorAmbient
			savedLighting.FogStart = Lighting.FogStart
			savedLighting.FogEnd = Lighting.FogEnd
			savedLighting.FogColor = Lighting.FogColor
			savedLighting.GlobalShadows = Lighting.GlobalShadows
			savedLighting.ExposureCompensation = Lighting.ExposureCompensation
		end)
	end

	local function findEffect(className, name)
		for _, child in ipairs(Lighting:GetChildren()) do
			if child.Name == name and child:IsA(className) then return child end
		end
		return nil
	end

	local function ensureEffect(className, name)
		local existing = findEffect(className, name)
		if existing then return existing end
		local created = Instance.new(className)
		created.Name = name
		created.Parent = Lighting
		return created
	end

	local function destroyEffect(name)
		local existing = Lighting:FindFirstChild(name)
		if existing then pcall(function() existing:Destroy() end) end
	end

	local function nameMatches(name, patterns)
		local lower = string.lower(name or "")
		for _, pattern in ipairs(patterns) do
			if string.find(lower, pattern, 1, true) then return true end
		end
		return false
	end

	local function scanAndHide(patterns)
		pcall(function()
			for _, obj in ipairs(Workspace:GetDescendants()) do
				if obj:IsA("BasePart") and nameMatches(obj.Name, patterns) then
					local conns = WorldFx.Parts[obj]
					if not conns then
						WorldFx.Parts[obj] = true
						pcall(function() obj.LocalTransparencyModifier = 1 end)
					end
				end
			end
		end)
	end

	local function restoreHidden()
		for part in pairs(WorldFx.Parts) do
			pcall(function() part.LocalTransparencyModifier = 0 end)
		end
		WorldFx.Parts = {}
	end

	local function scanAndMute()
		pcall(function()
			for _, obj in ipairs(Workspace:GetDescendants()) do
				if obj:IsA("Sound") and nameMatches(obj.Name, {"breath", "breathing", "heavybreath", "wind"}) then
					if not WorldFx.Sounds[obj] then
						WorldFx.Sounds[obj] = obj.Volume
						pcall(function() obj.Volume = 0 end)
					end
				end
			end
		end)
	end

	local function restoreMuted()
		for sound, volume in pairs(WorldFx.Sounds) do
			pcall(function() sound.Volume = volume end)
		end
		WorldFx.Sounds = {}
	end

	local function restoreScreenEffects()
		for _, child in ipairs(Lighting:GetChildren()) do
			if (child:IsA("BlurEffect") or child:IsA("ColorCorrectionEffect") or child:IsA("SunRaysEffect") or child:IsA("BloomEffect") or child:IsA("DepthOfFieldEffect")) and child.Name:sub(1, 2) ~= "PD" then
			local saved = child:GetAttribute("PD_NoScreenEffects")
			if saved ~= nil then
				pcall(function() child.Enabled = saved end)
				child:SetAttribute("PD_NoScreenEffects", nil)
			end
		end
	end
	end

	local function applyPurpleSky()
		local sky = S.PurpleColor or Color3.fromRGB(150, 0, 230)
		local dark = sky:Lerp(Color3.new(0, 0, 0), 0.45)
		local bright = sky:Lerp(Color3.new(1, 1, 1), 0.2)
		pcall(function()
			Lighting.ClockTime = 0
			Lighting.Brightness = 0.6
			Lighting.Ambient = dark
			Lighting.OutdoorAmbient = bright
			Lighting.FogColor = sky:Lerp(Color3.new(0, 0, 0), 0.55)
			Lighting.FogStart = 0
			Lighting.FogEnd = 2500
			Lighting.GlobalShadows = true
		end)
		pcall(function()
			local atm = ensureEffect("Atmosphere", "PDPurpleAtmosphere")
			atm.Color = sky
			atm.Decay = dark
			atm.Density = 0.38
			atm.Glare = 0.55
			atm.Haze = 2.2
			atm.Offset = 0.3
			local cc = ensureEffect("ColorCorrectionEffect", "PDPurpleCC")
			cc.TintColor = bright
			cc.Saturation = 0.35
			cc.Brightness = 0.02
			cc.Contrast = 0.08
		end)
	end

	local function clearPurpleSky()
		destroyEffect("PDPurpleAtmosphere")
		destroyEffect("PDPurpleCC")
	end

	function WorldFx.Apply()
		captureDefaults()
		if S.PurpleSky then applyPurpleSky() else clearPurpleSky() end
		pcall(function()
			if S.TimeOn then Lighting.ClockTime = math.clamp(tonumber(S.TimeValue) or 14, 0, 24) end
		end)
		if S.AmbientOn then
			local a, b = S.AmbientColor1 or Color3.fromRGB(255, 170, 60), S.AmbientColor2 or Color3.fromRGB(60, 120, 255)
			local mix = 0.5 + 0.5 * math.sin(os.clock() * 0.8)
			local color = a:Lerp(b, mix)
			pcall(function() Lighting.Ambient = color Lighting.OutdoorAmbient = color end)
			ambientDriven = true
		elseif ambientDriven then
			ambientDriven = false
			pcall(function()
				if savedLighting then Lighting.Ambient = savedLighting.Ambient Lighting.OutdoorAmbient = savedLighting.OutdoorAmbient end
			end)
		end
		if S.CustomFogOn then
			pcall(function() Lighting.FogStart = tonumber(S.FogStartM) or 100 Lighting.FogEnd = tonumber(S.FogEndM) or 5000 end)
		end
		pcall(function()
			local managed = ensureEffect("Atmosphere", "PDManagedAtmosphere")
			if S.AtmoOn then
				managed.Color = S.AtmoColor or Color3.fromRGB(199, 199, 199)
				managed.Decay = S.AtmoDecay or Color3.fromRGB(106, 112, 125)
				managed.Density = math.clamp((tonumber(S.AtmoDensity) or 38) / 100, 0, 1)
				managed.Haze = math.clamp((tonumber(S.AtmoHaze) or 22) / 10, 0, 10)
				managed.Glare = math.clamp((tonumber(S.AtmoGlare) or 30) / 10, 0, 10)
				managed.Offset = math.clamp((tonumber(S.AtmoOffset) or 0) / 100, -1, 1)
			end
		end)
		if not S.AtmoOn then destroyEffect("PDManagedAtmosphere") end
		pcall(function()
			local bloom = ensureEffect("BloomEffect", "PDBloom")
			if S.BloomOn then
				bloom.Intensity = math.clamp(tonumber(S.BloomIntensity) or 10, 0, 100) / 10
				bloom.Size = math.clamp(tonumber(S.BloomSize) or 8, 0, 24)
				bloom.Threshold = math.clamp((tonumber(S.BloomThreshold) or 100) / 100, 0, 2)
				bloom.Enabled = true
			end
		end)
		if not S.BloomOn then destroyEffect("PDBloom") end
		pcall(function()
			local grade = ensureEffect("ColorCorrectionEffect", "PDColorGrade")
			if S.ColorGradeOn then
				grade.TintColor = S.ColorGradeTint or Color3.fromRGB(255, 255, 255)
				grade.Saturation = math.clamp((tonumber(S.ColorGradeSaturation) or 0) / 100, -1, 1)
				grade.Contrast = math.clamp((tonumber(S.ColorGradeContrast) or 0) / 100, -1, 1)
				grade.Enabled = true
			end
		end)
		if not S.ColorGradeOn then destroyEffect("PDColorGrade") end
		if S.NoScreenEffects then
			for _, child in ipairs(Lighting:GetChildren()) do
				if (child:IsA("BlurEffect") or child:IsA("ColorCorrectionEffect") or child:IsA("SunRaysEffect") or child:IsA("BloomEffect") or child:IsA("DepthOfFieldEffect")) and child.Name:sub(1, 2) ~= "PD" then
					if child:GetAttribute("PD_NoScreenEffects") == nil then
						pcall(function() child:SetAttribute("PD_NoScreenEffects", child.Enabled) child.Enabled = false end)
					end
				end
			end
		else
			restoreScreenEffects()
		end
		if S.NoClouds then
			for _, child in ipairs(Lighting:GetChildren()) do
				if child:IsA("Clouds") then
					if child:GetAttribute("PD_NoClouds") == nil then
						child:SetAttribute("PD_NoClouds", 1)
						pcall(function() child.Cover = 0 child.Density = 0 end)
					end
				end
			end
		end
		if S.ExtremePotato then
			pcall(function()
				Lighting.GlobalShadows = false
				Lighting.FogEnd = 1000000
				Lighting.Brightness = 2
			end)
		end
		if S.TerrainColorOn then
			pcall(function()
				local terrain = Workspace:FindFirstChildOfClass("Terrain")
				if terrain and Enum.Material[S.TerrainMaterial or "Grass"] then
					terrain:SetMaterialColor(Enum.Material[S.TerrainMaterial or "Grass"], S.TerrainMaterialColor or Color3.fromRGB(106, 127, 63))
				end
			end)
		end
	end

	function WorldFx.Update(dt)
		WorldFx.NextApply = (WorldFx.NextApply or 0) + (dt or 0.016)
		if S.NoTrees then scanAndHide({"tree", "pine", "oak", "fir", "birch", "spruce", "trunk"}) end
		if S.NoFoliage then scanAndHide({"grass", "foliage", "bush", "shrub", "plant"}) end
		if S.NoLeaves then scanAndHide({"leaf", "leaves"}) end
		if S.MuteBreathing then scanAndMute() end
		local now = os.clock()
		if now >= (WorldFx.ApplyAt or 0) then
			WorldFx.ApplyAt = now + 0.25
			WorldFx.Apply()
		end
	end

	function WorldFx.Restore()
		clearPurpleSky()
		destroyEffect("PDManagedAtmosphere")
		destroyEffect("PDBloom")
		destroyEffect("PDColorGrade")
		restoreHidden()
		restoreMuted()
		restoreScreenEffects()
		pcall(function()
			for _, child in ipairs(Lighting:GetChildren()) do
				if child:IsA("Clouds") and child:GetAttribute("PD_NoClouds") ~= nil then
					child:SetAttribute("PD_NoClouds", nil)
				end
			end
		end)
		pcall(function()
			if savedLighting then
				for prop, value in pairs(savedLighting) do Lighting[prop] = value end
			end
		end)
	end

	onCleanup(WorldFx.Restore)
end


do
	local TrashTalk = {}
	Runtime.TrashTalk = TrashTalk
	local phrases = {
		Casual = {"gg, that one was close", "nice try", "you almost had me", "good fight", "too easy, but fair play", "better luck next round", "that was a clean one", "round's on me next time"},
		Passive = {"oh, you were over there?", "i barely noticed", "that was a choice", "interesting angle", "well, that happened", "not bad, not great", "keep practicing, you'll get there", "sure, if you say so"},
		Backtrack = {"your timing is a little behind", "missed by a mile, try leading the shot", "ping check: you're a step slow", "you swung a moment too late", "that peek had no chance", "you were shooting at where i used to be", "half a second late again", "reaction time not found"},
		Exploit = {"you shot my shadow", "my position is hard to pin down", "try hitting the real me", "that was only an afterimage", "can't touch what isn't there", "peekaboo", "wrong spot again", "you're chasing a ghost"},
	}
	local lastPhrase, lastKillTalk = nil, 0
	local function sayChat(message)
		local ok = pcall(function()
			game:GetService("TextChatService").TextChannels.RBXGeneral:SendAsync(message)
		end)
		if not ok then
			pcall(function()
				game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer(message, "All")
			end)
		end
	end
	function TrashTalk.Talk()
		if not S.TrashTalk then return end
		local list = phrases[S.TrashTalkType or "Casual"] or phrases.Casual
		local phrase, guard = nil, 0
		repeat
			phrase = list[math.random(1, #list)]
			guard = guard + 1
		until phrase ~= lastPhrase or #list == 1 or guard > 8
		lastPhrase = phrase
		sayChat(phrase)
	end
	function TrashTalk.OnKill()
		if not S.TrashTalk then return end
		if not S.TrashTalkOnKill then return end
		local now = os.clock()
		if now - lastKillTalk < 3 then return end
		lastKillTalk = now
		TrashTalk.Talk()
	end
end

do
	local StatsPanel = {Next = 0}
	Runtime.StatsPanel = StatsPanel
	local textDrawing = nil
	local lastKills, lastDeaths = 0, 0
	local function statsLine()
		local stats = wipeStatistics()
		local kills, deaths = 0, 0
		if stats then
			kills = tonumber(stats:GetAttribute("Kills")) or 0
			deaths = tonumber(stats:GetAttribute("Deaths")) or 0
		end
		if S.StatsMode == "Session" then
			kills = math.max(0, kills - (sessionBaseKills or 0))
			deaths = math.max(0, deaths - (sessionBaseDeaths or 0))
		end
		lastKills, lastDeaths = kills, deaths
		local field = S.StatsField or "K/D"
		if field == "Kills" then
			return "Kills " .. tostring(kills)
		elseif field == "Deaths" then
			return "Deaths " .. tostring(deaths)
		elseif field == "Kills + Deaths" then
			return string.format("%d / %d", kills, deaths)
		end
		local kd = deaths > 0 and kills / deaths or kills
		return string.format("K/D %.2f", kd)
	end
	function StatsPanel.Update(dt)
		StatsPanel.Next = StatsPanel.Next + (dt or 0.016)
		if StatsPanel.Next < 0.5 then return end
		StatsPanel.Next = 0
		if not S.StatsPanel then
			if textDrawing then textDrawing.Visible = false end
			return
		end
		if not textDrawing then
			textDrawing = newDrawing("Text")
			if not textDrawing then return end
			textDrawing.Outline = true
			textDrawing.Center = true
		end
		local cam = Camera
		local viewport = cam and cam.ViewportSize or Vector2.new(1920, 1080)
		local x = tonumber(S.StatsPanelX) or -1
		local y = tonumber(S.StatsPanelY) or -1
		if x < 0 then x = viewport.X / 2 end
		if y < 0 then y = 12 end
		textDrawing.Text = statsLine()
		textDrawing.Size = tonumber(S.StatsTextSize) or 13
		textDrawing.Position = Vector2.new(x, y)
		textDrawing.Color = Color3.fromRGB(240, 240, 245)
		textDrawing.Visible = true
	end
	function StatsPanel.Clear()
		if textDrawing then
			pcall(function() textDrawing:Remove() end)
			textDrawing = nil
		end
	end
	onCleanup(StatsPanel.Clear)
end

do
	local ItemFinder = {Next = 0, Matches = {}}
	Runtime.ItemFinder = ItemFinder
	local boxDrawings = {}
	local function ensureBox(index)
		local box = boxDrawings[index]
		if not box then
			box = newDrawing("Square")
			if box then
				box.Filled = false
				box.Thickness = 2
				box.Color = Color3.fromRGB(255, 220, 80)
				box.Transparency = 0
				boxDrawings[index] = box
			end
		end
		return box
	end
	function ItemFinder.Update(dt)
		ItemFinder.Next = ItemFinder.Next + (dt or 0.016)
		if ItemFinder.Next < 0.75 then return end
		ItemFinder.Next = 0
		local needle = string.lower(S.ItemFinderName or "")
		local active = S.ItemFinder and needle ~= ""
		if not active then
			for _, box in ipairs(boxDrawings) do box.Visible = false end
			return
		end
		local cam = Camera
		if not cam then return end
		local viewport = cam.ViewportSize
		local character = LocalPlayer.Character
		local found = {}
		pcall(function()
			for _, obj in ipairs(Workspace:GetDescendants()) do
				if string.find(string.lower(obj.Name), needle, 1, true) then
					if obj:IsA("BasePart") or obj:IsA("Model") then
						if character and obj:IsDescendantOf(character) then continue end
						local pos = obj:IsA("BasePart") and obj.Position or (obj.PrimaryPart and obj.PrimaryPart.Position)
						if pos then found[#found + 1] = pos end
						if #found >= 8 then break end
					end
				end
			end
		end)
		local glow = math.clamp(tonumber(S.ItemFinderGlow) or 3, 1, 10)
		local sizePx = 24 + glow * 10
		for index = 1, 8 do
			local box = ensureBox(index)
			if box then
				local worldPos = found[index]
				if worldPos then
					local screenPos, onScreen = cam:WorldToViewportPoint(worldPos)
					if onScreen and screenPos.Z > 0 then
						box.Position = Vector2.new(screenPos.X - sizePx / 2, screenPos.Y - sizePx / 2)
						box.Size = Vector2.new(sizePx, sizePx)
						box.Visible = true
						continue
					end
				end
				box.Visible = false
			end
		end
	end
	function ItemFinder.Clear()
		for _, box in ipairs(boxDrawings) do
			pcall(function() box:Remove() end)
		end
		table.clear(boxDrawings)
	end
	onCleanup(ItemFinder.Clear)
end

do
	local HideUI = {Next = 0, Disabled = {}}
	local ChatMask = {Next = 0, WasOn = false}
	Runtime.HideUI = HideUI
	local ownNames = {"qwerty", "projectdelta", "pd_bosstracker", "burmalda"}
	local function ownGui(name)
		local lower = string.lower(name or "")
		for _, marker in ipairs(ownNames) do
			if string.find(lower, marker, 1, true) then return true end
		end
		return false
	end
	local function matches(name, mode)
		local lower = string.lower(name or "")
		if mode == "Crosshair" then
			return string.find(lower, "crosshair", 1, true) or string.find(lower, "reticle", 1, true) or string.find(lower, "aimdot", 1, true)
		end
		return string.find(lower, "hud", 1, true) or string.find(lower, "interface", 1, true) or string.find(lower, "mainui", 1, true) or string.find(lower, "gamehud", 1, true)
	end
	function HideUI.Update(dt)
		ChatMask.Next = ChatMask.Next + (dt or 0.016)
		if ChatMask.Next >= 0.75 then
			ChatMask.Next = 0
			pcall(function()
				local on = S.HideChatName
				local wasOn = ChatMask.WasOn
				if not on and not wasOn then return end
				local lp = LocalPlayer
				local names = {lp.Name}
				if lp.DisplayName ~= lp.Name then names[#names + 1] = lp.DisplayName end
				local pg = lp:FindFirstChildOfClass("PlayerGui")
				local window = pg and pg:FindFirstChild("ChatV3") and pg.ChatV3:FindFirstChild("MainFrame") and pg.ChatV3.MainFrame:FindFirstChild("ChatBox") and pg.ChatV3.MainFrame.ChatBox:FindFirstChild("ChatWindow")
				if window then
					for _, entry in ipairs(window:GetChildren()) do
						local message = entry:IsA("TextLabel") and entry:FindFirstChild("Message")
						if message and message:IsA("TextLabel") then
							local t = message.Text
							if on then
								for _, n in ipairs(names) do
									if type(n) == "string" and n ~= "" then
										local escaped = n:gsub("%p", "%%%%%0")
										t = t:gsub(escaped, "Hidden")
									end
								end
							elseif t:find("Hidden", 1, true) then
								t = t:gsub("Hidden", lp.Name)
							end
							if t ~= message.Text then message.Text = t end
						end
					end
				end
				ChatMask.WasOn = on
			end)
		end

		HideUI.Next = HideUI.Next + (dt or 0.016)
		if HideUI.Next < 2 then return end
		HideUI.Next = 0
		local mode = S.HideUI or "None"
		local seen = {}
		if mode ~= "None" then
			pcall(function()
				local roots = {}
				local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
				if pg then roots[#roots + 1] = pg end
				pcall(function() roots[#roots + 1] = game:GetService("CoreGui") end)
				for _, root in ipairs(roots) do
					for _, child in ipairs(root:GetChildren()) do
						if child:IsA("ScreenGui") and not ownGui(child.Name) then
							local hit = (mode == "All") or (matches(child.Name, mode) ~= nil)
							if hit then
								seen[child] = true
								if child:GetAttribute("PD_HideUI") == nil then
									pcall(function() child:SetAttribute("PD_HideUI", child.Enabled) child.Enabled = false end)
								else
								child.Enabled = false
							end
						end
					end
				end
			end
			end)
		end
		for gui in pairs(HideUI.Disabled) do
			if not seen[gui] then
				pcall(function()
					local saved = gui:GetAttribute("PD_HideUI")
					if saved ~= nil then gui.Enabled = saved end
					gui:SetAttribute("PD_HideUI", nil)
				end)
			end
		end
		HideUI.Disabled = seen
	end
	function HideUI.Restore()
		for gui in pairs(HideUI.Disabled) do
			pcall(function()
				local saved = gui:GetAttribute("PD_HideUI")
				if saved ~= nil then gui.Enabled = saved end
				gui:SetAttribute("PD_HideUI", nil)
			end)
		end
		HideUI.Disabled = {}
	end
	onCleanup(HideUI.Restore)
end


do
	local Environment = {Captured = false, NextApply = 0}
	Runtime.Environment = Environment

	function Environment.Apply()
		if Runtime.Misc and Runtime.Misc.Update then
			Runtime.Misc.Update(0)
		end
	end

	function Environment.Restore()
		if Runtime.Misc and Runtime.Misc.Restore then
			Runtime.Misc.Restore()
		end
	end

	function Environment.Update()
		if (S.FullBright or S.NoFog or S.NoShadows or S.HideGrass or S.LowPC or S.AmbienceEnabled) and os.clock() >= Environment.NextApply then
			Environment.Apply()
			Environment.NextApply = os.clock() + 0.5
		end
	end

	onCleanup(Environment.Restore)
end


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
	LoadingSubtitle = "Project Delta",
	ToggleUIKeybind = "RightShift",
	ToggleButton = { Platform = "Mobile" },
	ConfigurationSaving = { Enabled = true, FolderName = "ExampleUI", FileName = "default" },
	Home = {
		Title = "Welcome to QWERTY HUB!",
		Tier = "Project Delta",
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
-- === QWERTY BURMALDA | NEW YEAR EDITION decorations (ported from the new menu) ===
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
local function notify(text, duration)
	if Library and Library.Notify then
		pcall(function()
			Library:Notify({ Title = "Project Delta", Content = tostring(text), Type = "Info", Duration = duration or 4 })
		end)
	end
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
	local base = (Runtime and type(Runtime.TabNames) == "table" and Runtime.TabNames) or { "COMBAT", "VISUALS", "MOVEMENT", "MISC", "CONFIG", "SETTINGS" }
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
	local toggle
	if groupbox then
		local okToggle, result = pcall(function()
			return groupbox:CreateToggle({
				Name = name,
				CurrentValue = state,
				Flag = flag,
				Callback = function(value)
					state = value == true
					if callback and not unloaded() then pcall(callback, state) end
				end,
			})
		end)
		if okToggle then toggle = result else recordFail("Feature " .. tostring(name), result) end
	else
		recordFail("Feature " .. tostring(name), "no groupbox")
	end
	if not state and callback and not unloaded() then pcall(callback, false) end
	local editor = { Name = name, Groupbox = groupbox, __qwertyEditor = true, SettingsName = name .. "_Settings" }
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
	local onValue, offValue
	if #options == 2 then
		for _, value in ipairs(options) do
			if type(value) == "string" then
				local lower = string.lower(value)
				if lower == "on" then onValue = value
				elseif lower == "off" then offValue = value end
			end
		end
		if not onValue or not offValue then onValue, offValue = nil, nil end
	end
	local boolPair = (onValue ~= nil and offValue ~= nil)
	local function normalize(value)
		if boolPair then
			if type(value) == "boolean" then return value and onValue or offValue end
			if type(value) == "string" and string.lower(value) == "on" then return onValue end
			if type(value) == "string" and string.lower(value) == "off" then return offValue end
		end
		return value
	end
	local defOption = normalize(options[defIdx] or options[1])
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
		local option = normalize(value)
		if option == nil then return end
		pcall(function() dropdown:Set(option, silent == true) end)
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
		if value == "LMB" or value == "RMB" or value == "MouseButton1" or value == "MouseButton2" then
			local useLeft = value == "LMB" or value == "MouseButton1"
			boundMouse = useLeft and Enum.UserInputType.MouseButton1 or Enum.UserInputType.MouseButton2
		elseif value ~= "None" then
			local okKey, keyCode = pcall(function() return Enum.KeyCode[value] end)
			boundKey = (okKey and typeof(keyCode) == "EnumItem") and keyCode or nil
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
if Runtime and Runtime.StartClosed then
	task.delay(0.6, function()
		pcall(function() Window:Toggle(false) end)
		syncRuntimeMenuOpen()
	end)
end

do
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
		end, Colors[key])
		Runtime.ConfigControls["color:" .. key] = {Kind = "color", Set = setter, ColorKey = key}
		return setter
	end
	local function toggleBind(editor, name, key)
		addBind(editor, "Toggle Bind", "None", function()
			if _fFS[name] then _fFS[name](not S[key]) end
		end)
	end

	Runtime.FeatureHandlers.PlayerESP = function(value)
		if not value and not S.ESPChams then Runtime.Visuals.Clear() end
	end
	Runtime.FeatureHandlers.ESPChams = function(value)
		if not value then
			for _, entry in pairs(Runtime.Visuals.Rigs) do
				if entry.Highlight then entry.Highlight.Enabled = false end
			end
		end
	end
	Runtime.FeatureHandlers.ForceRender = function(value)
		if value and Runtime.Visuals and Runtime.Visuals.ForceRenderAll then Runtime.Visuals.ForceRenderAll() end
	end
	Runtime.FeatureHandlers.UIAnimations = function(value) UIAnimations = value end
	for _, key in ipairs({"FullBright", "NoFog", "NoShadows", "HideGrass", "LowPC"}) do
		Runtime.FeatureHandlers[key] = function() if Runtime.Environment and Runtime.Environment.Apply then Runtime.Environment.Apply() end end
	end
	Runtime.FeatureHandlers.SilentAim = function(value)
		if value and Runtime.Aim and Runtime.Aim.InstallRaycast then
			if not Runtime.Aim.InstallRaycast() then
				S.SilentAim = false
				if _fFS["Silent Aim"] then _fFS["Silent Aim"](false) end
			end
		elseif not value and Runtime.Aim and Runtime.Aim.RestoreRaycast then
			Runtime.Aim.RestoreRaycast()
		end
	end
	Runtime.FeatureHandlers.Aimbot = function(value)
		if value and Runtime.Aim and Runtime.Aim.EnableAimbot then Runtime.Aim.EnableAimbot() end
	end
	Runtime.FeatureHandlers.TriggerBot = function(value)
		if value and Runtime.Aim and Runtime.Aim.EnableTrigger then Runtime.Aim.EnableTrigger() end
	end
	Runtime.FeatureHandlers.Fly = function(value)
		if not value and Runtime.Movement and Runtime.Movement.RestoreFly then Runtime.Movement.RestoreFly() end
	end
	Runtime.FeatureHandlers.Noclip = function(value)
		if not value and Runtime.Movement and Runtime.Movement.RestoreNoclip then Runtime.Movement.RestoreNoclip() end
	end
	Runtime.FeatureHandlers.FakeLag = function(value)
		if not value and Runtime.Movement and Runtime.Movement.RestoreFakeLag then Runtime.Movement.RestoreFakeLag() end
	end

	do
		local lc, rc = getTab("COMBAT")

		local editor = feature(section(lc, "Silent Aim"), "Silent Aim", "SilentAim")
		slider(editor, "FOV", 0, 100, "SilentFOV")
		slider(editor, "Hit Chance", 1, 100, "SilentHitChance")
		dropdown(editor, "Target Parts", {"Head", "HumanoidRootPart", "UpperTorso", "LowerTorso"}, "SilentPart")
		dropdown(editor, "Priority", {"Distance", "FOV", "Health"}, "SilentPriority")
		onOff(editor, "Sticky Target", "SilentSticky")
		onOff(editor, "Randomize Hit Part", "SilentRandomPart")
		onOff(editor, "Auto Shoot", "SilentAutoShoot")
		AutoShootKeyApi = addBind(editor, "Auto Shoot Key", "T", function() end)
		onOff(editor, "Magic Bullet", "SilentMagicBullet")
		onOff(editor, "Instant Hit", "SilentInstantHit")
		addBind(editor, "Instant Hit Key", "None", function() end)
		onOff(editor, "Wallbang", "SilentWallbang")
		addBind(editor, "Wallbang Key", "None", function() end)
		onOff(editor, "Pitch Resolver", "SilentPitchResolver")
		onOff(editor, "HSR Targeting", "SilentHSR")
		onOff(editor, "Hold to Aim", "SilentHoldMode")
		addBind(editor, "Hold Key", "None", function() end)
		onOff(editor, "Keybind Only", "SilentKeybindOnly")
		onOff(editor, "Wall Check", "SilentWallCheck")
		onOff(editor, "Target Players", "SilentTargetPlayers")
		onOff(editor, "Target NPC", "SilentTargetNPC")
		onOff(editor, "Target Heli/BTR", "SilentTargetHeli")
		onOff(editor, "Tracer", "SilentTracer")
		slider(editor, "Tracer Thickness", 5, 100, "SilentTracerThickness")
		slider(editor, "Tracer Lifetime", 10, 200, "SilentTracerLifetime")
		slider(editor, "Texture Scroll Speed", 0, 80, "SilentTracerTextureSpeed")
		onOff(editor, "Curve Tracer", "SilentCurve")
		slider(editor, "Curve Amount", 1, 40, "SilentCurveAmount")
		slider(editor, "Curve Segments", 4, 32, "SilentCurveSegments")
		onOff(editor, "Randomize Curve", "SilentCurveRandom")
		toggleBind(editor, "Silent Aim", "SilentAim")

		editor = feature(section(rc, "FOV"), "Show FOV Circle", "SilentFOVCircle")
		slider(editor, "FOV Radius", 10, 720, "SilentFOV")
		slider(editor, "Circle Thickness", 1, 8, "SilentFOVThickness")
		color(editor, "FOV Color", "SilentFOVColor")

		editor = feature(section(rc, "Targets"), "Max Distance", "SilentRange")
		slider(editor, "Max Distance (m)", 25, 2000, "SilentRange")

		editor = feature(section(lc, "Aimbot"), "Enable Aimbot", "Aimbot")
		slider(editor, "Smoothness", 1, 100, "AimbotSmooth")
		slider(editor, "FOV Radius", 1, 720, "AimbotFOV")
		dropdown(editor, "Target Part", {"Head", "HumanoidRootPart", "UpperTorso"}, "AimbotPart")
		AimKeyApi = addBind(editor, "Aim Key", "MouseButton2", function() end)

		editor = feature(section(rc, "Aimbot Options"), "Prediction", "AimbotPrediction")
		onOff(editor, "Wall Check", "AimbotWallCheck")
		onOff(editor, "Team Check", "AimbotTeamCheck")
		onOff(editor, "Nearest Part To Cursor", "AimbotNearestCursor")
		onOff(editor, "Target Players", "AbTargetPlayers")
		onOff(editor, "Target AI / NPC", "AbTargetAI")

		editor = feature(section(lc, "Trigger Bot"), "Enable Trigger Bot", "TriggerBot")
		slider(editor, "Trigger Delay (ms)", 0, 500, "TriggerDelay")
		TriggerKeyApi = addBind(editor, "Trigger Key", "None", function()
			if _fFS["Enable Trigger Bot"] then _fFS["Enable Trigger Bot"](not S.TriggerBot) end
		end)

		editor = feature(section(rc, "Rage Bot"), "Rage Bot (Silent Aim)", "RageBot")
		onOff(editor, "Auto Fire", "RageAutoFire")
		slider(editor, "Hit Chance", 1, 100, "RageHitChance")
		slider(editor, "Min Target Health", 0, 2000, "RageMinHealth")
		slider(editor, "Shot Delay (ms)", 10, 2000, "RageShotDelay")
		toggleBind(editor, "Rage Bot", "RageBot")

		do
			local whiteRecord = getSection(lc, "Player Whitelist")
			local whiteBox = whiteRecord and whiteRecord.Frame
			if whiteBox then
				local whiteInput = nil
				pcall(function()
					whiteInput = whiteBox:CreateInput({ Name = "Player Name", Placeholder = "exact name...", Default = "", Callback = function() end })
				end)
				local function whiteName()
					local ok, text = pcall(function() return whiteInput and whiteInput:Get() or "" end)
					return ok and tostring(text or "") or ""
				end
				pcall(function()
					whiteBox:CreateButtonRow({ Buttons = {
						{ Name = "Whitelist", Callback = function()
							local name = whiteName()
							if name ~= "" then
								Runtime.Whitelist[name] = true
								notify("Whitelisted " .. name, 3)
							end
						end },
						{ Name = "Remove", Callback = function()
							local name = whiteName()
							if name ~= "" then
								Runtime.Whitelist[name] = nil
								notify("Removed " .. name, 3)
							end
						end },
						{ Name = "Clear", Callback = function()
							table.clear(Runtime.Whitelist)
							notify("Whitelist cleared", 3)
						end },
					} })
				end)
			else
				recordFail("Player Whitelist", "section missing")
			end
		end

		editor = feature(section(rc, "Gun Mods"), "No Spread", "NoSpread")
		onOff(editor, "No Recoil", "NoRecoil")
		onOff(editor, "Instant ADS", "InstantADS")
		onOff(editor, "Multibullet", "MultiBullet")
		onOff(editor, "Double Tap", "DoubleTap")
		onOff(editor, "Remove Sandboxing", "RemoveSandboxing")
		onOff(editor, "Remove Rechamber Delay", "RemoveRechamber")
		onOff(editor, "Melee Reach", "MeleeReach")
		slider(editor, "Melee Reach Amount", 1, 10, "MeleeReachAmount")
		onOff(editor, "Instant Lean", "InstantLean")
		onOff(editor, "No Bob", "NoBob")
		onOff(editor, "Instant Bullet", "InstantBullet")
		onOff(editor, "Range Multiplier", "RangeMult")
		slider(editor, "Range Amount", 1, 20, "RangeAmount")
		onOff(editor, "RPM", "RPMEnabled")
		slider(editor, "RPM Multiplier", 1, 15, "RPMMultiplier")

		editor = feature(section(rc, "Hitsound & Tracers"), "Hitsound", "HitsoundEnabled")
		onOff(editor, "Hitsound", "HitsoundEnabled")
		dropdown(editor, "Hitsound Select", {"Minecraft", "Telegram", "Rust Headshot", "CSGO Kill", "Minecraft Bow", "CSGO Headshot", "Minecraft XP", "Minecraft Drop", "Fortnite Headshot", "Gamesense", "Primordial"}, "HitsoundSound")
		slider(editor, "Hitsound Volume", 0, 1000, "HitsoundVolume")
		onOff(editor, "Hit Notifications", "HitNotify")
		onOff(editor, "Headshot Sound Override", "HeadshotSound")
		onOff(editor, "Body Sound Override", "BodySound")
		onOff(editor, "Shoot Sound", "ShootSoundEnabled")
		slider(editor, "Shoot Volume", 0, 1000, "ShootSoundVolume")
		onOff(editor, "Tracer", "TracerEnabled")
		dropdown(editor, "Tracer Style", {"Default", "Obelus", "Lightning", "DNA", "Minecraft", "Beam", "Galaxy"}, "TracerStyle")
		color(editor, "Tracer Color", "TracerColor")
		slider(editor, "Tracer Duration", 0, 15, "TracerDuration")
		slider(editor, "Tracer Thickness", 0, 100, "TracerThickness")

		editor = feature(section(rc, "Hit Effects"), "Hit Chams", "HitChams")
		color(editor, "Hit Chams Color", "HitChamsColor")
		slider(editor, "Hit Chams Lifetime", 1, 30, "HitChamsTime")
		onOff(editor, "Target Chams", "TargetChams")
		color(editor, "Target Chams Color", "TargetChamsColor")

		local hitSoundOptions = (Runtime.HitFeedback and Runtime.HitFeedback.HitSoundOptions) or {"never lose"}
		local gunSoundOptions = (Runtime.HitFeedback and Runtime.HitFeedback.GunSoundOptions) or {"oof"}

		editor = feature(section(rc, "Hit Feedback"), "Hit Logs", "HitLogs")
		color(editor, "Valid Color", "HitLogValidColor")
		color(editor, "Invalid Color", "HitLogInvalidColor")
		slider(editor, "Log Text Size", 10, 30, "HitLogTextSize")
		slider(editor, "Log Y Position", 0, 1000, "HitLogY")
		onOff(editor, "Damage Numbers", "DamageNumbers")
		color(editor, "Damage Color", "DamageNumberColor")
		onOff(editor, "Random Directions", "DamageRandomDirection")
		slider(editor, "Spread %", 0, 300, "DamageSpread")
		onOff(editor, "Star Effect", "HitStars")
		slider(editor, "Stars Amount", 10, 500, "HitStarsAmount")
		toggleBind(editor, "Hit Logs", "HitLogs")

		editor = feature(section(lc, "Hit Sounds"), "Custom Hit Sound", "CustomHitSound")
		dropdown(editor, "Hit Sound", hitSoundOptions, "CustomHitSoundName")
		slider(editor, "Hit Volume", 0, 500, "CustomHitSoundVolume")
		onOff(editor, "Override Headshot Sound", "OverrideHeadshot")
		dropdown(editor, "Headshot Sound", hitSoundOptions, "OverrideHeadshotSound")
		slider(editor, "Headshot Volume", 0, 500, "OverrideHeadshotVolume")
		slider(editor, "Headshot Pitch %", 10, 300, "OverrideHeadshotPitch")
		onOff(editor, "Override Body Sound", "OverrideBody")
		dropdown(editor, "Body Sound", hitSoundOptions, "OverrideBodySound")
		slider(editor, "Body Volume", 0, 500, "OverrideBodyVolume")
		slider(editor, "Body Pitch %", 10, 300, "OverrideBodyPitch")
		onOff(editor, "Override Kill Sound", "OverrideKill")
		dropdown(editor, "Kill Sound", hitSoundOptions, "OverrideKillSound")
		slider(editor, "Kill Volume", 0, 500, "OverrideKillVolume")
		slider(editor, "Kill Pitch %", 10, 300, "OverrideKillPitch")
		slider(editor, "Hitmarker Volume", 0, 100, "HitmarkerVolume")
		onOff(editor, "Custom Gun Sound", "CustomGunSound")
		dropdown(editor, "Gun Sound", gunSoundOptions, "CustomGunSoundName")
		slider(editor, "Gun Volume", 0, 500, "CustomGunVolume")
		slider(editor, "Gun Fire Volume", 0, 100, "GunVolume")
		toggleBind(editor, "Custom Hit Sound", "CustomHitSound")
	end

	do
		local lc, rc = getTab("VISUALS")

		local editor = feature(section(lc, "Players"), "Player ESP", "PlayerESP")
		onOff(editor, "Box", "ESPBox")
		dropdown(editor, "Box Type", {"Corner", "2D", "3D"}, "ESPBoxType")
		color(editor, "Box Color", "ESPBoxColor")
		onOff(editor, "Skeleton", "ESPSkeleton")
		color(editor, "Skeleton Color", "ESPSkeletonColor")
		onOff(editor, "Health Bar", "ESPHealthBar")
		onOff(editor, "Name", "ESPName")
		onOff(editor, "Distance", "ESPDistance")
		onOff(editor, "Weapon", "ESPWeapon")
		onOff(editor, "Invisible Players", "ESPInvisible")
		color(editor, "Invisible Color", "ESPInvisibleColor")
		onOff(editor, "Chams", "ESPChams")
		color(editor, "Chams Color", "ESPChamsColor")
		onOff(editor, "Body Chams", "ESPBodyChams")
		color(editor, "Body Chams Color", "ESPBodyChamsColor")
		slider(editor, "Max Distance", 50, 2000, "ESPMaxDist")
		onOff(editor, "Team Check", "ESPTeamCheck")
		dropdown(editor, "Font", {"Code", "Monospace", "System", "SystemBold", "Legacy"}, "ESPFont")
		slider(editor, "Font Size", 8, 28, "ESPFontSize")
		slider(editor, "Update Rate", 5, 100, "ESPUpdateRate")
		onOff(editor, "Infinite Distance", "ESPInfiniteDistance")
		slider(editor, "Infinite Distance Opacity", 0, 100, "ESPInfiniteOpacity")
		onOff(editor, "Box Fill", "ESPBoxFill")
		color(editor, "Box Fill Color", "ESPBoxFillColor")
		slider(editor, "Box Fill Transparency", 0, 100, "ESPBoxFillTransparency")
		slider(editor, "Box Transparency", 0, 100, "ESPBoxTransparency")
		onOff(editor, "Display Name", "ESPDisplayName")
		color(editor, "Display Name Color", "ESPDisplayNameColor")
		slider(editor, "Display Name Transparency", 0, 100, "ESPDisplayNameTransparency")
		slider(editor, "Name Transparency", 0, 100, "ESPNameTransparency")
		color(editor, "Name Outline Color", "ESPNameOutlineColor")
		color(editor, "Distance Color", "ESPDistanceColor")
		slider(editor, "Distance Transparency", 0, 100, "ESPDistanceTransparency")
		color(editor, "Distance Outline Color", "ESPDistanceOutlineColor")
		color(editor, "Weapon Color", "ESPWeaponColor")
		slider(editor, "Weapon Transparency", 0, 100, "ESPWeaponTransparency")
		color(editor, "Weapon Outline Color", "ESPWeaponOutlineColor")
		color(editor, "Health Top Color", "ESPHealthColorTop")
		color(editor, "Health Bottom Color", "ESPHealthColorBottom")
		slider(editor, "Health Bar Thickness", 1, 8, "ESPHealthThickness")
		slider(editor, "Skeleton Thickness", 1, 8, "ESPSkeletonThickness")
		slider(editor, "Skeleton Transparency", 0, 100, "ESPSkeletonTransparency")
		onOff(editor, "Visibility Status", "ESPVisibilityStatus")
		color(editor, "Visible Color", "ESPVisibleColor")
		color(editor, "Hidden Color", "ESPHiddenColor")
		onOff(editor, "Rainbow Chams", "ESPChamsRainbow")
		onOff(editor, "Pulse Chams", "ESPChamsPulse")
		onOff(editor, "Strobe Chams", "ESPChamsStrobe")
		onOff(editor, "Visible Split Chams", "ESPChamsVisibleSplit")
		color(editor, "Chams Occluded Color", "ESPChamsOccludedColor")
		toggleBind(editor, "Player ESP", "PlayerESP")

		editor = feature(section(lc, "AI / NPC"), "AI ESP", "AIESP")
		onOff(editor, "Box", "AIBox")
		color(editor, "Box Color", "AIBoxColor")
		onOff(editor, "Name", "AIName")
		onOff(editor, "Distance", "AIDistance")
		onOff(editor, "Chams", "AIChams")
		color(editor, "Chams Color", "AIChamsColor")
		slider(editor, "Range", 50, 1000, "AIRange")

		editor = feature(section(rc, "Object ESP"), "Dropped Items", "DroppedESP")
		color(editor, "Dropped Color", "DroppedColor")
		onOff(editor, "Containers", "ContainerESP")
		slider(editor, "Text Size", 1, 20, "ObjectLabelSize")
		onOff(editor, "Airplane / Supply Drop Alerts", "NotifyAirdrop")
		onOff(editor, "Highlight High KD (>5)", "HighKD")
		color(editor, "Container Color", "ContainerColor")
		onOff(editor, "Vehicles", "VehicleESP")
		do
			local objectSection = getSection(rc, "Object ESP")
			local objectBox = objectSection and objectSection.Frame
			if objectBox then
				pcall(function()
					objectBox:CreateInput({ Name = "Container Filter (names, comma separated)", Placeholder = "e.g. Safe, Toolbox", Default = S.ContainerFilter or "", Callback = function(a, b)
						S.ContainerFilter = tostring((type(b) == "string" and b) or (type(a) == "string" and a) or S.ContainerFilter or "")
					end })
				end)
			end
		end
		color(editor, "Vehicle Color", "VehicleColor")
		onOff(editor, "Quest Items", "QuestESP")
		color(editor, "Quest Color", "QuestColor")
		onOff(editor, "Airdrop Notifications", "AirdropNotify")
		slider(editor, "Max Distance", 50, 2000, "ObjectESPMaxDist")

		editor = feature(section(rc, "Grenades"), "Grenade ESP", "GrenadeESP")
		onOff(editor, "Auto Throw", "GrenadeAutoThrow")
		onOff(editor, "Predict Trajectory", "GrenadePredict")
		color(editor, "Beam Color", "GrenadeBeamColor")
		color(editor, "Ring Color", "GrenadeRingColor")
		slider(editor, "Bounces", 1, 10, "GrenadeBounces")
		onOff(editor, "Target Lineup", "GrenadeLine")
		color(editor, "Arc Color", "GrenadeLineColor")
		dropdown(editor, "Arc Mode", {"Auto", "Low Arc", "High Arc", "Airburst"}, "GrenadeMode")

		editor = feature(section(rc, "Snaplines"), "Snaplines", "Snaplines")
		color(editor, "Snapline Color", "SnaplineColor")
		dropdown(editor, "Origin", {"Bottom", "Top", "Crosshair", "Mouse"}, "SnapOrigin")
		slider(editor, "Thickness", 1, 4, "SnapThickness")
		slider(editor, "Max Distance", 25, 1000, "SnapMaxDist")
		onOff(editor, "Outline", "SnaplineOutline")
		color(editor, "Outline Color", "SnaplineOutlineColor")

		editor = feature(section(lc, "Player Flags"), "Player Flags", "PlayerFlags")
		onOff(editor, "Show K/D", "FlagKD")
		color(editor, "K/D Color", "FlagKDColor")
		onOff(editor, "Invisible", "FlagInvisible")
		color(editor, "Invisible Color", "FlagInvisibleColor")
		onOff(editor, "Desyncing", "FlagDesync")
		color(editor, "Desync Color", "FlagDesyncColor")
		slider(editor, "Desync Threshold", 10, 100, "FlagDesyncThreshold")
		onOff(editor, "Weapon Flag", "FlagWeapon")
		color(editor, "Weapon Color", "FlagWeaponColor")
		slider(editor, "Flag Text Size", 8, 20, "FlagTextSize")

		editor = feature(section(rc, "Corpse ESP"), "Corpse ESP", "CorpseESP")
		color(editor, "Corpse Color", "CorpseColor")
		onOff(editor, "Show Name", "CorpseName")
		onOff(editor, "Show Distance", "CorpseDistance")
		onOff(editor, "Outline", "CorpseOutline")
		color(editor, "Outline Color", "CorpseOutlineColor")
		slider(editor, "Max Distance", 25, 1000, "CorpseMaxDist")

		editor = feature(section(rc, "Radar"), "Radar", "Radar")
		color(editor, "Player Color", "RadarColor")
		onOff(editor, "Show AI", "RadarAI")
		color(editor, "AI Color", "RadarAIColor")
		onOff(editor, "Rotate With Camera", "RadarRotate")
		slider(editor, "Radar Size", 80, 300, "RadarSize")
		slider(editor, "Radar Range (m)", 25, 1000, "RadarRange")
		slider(editor, "Dot Size", 1, 8, "RadarDotSize")
		dropdown(editor, "Corner", {"Bottom Left", "Bottom Right", "Top Left", "Top Right"}, "RadarCorner")

		editor = feature(section(rc, "ViewModel"), "Gun Chams", "GunChams")
		color(editor, "Gun Color", "GunChamsColor")
		onOff(editor, "Arm Chams", "ArmChams")
		color(editor, "Arm Color", "ArmChamsColor")
	end

	do
		local lc, rc = getTab("MOVEMENT")

		editor = feature(section(lc, "Speed"), "Speed", "Speed")
		slider(editor, "Speed Value", 16, 200, "SpeedValue")
		toggleBind(editor, "Speed", "Speed")
		onOff(editor, "No Fall Damage", "NoFall")
		onOff(editor, "Walk On Water", "WalkOnWater")

		editor = feature(section(lc, "Fly"), "Fly", "Fly")
		slider(editor, "Fly Speed", 1, 50, "FlySpeed")
		slider(editor, "Vertical Speed", 1, 50, "FlyVSpeed")
		addBind(editor, "Fly Key", "F", function() end)
		toggleBind(editor, "Fly", "Fly")

		editor = feature(section(rc, "Noclip"), "Noclip", "Noclip")
		slider(editor, "Noclip Speed", 1, 8, "NoclipSpeed")
		slider(editor, "Max Layers", 1, 4, "NoclipLayers")
		addBind(editor, "Noclip Key", "None", function() end)
		toggleBind(editor, "Noclip", "Noclip")

		editor = feature(section(lc, "Jump"), "Bunny Hop", "BunnyHop")
		addBind(editor, "Bhop Key", "None", function() end)
		toggleBind(editor, "Bunny Hop", "BunnyHop")

		editor = feature(section(lc, "Long Jump"), "Long Jump", "LongJump")
		slider(editor, "Long Jump Power", 10, 100, "LongJumpPower")
		addBind(editor, "Long Jump Key", "None", function() end)
		toggleBind(editor, "Long Jump", "LongJump")

		editor = feature(section(rc, "Spiderman"), "Spiderman", "Spiderman")
		slider(editor, "Climb Speed", 10, 30, "SpidermanSpeed")
		addBind(editor, "Spiderman Key", "None", function() end)
		toggleBind(editor, "Spiderman", "Spiderman")

		editor = feature(section(rc, "Teleport Down"), "Teleport Down", "TeleportDown")
		addBind(editor, "TP Down Key", "None", function() end)

		editor = feature(section(rc, "Car Speed"), "Car Speedhack", "CarSpeed")
		slider(editor, "Car Speed Amount", 1, 10, "CarSpeedAmount")

		editor = feature(section(rc, "Fake Lag"), "Fake Lag", "FakeLag")
		slider(editor, "Fake Lag Amount", 1, 20, "FakeLagAmount")
		addBind(editor, "Fake Lag Key", "None", function() end)
		toggleBind(editor, "Fake Lag", "FakeLag")

		editor = feature(section(rc, "Anti Aim"), "Floor Clip", "FloorClip")
		slider(editor, "Floor Clip Offset", 1, 20, "FloorClipOffset")
		addBind(editor, "Floor Clip Key", "None", function() end)
		toggleBind(editor, "Floor Clip", "FloorClip")

		editor = feature(section(rc, "Animation Spoofer"), "Animation Spoofer", "AnimSpoof")
		slider(editor, "Playback Speed", 0, 2, "AnimSpoofSpeed")
		addBind(editor, "Anim Spoof Key", "None", function() end)
		toggleBind(editor, "Animation Spoofer", "AnimSpoof")

		editor = feature(section(rc, "Spinbot"), "Spinbot", "Spinbot")
		slider(editor, "Spin Speed", 1, 30, "SpinbotSpeed")
		addBind(editor, "Spin Key", "None", function() end)
		toggleBind(editor, "Spinbot", "Spinbot")

		editor = feature(section(rc, "Underworld Walk"), "Underworld Walk", "Underworld")
		addBind(editor, "Underworld Key", "None", function() end)
		toggleBind(editor, "Underworld Walk", "Underworld")

		editor = feature(section(rc, "Peek Blink"), "Peek Blink", "PeekBlink")
		addBind(editor, "Peek Blink Key", "None", function() end)

		editor = feature(section(rc, "TP Kill"), "TP Kill", "TPKill")
		addBind(editor, "TP Kill Key", "None", function() end)

		editor = feature(section(rc, "Sky Peek"), "Sky Peek", "SkyPeek")
		addBind(editor, "Sky Peek Key", "None", function() end)
	end

do
	local CrosshairDrawings = {}
	local crosshairSignature = nil
	local crosshairRotation = 0
	local runtimeCrosshair = {}
	Runtime.Crosshair = runtimeCrosshair

	local function crosshairClear()
		for _, drawing in ipairs(CrosshairDrawings) do
			pcall(function() drawing:Remove() end)
		end
		table.clear(CrosshairDrawings)
		crosshairSignature = nil
	end

	local function addLine(segments, fromOff, toOff, isOutline)
		local d = newDrawing("Line")
		if not d then return end
		d.Thickness = 2
		d.Color = Color3.fromRGB(255, 255, 255)
		d.Transparency = 0
		d.Visible = false
		d.From = Vector2.new(0, 0)
		d.To = Vector2.new(0, 0)
		segments[#segments + 1] = {Drawing = d, From = fromOff, To = toOff, Outline = isOutline == true}
		CrosshairDrawings[#CrosshairDrawings + 1] = d
	end

	local function addRing(segments, radius, isOutline)
		local d = newDrawing("Circle")
		if not d then return end
		d.Filled = false
		d.NumSides = 48
		d.Thickness = 2
		d.Color = Color3.fromRGB(255, 255, 255)
		d.Transparency = 0
		d.Visible = false
		d.Position = Vector2.new(0, 0)
		d.Radius = radius
		segments[#segments + 1] = {Drawing = d, Ring = true, Radius = radius, Outline = isOutline == true}
		CrosshairDrawings[#CrosshairDrawings + 1] = d
	end

	local function addDot(segments, isOutline)
		local d = newDrawing("Circle")
		if not d then return end
		d.Filled = true
		d.NumSides = 24
		d.Thickness = 1
		d.Color = Color3.fromRGB(255, 255, 255)
		d.Transparency = 0
		d.Visible = false
		d.Position = Vector2.new(0, 0)
		d.Radius = 3
		segments[#segments + 1] = {Drawing = d, Ring = true, Radius = 3, Outline = isOutline == true}
		CrosshairDrawings[#CrosshairDrawings + 1] = d
	end

	local function buildSegments()
		local preset = S.CrosshairPreset or "Custom"
		local gap = tonumber(S.CrosshairGap) or 6
		local length = tonumber(S.CrosshairLength) or 10
		local sides = math.clamp(math.floor(tonumber(S.CrosshairSides) or 4), 2, 8)
		local segments = {}
		if preset == "Dot" then
			addDot(segments, false)
		elseif preset == "Cross" then
			for _, dir in ipairs({Vector2.new(0, -1), Vector2.new(0, 1), Vector2.new(-1, 0), Vector2.new(1, 0)}) do
				addLine(segments, dir * gap, dir * (gap + length), false)
			end
		elseif preset == "Star of David" or preset == "Hexagram" then
			local radius = gap + length
			for _, rot in ipairs({-math.pi / 2, math.pi / 2}) do
				local verts = {}
				for i = 0, 2 do
					local angle = rot + i * (2 * math.pi / 3)
					verts[#verts + 1] = Vector2.new(math.cos(angle) * radius, math.sin(angle) * radius)
				end
				addLine(segments, verts[1], verts[2], false)
				addLine(segments, verts[2], verts[3], false)
				addLine(segments, verts[3], verts[1], false)
			end
		elseif preset == "Circle" then
			addRing(segments, gap + length, false)
		else
			local radius = gap + length
			local verts = {}
			for i = 0, sides - 1 do
				local angle = (i / sides) * math.pi * 2 - math.pi / 2
				verts[#verts + 1] = Vector2.new(math.cos(angle) * radius, math.sin(angle) * radius)
			end
			for i = 1, #verts do
				local nxt = verts[(i % #verts) + 1]
				addLine(segments, verts[i], nxt, false)
			end
		end
		return segments
	end

	local segmentState = nil

	local function rebuild()
		crosshairClear()
		segmentState = buildSegments()
		if S.CrosshairOutline then
			local outline = {}
			for _, segment in ipairs(segmentState) do
				if segment.Ring then
					addRing(outline, segment.Radius + 1, true)
				else
					addLine(outline, segment.From, segment.To, true)
				end
			end
			for i = #outline, 1, -1 do
				table.insert(CrosshairDrawings, 1, outline[i].Drawing)
				table.insert(segmentState, 1, outline[i])
			end
		end
	end

	function runtimeCrosshair.Update(dt)
		if not S.CrosshairEnabled then
			if segmentState then crosshairClear(); segmentState = nil end
			return
		end
		local signature = table.concat({
			tostring(S.CrosshairPreset), tostring(S.CrosshairSides), tostring(S.CrosshairLength),
			tostring(S.CrosshairWidth), tostring(S.CrosshairGap), tostring(S.CrosshairOutline),
			tostring(S.CrosshairTransparency), "|",
		}, ":")
		if signature ~= crosshairSignature or not segmentState then
			rebuild()
			crosshairSignature = signature
		end
		if not segmentState then return end
		local spinSpeed = 0
		if S.CrosshairSussy then spinSpeed = 2.5 end
		if S.CrosshairSpin then spinSpeed = tonumber(S.CrosshairSpinSpeed) or 1 end
		crosshairRotation = crosshairRotation + spinSpeed * (dt or 0.016)
		local cosR, sinR = math.cos(crosshairRotation), math.sin(crosshairRotation)
		local vp = Camera and Camera.ViewportSize or Vector2.new(0, 0)
		local center = Vector2.new(vp.X / 2, vp.Y / 2)
		local baseColor = S.CrosshairColor or Color3.fromRGB(255, 255, 255)
		if S.CrosshairSussy then
			baseColor = Color3.fromHSV((tick() * 1.5) % 1, 0.9, 1)
		elseif S.CrosshairRainbow then
			baseColor = Color3.fromHSV((tick() * 0.5) % 1, 0.8, 1)
		end
		if Runtime.Aim and Runtime.Aim.CurrentTarget and S.CrosshairTargetColor then
			baseColor = S.CrosshairTargetColor
		end
		local width = tonumber(S.CrosshairWidth) or 2
		local transparency = (tonumber(S.CrosshairTransparency) or 0) / 100
		local outlineTransparency = math.clamp(transparency + 0.15, 0, 1)
		for _, segment in ipairs(segmentState) do
			local d = segment.Drawing
			local isOutline = segment.Outline == true
			local lineColor = isOutline and (S.CrosshairOutlineColor or Color3.fromRGB(0, 0, 0)) or baseColor
			local lineWidth = isOutline and (width + 2) or width
			local lineTransparency = isOutline and outlineTransparency or transparency
			if segment.Ring then
				d.Position = center
				d.Radius = segment.Radius + (isOutline and 1 or 0)
				d.Thickness = isOutline and (width + 2) or width
			else
				local function rot(v)
					return Vector2.new(v.X * cosR - v.Y * sinR, v.X * sinR + v.Y * cosR)
				end
				d.From = center + rot(segment.From)
				d.To = center + rot(segment.To)
				d.Thickness = lineWidth
			end
			d.Color = lineColor
			d.Transparency = lineTransparency
			pcall(function() d.Visible = true end)
		end
	end

	function runtimeCrosshair.Clear()
		crosshairClear()
		segmentState = nil
	end
	onCleanup(runtimeCrosshair.Clear)
end


do
	local keybindHud = { Enabled = false, Drawings = {} }
	local function keybindHudRebuild()
		for _, drawing in ipairs(keybindHud.Drawings) do
			pcall(function() drawing.Visible = false end)
		end
		if not keybindHud.Enabled then return end
		local entries = {}
		if Runtime and Runtime.BindApis then
			for name, api in pairs(Runtime.BindApis) do
				local key = "None"
				pcall(function() key = api.Get() end)
				if key and key ~= "None" and key ~= nil then
					entries[#entries + 1] = tostring(name) .. "  [" .. tostring(key) .. "]"
				end
			end
		end
		table.sort(entries)
		local cam = workspace.CurrentCamera
		local viewportWidth = cam and cam.ViewportSize.X or 1280
		for index, text in ipairs(entries) do
			local drawing = keybindHud.Drawings[index]
			if not drawing then
				local okDrawing, created = pcall(function()
					local instance = Drawing.new("Text")
					instance.Size = 13
					instance.Center = false
					instance.Outline = true
					instance.OutlineColor = Color3.fromRGB(0, 0, 0)
					instance.Font = 2
					instance.Color = Color3.fromRGB(255, 255, 255)
					return instance
				end)
				if not okDrawing or not created then break end
				drawing = created
				keybindHud.Drawings[index] = drawing
			end
			drawing.Text = text
			drawing.Position = Vector2.new(math.max(0, viewportWidth - 200), 30 + (index - 1) * 16)
			pcall(function() drawing.Visible = true end)
		end
	end
	local function keybindHudSetEnabled(value)
		keybindHud.Enabled = value == true
		local ok, err = pcall(keybindHudRebuild)
		if not ok then recordFail("Keybinds HUD", err) end
	end
	task.spawn(function()
		while true do
			if keybindHud.Enabled then pcall(keybindHudRebuild) end
			task.wait(0.75)
		end
	end)
	onCleanup(function()
		for _, drawing in ipairs(keybindHud.Drawings) do
			pcall(function() drawing:Remove() end)
		end
		table.clear(keybindHud.Drawings)
	end)

	local cheaterFlagged = {}
	local highKDNotified = {}
	task.spawn(function()
		while true do
			task.wait(3)
			if S.CheaterDetector then
				pcall(function()
					local rs = game:GetService("ReplicatedStorage")
					local folder = rs and rs:FindFirstChild("Players")
					for _, player in ipairs(Players:GetPlayers()) do
						if player ~= LocalPlayer and not cheaterFlagged[player.Name] then
							local data = folder and folder:FindFirstChild(player.Name)
							local status = data and data:FindFirstChild("Status")
							local journey = status and status:FindFirstChild("Journey")
							local wipe = journey and journey:FindFirstChild("WipeStatistics")
							if wipe then
								local kills = wipe:GetAttribute("Kills") or 0
								local deaths = wipe:GetAttribute("Deaths") or 1
								if deaths == 0 then deaths = 1 end
								local kdr = math.floor(kills / deaths * 10) / 10
								if kills >= 15 and kdr >= 5 then
									cheaterFlagged[player.Name] = true
									notify("Suspected cheater: " .. player.Name .. " (KDR " .. kdr .. ")", 8)
								end
							end
						end
					end
				end)
			end
			pcall(function()
				local rs = game:GetService("ReplicatedStorage")
				local folder = rs and rs:FindFirstChild("Players")
				for _, player in ipairs(Players:GetPlayers()) do
					local flag = false
					if S.HighKD and player ~= LocalPlayer then
						local data = folder and folder:FindFirstChild(player.Name)
						local status = data and data:FindFirstChild("Status")
						local journey = status and status:FindFirstChild("Journey")
						local wipe = journey and journey:FindFirstChild("WipeStatistics")
						if wipe then
							local kills = tonumber(wipe:GetAttribute("Kills")) or 0
							local deaths = tonumber(wipe:GetAttribute("Deaths")) or 1
							if deaths == 0 then deaths = 1 end
							flag = kills / deaths > 5
						end
					end
					local char = player.Character
					if char then
						local hl = char:FindFirstChild("PD_HighKD")
						if flag and not hl then
							hl = Instance.new("Highlight")
							hl.Name = "PD_HighKD"
							hl.FillColor = Color3.fromRGB(255, 0, 0)
							hl.OutlineColor = Color3.fromRGB(255, 0, 0)
							hl.FillTransparency = 0.15
							hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							hl.Parent = char
							if not highKDNotified[player.Name] then
								highKDNotified[player.Name] = true
								notify("High KD (>5): " .. player.Name, 4)
							end
						elseif not flag and hl then
							pcall(function() hl:Destroy() end)
						end
					end
				end
			end)
		end
	end)
	task.spawn(function()
		pcall(function()
			local containers = Workspace:WaitForChild("Containers", 30)
			if not containers then return end
			local dropNames = {SupplyDropMilitary = "SPSh44", SupplyDropEDF = "EDF"}
			qwertyConnect(containers.ChildAdded, function(child)
				if not S.NotifyAirdrop then return end
				local label = dropNames[child.Name]
				if not label then return end
				task.wait(0.1)
				local suffix = ""
				pcall(function()
					local r = localRootPart()
					local pivot = child:GetPivot()
					if r and pivot then
						suffix = " (" .. tostring(math.floor((pivot.Position - r.Position).Magnitude)) .. " studs away)"
					end
				end)
				notify("An airplane has just dropped an " .. label .. " supply crate!" .. suffix, 6)
			end)
		end)
	end)
	pcall(function()
		qwertyConnect(Players.PlayerAdded, function(player)
			if S.JoinLogs then notify(tostring(player.Name) .. " joined", 3) end
		end)
		qwertyConnect(Players.PlayerRemoving, function(player)
			if S.LeaveLogs then notify(tostring(player.Name) .. " left", 3) end
		end)
	end)
	Runtime.FeatureHandlers.ShowKeybinds = function(value) keybindHudSetEnabled(value) end
	Runtime.FeatureHandlers.FPSCap = function(value)
		local cap = tonumber(value) or 0
		if cap > 0 and type(setfpscap) == "function" then pcall(setfpscap, cap) end
	end

	local gcRestore = {}
	local gcInstalled = {}
	local function gcInstall(fn, key, noopFn)
		if type(fn) ~= "function" or gcInstalled[fn] then return end
		if type(hookfunction) ~= "function" then return end
		local old
		local ok, err = pcall(function()
			old = hookfunction(fn, function(...)
				if S[key] then
					if noopFn then return noopFn() end
					return
				end
				return old(...)
			end)
		end)
		if ok and type(old) == "function" then
			gcInstalled[fn] = true
			gcRestore[#gcRestore + 1] = {fn = fn, old = old}
		else
			recordFail("GC hook " .. tostring(key), err)
		end
	end
	onCleanup(function()
		for _, entry in ipairs(gcRestore) do
			pcall(hookfunction, entry.fn, entry.old)
		end
		table.clear(gcRestore)
		table.clear(gcInstalled)
	end)
	task.spawn(function()
		while true do
			task.wait(2)
			if (S.NoRecoil or S.NoBob) and type(getgc) == "function" then
				pcall(function()
					for _, gc in ipairs(getgc(true)) do
						if type(gc) == "table" then
							local shove = rawget(gc, "shove")
							local update = rawget(gc, "update")
							if type(shove) == "function" and type(update) == "function" then
								gcInstall(shove, "NoRecoil", nil)
								gcInstall(update, "NoBob", function() return Vector3.new() end)
							end
						end
					end
				end)
			end
		end
	end)
end


	do
		local lc, rc = getTab("MISC")

		editor = feature(section(lc, "Lighting"), "FullBright", "FullBright")
		onOff(editor, "No Shadows", "NoShadows")
		onOff(editor, "No Fog", "NoFog")
		onOff(editor, "Custom Skybox", "CustomSky")

		editor = feature(section(lc, "Ambience"), "Ambience", "AmbienceEnabled")
		slider(editor, "Brightness", 0, 100, "AmbienceBrightness")
		slider(editor, "Indoor Brightness", 0, 100, "AmbienceIndoor")
		color(editor, "Color", "AmbienceColor")

		editor = feature(section(lc, "Third Person"), "Third Person", "ThirdPerson")
		slider(editor, "Distance", 1, 50, "ThirdPersonDist")
		slider(editor, "Fade Speed", 2, 30, "ThirdPersonFadeSpeed")
		addBind(editor, "Third Person Key", "None", function() end)
		toggleBind(editor, "Third Person", "ThirdPerson")

		editor = feature(section(rc, "Force Render"), "Force Render", "ForceRender")
		toggleBind(editor, "Force Render", "ForceRender")

		editor = feature(section(rc, "FreeCam"), "FreeCam", "FreeCam")
		slider(editor, "Speed", 0, 100, "FreeCamSpeed")
		addBind(editor, "Toggle Key", "U", function() end)
		toggleBind(editor, "FreeCam", "FreeCam")

		editor = feature(section(rc, "FOV Changer"), "FOV Changer", "FOVChanger")
		slider(editor, "FOV Amount", 70, 120, "FOVAmount")
		onOff(editor, "Zoom", "ZoomEnabled")
		addBind(editor, "Zoom Key", "Z", function() end)
		slider(editor, "Zoom Amount", 1, 80, "ZoomAmount")
		slider(editor, "Animation Speed", 1, 30, "ZoomAnimSpeed")

		editor = feature(section(rc, "Crosshair"), "Crosshair", "CrosshairEnabled")
		dropdown(editor, "Preset", {"Custom", "Dot", "Cross", "Star of David", "Hexagram", "Circle"}, "CrosshairPreset")
		color(editor, "Color", "CrosshairColor")
		slider(editor, "Sides", 2, 8, "CrosshairSides")
		slider(editor, "Length", 1, 30, "CrosshairLength")
		slider(editor, "Width", 1, 6, "CrosshairWidth")
		slider(editor, "Gap", 0, 20, "CrosshairGap")
		slider(editor, "Transparency", 0, 100, "CrosshairTransparency")
		onOff(editor, "Outline", "CrosshairOutline")
		color(editor, "Outline Color", "CrosshairOutlineColor")
		onOff(editor, "Spin", "CrosshairSpin")
		slider(editor, "Spin Speed", 0, 10, "CrosshairSpinSpeed")
		onOff(editor, "Rainbow", "CrosshairRainbow")
		onOff(editor, "Sussy Mode (Rotating)", "CrosshairSussy")
		color(editor, "Target Color", "CrosshairTargetColor")

		editor = feature(section(rc, "Target Panel"), "Target Stats", "TargetPanel")
		slider(editor, "Stats FOV (px)", 50, 1000, "TargetPanelFOV")
		slider(editor, "Crosshair Drop", -400, 400, "TargetPanelCrossDrop")
		onOff(editor, "Crosshair Labels", "TargetPanelLabels")
		onOff(editor, "Animate Healthbar", "TargetPanelHPAnim")
		onOff(editor, "Status Bar", "TargetPanelStatus")
		onOff(editor, "Target Status (Vis/Manip/Hidden)", "TargetPanelVis")
		onOff(editor, "Target Indicator", "TargetIndicator")
		color(editor, "Indicator Color", "TargetIndicatorColor")
		slider(editor, "Indicator Size", 10, 40, "TargetIndicatorSize")
		onOff(editor, "Target Line", "TargetLine")
		color(editor, "Target Line Color", "TargetLineColor")
		dropdown(editor, "Target Line Origin", {"Mouse", "Crosshair", "Bottom"}, "TargetLineOrigin")
		slider(editor, "Target Line Thickness", 1, 8, "TargetLineThickness")
		slider(editor, "Target Line Opacity", 1, 10, "TargetLineOpacityScale")
		onOff(editor, "Target Chams", "TargetChams")
		color(editor, "Target Chams Color", "TargetChamsColor")

		editor = feature(section(rc, "Terrain"), "Hide Grass", "HideGrass")
		toggleBind(editor, "Hide Grass", "HideGrass")

		editor = feature(section(lc, "Chat"), "Trash Talk", "TrashTalk")
		dropdown(editor, "Trash Talk Type", {"Casual", "Passive", "Backtrack", "Exploit"}, "TrashTalkType")
		onOff(editor, "Send on Kill", "TrashTalkOnKill")
		addBind(editor, "Trash Talk Key", "V", function()
			if Runtime.TrashTalk then Runtime.TrashTalk.Talk() end
		end)
		toggleBind(editor, "Trash Talk", "TrashTalk")

		editor = feature(section(lc, "Stats Panel"), "Stats Panel", "StatsPanel")
		dropdown(editor, "Stats Mode", {"Session", "All Time"}, "StatsMode")
		dropdown(editor, "Stats Fields", {"K/D", "Kills", "Deaths", "Kills + Deaths"}, "StatsField")
		slider(editor, "Panel X (-1 = top center)", -1, 2000, "StatsPanelX")
		slider(editor, "Panel Y (-1 = top)", -1, 1200, "StatsPanelY")
		slider(editor, "Text Size", 8, 24, "StatsTextSize")
		toggleBind(editor, "Stats Panel", "StatsPanel")

		editor = feature(section(lc, "Item Finder"), "Item Finder", "ItemFinder")
		local finderSection = getSection(lc, "Item Finder")
		local finderBox = finderSection and finderSection.Frame
		if finderBox then
			pcall(function()
				finderBox:CreateInput({ Name = "Item Name", Placeholder = "e.g. AK-47 ...", Default = S.ItemFinderName or "", Callback = function(a, b)
						S.ItemFinderName = tostring((type(b) == "string" and b) or (type(a) == "string" and a) or S.ItemFinderName or "")
					end })
			end)
		end
		slider(editor, "Glow Size", 1, 10, "ItemFinderGlow")
		toggleBind(editor, "Item Finder", "ItemFinder")

		editor = feature(section(lc, "Hide UI"), "Hide UI", "HideUI")
		dropdown(editor, "Hide Elements", {"None", "Crosshair", "HUDs", "All"}, "HideUI")
		onOff(editor, "Hide Name In Chat", "HideChatName")

		editor = feature(section(lc, "Boss Tracker"), "Boss Tracker", "BossTracker")
		onOff(editor, "Spawn Notifications", "BossNotify")
		onOff(editor, "Hide Not Spawned", "BossHideDead")
		toggleBind(editor, "Boss Tracker", "BossTracker")

		editor = feature(section(lc, "Exploits"), "Exploits", "Exploits")
		dropdown(editor, "Detonation Mode", {"All", "One"}, "MineMode")
		dropdown(editor, "UAZ Spawn Type", {"Nearest", "Farthest", "Random"}, "UAZType")
		dropdown(editor, "Trader", {"Anna", "Blaze", "Boss", "Designer", "Mihkel", "Nurse", "Seryozha"}, "TraderChoice")
		slider(editor, "Circle Radius", 5, 10, "TraderCircleRadius")
		toggleBind(editor, "Exploits", "Exploits")
		do
			local exploitSection = getSection(lc, "Exploits")
			local exploitBox = exploitSection and exploitSection.Frame
			if exploitBox then
				pcall(function()
					exploitBox:CreateButtonRow({ Buttons = {
						{ Name = "Teleport Vehicle", Callback = function() ExploitActions.TeleportNearestVehicle() end },
						{ Name = "Explode Landmines", Callback = function() ExploitActions.ExplodeLandmines() end },
						{ Name = "Spawn UAZ", Callback = function() ExploitActions.SpawnUAZ() end },
					} })
					exploitBox:CreateButtonRow({ Buttons = {
						{ Name = "Teleport Trader", Callback = function() ExploitActions.TeleportSelectedTrader() end },
						{ Name = "Teleport All", Style = "Primary", Callback = function() ExploitActions.TeleportAllTraders() end },
					} })
				end)
			else
				recordFail("Exploits", "section missing")
			end
		end

		editor = feature(section(lc, "World Extras"), "Purple Sky", "PurpleSky")
		color(editor, "Purple Color", "PurpleColor")
		onOff(editor, "Time Changer", "TimeOn")
		slider(editor, "Time (0-24)", 0, 24, "TimeValue")
		onOff(editor, "Ambient Changer", "AmbientOn")
		color(editor, "Ambient Color 1", "AmbientColor1")
		color(editor, "Ambient Color 2", "AmbientColor2")
		onOff(editor, "No Screen Effects", "NoScreenEffects")
		onOff(editor, "No Clouds", "NoClouds")
		onOff(editor, "No Trees", "NoTrees")
		onOff(editor, "No Foliage", "NoFoliage")
		onOff(editor, "No Leaves", "NoLeaves")
		onOff(editor, "Mute Breathing", "MuteBreathing")
		onOff(editor, "Extreme Potato Mode", "ExtremePotato")
		toggleBind(editor, "Purple Sky", "PurpleSky")

		editor = feature(section(rc, "Atmosphere & Effects"), "Custom Fog", "CustomFogOn")
		slider(editor, "Fog Start", 0, 1000, "FogStartM")
		slider(editor, "Fog End", 100, 100000, "FogEndM")
		onOff(editor, "Atmosphere Controls", "AtmoOn")
		slider(editor, "Atmosphere Density", 0, 100, "AtmoDensity")
		slider(editor, "Atmosphere Haze", 0, 100, "AtmoHaze")
		slider(editor, "Atmosphere Glare", 0, 100, "AtmoGlare")
		slider(editor, "Atmosphere Offset", -100, 100, "AtmoOffset")
		color(editor, "Atmosphere Color", "AtmoColor")
		color(editor, "Atmosphere Decay", "AtmoDecay")
		onOff(editor, "Bloom", "BloomOn")
		slider(editor, "Bloom Intensity", 0, 100, "BloomIntensity")
		slider(editor, "Bloom Size", 0, 24, "BloomSize")
		slider(editor, "Bloom Threshold", 0, 200, "BloomThreshold")
		onOff(editor, "Color Grading", "ColorGradeOn")
		color(editor, "Color Tint", "ColorGradeTint")
		slider(editor, "Saturation", -100, 100, "ColorGradeSaturation")
		slider(editor, "Contrast", -100, 100, "ColorGradeContrast")
		onOff(editor, "Terrain Material Color", "TerrainColorOn")
		dropdown(editor, "Terrain Material", {"Grass", "Sand", "Rock", "Slate", "Asphalt", "Snow", "Limestone", "Basalt"}, "TerrainMaterial")
		color(editor, "Terrain Color", "TerrainMaterialColor")
		toggleBind(editor, "Custom Fog", "CustomFogOn")

		editor = feature(section(rc, "Performance"), "Low PC", "LowPC")
		toggleBind(editor, "Low PC", "LowPC")
		slider(editor, "FPS Cap", 0, 240, "FPSCap")

		editor = feature(section(rc, "Mod Detector"), "Mod Detector", "ModDetector")
		editor = feature(section(rc, "Extra Features"), "Show Keybinds", "ShowKeybinds")
		editor = feature(section(rc, "Extra Features"), "Cheater Detector", "CheaterDetector")
		editor = feature(section(rc, "Extra Features"), "Join Logs", "JoinLogs")
		editor = feature(section(rc, "Extra Features"), "Leave Logs", "LeaveLogs")
	end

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
		for index, value in pairs(Colors) do
			if type(value) == "table" and value.R then
				color(interfaceSection, tostring(index), index)
			end
		end
		feature(interfaceSection, "UI Animations", "UIAnimations")
		local serverRecord = getSection(lc, "Server")
		local serverBox = serverRecord and serverRecord.Frame
		if serverBox then
			local function clip(text, label)
				if type(setclipboard) == "function" then
					pcall(setclipboard, tostring(text))
					notify("Copied " .. label, 3)
				else
					notify("setclipboard unavailable", 3)
				end
			end
			pcall(function()
				serverBox:CreateButtonRow({ Buttons = {
					{ Name = "Copy JobId", Callback = function() clip(game.JobId, "JobId") end },
					{ Name = "Copy PlaceId", Callback = function() clip(game.PlaceId, "PlaceId") end },
				} })
				serverBox:CreateButtonRow({ Buttons = {
					{ Name = "Copy join script", Callback = function()
						clip(string.format('game:GetService("TeleportService"):TeleportToPlaceInstance(%d,"%s",game:GetService("Players").LocalPlayer)', game.PlaceId, tostring(game.JobId)), "join script")
					end },
					{ Name = "Rejoin", Callback = function()
						task.defer(function()
							pcall(function() game:GetService("TeleportService"):Teleport(game.PlaceId, LocalPlayer) end)
						end)
					end },
				} })
				serverBox:CreateButtonRow({ Buttons = {
					{ Name = "Server hop", Style = "Primary", Callback = function()
						task.spawn(function()
							local ok, body = pcall(function() return game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100") end)
							if not ok then notify("Server list request failed", 4) return end
							local okd, dec = pcall(function() return HttpService:JSONDecode(body) end)
							if not okd or type(dec) ~= "table" or type(dec.data) ~= "table" then notify("Bad server list", 4) return end
							local pool = {}
							for _, srv in ipairs(dec.data) do
								if type(srv) == "table" and srv.id ~= game.JobId and type(srv.playing) == "number" and type(srv.maxPlayers) == "number" and srv.playing < srv.maxPlayers then
									pool[#pool + 1] = srv.id
								end
							end
							if #pool == 0 then notify("No other server available", 4) return end
							notify("Hopping...", 3)
							pcall(function() game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, pool[math.random(1, #pool)], LocalPlayer) end)
						end)
					end },
				} })
			end)
		else
			recordFail("Server panel", "no groupbox")
		end

		local configsRecord = getSection(lc, "Configs")
		local savedRecord = getSection(rc, "Saved Configs")
		local configsBox = configsRecord and configsRecord.Frame
		local savedBox = savedRecord and savedRecord.Frame

		local nameInput = nil
		local statusLabel = nil
		local selectDropdown = nil
		local selectedName = nil
		local loadedConfig = nil

		local function cleanName(value)
			return string.sub(string.gsub(tostring(value or ""), "[^%w%-_]", "_"), 1, 24)
		end

		local function refreshSaved()
			local files = Runtime.Config.List()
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
				nameInput = configsBox:CreateInput({ Name = "Config Name", Placeholder = "enter config name...", Default = "", Callback = function() end })
			end)
			pcall(function()
				configsBox:CreateButtonRow({ Buttons = {
					{ Name = "Save", Style = "Primary", Callback = function()
						local name = typedName()
						if name ~= "" then Runtime.Config.Save(name); loadedConfig = name; refreshSaved() end
					end },
					{ Name = "Load", Callback = function()
						local name = actionName()
						if name ~= "" then Runtime.Config.Load(name); loadedConfig = name; refreshSaved() end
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
						if selectedName then Runtime.Config.Load(selectedName); loadedConfig = selectedName; refreshSaved() end
					end },
					{ Name = "Delete", Style = "Danger", Callback = function()
						if selectedName then
							Runtime.Config.Delete(selectedName)
							if loadedConfig == selectedName then loadedConfig = nil end
							refreshSaved()
						end
					end },
				} })
			end)
		else
			recordFail("Saved Configs panel", "no groupbox")
		end

		refreshSaved()
		Runtime.SettingHandlers.ConfigRefresh = refreshSaved

		if savedBox then
			pcall(function()
				savedBox:CreateButton({ Name = "UNLOAD", Style = "Danger", Callback = function()
					task.defer(Runtime.UnloadAll)
				end })
			end)
		end
	end

	Runtime.DefaultState = {}
	for key, value in pairs(S) do Runtime.DefaultState[key] = value end
end

-- Settings tab (ported from the QWERTY BURMALDA loader): menu behavior,
-- theme manager and the built-in Config manager.
do
  pcall(function()
    local settingsTab = TABS["SETTINGS"]
    if not settingsTab then
      local okTab, tab = pcall(function() return Window:CreateTab({ Name = "Settings", Icon = "settings" }) end)
      settingsTab = (okTab and tab) or nil
    end
    if settingsTab then
      local menuGroup = settingsTab:AddLeftGroupbox({ Name = "Menu", Icon = "monitor" })
      menuGroup:CreateKeybind({ Name = "Toggle UI", CurrentKeybind = "RightShift", Flag = "ToggleUIKey",
        Callback = function() end,
        OnChanged = function(key) pcall(function() Window:SetKeybind(key) end) end })
      menuGroup:CreateDropdown({ Name = "Toggle button", Options = { "Mobile only", "Mobile & PC" },
        CurrentOption = "Mobile only", AllowNone = false, Flag = "ToggleButtonPlatform",
        Callback = function(option)
          local choice = type(option) == "table" and option[1] or option
          pcall(function() Window:SetToggleButtonPlatform(choice == "Mobile & PC" and "Both" or "Mobile") end)
        end })
      pcall(function() menuGroup:CreateMinimizeOnStart({ Name = "Minimize UI on Start" }) end)
      menuGroup:CreateButton({ Name = "Unload UI", Icon = "power",
        Callback = function()
          pcall(function()
            Library:Confirm({ Title = "Unload?", ConfirmText = "Unload",
              Callback = function() Window:Destroy() end })
          end)
        end })
      pcall(function() settingsTab:CreateConfigManager({ Name = "Configs", Side = "Left" }) end)
      pcall(function() settingsTab:CreateThemeManager({ Name = "Themes", Side = "Right" }) end)
    end
  end)
  pcall(function() Window:LoadAutoload() end)
end

pcall(reportMenuFailures)

end)
