
local runService, userInputService, players, collectionService, replicatedStorage, lighting,
  virtualUser, httpService, statsService, localPlayer, currentCamera, v1, v3, v4, v5, v6, v8,
  v9, v12, colors, burmaldaFust, qwertyHUBWindow, ok6, result5, v16, v17, list3, list4, v29,
  v30, v31, v32, v33, circle, line, circle2, line2, aim, silent, f29, esp, world, scanner,
  movement, f49, freeCam, thirdPerson, v156, v159, v169, v176, combatTab, visualsTab, worldTab,
  miscTab, playerESPAddLeftGroupbox

do
  runService = game:GetService("RunService")
  userInputService = game:GetService("UserInputService")
  players = game:GetService("Players")
  collectionService = game:GetService("CollectionService")
  replicatedStorage = game:GetService("ReplicatedStorage")
  local tweenService = game:GetService("TweenService")
  lighting = game:GetService("Lighting")
  virtualUser = game:GetService("VirtualUser")
  httpService = game:GetService("HttpService")
  statsService = game:GetService("Stats")

  if not game:IsLoaded() then
    game.Loaded:Wait()
  end

  localPlayer = players.LocalPlayer
end

do
  currentCamera = workspace.CurrentCamera

  v1 = {
    Id = getgenv and getgenv().BurmaldaSessionId or _G.BurmaldaSessionId,
    WorkerURL = getgenv and getgenv().BurmaldaWorkerURL or _G.BurmaldaWorkerURL,
    Key = getgenv and getgenv().BurmaldaKey or _G.BurmaldaKey,
    UserId = tostring(localPlayer.UserId),
    ScriptId = getgenv and getgenv().BurmaldaScriptId or _G.BurmaldaScriptId or "fust",
    Killed = false,
  }

  if not v1.Id and v1.WorkerURL and v1.Key then
    task.spawn(function()
      local ok, result = pcall(function()
        return game:HttpGet(v1.WorkerURL .. "/validate?key=" .. httpService:UrlEncode(v1.Key)
          .. "&userid=" .. v1.UserId .. "&script=" .. v1.ScriptId)
      end)

      if ok and result then
        local ok2, result2 = pcall(function() return httpService:JSONDecode(result) end)

        if ok2 and result2 and result2.ok then
          v1.Id = result2.sessionId
        end
      end
    end)
  end

  local v2 = getfenv
  v3 = getrawmetatable
  v4 = hookmetamethod
  v5 = newcclosure
  v6 = checkcaller
  local v7 = identifyexecutor
  v8 = getnamecallmethod
  v9 = setreadonly
  local g = _G

  if type(getgenv) == "function" then
    local ok3, genv = pcall(getgenv)

    if ok3 and type(genv) == "table" then
      g = genv
    end
  end

  if type(g) ~= "table" then
    g = {}
  end

  local v10 = v2(1)

  local list = {
    "getgenv", "getrenv", "getsenv", "getgc", "getreg", "hookfunction", "hookmetamethod",
    "unhookfunction", "newcclosure", "newlclosure", "checkcaller", "isexecutorclosure",
    "getrawmetatable", "setrawmetatable", "getconnections", "getscripthash", "identifyexecutor",
    "getexecutorname", "loadfile", "savefile", "appendfile", "writefile", "readfile",
    "restorefunction", "getupvalue", "setupvalue", "getconstant", "getconstants", "setconstant",
    "getstack", "setstack", "getnamecallmethod", "setnamecallmethod", "fireclickdetector",
    "firesignal", "queue_on_teleport", "setclipboard", "getthreadidentity", "setthreadidentity",
    "getupvalues", "getprotos", "getproto", "getinstances", "getnilinstances",
    "getloadedmodules", "getmodules", "getscripts", "getrunningscripts", "getscriptclosure",
    "getscriptfunction", "getscriptenv", "getcallingscript", "getcaller", "getfunctionhash",
    "getfunctionclosure", "getfunctionenv", "replaceclosure", "clonefunction", "setreadonly",
    "isreadonly", "makereadonly", "makewriteable", "firetouchinterest", "firetouchtransmitter",
    "fireproximityprompt", "setfpscap", "getfpscap", "setfflag", "getfflag", "getfflags",
    "setfflags", "getcustomasset", "getcustomassetasync", "gethui", "getgui", "getcoregui",
    "protectgui", "unprotectgui", "isprotectedgui", "getidentity", "setidentity",
    "getscriptbytecode", "dumpstring", "getcallbackvalue", "getproperties", "setproperties",
    "getattributes", "setattributes", "getconnection", "getsignal", "getsignalarguments",
    "setsignalarguments", "getboundaction", "getboundactions", "setboundaction",
  }

  local v11 = "unknown"

  if type(v7) == "function" then
    local ok4, result3 = pcall(v7)

    if ok4 and result3 then
      v11 = tostring(result3)
    end
  end

  if string.find(string.lower(v11), "xeno", 1, true) then
    return
  end

  for _, value in ipairs(list) do
    pcall(function()
      if rawget(v10, value) then
        rawset(v10, value, nil)
      end
    end)
  end

  v12 = {
    Aimbot = false,
    AimFOV = 160,
    AimRange = 1500,
    AimSmoothing = 8,
    AimPart = "Head",
    AimPriority = "Crosshair",
    AimKey = "Always",
    AimTeamCheck = true,
    AimWallCheck = true,
    AimNPC = false,
    AimHeli = false,
    AimPlayersFirst = true,
    AimPrediction = false,
    AimLead = 1,
    FOVCircle = true,
    TargetLine = false,
    SilentAimEnabled = false,
    SilentAimFOV = 200,
    SilentAimRange = 1500,
    SilentAimLead = 1,
    SilentAimPart = "Head",
    SilentAimKey = "Always",
    SilentAimTeamCheck = true,
    SilentAimWallCheck = false,
    SilentAimNPC = false,
    SilentAimHeli = false,
    SilentAimPrediction = false,
    SilentAimFOVCircle = true,
    SilentAimTargetLine = false,
    Triggerbot = false,
    TriggerRadius = 6,
    TriggerReaction = 80,
    TriggerDelay = 60,
    TriggerKey = "Always",
    TriggerTeamCheck = true,
    TriggerWallCheck = true,
    TriggerNPC = false,
    WeaponPatches = false,
    WeaponFireRate = false,
    FireInterval = 90,
    WeaponClean = false,
    NoSpread = false,
    AutoCross = false,
    NoRecoil = false,
    NoCameraShake = false,
    PlayerESP = false,
    PlayerBox = true,
    PlayerNames = true,
    PlayerDistance = true,
    PlayerHealth = true,
    PlayerHeldItem = true,
    PlayerTeamCheck = true,
    PlayerShowTeammates = false,
    PlayerTracers = false,
    PlayerChams = false,
    PlayerCorners = false,
    TracerOrigin = "Bottom",
    PlayerRange = 1500,
    PlayerTextSize = 13,
    ThirdPerson = false,
    ThirdPersonDistance = 12,
    ThirdPersonMinZoom = 0.5,
    CameraFOV = 70,
    FOVEnabled = false,
    PlayerESPColor = Color3.fromRGB(255, 60, 60),
    PlayerSkeletonColor = Color3.fromRGB(255, 60, 60),
    PlayerSkeleton = false,
    PlayerSkeletonThickness = 1,
    BoxColor = Color3.fromRGB(255, 40, 40),
    BoxThickness = 1,
    BoxFill = false,
    BoxFillTransparency = 0.85,
    TracerColor = Color3.fromRGB(255, 40, 40),
    TracerThickness = 1,
    CornersColor = Color3.fromRGB(255, 40, 40),
    CornersThickness = 1,
    HealthBarColorMode = "Dynamic",
    HealthBarColor = Color3.fromRGB(255, 40, 40),
    HealthBarWidth = 3,
    NameColor = Color3.fromRGB(255, 255, 255),
    InfoColor = Color3.fromRGB(255, 255, 255),
    WeaponColor = Color3.fromRGB(255, 200, 120),
    NPCESP = false,
    NPCHeli = true,
    NPCBox = false,
    NPCNames = true,
    NPCDistance = true,
    NPCHealth = false,
    NPCRange = 500,
    NPCTextSize = 13,
    SleepersESP = false,
    SleepersRange = 500,
    SleepersNames = true,
    SleepersDistance = true,
    LootESP = false,
    LootBarrels = true,
    LootCrates = true,
    LootMilitary = true,
    LootElite = true,
    LootDistance = true,
    LootRange = 400,
    LootContents = false,
    BaseESP = false,
    BaseBoxes = true,
    BaseCupboard = true,
    BaseLocker = true,
    BaseSleepingBag = true,
    BaseTraps = true,
    BaseDistance = true,
    BaseRange = 175,
    DropsESP = false,
    BodyBags = true,
    DroppedItems = true,
    DropsDistance = false,
    DropsRange = 400,
    NodesESP = false,
    NodeStone = true,
    NodeSulfur = true,
    NodeMetal = true,
    NodesDistance = true,
    NodesRange = 500,
    PickupsESP = false,
    PickupOres = true,
    PickupWood = true,
    PickupPlants = true,
    PickupsDistance = false,
    PickupsRange = 200,
    VehiclesESP = false,
    VehicleATV = true,
    VehicleBoats = true,
    VehicleHelis = true,
    VehiclesDistance = true,
    VehiclesRange = 1000,
    WorldTextSize = 13,
    Speed = false,
    SpeedValue = 24,
    HighJump = false,
    JumpHeight = 50,
    Noclip = false,
    Fly = false,
    FlySpeed = 50,
    FallDamage = false,
    AntiAim = false,
    FreeCam = false,
    FreeCamSpeed = 50,
    InfiniteJump = false,
    NoJumpCooldown = false,
    AutoRespawn = false,
    AntiAFK = true,
    AntiCheatMode = true,
    HUD = true,
    AdminCheck = false,
    UIAnimations = true,
    FullBright = false,
    RemoveFog = false,
    HideGrass = false,
    GunChams = false,
    GunChamsColor = Color3.fromRGB(255, 100, 100),
    GunChamsTransparency = 0,
    EnemyScanner = true,
    EnemyScannerRange = 600,
    AutoFarm = false,
    AutoFarmMode = "Ore",
    AutoFarmRange = 60,
    InstantProximityPrompt = false,
    WalkOnWater = false,
    AutoLoot = false,
    AutoLootRange = 25,
    AutoTool = false,
    AutoBandage = false,
    AutoDrink = false,
    SpamKillLog = false,
    NoClipCamera = false,
    ThirdPersonLock = false,
    FastPlace = false,
    NoHUD = false,
    ChatSpy = false,
    Radar = false,
    RadarRange = 500,
    OffscreenArrows = false,
    OffscreenArrowsColor = Color3.fromRGB(90, 175, 255),
    OffscreenArrowsSize = 4,
    EnemyScannerOnlyArmed = true,
    FOVCircleColor = Color3.fromRGB(90, 175, 255),
    FOVCircleThickness = 1,
    Crosshair = false,
    CrosshairSize = 6,
    CrosshairColor = Color3.fromRGB(255, 255, 255),
    HitMarker = false,
    WorldTextColor = Color3.fromRGB(255, 190, 80),
    SprintSpeed = 24,
    WalkSpeed = 16,
    FlyVerticalSpeed = 50,
    NoclipTransparency = 0.5,
    ShowFPS = true,
    ShowPing = true,
    ShowSpeed = true,
    AutoRejoin = false,
    RejoinDelay = 5,
    AutoSell = false,
    SellDelay = 1,
    AutoCollect = false,
    CollectRange = 25,
    AutoEquipBest = false,
    AutoOpenCrates = false,
    CrateRange = 20,
    AntiFling = false,
    AntiVoid = false,
    AutoHeal = false,
    HealThreshold = 50,
    AutoEat = false,
    EatThreshold = 50,
    AutoWater = false,
    WaterThreshold = 50,
    AutoBandageThreshold = 50,
    AutoRepair = false,
    RepairRange = 20,
    AutoPlace = false,
    PlaceDelay = 0.1,
    SpamChat = false,
    SpamMessage = "QWERTY HUB AI SLOP",
    SpamDelay = 1,
  }

  _G.QWERTY_STATE = v12

  colors = {
    Accent = Color3.fromRGB(255, 255, 255),
    FOV = Color3.fromRGB(90, 175, 255),
    TargetLine = Color3.fromRGB(255, 90, 90),
    Player = Color3.fromRGB(255, 60, 60),
    PlayerText = Color3.fromRGB(240, 240, 240),
    NPC = Color3.fromRGB(255, 105, 95),
    Heli = Color3.fromRGB(255, 145, 80),
    Loot = Color3.fromRGB(255, 190, 80),
    Base = Color3.fromRGB(80, 210, 255),
    Drops = Color3.fromRGB(220, 160, 255),
    Nodes = Color3.fromRGB(230, 230, 190),
    Pickups = Color3.fromRGB(120, 230, 140),
    Vehicles = Color3.fromRGB(255, 145, 80),
  }

  burmaldaFust = {
    Unloaded = false,
    Cleanup = {},
    Drawings = {},
    BindApis = {},
    ConfigControls = {},
    FeatureHandlers = {},
    SettingHandlers = {},
    Diagnostics = {},
    MenuOpen = true,
  }

  g.BurmaldaFust = burmaldaFust
end

burmaldaFust.State = v12
burmaldaFust.Colors = colors

local function f1(p1)
  table.insert(burmaldaFust.Cleanup, p1)
end

burmaldaFust.AddCleanup = f1

local function f2(p2)
  table.insert(burmaldaFust.Drawings, p2)
  return p2
end

local new = Drawing and Drawing.new or nil

local function f3(p3)
  if new then
    local ok5, result4 = pcall(new, p3)

    if ok5 and result4 then
      return f2(result4)
    end
  end

  return nil
end

do
  burmaldaFust.NewDrawing = f3

  ok6, result5 = pcall(function()
    local httpGet = game:HttpGet("https://raw.githubusercontent.com/qwerty-hub-script/qwerty-hub-menu/refs/heads/main/menu.lua?cb="
      .. tostring(os.time()))

    if httpGet:sub(1, 3) == "404" then
      error("URL 404: " .. httpGet:sub(1, 100), 0)
    end

    local v13, v14 = loadstring(httpGet)

    if type(v13) ~= "function" then
      error("compile: " .. tostring(v14), 0)
    end

    local v15 = v13()

    if type(v15) ~= "table" then
      error("no table", 0)
    end

    return v15
  end)

  if not ok6 then
    error("UI library: " .. tostring(result5), 0)
  end

  result5:SetDefaultTheme("Rose")

  qwertyHUBWindow = result5:CreateWindow({
    Name = "QWERTY HUB CRACK", 
    LoadingSubtitle = "v3.0",
    ToggleUIKeybind = "RightControl",
    ConfigurationSaving = { Enabled = true, FolderName = "QWERTYHub", FileName = "default" },
    ToggleButton = { Platform = "Mobile" },
    Home = {
      Title = "Welcome to QWERTY HUB!",
      Tier = "v3.0",
      Discord = "https://discord.gg/BrVFDv7est",
      Stats = { "Players", "Session", "FPS", "Ping" },
    },
  })

  v16 = {}

  v17 = {
    NPCs = {},
    Heli = nil,
    Scanning = false,
    ScanList = {},
    ScanIndex = 1,
    Working = {},
    NextScan = 0,
  }

  local v18 = { Ids = {}, Folder = nil, Next = 0 }

  function v16.Character()
    return localPlayer and localPlayer.Character or nil
  end

  function v16.Root(p4)
    local instance = p4 or v16.Character()

    if not instance then
      return nil
    end

    return instance:FindFirstChild("HumanoidRootPart") or instance:FindFirstChild("Torso")
      or instance:FindFirstChild("UpperTorso")
  end

  function v16.Humanoid(p5)
    local instance2 = p5 or v16.Character()
    return instance2 and instance2:FindFirstChildOfClass("Humanoid") or nil
  end

  local function f4()
    local npcs = workspace:FindFirstChild("Npcs")

    if npcs then
      return npcs
    end

    for _, value2 in ipairs(workspace:GetChildren()) do
      if string.find(string.lower(value2.Name), "npc", 1, true) then
        return value2
      end
    end

    return nil
  end

  function v16.FindPart(instance3, list2)
    if not instance3 then
      return nil
    end

    if instance3:IsA("BasePart") then
      return instance3
    end

    if list2 then
      for _, value3 in ipairs(list2) do
        local findFirstChild = instance3:FindFirstChild(value3)

        if findFirstChild and findFirstChild:IsA("BasePart") then
          return findFirstChild
        end
      end
    end

    if instance3:IsA("Model") then
      local primaryPart = instance3.PrimaryPart

      if primaryPart and primaryPart:IsA("BasePart") then
        return primaryPart
      end
    end

    for _, value4 in ipairs(instance3:GetChildren()) do
      if value4:IsA("BasePart") then
        return value4
      end
    end

    for _, value5 in ipairs(instance3:GetDescendants()) do
      if value5:IsA("BasePart") then
        return value5
      end
    end

    return nil
  end

  function v16.Project(p6)
    if not currentCamera or not p6 then
      return nil
    end

    local ok7, viewportPoint, v19 = pcall(currentCamera.WorldToViewportPoint, currentCamera, p6)

    if not ok7 or not viewportPoint then
      return nil
    end

    local v20 = viewportPoint.Z > 0 and (v19 == nil or v19 == true)
    return viewportPoint.X, viewportPoint.Y, viewportPoint.Z, v20
  end

  function v16.ToolName(p7)
    local instance4 = p7 or v16.Character()

    local tool = instance4
    tool = instance4 and instance4:FindFirstChildOfClass("Tool")

    return tool and tool.Name or ""
  end

  local function f5()
    v18.Next = os.clock() + 1
    table.clear(v18.Ids)
    v18.Folder = nil

    local fustTeamTags = currentCamera and currentCamera:FindFirstChild("FustTeamTags")
      or workspace:FindFirstChild("FustTeamTags")

    v18.Folder = fustTeamTags

    if not fustTeamTags then
      return
    end

    for _, value6 in ipairs(fustTeamTags:GetChildren()) do
      local name = value6.Name

      if string.sub(name, 1, 3) == "Tag" then
        local v21 = tonumber(string.sub(name, 4))

        if v21 then
          v18.Ids[v21] = true
        end
      end
    end
  end

  function v16.IsTeammate(p8)
    if not p8 then
      return false
    end

    if p8 == localPlayer then
      return true
    end

    if os.clock() >= v18.Next then
      f5()
    end

    local userId = p8.UserId

    if v18.Folder then
      return userId ~= nil and v18.Ids[userId] == true
    end

    if p8.Neutral or localPlayer.Neutral then
      return false
    end

    return p8.Team ~= nil and p8.Team == localPlayer.Team
  end

  function v16.WallClear(p9, p10)
    if not currentCamera then
      return false
    end

    local position = currentCamera.CFrame.Position
    local v22 = p9 - position

    if v22.Magnitude <= 0.01 then
      return true
    end

    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude
    raycastParams.FilterDescendantsInstances = { v16.Character() }
    raycastParams.IgnoreWater = true

    local ok8, result6 = pcall(workspace.Raycast, workspace, position, v22, raycastParams)

    if not ok8 then
      return true
    end

    if not result6 or not result6.Instance then
      return true
    end

    if p10 and result6.Instance:IsDescendantOf(p10) then
      return true
    end

    return false
  end

  local function f6(instance5)
    local humanoid = v16.Humanoid(instance5)

    if not humanoid then
      return nil
    end

    local v23 = v16.Root(instance5)

    if not v23 then
      return nil
    end

    return {
      Kind = "NPC",
      Model = instance5,
      Humanoid = humanoid,
      Root = v23,
      Head = instance5:FindFirstChild("Head") or v23,
      Name = instance5.Name,
    }
  end

  local function f7()
    local fustPatrolHeli = workspace:FindFirstChild("FustPatrolHeli")

    if not fustPatrolHeli then
      return nil
    end

    local patrolHeliModel = fustPatrolHeli:FindFirstChild("PatrolHeliModel")
      or fustPatrolHeli:FindFirstChild("PatrolHeli")

    if not patrolHeliModel or not patrolHeliModel:IsA("Model") then
      patrolHeliModel = nil

      for _, value7 in ipairs(fustPatrolHeli:GetDescendants()) do
        if value7:IsA("Model") then
          patrolHeliModel = value7
          break
        end
      end
    end

    if not patrolHeliModel then
      return nil
    end

    local v24 = v16.FindPart(patrolHeliModel, {
      "Engine", "Body", "Fuselage", "MainRotor", "Frame",
    })

    if not v24 then
      return nil
    end

    return {
      Kind = "Heli",
      Model = patrolHeliModel,
      Root = v24,
      Head = v24,
      Name = "Patrol Helicopter",
      Health = 5000,
      MaxHealth = 5000,
    }
  end

  function v17.Update()
    local npcesp = v12.NPCESP or v12.AimNPC or v12.TriggerNPC or v12.SilentAimNPC
      or v12.EnemyScanner or v12.AutoLoot

    local npcHeli = v12.NPCESP and v12.NPCHeli or v12.AimHeli or v12.SilentAimHeli

    if not npcesp and not npcHeli then
      if #v17.NPCs > 0 or v17.Heli then
        v17.NPCs = {}
        v17.Heli = nil
      end

      v17.Scanning = false
      return
    end

    local now = os.clock()

    if now >= v17.NextScan and not v17.Scanning then
      v17.NextScan = now + 0.5
      v17.Heli = npcHeli and f7() or nil

      if npcesp then
        local instance6 = f4()

        v17.ScanList = instance6 and instance6:GetChildren() or {}
        v17.ScanIndex = 1
        v17.Working = {}
        v17.Scanning = true
      else
        v17.NPCs = {}
      end
    end

    if not v17.Scanning then
      return
    end

    local v25 = 16
    local scanList = v17.ScanList

    while v25 > 0 and v17.ScanIndex <= #scanList do
      local v26 = scanList[v17.ScanIndex]
      v17.ScanIndex = v17.ScanIndex + 1
      v25 = v25 - 1
      local v27 = f6(v26)

      if v27 then
        table.insert(v17.Working, v27)
      end
    end

    if v17.ScanIndex > #scanList then
      v17.NPCs = v17.Working
      v17.Scanning = false
      v17.ScanList = {}
      v17.Working = {}
    end
  end
end

local v28 = {
  Head = { "Head" },
  Body = { "UpperTorso", "Torso", "LowerTorso", "HumanoidRootPart" },
  Root = { "HumanoidRootPart", "Torso", "UpperTorso" },
  Closest = {
    "Head", "UpperTorso", "Torso", "LowerTorso", "HumanoidRootPart", "LeftUpperArm",
    "LeftLowerArm", "LeftHand", "RightUpperArm", "RightLowerArm", "RightHand", "LeftUpperLeg",
    "LeftLowerLeg", "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot",
  },
}

list3 = {
  { "lr sniper", 2600, 24 }, { "bolt action", 2200, 30 }, { "l96", 2600, 24 },
  { "semi-automatic rifle", 1425, 8 }, { "semi auto rifle", 1425, 8 },
  { "assault rifle", 1350, 8 }, { "scar", 1450, 8 }, { "m249", 1400, 8 },
  { "drum smg", 880, 8 }, { "tactical smg", 950, 8 }, { "custom smg", 900, 8 },
  { "dino hunt smg", 900, 8 }, { "hunt smg", 900, 8 }, { "lever carbine", 1250, 8 },
  { "double barrel", 520, 15 }, { "pump shotgun", 560, 15 }, { "pipe shotgun", 560, 15 },
  { "revolver", 950, 8 }, { "service pistol", 950, 8 }, { "semi-auto pistol", 900, 8 },
  { "semi auto pistol", 900, 8 }, { "shotgun", 560, 15 }, { "smg", 900, 8 },
  { "sniper", 2600, 24 }, { "carbine", 1250, 8 }, { "machine gun", 1400, 8 },
  { "rifle", 1425, 8 }, { "pistol", 900, 8 }, { "rocket launcher", 80, 8 },
}

list4 = {
  { "crossbow", 320, 0, 28 }, { "compound", 120, 170, 40 }, { "hunting", 95, 125, 50 },
  { "bow", 95, 125, 50 },
}

v29 = {}
v30 = {}
v31 = {}
v32 = {}
v33 = {}
circle = f3("Circle")

if circle then
  circle.NumSides = 48
  circle.Thickness = 1
  circle.Filled = false
  circle.Transparency = 1
end

line = f3("Line")

if line then
  line.Thickness = 1
  line.Transparency = 1
end

circle2 = f3("Circle")

if circle2 then
  circle2.NumSides = 48
  circle2.Thickness = 1
  circle2.Filled = false
  circle2.Transparency = 1
end

line2 = f3("Line")

if line2 then
  line2.Thickness = 1
  line2.Transparency = 1
end

local function f8(instance7, root, humanoid2, p11, kind, name2, p12, p13, health)
  if not instance7 or not root or not currentCamera then
    return
  end

  if humanoid2 and humanoid2.Health <= 0 then
    return
  end

  if p11 and p12.TeamCheck and v16.IsTeammate(p11) then
    return
  end

  local position2 = currentCamera.CFrame.Position
  local v34 = kind == "Heli" and { root }

  local head = v34
  head = v34 or v28[p12.PartMode] or v28.Head

  local v35
  local screenX
  local v36
  local position3
  local screenY
  local part

  for _, value8 in ipairs(head) do
    local findFirstChild2 = value8

    if type(value8) == "string" then
      findFirstChild2 = instance7:FindFirstChild(value8)
    end

    if findFirstChild2 and findFirstChild2:IsA("BasePart") then
      local position4 = findFirstChild2.Position
      local magnitude = (position4 - position2).Magnitude

      if magnitude <= p12.Range then
        local v37 = { v16.Project(position4) }
        local v38 = v37[1]
        local v39 = v37[2]

        if v37[4] then
          local v40 = v38 - currentCamera.ViewportSize.X * 0.5
          local v41 = v39 - currentCamera.ViewportSize.Y * 0.5
          local root2 = math.sqrt(v40 * v40 + v41 * v41)

          if root2 <= p12.FOV and (not v36 or root2 < v36) then
            part = findFirstChild2
            position3 = position4
            v36 = root2
            v35 = magnitude
            screenX = v38
            screenY = v39
          end
        end
      end
    end
  end

  if not part then
    return
  end

  local health2 = humanoid2 and humanoid2.Health or health or 100
  local v42 = v36

  if p12.Priority == "Distance" then
    v42 = v35 + v36 * 0.0001
  elseif p12.Priority == "Low HP" then
    v42 = health2 + v36 * 0.0001
  end

  if p12.PlayersFirst and not p11 then
    v42 = v42 + 1000000
  end

  if v42 >= p13.Score then
    return
  end

  if p12.WallCheck and not v16.WallClear(position3, instance7) then
    return
  end

  p13.Score = v42

  p13.Target = {
    Model = instance7,
    Root = root,
    Humanoid = humanoid2,
    Player = p11,
    Kind = kind,
    Name = name2,
    Health = health2,
  }

  p13.Part = part
  p13.Position = position3
  p13.ScreenX = screenX
  p13.ScreenY = screenY
end

local function f9(p14)
  p14.Score = math.huge
  p14.Target = nil
  p14.Part = nil
  p14.Position = nil
  p14.ScreenX = nil
  p14.ScreenY = nil
end

local v43 = { Key = nil, Down = false, Time = 0 }

local function f10(key)
  if key == "Always" then
    return true
  end

  local now2 = os.clock()

  if v43.Key == key and now2 - v43.Time < 0.05 then
    return v43.Down
  end

  local down = false

  if key == "RMB" or key == "LMB" then
    local mouseButton2 = key == "RMB" and Enum.UserInputType.MouseButton2
      or Enum.UserInputType.MouseButton1

    local ok9, result7 = pcall(
      userInputService.IsMouseButtonPressed, userInputService, mouseButton2
    )

    down = ok9 and result7 == true
  else
    local v44 = Enum.KeyCode[key]

    if v44 then
      local ok10, result8 = pcall(userInputService.IsKeyDown, userInputService, v44)
      down = ok10 and result8 == true
    end
  end

  v43.Key = key
  v43.Down = down
  v43.Time = now2

  return down
end

local function getTarget(p15, p16)
  f9(p16)

  for _, value9 in ipairs(players:GetPlayers()) do
    if value9 ~= localPlayer then
      local character = value9.Character
      local v45 = v16.Humanoid(character)
      local v46 = v16.Root(character)

      if character and v45 and v46 then
        f8(character, v46, v45, value9, "Player", value9.DisplayName or value9.Name, p15, p16)
      end
    end
  end

  if p15.IncludeNPC then
    for _, value10 in ipairs(v17.NPCs) do
      f8(value10.Model, value10.Root, value10.Humanoid, nil, "NPC", value10.Name, p15, p16)
    end
  end

  if p15.IncludeHeli and v17.Heli then
    local heli = v17.Heli
    f8(heli.Model, heli.Root, nil, nil, "Heli", heli.Name, p15, p16, heli.Health)
  end

  return p16.Target and p16 or nil
end

aim = {
  CurrentTarget = nil,
  CurrentPart = nil,
  CurrentPosition = nil,
  CurrentScreen = nil,
  NamecallHookStatus = "not installed",
}

burmaldaFust.Aim = aim
local v47
local v48
local v49
local v50

do
  silent = {
    Enabled = false,
    FOV = 200,
    Range = 1500,
    Part = "Head",
    Key = "Always",
    TeamCheck = true,
    WallCheck = false,
    NPC = false,
    Heli = false,
    Prediction = false,
    Lead = 1,
    FOVCircle = true,
    TargetLine = false,
    CachedTarget = nil,
    CachedPart = nil,
    CachedPosition = nil,
    CachedTime = 0,
    LastStatus = "off",
  }

  local function f11(p17)
    if type(p17) ~= "table" then
      return false
    end

    local flag = false

    for _, value11 in ipairs({
      "shakeDur", "ShakeDur", "cameraShake", "CameraShake", "shake", "Shake",
    }) do
      if p17[value11] ~= nil then
        p17[value11] = 0
        flag = true
      end
    end

    return flag
  end

  burmaldaFust.Silent = silent

  local function f12(target, part2, lead)
    if not target or not part2 then
      return nil
    end

    local assemblyLinearVelocity = part2.AssemblyLinearVelocity

    if not assemblyLinearVelocity or assemblyLinearVelocity.Magnitude < 1 then
      return part2.Position
    end

    local position5 = currentCamera.CFrame.Position
    local magnitude2 = (part2.Position - position5).Magnitude
    return part2.Position + assemblyLinearVelocity * (magnitude2 / 900 * (lead or 1))
  end

  local function f13(p18, _, packed)
    return v47(p18, table.unpack(packed, 1, packed.n))
  end

  local function f14(map)
    local v51 = {}

    for key2, value12 in pairs(map) do
      v51[key2] = value12
    end

    return v51
  end

  local f15

  local function f16(p19)
    return f15(p19, "Swing")
  end

  function f15(instance8, p20)
    local ok11, result9 = pcall(function()
      if not instance8:IsA("RemoteEvent") and not instance8:IsA("UnreliableRemoteEvent") then
        return false
      end

      if instance8.Name ~= p20 then
        return false
      end

      local parent = instance8.Parent

      if not parent or parent.Name ~= "Remotes" then
        return false
      end

      local parent2 = parent.Parent

      if not parent2 or parent2.Name ~= "Fust" then
        return false
      end

      return parent2.Parent == replicatedStorage
    end)

    return ok11 and result9 == true
  end

  local function f17(p21)
    return f15(p21, "Shoot") or f15(p21, "Fire")
  end

  local function f18(p22)
    if type(p22) ~= "table" then
      return false
    end

    local flag2 = false

    for _, value13 in ipairs({
      "spread", "sway", "kickRoll", "adsKick", "bloom", "shakeDur", "Spread", "Sway",
      "KickRoll", "AdsKick", "Bloom", "ShakeDur", "recoil", "Recoil", "kick", "Kick",
      "cameraShake", "CameraShake",
    }) do
      if p22[value13] ~= nil then
        p22[value13] = 0
        flag2 = true
      end
    end

    return flag2
  end

  local f19

  local function f20(p23)
    local target2 = p23.target

    if typeof(target2) == "Instance" and target2:IsA("BasePart") then
      if not target2:IsDescendantOf(workspace) then
        return nil, nil
      end

      local parent3 = target2.Parent

      while parent3 and parent3 ~= workspace do
        local weakSpot = parent3:GetAttribute("WeakSpot")

        if typeof(weakSpot) == "Vector3" then
          if parent3:GetAttribute("Depleted") == true then
            return nil, nil
          end

          return weakSpot, nil
        end

        parent3 = parent3.Parent
      end
    end

    return f19()
  end

  function f19()
    local instance9 = v16.Root()

    if not instance9 or not instance9:IsA("BasePart") then
      return nil, nil
    end

    local position6 = instance9.Position
    local v52
    local v53
    local v54 = 196
    local seen = {}

    local function f21(key3)
      if not key3 or seen[key3] or not key3:IsDescendantOf(workspace) then
        return
      end

      seen[key3] = true

      if key3:GetAttribute("Depleted") == true then
        return
      end

      local weakSpot2 = key3:GetAttribute("WeakSpot")

      if typeof(weakSpot2) ~= "Vector3" then
        return
      end

      local v55 = position6 - weakSpot2
      local v56 = v55.X * v55.X + v55.Y * v55.Y + v55.Z * v55.Z

      if v56 >= v54 then
        return
      end

      v54 = v56
      v52 = weakSpot2
      v53 = v16.FindPart(key3, { "Rock", "Trunk" })
    end

    if collectionService and type(collectionService.GetTagged) == "function" then
      local ok12, tagged = pcall(collectionService.GetTagged, collectionService, "FustNode")

      if ok12 and type(tagged) == "table" then
        for _, value14 in ipairs(tagged) do
          f21(value14)
        end
      end
    end

    for _, value15 in ipairs({ "Nodes", "OreNodes" }) do
      local findFirstChild3 = workspace:FindFirstChild(value15)

      if findFirstChild3 then
        for _, value16 in ipairs(findFirstChild3:GetChildren()) do
          f21(value16)
        end
      end
    end

    return v52, v53
  end

  function silent.UpdateCache()
    silent.CachedTarget = nil
    silent.CachedPart = nil
    silent.CachedPosition = nil
    silent.LastStatus = "nofix"

    local now3 = os.clock()

    if now3 - silent.CachedTime < 0.1 and silent.CachedPosition then
      return
    end

    local target3 = getTarget({
      FOV = silent.FOV,
      Range = silent.Range,
      PartMode = silent.Part,
      Priority = "Crosshair",
      TeamCheck = silent.TeamCheck,
      WallCheck = false,
      IncludeNPC = silent.NPC,
      IncludeHeli = silent.Heli,
      PlayersFirst = true,
    }, v33)

    if target3 and target3.Position then
      local position7 = target3.Position

      if silent.Prediction and target3.Part then
        position7 = f12(target3.Target, target3.Part, silent.Lead) or position7
      end

      silent.CachedTarget = target3.Target
      silent.CachedPart = target3.Part
      silent.CachedPosition = position7
      silent.CachedTime = now3
      silent.LastStatus = "locked"
    else
      silent.CachedTarget = nil
      silent.CachedPart = nil
      silent.CachedPosition = nil
      silent.LastStatus = "searching"
    end
  end

  local function f22(map2)
    if type(map2) ~= "table" then
      return false
    end

    local cachedPosition = silent.CachedPosition

    if not cachedPosition then
      return false
    end

    local origin = map2.origin or map2.position or map2.pos or map2.Origin or map2.Position
      or map2.Pos

    local flag3 = false

    if typeof(origin) == "Vector3" then
      local unit = (cachedPosition - origin).Unit

      for _, value17 in ipairs({
        "direction", "Direction", "unit", "Unit", "dir", "Dir", "look", "Look", "aim", "Aim",
        "vector", "Vector", "heading", "Heading",
      }) do
        if map2[value17] ~= nil then
          map2[value17] = unit
          flag3 = true
        end
      end
    end

    for _, value18 in ipairs({
      "target", "Target", "hit", "Hit", "goal", "Goal", "targetPos", "TargetPos", "hitPos",
      "HitPos", "aimPos", "AimPos", "point", "Point",
    }) do
      if map2[value18] ~= nil then
        map2[value18] = cachedPosition
        flag3 = true
      end
    end

    if typeof(map2.cframe) == "CFrame" then
      map2.cframe = CFrame.new(map2.cframe.Position, cachedPosition)
      flag3 = true
    elseif typeof(map2.CFrame) == "CFrame" then
      map2.CFrame = CFrame.new(map2.CFrame.Position, cachedPosition)
      flag3 = true
    end

    if not flag3 then
      if typeof(origin) == "Vector3" then
        local unit2 = (cachedPosition - origin).Unit

        for key4, value19 in pairs(map2) do
          if typeof(value19) == "Vector3" then
            if value19 ~= origin and (value19 - origin).Magnitude < 500 then
              map2[key4] = unit2
              flag3 = true
              break
            end
          end
        end
      else
        for key5, value20 in pairs(map2) do
          if typeof(value20) == "Vector3" then
            map2[key5] = cachedPosition
            flag3 = true
            break
          end
        end
      end
    end

    return flag3
  end

  local function f23(instance10, ...)
    if v47 and burmaldaFust.Unloaded then
      return v47(instance10, ...)
    end

    local packed2 = table.pack(...)
    local v57

    if type(v8) == "function" then
      local ok13, result10 = pcall(v8)

      if ok13 then
        v57 = result10
      end
    end

    if not v47 then
      return nil
    end

    if v12.InstantBowDebug then
      local v58 = { pcall(function() return instance10 and instance10.Name or "?" end) }
      local v59 = { pcall(function() return instance10 and instance10.ClassName or "?" end) }
      print("[NAMECALL]", tostring(v57), tostring(v58[2]), tostring(v59[2]))
    end

    if v12.AntiCheatMode then
      return f13(instance10, v57, packed2)
    end

    if type(v57) ~= "string" or string.lower(v57) ~= "fireserver" then
      return f13(instance10, v57, packed2)
    end

    if type(v6) == "function" then
      local ok14, result11 = pcall(v6)

      if ok14 and result11 == true then
        return f13(instance10, v57, packed2)
      end
    end

    local v60 = f17(instance10)
    local v61 = f16(instance10)

    if not v60 and not v61 then
      return f13(instance10, v57, packed2)
    end

    local v62 = packed2[1]

    if type(v62) ~= "table" then
      return f13(instance10, v57, packed2)
    end

    if v12.AutoCross and v61 then
      local ok15, pos, target4 = pcall(f20, v62)

      if ok15 and pos then
        local v63 = f14(v62)
        v63.pos = pos

        if v63.target == nil then
          v63.target = target4
        end

        packed2[1] = v63

        burmaldaFust.Diagnostics.AutoCrossRedirects = (burmaldaFust.Diagnostics.AutoCrossRedirects
            or 0)
          + 1

        return f13(instance10, v57, packed2)
      end
    end

    if not v60 then
      return f13(instance10, v57, packed2)
    end

    if v12.NoSpread or v12.NoRecoil or v12.NoCameraShake then
      local v64 = f14(v62)
      local v65 = false

      if v12.NoSpread or v12.NoRecoil then
        v65 = f18(v64) or v65
      end

      if v12.NoCameraShake then
        v65 = f11(v64) or v65
      end

      if v65 then
        packed2[1] = v64
      end
    end

    if v12.WeaponFireRate and v12.WeaponPatches then
      local v66 = f14(packed2[1])

      if type(v66) == "table" and v66.rate ~= nil then
        v66.rate = math.max(0.01, v12.FireInterval / 1000)
        packed2[1] = v66
      end
    end

    if silent.Enabled then
      if not silent.CachedPosition then
        silent.UpdateCache()
      end

      if silent.CachedPosition then
        local v67 = f14(packed2[1])

        if f22(v67) then
          packed2[1] = v67
          silent.LastStatus = "fired"
          return f13(instance10, v57, packed2)
        end
      end
    end

    return f13(instance10, v57, packed2)
  end

  function aim.InstallNamecall()
    if v49 and v47 then
      return true
    end

    if type(v8) ~= "function" then
      aim.NamecallHookStatus = "no getnamecallmethod"
      return false
    end

    local v68 = f23

    if type(v5) == "function" then
      local ok16, result12 = pcall(v5, f23)

      if ok16 and type(result12) == "function" then
        v68 = result12
      end
    end

    local fust = replicatedStorage:FindFirstChild("Fust")
    local remotes = fust and fust:FindFirstChild("Remotes")

    if remotes then
      local count = 0
      local v69

      for _, value21 in ipairs({ "Shoot", "Fire", "Swing" }) do
        local findFirstChild4 = remotes:FindFirstChild(value21)

        if findFirstChild4 and type(v3) == "function" then
          local ok17, result13 = pcall(v3, findFirstChild4)

          if ok17 and type(result13) == "table" and type(result13.__namecall) == "function" then
            local namecall = result13.__namecall

            if not v47 then
              v47 = namecall
            end

            if type(v9) == "function" then
              pcall(v9, result13, false)
            end

            local ok18 = pcall(function() result13.__namecall = v68 end)

            if type(v9) == "function" then
              pcall(v9, result13, true)
            end

            if ok18 then
              count = count + 1
              v69 = result13
            end
          end
        end
      end

      if count > 0 then
        v48 = v68
        v49 = "per-remote"
        v50 = v69
        aim.NamecallHookStatus = "installed (" .. count .. ")"
        return true
      end
    end

    if type(v4) == "function" then
      local ok19, result14 = pcall(v4, game, "__namecall", v68)

      if ok19 and type(result14) == "function" then
        local v70 = v68
        v47 = result14
        v48 = v70
        v49 = "hookmetamethod"
        aim.NamecallHookStatus = "installed (global)"
        return true
      end
    end

    aim.NamecallHookStatus = "unavailable"
    return false
  end
end

local function f24()
  if not v49 then
    return
  end

  local v71 = v48
  local v72 = v50
  local v73 = v49
  local v74 = v47
  v49 = nil
  v48 = nil
  v50 = nil
  v47 = v74

  if v73 == "hookmetamethod" and type(v4) == "function" then
    pcall(v4, game, "__namecall", v74)
  elseif v73 == "per-remote" and v72 then
    pcall(function()
      if v72.__namecall ~= v71 then
        return
      end

      if type(v9) == "function" then
        pcall(v9, v72, false)
      end

      v72.__namecall = v74

      if type(v9) == "function" then
        pcall(v9, v72, true)
      end
    end)
  end

  aim.NamecallHookStatus = "not installed"
end

aim.RestoreNamecall = f24

local v75 = {
  Part = nil,
  Position = nil,
  Elapsed = 0,
  Velocity = Vector3.zero,
}

local function f25()
  v75.Part = nil
  v75.Position = nil
  v75.Elapsed = 0
  v75.Velocity = Vector3.zero
end

do
  local function f26(part3, p24)
    if not v12.AimPrediction or not part3 then
      f25()
      return Vector3.zero
    end

    local position8 = part3.Position

    if v75.Part ~= part3 or not v75.Position then
      v75.Part = part3
      v75.Position = position8
      v75.Elapsed = 0
      v75.Velocity = Vector3.zero

      return v75.Velocity
    end

    local v76 = tonumber(p24) or 0

    if v76 <= 0 or v76 ~= v76 then
      return v75.Velocity
    end

    v75.Elapsed = v75.Elapsed + v76

    if v75.Elapsed < 0.05 then
      return v75.Velocity
    end

    local elapsed = v75.Elapsed

    v75.Velocity = (position8 - v75.Position) / elapsed
    v75.Position = position8
    v75.Elapsed = 0

    return v75.Velocity
  end

  local function f27(target5, part4, assemblyLinearVelocity2, aimPrediction)
    local position9 = part4.Position

    if not aimPrediction then
      return position9
    end

    local lower = string.lower(v16.ToolName())
    local v77
    local v78

    for _, value22 in ipairs(list3) do
      if string.find(lower, value22[1], 1, true) then
        v78 = value22[3]
        v77 = value22[2]
        break
      end
    end

    if not v77 then
      for _, value23 in ipairs(list4) do
        if string.find(lower, value23[1], 1, true) then
          v77 = value23[2] + value23[3]
          v78 = value23[4]
          break
        end
      end
    end

    if not v77 or v77 <= 0 then
      return position9
    end

    local magnitude3 = (position9 - currentCamera.CFrame.Position).Magnitude
    local clamped = math.clamp(magnitude3 / v77, 0, 1.5)

    local assemblyLinearVelocity3 = target5.Root and target5.Root.AssemblyLinearVelocity
      or Vector3.zero

    if assemblyLinearVelocity3.Magnitude < 0.5 and part4 then
      local assemblyLinearVelocity4 = part4.AssemblyLinearVelocity

      if assemblyLinearVelocity4 then
        assemblyLinearVelocity3 = assemblyLinearVelocity4
      end
    end

    if assemblyLinearVelocity3.Magnitude < 0.5 and assemblyLinearVelocity2 then
      assemblyLinearVelocity3 = assemblyLinearVelocity2
    end

    return position9 + assemblyLinearVelocity3 * clamped * (v12.AimLead or 1)
      + Vector3.new(0, v78 * clamped * clamped * 0.5, 0)
  end

  function aim.Update(p25)
    if circle then
      circle.Visible = v12.Aimbot and v12.FOVCircle

      circle.Position = Vector2.new(
        currentCamera.ViewportSize.X * 0.5, currentCamera.ViewportSize.Y * 0.5
      )

      circle.Radius = v12.AimFOV
      circle.Color = colors.FOV
    end

    aim.CurrentTarget = nil
    aim.CurrentPart = nil
    aim.CurrentPosition = nil
    aim.CurrentScreen = nil

    if line then
      line.Visible = false
    end

    if not v12.Aimbot or burmaldaFust.MenuOpen or not f10(v12.AimKey) then
      f25()
      return
    end

    v29.FOV = v12.AimFOV
    v29.Range = v12.AimRange
    v29.PartMode = v12.AimPart
    v29.Priority = v12.AimPriority
    v29.TeamCheck = v12.AimTeamCheck
    v29.WallCheck = v12.AimWallCheck
    v29.IncludeNPC = v12.AimNPC
    v29.IncludeHeli = v12.AimHeli
    v29.PlayersFirst = v12.AimPlayersFirst

    local target6 = getTarget(v29, v31)

    if not target6 then
      f25()
      return
    end

    aim.CurrentTarget = target6.Target
    aim.CurrentPart = target6.Part

    local v79 = f26(target6.Part, p25)
    local v80 = f27(target6.Target, target6.Part, v79, v12.AimPrediction)
    aim.CurrentPosition = v80
    local v81 = { v16.Project(v80) }
    local v82 = v81[2]
    local v83 = v81[1]

    if v81[4] then
      aim.CurrentScreen = Vector2.new(v83, v82)
    end

    if line and v12.TargetLine and aim.CurrentScreen then
      line.Visible = true

      line.From = Vector2.new(
        currentCamera.ViewportSize.X * 0.5, currentCamera.ViewportSize.Y * 0.5
      )

      line.To = aim.CurrentScreen
      line.Color = colors.TargetLine
    end

    local highest = math.max(1, v12.AimSmoothing)
    local clamped2 = math.clamp(1 - math.exp(-p25 * 60 / highest), 0, 1)

    currentCamera.CFrame = currentCamera.CFrame:Lerp(CFrame.lookAt(
      currentCamera.CFrame.Position, v80
    ), clamped2)
  end

  local v84 = {
    TargetKey = nil,
    Since = 0,
    NextClick = 0,
    Down = false,
  }

  local v85

  local function f28()
    if v85 == nil then
      local ok20, service = pcall(game.GetService, game, "VirtualInputManager")
      v85 = ok20 and service or false
    end

    return v85
  end

  local function f30()
    if type(mouse1press) == "function" and type(mouse1release) == "function" then
      if not pcall(mouse1press) then
        return false
      end

      v84.Down = true
      task.delay(0.025, f29)
      return true
    end

    local v86 = f28()

    if not v86 then
      return false
    end

    if not pcall(
      v86.SendMouseButtonEvent, v86, currentCamera.ViewportSize.X * 0.5,
      currentCamera.ViewportSize.Y * 0.5, 0, true, game, 0
    ) then
      return false
    end

    v84.Down = true
    task.delay(0.025, f29)
    return true
  end

  function f29()
    if not v84.Down then
      return
    end

    v84.Down = false

    if type(mouse1release) ~= "function" then
      local v87 = f28()

      if v87 then
        pcall(
          v87.SendMouseButtonEvent, v87, currentCamera.ViewportSize.X * 0.5,
          currentCamera.ViewportSize.Y * 0.5, 0, false, game, 0
        )
      end
    end
  end

  function aim.UpdateTrigger()
    if not v12.Triggerbot or burmaldaFust.MenuOpen or not f10(v12.TriggerKey) then
      v84.TargetKey = nil
      v84.Since = 0

      f29()
      return
    end

    v30.FOV = v12.TriggerRadius
    v30.Range = v12.AimRange
    v30.PartMode = "Closest"
    v30.Priority = "Crosshair"
    v30.TeamCheck = v12.TriggerTeamCheck
    v30.WallCheck = v12.TriggerWallCheck
    v30.IncludeNPC = v12.TriggerNPC
    v30.IncludeHeli = false
    v30.PlayersFirst = false

    local target7 = getTarget(v30, v32)

    if not target7 then
      v84.TargetKey = nil
      v84.Since = 0

      f29()
      return
    end

    local target8 = target7.Target
    local userId2 = target8.Player and target8.Player.UserId or target8.Model
    local now4 = os.clock()

    if v84.TargetKey ~= userId2 then
      v84.TargetKey = userId2
      v84.Since = now4
      v84.NextClick = 0
    end

    if now4 - v84.Since < v12.TriggerReaction / 1000 then
      return
    end

    if v84.Down or now4 < v84.NextClick then
      return
    end

    if f30() then
      v84.NextClick = now4 + v12.TriggerDelay / 1000
    end
  end
end

local function f31()
  if not (v12.NoCameraShake or v12.NoRecoil) then
    return
  end

  pcall(function()
    local currentCamera2 = workspace.CurrentCamera

    if currentCamera2 then
      if not pcall(function() currentCamera2.CameraShake = 0 end) then
        local cameraShake = currentCamera2:FindFirstChildOfClass("CameraShake")

        if cameraShake then
          cameraShake:Destroy()
        end
      end
    end
  end)
end

burmaldaFust.KillCameraShake = f31

local function f32()
  local vector = Vector2.new(
    currentCamera.ViewportSize.X * 0.5, currentCamera.ViewportSize.Y * 0.5
  )

  if circle2 then
    if silent.Enabled and silent.FOVCircle then
      circle2.Position = vector
      circle2.Radius = silent.FOV
      circle2.Color = colors.FOV
      circle2.Transparency = 1
      circle2.Visible = true
    else
      circle2.Visible = false
    end
  end

  if line2 then
    if silent.Enabled and silent.TargetLine and silent.CachedPosition then
      local v88 = { v16.Project(silent.CachedPosition) }
      local v89 = v88[1]
      local v90 = v88[2]

      if v88[4] then
        line2.From = vector
        line2.To = Vector2.new(v89, v90)
        line2.Color = colors.TargetLine
        line2.Transparency = 1
        line2.Visible = true
      else
        line2.Visible = false
      end
    else
      line2.Visible = false
    end
  end
end

do
  local function f33(map3)
    local now5 = os.clock()

    for key6, value24 in pairs(map3) do
      if typeof(key6) == "Instance" and key6.Parent == nil or now5 - (value24.LastSeen or 0) > 5 then
        for _, value25 in ipairs({
          "Box", "BoxFill", "HealthBG", "Health", "Name", "Info", "Weapon", "Tracer",
        }) do
          if value24[value25] then
            pcall(function() value24[value25]:Remove() end)
          end
        end

        for _, value26 in ipairs(value24.Corners or {}) do
          if value26 then
            pcall(function() value26:Remove() end)
          end
        end

        for _, value27 in ipairs(value24.Skeleton or {}) do
          if value27 then
            pcall(function() value27:Remove() end)
          end
        end

        if value24.Highlight then
          pcall(function() value24.Highlight:Destroy() end)
        end

        map3[key6] = nil
      end
    end
  end

  esp = { PlayerRigs = {}, NPCRigs = {}, NextPrune = 0 }
  burmaldaFust.ESP = esp

  local function f34()
    local v91 = {}
    v91.Box = f3("Square")

    if v91.Box then
      v91.Box.Thickness = 1
      v91.Box.Filled = false
    end

    v91.BoxFill = f3("Square")

    if v91.BoxFill then
      v91.BoxFill.Filled = true
      v91.BoxFill.Thickness = 0
    end

    v91.HealthBG = f3("Square")

    if v91.HealthBG then
      v91.HealthBG.Filled = true
    end

    v91.Health = f3("Square")

    if v91.Health then
      v91.Health.Filled = true
    end

    v91.Name = f3("Text")

    if v91.Name then
      v91.Name.Center = true
      v91.Name.Outline = true
      v91.Name.Font = 2
    end

    v91.Info = f3("Text")

    if v91.Info then
      v91.Info.Center = true
      v91.Info.Outline = true
      v91.Info.Font = 2
    end

    v91.Weapon = f3("Text")

    if v91.Weapon then
      v91.Weapon.Center = true
      v91.Weapon.Outline = true
      v91.Weapon.Font = 2
    end

    v91.Tracer = f3("Line")

    if v91.Tracer then
      v91.Tracer.Thickness = 1
    end

    v91.Corners = { f3("Line"), f3("Line"), f3("Line"), f3("Line") }

    for _, value28 in ipairs(v91.Corners) do
      if value28 then
        value28.Thickness = 1
      end
    end

    v91.Skeleton = {}

    for i = 1, 15 do
      local line3 = f3("Line")

      if line3 then
        line3.Thickness = 1
        line3.Transparency = 1
      end

      v91.Skeleton[i] = line3
    end

    return v91
  end

  local function f35(p26, model)
    local v92 = p26[model]

    if v92 then
      return v92
    end

    local v93 = f34()
    v93.LastSeen = 0

    p26[model] = v93
    return v93
  end

  local function f36(position10)
    if not currentCamera or not position10 then
      return nil, nil, false
    end

    local pointToObjectSpace = currentCamera.CFrame:PointToObjectSpace(position10)

    if pointToObjectSpace.Z >= 0 then
      return nil, nil, false
    end

    local viewportSize = currentCamera.ViewportSize

    if viewportSize.X <= 0 or viewportSize.Y <= 0 then
      return nil, nil, false
    end

    local radians = math.rad(70)
    local v94 = viewportSize.Y * 0.5 / math.tan(radians * 0.5)
    local v95 = viewportSize.X * 0.5 + pointToObjectSpace.X / -pointToObjectSpace.Z * v94
    local v96 = v95 ~= v95
    local v97 = viewportSize.Y * 0.5 - pointToObjectSpace.Y / -pointToObjectSpace.Z * v94

    if v96 or v97 ~= v97 then
      return nil, nil, false
    end

    return v95, v97, true
  end

  local function f37(p27)
    if not p27 then
      return
    end

    for _, value29 in ipairs({
      "Box", "BoxFill", "HealthBG", "Health", "Name", "Info", "Weapon", "Tracer",
    }) do
      if p27[value29] then
        p27[value29].Visible = false
      end
    end

    for _, value30 in ipairs(p27.Corners or {}) do
      if value30 then
        value30.Visible = false
      end
    end

    for _, value31 in ipairs(p27.Skeleton or {}) do
      if value31 then
        value31.Visible = false
      end
    end

    if p27.Highlight then
      pcall(function() p27.Highlight.Enabled = false end)
    end
  end

  local function makeHighlight(text, instance11, humanoid3, root3, p28, text2, p29)
    if not text then
      return false
    end

    if not root3 or not p28 then
      f37(text)
      return false
    end

    if humanoid3 and humanoid3.Health <= 0 then
      f37(text)
      return false
    end

    local position11 = currentCamera.CFrame.Position
    local magnitude4 = (root3.Position - position11).Magnitude

    if magnitude4 > p29.Range then
      f37(text)
      return false
    end

    local position12 = p28.Position
    local vector2 = Vector3.new(0, 0.6, 0)
    local position13 = root3.Position
    local vector3 = Vector3.new(0, 3, 0)
    local v98, v99, v100 = f36(position12 + vector2)
    local v101, v102, v103 = f36(position13 - vector3)

    if not v100 and not v103 then
      f37(text)
      return false
    end

    local v104 = v102
    local v105 = v98
    local v106 = v99

    if not v100 then
      v106 = v104
      v105 = v101
    end

    if not v103 then
      v104 = v106
    end

    local viewportSize2 = currentCamera.ViewportSize
    local x = viewportSize2.X
    local y = viewportSize2.Y
    local lowest = math.min(v106, v104)
    local highest2 = math.max(v106, v104)
    local v107 = highest2 - lowest

    if v107 < 4 then
      local v108 = (lowest + highest2) * 0.5
      lowest = v108 - 2
      highest2 = v108 + 2
      v107 = 4
    end

    local v109 = v107 * 0.62

    if v109 < 4 then
      v109 = 4
    end

    local v110 = v105
    local v111 = v110 - v109 * 0.5
    text.LastSeen = os.clock()
    local boxColor = v12 and v12.BoxColor or p29.Color
    local boxThickness = v12 and v12.BoxThickness or 1
    local v112 = (v12 and v12.BoxFill) == true
    local boxFillTransparency = v12 and v12.BoxFillTransparency or 0.85
    local cornersColor = v12 and v12.CornersColor or p29.Color
    local cornersThickness = v12 and v12.CornersThickness or 1
    local tracerColor = v12 and v12.TracerColor or p29.Color
    local tracerThickness = v12 and v12.TracerThickness or 1
    local nameColor = v12 and v12.NameColor or p29.Color
    local infoColor = v12 and v12.InfoColor or p29.Color
    local weaponColor = v12 and v12.WeaponColor or p29.Color
    local healthBarColorMode = v12 and v12.HealthBarColorMode or "Dynamic"
    local healthBarColor = v12 and v12.HealthBarColor

    local color = healthBarColor
    color = healthBarColor or Color3.fromRGB(255, 60, 60)

    local healthBarWidth = v12 and v12.HealthBarWidth or 3

    if text.BoxFill then
      text.BoxFill.Visible = p29.Box == true and v112

      if text.BoxFill.Visible then
        text.BoxFill.Position = Vector2.new(v111, lowest)
        text.BoxFill.Size = Vector2.new(v109, v107)
        text.BoxFill.Color = boxColor
        text.BoxFill.Transparency = boxFillTransparency
      end
    end

    if text.Box then
      text.Box.Visible = p29.Box == true
      text.Box.Position = Vector2.new(v111, lowest)
      text.Box.Size = Vector2.new(v109, v107)
      text.Box.Color = boxColor
      text.Box.Thickness = boxThickness
    end

    if text.Tracer then
      if p29.Tracers then
        local tracerOrigin = v12 and v12.TracerOrigin or "Bottom"
        local v113 = tracerOrigin == "Top" and 0

        local v114 = v113
        v114 = v113 or tracerOrigin == "Center" and y * 0.5 or y

        text.Tracer.From = Vector2.new(x * 0.5, v114)
        text.Tracer.To = Vector2.new(v110, highest2)
        text.Tracer.Color = tracerColor
        text.Tracer.Thickness = tracerThickness
        text.Tracer.Visible = true
      else
        text.Tracer.Visible = false
      end
    end

    for _, value32 in ipairs(text.Corners or {}) do
      if value32 then
        value32.Visible = false
      end
    end

    if p29.Corners and text.Corners then
      local v115 = math.min(v109, v107) * 0.28

      for index, value33 in ipairs({
        { Vector2.new(v111, lowest), Vector2.new(v111 + v115, lowest) },
        { Vector2.new(v111, lowest), Vector2.new(v111, lowest + v115) },
        { Vector2.new(v111 + v109, highest2), Vector2.new(v111 + v109 - v115, highest2) },
        { Vector2.new(v111 + v109, highest2), Vector2.new(v111 + v109, highest2 - v115) },
      }) do
        local v116 = text.Corners[index]

        if v116 then
          v116.From = value33[1]
          v116.To = value33[2]
          v116.Color = cornersColor
          v116.Thickness = cornersThickness
          v116.Visible = true
        end
      end
    end

    for _, value34 in ipairs(text.Skeleton or {}) do
      if value34 then
        value34.Visible = false
      end
    end

    if p29.Skeleton then
      local list5 = {}

      if instance11:FindFirstChild("UpperTorso") then
        for _, value35 in ipairs({
          { "Head", "UpperTorso" }, { "UpperTorso", "LowerTorso" },
          { "UpperTorso", "LeftUpperArm" }, { "LeftUpperArm", "LeftLowerArm" },
          { "LeftLowerArm", "LeftHand" }, { "UpperTorso", "RightUpperArm" },
          { "RightUpperArm", "RightLowerArm" }, { "RightLowerArm", "RightHand" },
          { "LowerTorso", "LeftUpperLeg" }, { "LeftUpperLeg", "LeftLowerLeg" },
          { "LeftLowerLeg", "LeftFoot" }, { "LowerTorso", "RightUpperLeg" },
          { "RightUpperLeg", "RightLowerLeg" }, { "RightLowerLeg", "RightFoot" },
        }) do
          local findFirstChild5 = instance11:FindFirstChild(value35[1])
          local findFirstChild6 = instance11:FindFirstChild(value35[2])

          if findFirstChild5 and findFirstChild6 and findFirstChild5:IsA("BasePart")
            and findFirstChild6:IsA("BasePart") then
            list5[#list5 + 1] = { findFirstChild5, findFirstChild6 }
          end
        end
      else
        for _, value36 in ipairs({
          { "Head", "Torso" }, { "Torso", "Left Arm" }, { "Torso", "Right Arm" },
          { "Torso", "Left Leg" }, { "Torso", "Right Leg" },
        }) do
          local findFirstChild7 = instance11:FindFirstChild(value36[1])
          local findFirstChild8 = instance11:FindFirstChild(value36[2])

          if findFirstChild7 and findFirstChild8 and findFirstChild7:IsA("BasePart")
            and findFirstChild8:IsA("BasePart") then
            list5[#list5 + 1] = { findFirstChild7, findFirstChild8 }
          end
        end
      end

      local count2 = 0

      for _, value37 in ipairs(list5) do
        local v117, v118, v119 = f36(value37[1].Position)
        local v120, v121, v122 = f36(value37[2].Position)

        if v119 and v122 then
          count2 = count2 + 1
          local v123 = text.Skeleton[count2]

          if v123 then
            v123.From = Vector2.new(v117, v118)
            v123.To = Vector2.new(v120, v121)
            v123.Color = p29.SkeletonColor or Color3.fromRGB(255, 60, 60)
            v123.Thickness = v12 and v12.PlayerSkeletonThickness or 1
            v123.Visible = true
          end
        end
      end
    end

    if p29.Chams then
      if not text.Highlight then
        pcall(function()
          local highlight = Instance.new("Highlight")
          highlight.FillTransparency = 0.72
          highlight.OutlineTransparency = 0
          highlight.FillColor = boxColor
          highlight.OutlineColor = boxColor
          highlight.Adornee = instance11
          highlight.Parent = instance11

          text.Highlight = highlight
        end)
      end

      if text.Highlight then
        pcall(function()
          text.Highlight.FillColor = boxColor
          text.Highlight.OutlineColor = boxColor
          text.Highlight.Enabled = true
        end)
      end
    elseif text.Highlight then
      pcall(function() text.Highlight.Enabled = false end)
    end

    local health3 = humanoid3 and humanoid3.Health or p29.HealthValue
    local maxHealth = humanoid3 and humanoid3.MaxHealth or p29.MaxHealth
    local health4 = p29.Health and health3 and maxHealth and maxHealth > 0

    if text.HealthBG then
      text.HealthBG.Visible = health4 == true
    end

    if text.Health then
      text.Health.Visible = health4 == true
    end

    if health4 then
      local clamped3 = math.clamp(health3 / maxHealth, 0, 1)

      text.HealthBG.Position = Vector2.new(v111 - 6, lowest)
      text.HealthBG.Size = Vector2.new(healthBarWidth, v107)
      text.HealthBG.Color = Color3.fromRGB(15, 15, 15)
      text.HealthBG.Transparency = 0.4
      text.Health.Position = Vector2.new(v111 - 6, lowest + v107 * (1 - clamped3))
      text.Health.Size = Vector2.new(healthBarWidth, v107 * clamped3)
      text.Health.Transparency = 0

      if healthBarColorMode == "Custom" then
        text.Health.Color = color
      elseif clamped3 >= 0.7 then
        text.Health.Color = Color3.fromRGB(60, 255, 60)
      elseif clamped3 >= 0.5 then
        text.Health.Color = Color3.fromRGB(255, 165, 0)
      else
        text.Health.Color = Color3.fromRGB(255, 60, 60)
      end
    end

    local v124 = tonumber(p29.TextSize) or 14

    if v124 < 10 then
      v124 = 10
    end

    if v124 > 22 then
      v124 = 22
    end

    if text.Name then
      text.Name.Visible = p29.Names == true
      text.Name.Text = tostring(text2)
      text.Name.Position = Vector2.new(v110, lowest - v124 - 2)
      text.Name.Size = v124
      text.Name.Color = nameColor
    end

    if text.Weapon then
      if p29.HeldItem then
        local text3 = v16.ToolName(instance11)

        if text3 ~= "" then
          local clamped4 = math.clamp(math.floor(v124 * 0.75), 9, 14)

          text.Weapon.Visible = true
          text.Weapon.Text = text3
          text.Weapon.Position = Vector2.new(v110, lowest - v124 - clamped4 - 6)
          text.Weapon.Size = clamped4
          text.Weapon.Color = weaponColor
        else
          text.Weapon.Visible = false
        end
      else
        text.Weapon.Visible = false
      end
    end

    local text4 = ""

    if p29.Distance then
      text4 = tostring(math.floor(magnitude4 + 0.5)) .. "m"
    end

    if text.Info then
      text.Info.Visible = text4 ~= ""
      text.Info.Text = text4
      text.Info.Position = Vector2.new(v110, highest2 + 2)
      text.Info.Size = v124
      text.Info.Color = infoColor
    end

    return true
  end

  function esp.Update()
    if v12 and v12.PlayerESP then
      for _, value38 in ipairs(players:GetPlayers()) do
        if value38 ~= localPlayer then
          local character2 = value38.Character
          local humanoid4 = v16 and v16.Humanoid and v16.Humanoid(character2)
          local root4 = v16 and v16.Root and v16.Root(character2)

          local head2 = character2
          head2 = character2 and (character2:FindFirstChild("Head") or root4)

          local v125 = f35(esp.PlayerRigs, value38)

          if v125 and character2 and humanoid4 and root4 and head2 then
            if v12.PlayerTeamCheck and not v12.PlayerShowTeammates and v16.IsTeammate
              and v16.IsTeammate(value38) then
              f37(v125)
            else
              local displayName = value38.DisplayName or value38.Name
              local playerBox = v12.PlayerBox
              local playerNames = v12.PlayerNames
              local playerDistance = v12.PlayerDistance
              local playerHealth = v12.PlayerHealth
              local playerHeldItem = v12.PlayerHeldItem
              local playerTracers = v12.PlayerTracers

              makeHighlight(v125, character2, humanoid4, root4, head2, displayName, {
                Box = playerBox,
                Names = playerNames,
                Distance = playerDistance,
                Health = playerHealth,
                HeldItem = playerHeldItem,
                Tracers = playerTracers,
                Chams = v12.PlayerChams,
                Corners = v12.PlayerCorners,
                Skeleton = v12.PlayerSkeleton,
                Range = v12.PlayerRange or 1500,
                TextSize = v12.PlayerTextSize or 13,
                Color = v12.PlayerESPColor or colors and colors.Player
                  or Color3.fromRGB(255, 40, 40),
                SkeletonColor = v12.PlayerSkeletonColor or Color3.fromRGB(255, 40, 40),
              })
            end
          elseif v125 then
            f37(v125)
          end
        end
      end
    else
      for _, value39 in pairs(esp.PlayerRigs) do
        f37(value39)
      end
    end

    if v12 and v12.NPCESP then
      for _, value40 in ipairs(v17 and v17.NPCs or {}) do
        local v126 = f35(esp.NPCRigs, value40.Model)

        if v126 then
          local model2 = value40.Model
          local humanoid5 = value40.Humanoid
          local root5 = value40.Root
          local head3 = value40.Head
          local name3 = value40.Name

          makeHighlight(v126, model2, humanoid5, root5, head3, name3, {
            Box = v12.NPCBox,
            Names = v12.NPCNames,
            Distance = v12.NPCDistance,
            Health = v12.NPCHealth,
            HeldItem = false,
            Tracers = false,
            Range = v12.NPCRange or 1000,
            TextSize = v12.NPCTextSize or 13,
            Color = colors and colors.NPC or Color3.fromRGB(255, 105, 95),
          })
        end
      end

      if v12.NPCHeli and v17 and v17.Heli then
        local heli2 = v17.Heli
        local v127 = f35(esp.NPCRigs, heli2.Model)

        if v127 then
          local model3 = heli2.Model
          local root6 = heli2.Root
          local root7 = heli2.Root
          local name4 = heli2.Name

          makeHighlight(v127, model3, nil, root6, root7, name4, {
            Box = v12.NPCBox,
            Names = v12.NPCNames,
            Distance = v12.NPCDistance,
            Health = v12.NPCHealth,
            HeldItem = false,
            Tracers = false,
            Range = v12.NPCRange or 1000,
            TextSize = v12.NPCTextSize or 13,
            Color = colors and colors.Heli or Color3.fromRGB(255, 145, 80),
            HealthValue = heli2.Health,
            MaxHealth = heli2.MaxHealth,
          })
        end
      end
    else
      for _, value41 in pairs(esp.NPCRigs) do
        f37(value41)
      end
    end

    local now6 = os.clock()

    if now6 >= esp.NextPrune then
      esp.NextPrune = now6 + 5
      f33(esp.PlayerRigs)
      f33(esp.NPCRigs)
    end
  end

  world = {
    Entries = {},
    Tasks = {},
    TaskIndex = 1,
    ChildIndex = 1,
    Children = nil,
    Active = false,
    NextScan = 0,
    Working = {},
    Seen = {},
    Labels = {},
    LabelIndex = 0,
  }

  burmaldaFust.World = world

  world.Categories = {
    Loot = {
      Master = "LootESP",
      Range = "LootRange",
      Distance = "LootDistance",
      Color = "Loot",
    },
    Base = {
      Master = "BaseESP",
      Range = "BaseRange",
      Distance = "BaseDistance",
      Color = "Base",
    },
    Drops = {
      Master = "DropsESP",
      Range = "DropsRange",
      Distance = "DropsDistance",
      Color = "Drops",
    },
    Nodes = {
      Master = "NodesESP",
      Range = "NodesRange",
      Distance = "NodesDistance",
      Color = "Nodes",
    },
    Pickups = {
      Master = "PickupsESP",
      Range = "PickupsRange",
      Distance = "PickupsDistance",
      Color = "Pickups",
    },
    Vehicles = {
      Master = "VehiclesESP",
      Range = "VehiclesRange",
      Distance = "VehiclesDistance",
      Color = "Vehicles",
    },
  }
end

do
  local list6 = {
    { "barrel", "LootBarrels", "Loot Barrel" }, { "elite", "LootElite", "Elite Crate" },
    { "military", "LootMilitary", "Military Crate" }, { "crate", "LootCrates", "Loot Crate" },
  }

  local list7 = {
    { "largebox", "BaseBoxes", "Large Box" }, { "woodenbox", "BaseBoxes", "Small Box" },
    { "toolcupboard", "BaseCupboard", "Tool Cupboard" },
    { "cupboard", "BaseCupboard", "Tool Cupboard" }, { "locker", "BaseLocker", "Locker" },
    { "sleepingbag", "BaseSleepingBag", "Sleeping Bag" },
    { "sleeping_bag", "BaseSleepingBag", "Sleeping Bag" },
    { "shotguntrap", "BaseTraps", "Shotgun Trap" },
    { "autoturret", "BaseTraps", "Auto Turret" }, { "aaturret", "BaseTraps", "AA Turret" },
  }

  local list8 = {
    { "stone", "NodeStone", "Stone Node" }, { "sulfur", "NodeSulfur", "Sulfur Node" },
    { "metal", "NodeMetal", "Metal Node" }, { "iron", "NodeMetal", "Metal Node" },
  }

  local list9 = {
    { "hemp", "Hemp (Cloth)" }, { "corn", "Corn" }, { "pumpkin", "Pumpkin" },
    { "berry", "Berries" }, { "mushroom", "Mushroom" }, { "carrot", "Carrot" },
    { "potato", "Potato" }, { "apple", "Apple" },
  }

  local function f38(lower2)
    if string.find(lower2, "sleepingbag", 1, true)
      or string.find(lower2, "sleeping_bag", 1, true) then
      return nil
    end

    if string.find(lower2, "corpse", 1, true) or string.find(lower2, "deadbody", 1, true)
      or string.find(lower2, "dead_body", 1, true) or string.find(lower2, "ragdoll", 1, true) then
      return "Dead Body"
    end

    for _, value42 in ipairs({
      "backpack", "lootsack", "loot_bag", "lootbag", "bodybag", "body_bag", "deathbag", "pack",
    }) do
      if string.find(lower2, value42, 1, true) then
        return "Body Bag"
      end
    end

    return nil
  end

  local list10 = {
    { "atv", "VehicleATV", "ATV", { "Chassis", "Hull", "Seat" } },
    { "rowboat", "VehicleBoats", "Rowboat", { "Hull", "Seat" } },
    { "rhib", "VehicleBoats", "RHIB", { "Hull", "Seat" } },
    { "tugboat", "VehicleBoats", "Tugboat", { "Hull", "Seat" } },
    { "boat", "VehicleBoats", "Boat", { "Hull", "Seat" } },
    {
      "minicopter", "VehicleHelis", "Minicopter",
      { "Frame", "Floor", "Body", "Chassis", "Engine", "Seat", "MainRotor" },
    },
    {
      "scrapheli", "VehicleHelis", "Scrap Heli",
      { "Body", "Chassis", "Frame", "Engine", "MainRotor" },
    },
    {
      "helicopter", "VehicleHelis", "Helicopter",
      { "Body", "Chassis", "Frame", "Engine", "MainRotor" },
    },
  }

  local f39

  local function f40(key7)
    local lower3 = string.lower(key7.Name)

    for _, value43 in ipairs(list6) do
      if string.find(lower3, value43[1], 1, true) then
        if v12.LootESP and v12[value43[2]] then
          f39("Loot", key7, value43[3])
        else
          world.Seen[key7] = true
        end

        return
      end
    end

    for _, value44 in ipairs(list7) do
      if string.find(lower3, value44[1], 1, true) then
        if v12.BaseESP and v12[value44[2]] then
          f39("Base", key7, value44[3])
        else
          world.Seen[key7] = true
        end

        return
      end
    end

    if v12.DropsESP and v12.BodyBags then
      local v128 = f38(lower3)

      if v128 then
        f39("Drops", key7, v128)
      end
    end
  end

  function f39(category, key8, label, p30)
    if world.Seen[key8] or #world.Working >= 512 then
      return
    end

    world.Seen[key8] = true
    local part5 = v16.FindPart(key8, p30)

    if not part5 then
      return
    end

    table.insert(world.Working, {
      Category = category,
      Model = key8,
      Part = part5,
      Label = label,
    })
  end

  local function getLootESP()
    return v12.LootESP or v12.BaseESP or v12.DropsESP or v12.NodesESP or v12.PickupsESP
      or v12.VehiclesESP
  end

  local function f41(kind2, key9)
    if world.Seen[key9] then
      return
    end

    local lower4 = string.lower(key9.Name)

    if kind2 == "LootBase" then
      f40(key9)
    elseif kind2 == "Bags" then
      if v12.BodyBags then
        local v129 = f38(lower4)

        if v129 then
          f39("Drops", key9, v129)
        end
      end
    elseif kind2 == "Top" then
      local v130 = f38(lower4)

      if v130 then
        if v12.BodyBags then
          f39("Drops", key9, v130)
        end
      elseif key9:IsA("Tool") and v12.DroppedItems then
        f39("Drops", key9, key9.Name)
      end
    elseif kind2 == "Dropped" then
      if v12.DroppedItems and not f38(lower4) then
        f39("Drops", key9, key9.Name)
      end
    elseif kind2 == "Nodes" then
      for _, value45 in ipairs(list8) do
        if string.find(lower4, value45[1], 1, true) then
          if v12[value45[2]] then
            f39("Nodes", key9, value45[3])
          end

          return
        end
      end
    elseif kind2 == "Pickups" then
      if v12.PickupOres
        and (string.find(lower4, "stone", 1, true) or string.find(lower4, "ore", 1, true)) then
        f39("Pickups", key9, string.find(lower4, "sulfur", 1, true) and "Sulfur Pickup"
          or string.find(lower4, "metal", 1, true) and "Metal Pickup" or "Stone Pickup")

        return
      end

      if v12.PickupPlants then
        for _, value46 in ipairs(list9) do
          if string.find(lower4, value46[1], 1, true) then
            f39("Pickups", key9, value46[2])
            return
          end
        end
      end

      if v12.PickupWood
        and (string.find(lower4, "wood", 1, true) or string.find(lower4, "log", 1, true)) then
        f39("Pickups", key9, "Wood Pile")
      end
    elseif kind2 == "Vehicles" then
      for _, value47 in ipairs(list10) do
        if string.find(lower4, value47[1], 1, true) then
          if v12[value47[2]] then
            f39("Vehicles", key9, value47[3], value47[4])
          end

          return
        end
      end
    end
  end

  local f42

  local function f43()
    world.Tasks = {}
    world.TaskIndex = 1
    world.ChildIndex = 1
    world.Children = nil
    world.Working = {}
    world.Seen = {}

    if v12.LootESP or v12.BaseESP or v12.DropsESP and v12.BodyBags then
      f42("LootBase", workspace:FindFirstChild("Loot"))
      f42("LootBase", workspace:FindFirstChild("Deployables"))
    end

    if v12.DropsESP and v12.BodyBags then
      for _, value48 in ipairs({
        "WorldItems", "DroppedItems", "Dropped", "Debris", "Corpses", "DeadBodies", "Bags",
        "Dead", "LootBags", "DeathBags",
      }) do
        f42("Bags", workspace:FindFirstChild(value48))
      end
    end

    if v12.DropsESP and (v12.BodyBags or v12.DroppedItems) then
      f42("Top", workspace)
    end

    if v12.DropsESP and v12.DroppedItems then
      for _, value49 in ipairs({
        "WorldItems", "DroppedItems", "Dropped", "Debris", "LooseItems", "ItemDrops", "Drops",
      }) do
        f42("Dropped", workspace:FindFirstChild(value49))
      end
    end

    if v12.NodesESP then
      f42("Nodes", workspace:FindFirstChild("Nodes") or workspace:FindFirstChild("OreNodes"))
    end

    if v12.PickupsESP then
      f42("Pickups", workspace:FindFirstChild("Pickups") or workspace:FindFirstChild("SpawnedPickups")
        or workspace:FindFirstChild("GroundItems"))
    end

    if v12.VehiclesESP then
      for _, value50 in ipairs({
        "FustAtvs", "FustBoats", "FustMinicopters", "FustMinicopter", "FustCars",
        "FustVehicles",
      }) do
        f42("Vehicles", workspace:FindFirstChild(value50))
      end
    end

    world.Active = #world.Tasks > 0

    if not world.Active then
      world.Entries = {}
    end
  end

  function f42(kind3, folder)
    if folder then
      table.insert(world.Tasks, { Kind = kind3, Folder = folder })
    end
  end

  function world.ForceScan()
    world.Active = false
    world.Children = nil
    world.Tasks = {}
    world.NextScan = 0
  end

  function world.Update()
    if not getLootESP() then
      if #world.Entries > 0 then
        world.Entries = {}
      end

      world.Active = false
      return
    end

    local now7 = os.clock()

    if not world.Active and now7 >= world.NextScan then
      f43()
    end

    if not world.Active then
      return
    end

    local v131 = 24

    while v131 > 0 and world.Active do
      local v132 = world.Tasks[world.TaskIndex]

      if not v132 then
        world.Entries = world.Working
        world.Working = {}
        world.Active = false
        world.NextScan = now7 + 1

        burmaldaFust.Diagnostics.WorldEntries = #world.Entries
        break
      end

      if not world.Children then
        world.Children = v132.Folder:GetChildren()
        world.ChildIndex = 1
      end

      local v133 = world.Children[world.ChildIndex]

      if v133 then
        world.ChildIndex = world.ChildIndex + 1
        v131 = v131 - 1
        f41(v132.Kind, v133)
      else
        world.Children = nil
        world.TaskIndex = world.TaskIndex + 1
      end
    end
  end
end

local function getText()
  world.LabelIndex = world.LabelIndex + 1
  local text5 = world.Labels[world.LabelIndex]

  if not text5 then
    text5 = f3("Text")

    if text5 then
      text5.Center = true
      text5.Outline = true
      text5.Font = 2
    end

    world.Labels[world.LabelIndex] = text5
  end

  return text5
end

local f44

local function f45()
  for j = 1, world.LabelIndex do
    local v134 = world.Labels[j]

    if v134 then
      v134.Visible = false
    end
  end

  world.LabelIndex = 0
  local count3 = 0

  for _, value51 in ipairs(world.Entries) do
    if count3 >= 400 then
      break
    end

    local v135 = world.Categories[value51.Category]

    if v135 and v12[v135.Master] and value51.Part then
      local position14 = value51.Part.Position
      local magnitude5 = (position14 - currentCamera.CFrame.Position).Magnitude

      if magnitude5 <= v12[v135.Range] then
        local v136 = { v16.Project(position14) }
        local v137 = v136[2]
        local v138 = v136[1]

        if v136[4] then
          local text6 = getText()

          if text6 then
            text6.Visible = true

            local lootContents = v12.LootContents
                and (value51.Category == "Loot" or value51.Category == "Base")
                and f44(value51.Model)
              or ""

            text6.Text = value51.Label
              .. (lootContents ~= "" and "\n" .. lootContents or "")
              .. (v12[v135.Distance] and "\n" .. tostring(math.floor(magnitude5 + 0.5)) .. "m"
                or "")

            text6.Position = Vector2.new(v138, v137)
            text6.Size = v12.WorldTextSize
            text6.Color = colors[v135.Color]
          end

          count3 = count3 + 1
        end
      end
    end
  end

  burmaldaFust.Diagnostics.WorldRendered = count3
end

function f44(instance12)
  if not instance12 then
    return ""
  end

  local inventory = instance12:FindFirstChild("Inventory") or instance12:FindFirstChild("Items")
    or instance12

  local list11 = {}

  for _, value52 in ipairs(inventory:GetChildren()) do
    if value52:IsA("Model") or value52:IsA("Tool") or value52:IsA("BasePart") then
      list11[#list11 + 1] = value52.Name
    end

    if #list11 >= 6 then
      break
    end
  end

  return #list11 > 0 and table.concat(list11, "\n") or ""
end

burmaldaFust.RenderWorld = f45

scanner = {
  Gui = nil,
  Entries = {},
  Next = 0,
  Rows = {},
}

burmaldaFust.Scanner = scanner

local function makeTextLabel()
  local playerGui = localPlayer:WaitForChild("PlayerGui")

  local qwertyScanner = Instance.new("ScreenGui")
  qwertyScanner.Name = "QwertyScanner"
  qwertyScanner.ResetOnSpawn = false
  qwertyScanner.IgnoreGuiInset = true
  qwertyScanner.DisplayOrder = 999997
  qwertyScanner.Parent = playerGui

  scanner.Gui = qwertyScanner

  local panel = Instance.new("Frame")
  panel.Name = "Panel"
  panel.AnchorPoint = Vector2.new(1, 1)
  panel.Position = UDim2.new(1, -14, 1, -14)
  panel.Size = UDim2.new(0, 210, 0, 140)
  panel.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
  panel.BackgroundTransparency = 0.08
  panel.BorderSizePixel = 0
  panel.ClipsDescendants = true
  panel.Parent = qwertyScanner

  local uiCorner = Instance.new("UICorner")
  uiCorner.CornerRadius = UDim.new(0, 8)
  uiCorner.Parent = panel

  local uiStroke = Instance.new("UIStroke")
  uiStroke.Color = Color3.fromRGB(90, 175, 255)
  uiStroke.Thickness = 1
  uiStroke.Transparency = 0.35
  uiStroke.Parent = panel

  local uiGradient = Instance.new("UIGradient")
  uiGradient.Rotation = 90

  uiGradient.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 0.6),
  })

  uiGradient.Parent = panel

  local textLabel = Instance.new("TextLabel")
  textLabel.BackgroundTransparency = 1
  textLabel.Position = UDim2.new(0, 10, 0, 6)
  textLabel.Size = UDim2.new(1, -20, 0, 14)
  textLabel.Font = Enum.Font.GothamBold
  textLabel.TextSize = 10
  textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
  textLabel.TextXAlignment = Enum.TextXAlignment.Left
  textLabel.Text = "ENEMY SCANNER"
  textLabel.Parent = panel

  local frame = Instance.new("Frame")
  frame.Position = UDim2.new(0, 10, 0, 22)
  frame.Size = UDim2.new(1, -20, 0, 1)
  frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
  frame.BorderSizePixel = 0
  frame.Parent = panel

  local list12 = Instance.new("ScrollingFrame")
  list12.Name = "List"
  list12.Position = UDim2.new(0, 6, 0, 26)
  list12.Size = UDim2.new(1, -12, 1, -30)
  list12.BackgroundTransparency = 1
  list12.BorderSizePixel = 0
  list12.ScrollBarThickness = 2
  list12.ScrollBarImageColor3 = Color3.fromRGB(90, 175, 255)
  list12.CanvasSize = UDim2.new(0, 0, 0, 0)
  list12.AutomaticCanvasSize = Enum.AutomaticSize.Y
  list12.ScrollingDirection = Enum.ScrollingDirection.Y
  list12.ElasticBehavior = Enum.ElasticBehavior.Never

  local uiListLayout = Instance.new("UIListLayout")
  uiListLayout.Padding = UDim.new(0, 3)
  uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
  uiListLayout.Parent = list12

  return panel, list12
end

local f46

local function f47()
  if not v12.EnemyScanner then
    if scanner.Gui then
      scanner.Gui.Enabled = false
    end

    return
  end

  if not scanner.Gui then
    makeTextLabel()
  end

  scanner.Gui.Enabled = true
  local now8 = os.clock()

  if now8 < scanner.Next then
    return
  end

  scanner.Next = now8 + 0.35
  local count4 = 0

  for _, value53 in ipairs(players:GetPlayers()) do
    if value53 ~= localPlayer then
      local character3 = value53.Character
      local v139 = v16.Root(character3)
      local v140 = v16.Humanoid(character3)

      if character3 and v139 and v140 and v140.Health > 0 then
        local magnitude6 = (v139.Position - currentCamera.CFrame.Position).Magnitude

        if magnitude6 <= v12.EnemyScannerRange then
          local v141 = v16.ToolName(character3)

          if v141 ~= "" then
            count4 = count4 + 1
            local instance13 = f46(count4)

            if instance13 then
              local v142 = v16.WallClear(v139.Position + Vector3.new(0, 1, 0), character3)
              local v143 = v142 and "Open" or "Wall"

              local color2 = v142
              color2 = v142 and Color3.fromRGB(120, 230, 140)

              local color3 = color2
              color3 = color2 or Color3.fromRGB(255, 120, 120)

              instance13.Visible = true
              local name5 = instance13:FindFirstChild("Name")

              if name5 then
                name5.Text = value53.DisplayName or value53.Name
              end

              local info = instance13:FindFirstChild("Info")

              if info then
                info.Text = v141 .. "  |  " .. tostring(math.floor(magnitude6)) .. "m  |  "
                  .. v143

                info.TextColor3 = color3
              end

              local accent = instance13:FindFirstChild("Accent")

              if accent then
                accent.BackgroundColor3 = color3
              end
            end
          end
        end
      end
    end
  end

  for k = count4 + 1, #scanner.Rows do
    if scanner.Rows[k] then
      scanner.Rows[k].Visible = false
    end
  end

  if count4 == 0 then
    local instance14 = f46(1)

    if instance14 then
      instance14.Visible = true
      local name6 = instance14:FindFirstChild("Name")

      if name6 then
        name6.Text = "No armed players within " .. tostring(v12.EnemyScannerRange) .. "m"
      end

      local info2 = instance14:FindFirstChild("Info")

      if info2 then
        info2.Text = ""
      end

      local accent2 = instance14:FindFirstChild("Accent")

      if accent2 then
        accent2.BackgroundColor3 = Color3.fromRGB(90, 90, 90)
      end
    end
  end
end

function f46(key10)
  local instance15 = scanner.Rows[key10]

  if instance15 and instance15.Parent then
    return instance15
  end

  local list13 = scanner.Gui and scanner.Gui:FindFirstChild("Panel")
    and scanner.Gui.Panel:FindFirstChild("List")

  if not list13 then
    return nil
  end

  local frame2 = Instance.new("Frame")
  frame2.BackgroundColor3 = Color3.fromRGB(19, 19, 19)
  frame2.BackgroundTransparency = 0.25
  frame2.BorderSizePixel = 0
  frame2.Size = UDim2.new(1, 0, 0, 24)
  frame2.LayoutOrder = key10
  frame2.Parent = list13

  local uiCorner2 = Instance.new("UICorner")
  uiCorner2.CornerRadius = UDim.new(0, 4)
  uiCorner2.Parent = frame2

  local accent3 = Instance.new("Frame")
  accent3.Name = "Accent"
  accent3.Size = UDim2.new(0, 2, 1, 0)
  accent3.BackgroundColor3 = Color3.fromRGB(90, 175, 255)
  accent3.BorderSizePixel = 0
  accent3.Parent = frame2

  local uiCorner3 = Instance.new("UICorner")
  uiCorner3.CornerRadius = UDim.new(0, 2)
  uiCorner3.Parent = accent3

  local name7 = Instance.new("TextLabel")
  name7.Name = "Name"
  name7.BackgroundTransparency = 1
  name7.Position = UDim2.new(0, 8, 0, 1)
  name7.Size = UDim2.new(1, -16, 0, 11)
  name7.Font = Enum.Font.GothamBold
  name7.TextSize = 10
  name7.TextColor3 = Color3.fromRGB(255, 255, 255)
  name7.TextXAlignment = Enum.TextXAlignment.Left
  name7.Parent = frame2

  local info3 = Instance.new("TextLabel")
  info3.Name = "Info"
  info3.BackgroundTransparency = 1
  info3.Position = UDim2.new(0, 8, 0, 12)
  info3.Size = UDim2.new(1, -16, 0, 10)
  info3.Font = Enum.Font.Gotham
  info3.TextSize = 9
  info3.TextColor3 = Color3.fromRGB(150, 150, 150)
  info3.TextXAlignment = Enum.TextXAlignment.Left
  info3.Parent = frame2

  scanner.Rows[key10] = frame2
  return frame2
end

burmaldaFust.UpdateScanner = f47

movement = {
  Flying = false,
  FlyConn = nil,
  FlyBV = nil,
  FlyBG = nil,
  Next = 0,
}

local function f48()
  if movement.NoclipConn then
    movement.NoclipConn:Disconnect()
    movement.NoclipConn = nil
  end
end

burmaldaFust.Movement = movement

local function f50()
  local v144 = v16.Humanoid()

  if not v144 then
    return
  end

  if f49() then
    v144.WalkSpeed = 16
    v144.JumpPower = 50
    v144.UseJumpPower = true

    return
  end

  if v12.Speed then
    v144.WalkSpeed = v12.SpeedValue
  end

  if v12.HighJump then
    v144.UseJumpPower = true
    v144.JumpPower = v12.JumpHeight
  end
end

local function f51()
  if movement.FlyBV then
    movement.FlyBV:Destroy()
  end

  if movement.FlyBG then
    movement.FlyBG:Destroy()
  end

  if movement.FlyConn then
    movement.FlyConn:Disconnect()
  end

  movement.FlyBV = nil
  movement.FlyBG = nil
  movement.FlyConn = nil
  movement.Flying = false
end

function f49()
  return v12.AntiCheatMode == true
end

local function makeBodyVelocity()
  if movement.Flying then
    return
  end

  local v145 = v16.Character()
  local parent4 = v16.Root(v145)

  if not parent4 then
    return
  end

  movement.Flying = true

  local qwertyFlyBV = Instance.new("BodyVelocity")
  qwertyFlyBV.Name = "QwertyFlyBV"
  qwertyFlyBV.MaxForce = Vector3.new(100000, 100000, 100000)
  qwertyFlyBV.Velocity = Vector3.zero
  qwertyFlyBV.Parent = parent4

  local qwertyFlyBG = Instance.new("BodyGyro")
  qwertyFlyBG.Name = "QwertyFlyBG"
  qwertyFlyBG.MaxTorque = Vector3.new(100000, 100000, 100000)
  qwertyFlyBG.P = 1000
  qwertyFlyBG.D = 50
  qwertyFlyBG.CFrame = parent4.CFrame
  qwertyFlyBG.Parent = parent4

  movement.FlyBV = qwertyFlyBV
  movement.FlyBG = qwertyFlyBG

  movement.FlyConn = runService.Heartbeat:Connect(function()
    if not v12.Fly or f49() or burmaldaFust.Unloaded then
      if qwertyFlyBV then
        qwertyFlyBV:Destroy()
      end

      if qwertyFlyBG then
        qwertyFlyBG:Destroy()
      end

      movement.FlyBV = nil
      movement.FlyBG = nil

      if movement.FlyConn then
        movement.FlyConn:Disconnect()
        movement.FlyConn = nil
      end

      movement.Flying = false
      return
    end

    local currentCamera3 = workspace.CurrentCamera

    if not currentCamera3 then
      return
    end

    local zero = Vector3.zero

    if userInputService:IsKeyDown(Enum.KeyCode.W) then
      zero = zero + currentCamera3.CFrame.LookVector
    end

    if userInputService:IsKeyDown(Enum.KeyCode.S) then
      zero = zero - currentCamera3.CFrame.LookVector
    end

    if userInputService:IsKeyDown(Enum.KeyCode.A) then
      zero = zero - currentCamera3.CFrame.RightVector
    end

    if userInputService:IsKeyDown(Enum.KeyCode.D) then
      zero = zero + currentCamera3.CFrame.RightVector
    end

    if userInputService:IsKeyDown(Enum.KeyCode.Space) then
      zero = zero + Vector3.new(0, 1, 0)
    end

    if userInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
      zero = zero - Vector3.new(0, 1, 0)
    end

    if zero.Magnitude > 0 then
      zero = zero.Unit * v12.FlySpeed
    end

    qwertyFlyBV.Velocity = zero
    qwertyFlyBG.CFrame = currentCamera3.CFrame
  end)
end

local function f52()
  if movement.NoclipConn then
    return
  end

  movement.NoclipConn = runService.Stepped:Connect(function()
    if not v12.Noclip or f49() or burmaldaFust.Unloaded then
      if movement.NoclipConn then
        movement.NoclipConn:Disconnect()
        movement.NoclipConn = nil
      end

      return
    end

    local instance16 = v16.Character()

    if instance16 then
      for _, value54 in ipairs(instance16:GetDescendants()) do
        if value54:IsA("BasePart") then
          pcall(function() value54.CanCollide = false end)
        end
      end
    end
  end)
end

local v146 = { Conn = nil }

local function f53()
  if v146.Conn then
    return
  end

  v146.Conn = userInputService.JumpRequest:Connect(function()
    if not v12.InfiniteJump or f49() or burmaldaFust.Unloaded then
      return
    end

    local v147 = v16.Humanoid()

    if v147 then
      pcall(function() v147:ChangeState(Enum.HumanoidStateType.Jumping) end)
    end
  end)
end

local function f54()
  if movement.JumpCooldownConn then
    return
  end

  movement.JumpCooldownConn = runService.Heartbeat:Connect(function()
    if not v12.NoJumpCooldown or f49() or burmaldaFust.Unloaded then
      if movement.JumpCooldownConn then
        movement.JumpCooldownConn:Disconnect()
        movement.JumpCooldownConn = nil
      end

      return
    end

    local v148 = v16.Humanoid()

    if v148 then
      pcall(function()
        v148:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
        v148.JumpPower = 50
      end)
    end
  end)
end

local function f55()
  if movement.FallConn then
    return
  end

  movement.FallHP = 100

  movement.FallConn = runService.Heartbeat:Connect(function()
    if not v12.FallDamage or burmaldaFust.Unloaded then
      if movement.FallConn then
        movement.FallConn:Disconnect()
        movement.FallConn = nil
      end

      return
    end

    local v149 = v16.Humanoid()

    if v149 then
      local getState = v149:GetState()

      if getState == Enum.HumanoidStateType.Freefall then
        movement.FallHP = v149.Health
      elseif getState == Enum.HumanoidStateType.Landed then
        if v149.Health < movement.FallHP then
          pcall(function() v149.Health = movement.FallHP end)
        end
      end
    end
  end)
end

local v150 = { Conn = nil }

local function f56()
  if v150.Conn then
    return
  end

  v150.Conn = runService.Heartbeat:Connect(function()
    if not v12.AntiAim or f49() or burmaldaFust.Unloaded then
      if v150.Conn then
        v150.Conn:Disconnect()
        v150.Conn = nil
      end

      return
    end

    local v151 = v16.Character()
    local v152 = v16.Root(v151)

    if not v152 then
      return
    end

    local now9 = os.clock()
    local v153 = math.sin(now9 * 15)
    local v154 = math.sin(now9 * 9)

    v152.CFrame = CFrame.new(v152.Position)
      * CFrame.Angles(math.rad(v154 * 45), math.rad(v153 * 180), 0)
  end)
end

local function f57()
  if v150.Conn then
    v150.Conn:Disconnect()
    v150.Conn = nil
  end
end

freeCam = {
  Active = false,
  Conn = nil,
  Drone = nil,
  SavedCamType = nil,
  SavedControl = nil,
  SavedSubject = nil,
  SavedWalkSpeed = nil,
  SavedJumpPower = nil,
}

burmaldaFust.FreeCam = freeCam

local function f58()
  if not freeCam.Active then
    return
  end

  freeCam.Active = false

  if freeCam.Conn then
    freeCam.Conn:Disconnect()
    freeCam.Conn = nil
  end

  local currentCamera4 = workspace.CurrentCamera

  if currentCamera4 then
    currentCamera4.CameraType = freeCam.SavedCamType or Enum.CameraType.Custom

    if freeCam.SavedSubject then
      currentCamera4.CameraSubject = freeCam.SavedSubject
    end
  end
end

local function f59()
  if freeCam.Active then
    return
  end

  freeCam.Active = true
  local currentCamera5 = workspace.CurrentCamera

  if not currentCamera5 then
    return
  end

  freeCam.SavedCamType = currentCamera5.CameraType
  freeCam.SavedSubject = currentCamera5.CameraSubject
  freeCam.CamCFrame = currentCamera5.CFrame

  currentCamera5.CameraType = Enum.CameraType.Scriptable

  freeCam.Conn = runService.RenderStepped:Connect(function(delta)
    if not v12.FreeCam or burmaldaFust.Unloaded then
      stopFreeCam()
      return
    end

    local currentCamera6 = workspace.CurrentCamera

    if not currentCamera6 then
      return
    end

    local v155 = (v12.FreeCamSpeed or 50) * delta

    if userInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
      v155 = v155 * 3
    end

    local lookVector = freeCam.CamCFrame.LookVector
    local rightVector = freeCam.CamCFrame.RightVector
    local zero2 = Vector3.zero

    if userInputService:IsKeyDown(Enum.KeyCode.W) then
      zero2 = zero2 + lookVector
    end

    if userInputService:IsKeyDown(Enum.KeyCode.S) then
      zero2 = zero2 - lookVector
    end

    if userInputService:IsKeyDown(Enum.KeyCode.A) then
      zero2 = zero2 - rightVector
    end

    if userInputService:IsKeyDown(Enum.KeyCode.D) then
      zero2 = zero2 + rightVector
    end

    if userInputService:IsKeyDown(Enum.KeyCode.Space) then
      zero2 = zero2 + Vector3.new(0, 1, 0)
    end

    if userInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
      zero2 = zero2 - Vector3.new(0, 1, 0)
    end

    if zero2.Magnitude > 0 then
      freeCam.CamCFrame = freeCam.CamCFrame + zero2.Unit * v155
    end

    currentCamera6.CFrame = freeCam.CamCFrame
  end)
end

thirdPerson = {
  Active = false,
  SavedCamType = nil,
  SavedMinZoom = nil,
  SavedMaxZoom = nil,
  SavedFOV = nil,
}

burmaldaFust.ThirdPerson = thirdPerson

local function f60()
  if thirdPerson.Active then
    return
  end

  local currentCamera7 = workspace.CurrentCamera

  if not currentCamera7 then
    return
  end

  thirdPerson.Active = true
  thirdPerson.SavedCamType = currentCamera7.CameraType
  thirdPerson.SavedMinZoom = localPlayer.CameraMinZoomDistance
  thirdPerson.SavedMaxZoom = localPlayer.CameraMaxZoomDistance
  thirdPerson.SavedFOV = currentCamera7.FieldOfView

  currentCamera7.CameraType = Enum.CameraType.Custom
  local instance17 = v16.Character()
  local humanoid6 = instance17 and instance17:FindFirstChildOfClass("Humanoid")

  if humanoid6 then
    currentCamera7.CameraSubject = humanoid6
  end

  pcall(function()
    localPlayer.CameraMinZoomDistance = v12.ThirdPersonMinZoom or 0.5
    localPlayer.CameraMaxZoomDistance = v12.ThirdPersonDistance or 12
  end)
end

local function f61()
  if not thirdPerson.Active then
    return
  end

  thirdPerson.Active = false
  local currentCamera8 = workspace.CurrentCamera

  if currentCamera8 then
    currentCamera8.CameraType = thirdPerson.SavedCamType or Enum.CameraType.Custom
    currentCamera8.FieldOfView = thirdPerson.SavedFOV or 70
  end

  pcall(function()
    localPlayer.CameraMinZoomDistance = thirdPerson.SavedMinZoom or 0.5
    localPlayer.CameraMaxZoomDistance = thirdPerson.SavedMaxZoom or 128
  end)
end

v156 = {}

function v156.applyFullBright()
  if not v12.FullBright then
    return
  end

  pcall(function()
    lighting.Brightness = 3
    lighting.OutdoorAmbient = Color3.fromRGB(200, 200, 200)
    lighting.Ambient = Color3.fromRGB(200, 200, 200)
    lighting.ClockTime = 12
  end)
end

function v156.applyRemoveFog()
  if not v12.RemoveFog then
    return
  end

  pcall(function()
    lighting.FogEnd = 1000000
    lighting.FogStart = 1000000

    local atmosphere = lighting:FindFirstChildOfClass("Atmosphere")

    if atmosphere then
      atmosphere.Density = 0
      atmosphere.Haze = 0
    end
  end)
end

function v156.applyHideGrass()
  local terrain = workspace:FindFirstChildOfClass("Terrain")

  if not terrain then
    return
  end

  pcall(function()
    if type(sethiddenproperty) == "function" then
      sethiddenproperty(terrain, "Decoration", not v12.HideGrass)
    else
      terrain.Decoration = not v12.HideGrass
    end
  end)
end

local function f62()
  if movement.WaterConn then
    return
  end

  movement.WaterConn = runService.Stepped:Connect(function()
    if not v12.WalkOnWater or burmaldaFust.Unloaded then
      if movement.WaterConn then
        movement.WaterConn:Disconnect()
        movement.WaterConn = nil
      end

      return
    end

    local v157 = v16.Character()
    local v158 = v16.Root(v157)

    if v158 then
      pcall(function() v158.CanCollide = true end)
    end
  end)
end

v159 = { Gui = nil, Labels = {}, Conn = nil }

function v159.create()
  if v159.Gui then
    return
  end

  local playerGui2 = localPlayer:WaitForChild("PlayerGui")

  local qwertyHUD = Instance.new("ScreenGui")
  qwertyHUD.Name = "QwertyHUD"
  qwertyHUD.ResetOnSpawn = false
  qwertyHUD.IgnoreGuiInset = true
  qwertyHUD.DisplayOrder = 999996
  qwertyHUD.Parent = playerGui2

  v159.Gui = qwertyHUD

  local frame3 = Instance.new("Frame")
  frame3.AnchorPoint = Vector2.new(0.5, 0)
  frame3.Position = UDim2.new(0.5, 0, 0, 10)
  frame3.Size = UDim2.new(0, 300, 0, 28)
  frame3.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
  frame3.BackgroundTransparency = 0.1
  frame3.BorderSizePixel = 0
  frame3.Parent = qwertyHUD

  local uiCorner4 = Instance.new("UICorner")
  uiCorner4.CornerRadius = UDim.new(0, 6)
  uiCorner4.Parent = frame3

  local uiStroke2 = Instance.new("UIStroke")
  uiStroke2.Color = Color3.fromRGB(255, 255, 255)
  uiStroke2.Thickness = 1
  uiStroke2.Transparency = 0.7
  uiStroke2.Parent = frame3

  local textLabel2 = Instance.new("TextLabel")
  textLabel2.BackgroundTransparency = 1
  textLabel2.Size = UDim2.new(1, 0, 1, 0)
  textLabel2.Font = Enum.Font.GothamBold
  textLabel2.TextSize = 12
  textLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
  textLabel2.Text = "FPS: 0 | Ping: 0 | Speed: 0"
  textLabel2.Parent = frame3

  v159.Label = textLabel2
end

local function f63()
  if movement.PromptConn then
    return
  end

  movement.PromptConn = runService.Heartbeat:Connect(function()
    if not v12.InstantProximityPrompt or burmaldaFust.Unloaded then
      if movement.PromptConn then
        movement.PromptConn:Disconnect()
        movement.PromptConn = nil
      end

      return
    end

    for _, value55 in ipairs(workspace:GetDescendants()) do
      if value55:IsA("ProximityPrompt") and value55.Enabled then
        pcall(function() fireproximityprompt(value55) end)
      end
    end
  end)
end

function v159.update()
  if not v159.Gui then
    return
  end

  v159.Gui.Enabled = v12.HUD

  if not v12.HUD or not v159.Label then
    return
  end

  local rounded = 0

  pcall(function()
    local v160 = workspace
    rounded = math.floor(v160:GetRealPhysicsFPS() + 0.5)
  end)

  local rounded2 = 0

  pcall(function()
    rounded2 = math.floor(statsService.Network.ServerStatsItem["Data Ping"]:GetValue())
  end)

  local rounded3 = 0
  local v161 = v16.Root()

  if v161 then
    local assemblyLinearVelocity5 = v161.AssemblyLinearVelocity

    rounded3 = math.floor(Vector3.new(
      assemblyLinearVelocity5.X, 0, assemblyLinearVelocity5.Z
    ).Magnitude + 0.5)
  end

  v159.Label.Text = "FPS: " .. rounded .. " | Ping: " .. rounded2 .. " | Speed: " .. rounded3
end

local function f64()
  if movement.RespawnConn then
    return
  end

  movement.RespawnConn = runService.Heartbeat:Connect(function()
    if not v12.AutoRespawn or burmaldaFust.Unloaded then
      if movement.RespawnConn then
        movement.RespawnConn:Disconnect()
        movement.RespawnConn = nil
      end

      return
    end

    local v162 = v16.Humanoid()

    if v162 and v162.Health <= 0 then
      pcall(function() localPlayer:LoadCharacter() end)
    end
  end)
end

local function f65()
  if not localPlayer.Idled then
    return
  end

  localPlayer.Idled:Connect(function()
    if not v12.AntiAFK or burmaldaFust.Unloaded then
      return
    end

    pcall(function()
      virtualUser:CaptureController()
      virtualUser:ClickButton2(Vector2.new())
    end)
  end)
end

local function f66()
  if not v12.AutoTool then
    return
  end

  local instance18 = v16.Character()
  local instance19 = v16.Humanoid(instance18)

  if not instance19 then
    return
  end

  local v163
  local v164 = 0

  for _, value56 in ipairs(instance18:GetChildren()) do
    if value56:IsA("Tool") then
      local v165 = #value56.Name

      if v165 > v164 then
        v164 = v165
        v163 = value56
      end
    end
  end

  if v163 and instance19:FindFirstChildOfClass("Tool") ~= v163 then
    pcall(function() instance19:EquipTool(v163) end)
  end
end

local v166 = { Next = 0 }

local function f67()
  if not v12.AutoLoot then
    return
  end

  local now10 = os.clock()

  if now10 < v166.Next then
    return
  end

  v166.Next = now10 + 0.5
  local v167 = v16.Character()
  local v168 = v16.Root(v167)

  if not v168 then
    return
  end

  for _, value57 in ipairs(workspace:GetDescendants()) do
    if value57:IsA("ProximityPrompt") and value57.Enabled then
      local parent5 = value57.Parent

      if parent5 and parent5:IsA("BasePart") then
        if (parent5.Position - v168.Position).Magnitude <= v12.AutoLootRange then
          pcall(function() fireproximityprompt(value57) end)
        end
      end
    end
  end
end

local function f68()
  if not v12.AdminCheck then
    return
  end

  for _, value58 in ipairs(players:GetPlayers()) do
    if value58 ~= localPlayer then
      local getRankInGroup = 0
      pcall(function() getRankInGroup = value58:GetRankInGroup(game.CreatorId) end)

      if getRankInGroup >= 250 then
        pcall(function()
          local humanoid7 = value58.Character and value58.Character:FindFirstChild("Humanoid")
		-- crack by insacy
          if humanoid7 then
            humanoid7.Health = 0
          end
        end)
      end
    end
  end
end

v169 = { Highlight = nil, LastModel = nil }

local function makeHighlight2()
  if not v12.GunChams then
    if v169.Highlight then
      pcall(function() v169.Highlight:Destroy() end)
      v169.Highlight = nil
    end

    return
  end

  local instance20 = v16.Character()

  if not instance20 then
    return
  end

  local tool2 = instance20:FindFirstChildOfClass("Tool")
  local model4 = tool2 and tool2:FindFirstChild("Model")

  if model4 ~= v169.LastModel then
    if v169.Highlight then
      pcall(function() v169.Highlight:Destroy() end)
      v169.Highlight = nil
    end

    if model4 then
      v169.Highlight = Instance.new("Highlight")
      v169.Highlight.Adornee = model4
      v169.Highlight.FillColor = v12.GunChamsColor
      v169.Highlight.OutlineColor = v12.GunChamsColor
      v169.Highlight.FillTransparency = v12.GunChamsTransparency
      v169.Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
      v169.Highlight.Parent = model4
      v169.LastModel = model4
    end
  end
end

local function f69()
  if not v12.AutoFarm then
    return
  end

  local v170 = v16.Root()

  if not v170 then
    return
  end

  local autoFarmRange = v12.AutoFarmRange
  local v171
  local nodes = workspace:FindFirstChild("Nodes") or workspace:FindFirstChild("OreNodes")

  if nodes then
    for _, value59 in ipairs(nodes:GetChildren()) do
      local rock = value59:FindFirstChild("Rock") or value59:FindFirstChild("Trunk")
        or v16.FindPart(value59)

      if rock then
        local magnitude7 = (rock.Position - v170.Position).Magnitude

        if magnitude7 < autoFarmRange then
          autoFarmRange = magnitude7
          v171 = rock
        end
      end
    end
  end

  local v172

  if v171 then
    local v173 = v16.Character()
    v172 = v16.Humanoid(v173)

    if v172 and autoFarmRange > 8 then
      pcall(function() v172:MoveTo(v171.Position) end)
    end
  end
end

local function f70()
  if not v12.FastPlace then
    return
  end

  pcall(function()
    local v174 = v16.Character()

    if v174 then
      local v175 = v16.Humanoid(v174)

      if v175 then
        v175.WalkSpeed = math.max(v175.WalkSpeed, 20)
      end
    end
  end)
end

v176 = { Gui = nil, Log = {} }

local function makeTextLabel2()
  if v176.Conn then
    return
  end

  local playerGui3 = localPlayer:WaitForChild("PlayerGui")

  local qwertyChatSpy = Instance.new("ScreenGui")
  qwertyChatSpy.Name = "QwertyChatSpy"
  qwertyChatSpy.ResetOnSpawn = false
  qwertyChatSpy.IgnoreGuiInset = true
  qwertyChatSpy.DisplayOrder = 999995
  qwertyChatSpy.Parent = playerGui3

  v176.Gui = qwertyChatSpy

  local panel2 = Instance.new("Frame")
  panel2.Name = "Panel"
  panel2.AnchorPoint = Vector2.new(0, 1)
  panel2.Position = UDim2.new(0, 12, 1, -12)
  panel2.Size = UDim2.new(0, 320, 0, 180)
  panel2.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
  panel2.BackgroundTransparency = 0.1
  panel2.BorderSizePixel = 0
  panel2.Parent = qwertyChatSpy

  local uiCorner5 = Instance.new("UICorner")
  uiCorner5.CornerRadius = UDim.new(0, 8)
  uiCorner5.Parent = panel2

  local uiStroke3 = Instance.new("UIStroke")
  uiStroke3.Color = Color3.fromRGB(255, 255, 255)
  uiStroke3.Thickness = 1
  uiStroke3.Transparency = 0.6
  uiStroke3.Parent = panel2

  local textLabel3 = Instance.new("TextLabel")
  textLabel3.BackgroundTransparency = 1
  textLabel3.Position = UDim2.new(0, 10, 0, 6)
  textLabel3.Size = UDim2.new(1, -20, 0, 18)
  textLabel3.Font = Enum.Font.GothamBold
  textLabel3.TextSize = 12
  textLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
  textLabel3.TextXAlignment = Enum.TextXAlignment.Left
  textLabel3.Text = "CHAT SPY"
  textLabel3.Parent = panel2

  local list14 = Instance.new("ScrollingFrame")
  list14.Name = "List"
  list14.Position = UDim2.new(0, 6, 0, 28)
  list14.Size = UDim2.new(1, -12, 1, -34)
  list14.BackgroundTransparency = 1
  list14.BorderSizePixel = 0
  list14.ScrollBarThickness = 2
  list14.ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
  list14.CanvasSize = UDim2.new(0, 0, 0, 0)
  list14.AutomaticCanvasSize = Enum.AutomaticSize.Y

  local uiListLayout2 = Instance.new("UIListLayout")
  uiListLayout2.Padding = UDim.new(0, 2)
  uiListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
  uiListLayout2.Parent = list14

  v176.List = list14
  v176.Conn = true

  local function makeTextLabel3(text7)
    text7.Chatted:Connect(function(message)
      if not v12.ChatSpy or burmaldaFust.Unloaded then
        return
      end

      local textLabel4 = Instance.new("TextLabel")
      textLabel4.BackgroundTransparency = 1
      textLabel4.Size = UDim2.new(1, 0, 0, 14)
      textLabel4.Font = Enum.Font.Gotham
      textLabel4.TextSize = 11
      textLabel4.TextXAlignment = Enum.TextXAlignment.Left
      textLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
      textLabel4.Text = text7.Name .. ": " .. message
      textLabel4.Parent = list14

      task.delay(15, function()
        if textLabel4.Parent then
          textLabel4:Destroy()
        end
      end)

      local getChildren = list14:GetChildren()

      if #getChildren > 50 then
        for m = 1, #getChildren - 50 do
          if getChildren[m]:IsA("TextLabel") then
            getChildren[m]:Destroy()
          end
        end
      end
    end)
  end

  for _, value60 in ipairs(players:GetPlayers()) do
    makeTextLabel3(value60)
  end

  v176.PlayerAddedConn = players.PlayerAdded:Connect(makeTextLabel3)
end

local function f71()
  if not v12.AutoDrink then
    return
  end

  local v177 = v16.Humanoid()

  if v177 and v177.Health < v177.MaxHealth * 0.5 then
    local instance21 = v16.Character()

    if instance21 then
      for _, value61 in ipairs(instance21:GetChildren()) do
        if value61:IsA("Tool")
          and (string.find(string.lower(value61.Name), "water", 1, true)
            or string.find(string.lower(value61.Name), "drink", 1, true)) then
          pcall(function() v177:EquipTool(value61) end)
          break
        end
      end
    end
  end
end

local function f72()
  if not v12.AutoBandage then
    return
  end

  local v178 = v16.Humanoid()

  if v178 and v178.Health < v178.MaxHealth * 0.5 then
    local instance22 = v16.Character()

    if instance22 then
      for _, value62 in ipairs(instance22:GetChildren()) do
        if value62:IsA("Tool") and string.find(string.lower(value62.Name), "bandage", 1, true) then
          pcall(function() v178:EquipTool(value62) end)
          break
        end
      end
    end
  end
end

local function f73()
  if not v12.NoHUD then
    return
  end

  pcall(function()
    local playerGui4 = localPlayer:FindFirstChild("PlayerGui")

    if not playerGui4 then
      return
    end

    for _, value63 in ipairs(playerGui4:GetChildren()) do
      if value63:IsA("ScreenGui") and value63.Name ~= "QwertyScanner"
        and value63.Name ~= "QwertyHUD" and value63.Name ~= "QwertyChatSpy"
        and value63 ~= qwertyHUBWindow.Gui then
        value63.Enabled = false
      end
    end
  end)
end

local function f74()
  if not v12.NoClipCamera then
    return
  end

  pcall(function()
    local currentCamera9 = workspace.CurrentCamera

    if currentCamera9 then
      currentCamera9.CFrame = CFrame.new(currentCamera9.CFrame.Position)
    end
  end)
end

local v179 = { Conn = nil, Next = 0 }

local function f75()
  if v179.Conn then
    return
  end

  v179.Conn = runService.Heartbeat:Connect(function()
    if not v12.SpamKillLog or burmaldaFust.Unloaded then
      if v179.Conn then
        v179.Conn:Disconnect()
        v179.Conn = nil
      end

      return
    end

    local now11 = os.clock()

    if now11 < v179.Next then
      return
    end

    v179.Next = now11 + 3

    for _, value64 in ipairs(players:GetPlayers()) do
      if value64 ~= localPlayer then
        local character4 = value64.Character
        local v180 = v16.Humanoid(character4)

        if v180 and v180.Health <= 0 then
          pcall(function() value64:FindFirstChild("KilledBy") end)
        end
      end
    end
  end)
end

do
  local v181 = {
    Entries = {},
    Labels = {},
    LabelIndex = 0,
    NextScan = 0,
    Seen = {},
  }

  local function f76()
    local now12 = os.clock()

    if now12 < v181.NextScan then
      return
    end

    v181.NextScan = now12 + 1.5
    v181.Entries = {}
    v181.Seen = {}

    local v182 = v16.Character()

    for _, value65 in ipairs({
      workspace:FindFirstChild("Npcs"), workspace:FindFirstChild("Corpses"),
      workspace:FindFirstChild("DeadBodies"), workspace:FindFirstChild("Bags"),
      workspace:FindFirstChild("LootBags"),
    }) do
      if value65 then
        for _, value66 in ipairs(value65:GetDescendants()) do
          if value66:IsA("Model") and value66 ~= v182 then
            local lower5 = string.lower(value66.Name)

            if string.find(lower5, "sleeper", 1, true)
              or string.find(lower5, "sleeping", 1, true)
              or string.find(lower5, "ragdoll", 1, true)
              or string.find(lower5, "deadbody", 1, true)
              or string.find(lower5, "dead_body", 1, true)
              or string.find(lower5, "corpse", 1, true) then
              if not v181.Seen[value66] then
                v181.Seen[value66] = true

                local part6 = v16.FindPart(value66, {
                  "Head", "Torso", "UpperTorso", "HumanoidRootPart",
                })

                if part6 then
                  local humanoid8 = value66:FindFirstChildOfClass("Humanoid")
                  local displayName2 = humanoid8 and humanoid8.DisplayName or value66.Name

                  table.insert(v181.Entries, {
                    Model = value66,
                    Part = part6,
                    Name = displayName2,
                  })
                end
              end
            end
          end
        end
      end
    end
  end

  local radar = {
    Gui = nil,
    Frame = nil,
    Dots = {},
    SelfDot = nil,
    NextFind = 0,
  }

  burmaldaFust.Radar = radar

  local function getPosition(character5)
    if not character5 then
      return nil
    end

    local humanoidRootPart = character5:FindFirstChild("HumanoidRootPart")

    if humanoidRootPart and humanoidRootPart:IsA("BasePart") then
      return humanoidRootPart.Position
    end

    for _, value67 in ipairs({ "UpperTorso", "Torso", "LowerTorso", "Head" }) do
      local findFirstChild9 = character5:FindFirstChild(value67)

      if findFirstChild9 and findFirstChild9:IsA("BasePart") then
        return findFirstChild9.Position
      end
    end

    return nil
  end

  local function f77(p31)
    if not p31 or p31 == localPlayer then
      return true
    end

    if p31.Team and p31.Team == localPlayer.Team then
      return true
    end

    if v16 and v16.IsTeammate then
      local ok21, result15 = pcall(v16.IsTeammate, p31)

      if ok21 and result15 then
        return true
      end
    end

    return false
  end

  function radar.Create()
    if radar.Gui then
      return
    end

    local qwertyMinimap = Instance.new("ScreenGui")
    qwertyMinimap.Name = "QwertyMinimap"
    qwertyMinimap.ResetOnSpawn = false
    qwertyMinimap.IgnoreGuiInset = true
    qwertyMinimap.DisplayOrder = 2147483647
    qwertyMinimap.Parent = localPlayer:WaitForChild("PlayerGui")

    radar.Gui = qwertyMinimap

    local frame4 = Instance.new("Frame")
    frame4.AnchorPoint = Vector2.new(1, 0)
    frame4.Position = UDim2.new(1, -16, 0, 16)
    frame4.Size = UDim2.new(0, 150, 0, 150)
    frame4.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
    frame4.BackgroundTransparency = 0.25
    frame4.BorderSizePixel = 0
    frame4.ClipsDescendants = true
    frame4.Parent = qwertyMinimap

    radar.Frame = frame4

    local uiCorner6 = Instance.new("UICorner")
    uiCorner6.CornerRadius = UDim.new(1, 0)
    uiCorner6.Parent = frame4

    local uiStroke4 = Instance.new("UIStroke")
    uiStroke4.Color = Color3.fromRGB(90, 175, 255)
    uiStroke4.Thickness = 1
    uiStroke4.Transparency = 0.2
    uiStroke4.Parent = frame4

    local frame5 = Instance.new("Frame")
    frame5.Size = UDim2.new(0, 6, 0, 6)
    frame5.AnchorPoint = Vector2.new(0.5, 0.5)
    frame5.Position = UDim2.new(0.5, 0, 0.5, 0)
    frame5.BackgroundColor3 = Color3.fromRGB(120, 230, 140)
    frame5.BorderSizePixel = 0
    frame5.Parent = frame4

    local uiCorner7 = Instance.new("UICorner")
    uiCorner7.CornerRadius = UDim.new(1, 0)
    uiCorner7.Parent = frame5

    radar.SelfDot = frame5

    local frame6 = Instance.new("Frame")
    frame6.Size = UDim2.new(0, 1, 0, 8)
    frame6.AnchorPoint = Vector2.new(0.5, 0)
    frame6.Position = UDim2.new(0.5, 0, 0, 2)
    frame6.BackgroundColor3 = Color3.fromRGB(90, 175, 255)
    frame6.BackgroundTransparency = 0.3
    frame6.BorderSizePixel = 0
    frame6.Parent = frame4
  end

  local function makeTextLabel4(key11)
    local v183 = radar.Dots[key11]

    if v183 then
      return v183
    end

    local frame7 = Instance.new("Frame")
    frame7.BackgroundTransparency = 1
    frame7.Size = UDim2.new(0, 80, 0, 10)
    frame7.AnchorPoint = Vector2.new(0.5, 0.5)
    frame7.BorderSizePixel = 0
    frame7.Parent = radar.Frame

    local frame8 = Instance.new("Frame")
    frame8.Size = UDim2.new(0, 5, 0, 5)
    frame8.AnchorPoint = Vector2.new(0.5, 0.5)
    frame8.Position = UDim2.new(0.5, 0, 0, 0)
    frame8.BackgroundColor3 = Color3.fromRGB(255, 70, 70)
    frame8.BorderSizePixel = 0
    frame8.Parent = frame7

    local uiCorner8 = Instance.new("UICorner")
    uiCorner8.CornerRadius = UDim.new(1, 0)
    uiCorner8.Parent = frame8

    local textLabel5 = Instance.new("TextLabel")
    textLabel5.BackgroundTransparency = 1
    textLabel5.Size = UDim2.new(0, 76, 0, 9)
    textLabel5.AnchorPoint = Vector2.new(0.5, 0)
    textLabel5.Position = UDim2.new(0.5, 0, 0, 4)
    textLabel5.Font = Enum.Font.GothamBold
    textLabel5.TextSize = 8
    textLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
    textLabel5.TextStrokeTransparency = 0.3
    textLabel5.Text = ""
    textLabel5.Visible = false
    textLabel5.Parent = frame7

    local v184 = { Holder = frame7, Dot = frame8, Label = textLabel5 }
    radar.Dots[key11] = v184
    return v184
  end

  function radar.Update()
    if not v12.Radar then
      if radar.Gui then
        radar.Gui.Enabled = false
      end

      return
    end

    if not radar.Gui then
      radar.Create()
    end

    radar.Gui.Enabled = true

    if not radar.Frame then
      return
    end

    local x2 = radar.Frame.AbsoluteSize.X

    if x2 <= 0 then
      x2 = 150
    end

    local radarRange = v12.RadarRange or 500
    local position15 = getPosition((v16.Character()))

    if not position15 then
      for _, value68 in ipairs(radar.Dots) do
        value68.Holder.Visible = false
      end

      return
    end

    local currentCamera10 = workspace.CurrentCamera

    if not currentCamera10 then
      return
    end

    local lookVector2 = currentCamera10.CFrame.LookVector
    local angle = math.atan2(lookVector2.X, lookVector2.Z)
    local v185 = x2 * 0.5
    local v186 = v185 - 6
    local count5 = 0

    for _, value69 in ipairs(players:GetPlayers()) do
      if value69 ~= localPlayer then
        local position16 = getPosition(value69.Character)

        if position16 then
          local v187 = position16.X - position15.X
          local v188 = position16.Z - position15.Z
          local root8 = math.sqrt(v187 * v187 + v188 * v188)

          if root8 <= radarRange then
            local v189 = math.atan2(v187, v188) - angle
            local v190 = root8 / radarRange * v186
            local v191 = math.sin(v189)
            local v192 = math.cos(v189)
            count5 = count5 + 1

            local textLabel6 = makeTextLabel4(count5)
            textLabel6.Holder.Visible = true
            textLabel6.Holder.Position = UDim2.new(0, v185 + v191 * v190, 0, v185 - v192 * v190)

            textLabel6.Dot.BackgroundColor3 = f77(value69) and Color3.fromRGB(90, 175, 255)
              or Color3.fromRGB(255, 70, 70)

            textLabel6.Label.Text = value69.DisplayName or value69.Name
          end
        end
      end
    end

    for n = count5 + 1, #radar.Dots do
      radar.Dots[n].Holder.Visible = false
    end
  end

  local f78

  local function f79()
    for i6 = 1, v181.LabelIndex do
      local v193 = v181.Labels[i6]

      if v193 then
        v193.Visible = false
      end
    end

    v181.LabelIndex = 0

    if not v12.SleepersESP then
      return
    end

    local count6 = 0

    for _, value70 in ipairs(v181.Entries) do
      if count6 >= 200 then
        break
      end

      local part7 = value70.Part

      if part7 and part7.Parent then
        local magnitude8 = (part7.Position - currentCamera.CFrame.Position).Magnitude

        if magnitude8 <= v12.SleepersRange then
          local v194 = { v16.Project(part7.Position) }
          local v195 = v194[2]
          local v196 = v194[1]

          if v194[4] then
            local v197 = f78()

            if v197 then
              v197.Visible = true

              v197.Text = (v12.SleepersNames and "SLEEPER: " .. value70.Name or "SLEEPER")
                .. (v12.SleepersDistance and "\n" .. math.floor(magnitude8) .. "m" or "")

              v197.Position = Vector2.new(v196, v195)
              v197.Size = 13
              v197.Color = Color3.fromRGB(180, 180, 255)
            end

            count6 = count6 + 1
          end
        end
      end
    end
  end

  function f78()
    v181.LabelIndex = v181.LabelIndex + 1
    local text8 = v181.Labels[v181.LabelIndex]

    if not text8 then
      text8 = f3("Text")

      if text8 then
        text8.Center = true
        text8.Outline = true
        text8.Font = 2
      end

      v181.Labels[v181.LabelIndex] = text8
    end

    return text8
  end

  function v181.Update()
    f76()
    f79()
  end

  local v198 = { Dots = {} }

  function v198.Update()
    if not v12.OffscreenArrows then
      for _, value71 in pairs(v198.Dots) do
        if value71 then
          value71:Remove()
        end
      end

      v198.Dots = {}
      return
    end

    for _, value72 in pairs(v198.Dots) do
      if value72 then
        value72.Visible = false
      end
    end

    local count7 = 0

    local vector4 = Vector2.new(
      currentCamera.ViewportSize.X * 0.5, currentCamera.ViewportSize.Y * 0.5
    )

    for _, value73 in ipairs(players:GetPlayers()) do
      if value73 ~= localPlayer then
        local character6 = value73.Character

        local humanoidRootPart2 = character6
        humanoidRootPart2 = character6 and character6:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart2 then
          local position17 = humanoidRootPart2.Position
          local v199 = { v16.Project(position17) }

          if not v199[4]
            and (position17 - currentCamera.CFrame.Position).Magnitude <= v12.PlayerRange then
            local pointToObjectSpace2 = currentCamera.CFrame:PointToObjectSpace(position17)
            local angle2 = math.atan2(pointToObjectSpace2.X, -pointToObjectSpace2.Z)

            local v200 = math.min(currentCamera.ViewportSize.X, currentCamera.ViewportSize.Y)
              * 0.42

            count7 = count7 + 1
            local circle3 = v198.Dots[count7]

            if not circle3 then
              circle3 = f3("Circle")

              if circle3 then
                circle3.NumSides = 8
                circle3.Thickness = 2
                circle3.Filled = true
              end

              v198.Dots[count7] = circle3
            end

            if circle3 then
              circle3.Visible = true

              circle3.Position = Vector2.new(
                vector4.X + math.sin(angle2) * v200, vector4.Y - math.cos(angle2) * v200
              )

              circle3.Radius = v12.OffscreenArrowsSize or 4
              circle3.Color = v12.OffscreenArrowsColor or colors.Player
            end
          end
        end
      end
    end
  end

  runService.RenderStepped:Connect(function(delta2)
    if burmaldaFust.Unloaded then
      return
    end

    if v12.AntiCheatMode then
      if v12.Fly then
        v12.Fly = false
      end

      if v12.Noclip then
        v12.Noclip = false
      end

      if v12.Speed then
        v12.Speed = false
      end

      if v12.HighJump then
        v12.HighJump = false
      end

      if v12.NoSpread then
        v12.NoSpread = false
      end

      if v12.NoRecoil then
        v12.NoRecoil = false
      end

      if v12.NoCameraShake then
        v12.NoCameraShake = false
      end

      if v12.WeaponFireRate then
        v12.WeaponFireRate = false
      end

      if v12.WeaponPatches then
        v12.WeaponPatches = false
      end

      if v12.AutoCross then
        v12.AutoCross = false
      end

      if v12.FallDamage then
        v12.FallDamage = false
      end

      f51()
      f48()
    end

    v17.Update()
    silent.UpdateCache()

    aim.Update(delta2)
    aim.UpdateTrigger()

    esp.Update()
    v181.Update()
    world.Update()
    f45()
    f32()
    f31()
    f47()
    v198.Update()
    f67()
    f66()
    f68()
    makeHighlight2()
    f69()
    f70()
    f72()
    f71()
    f73()
    f74()
    v159.update()
    radar.Update()

    if v12.FreeCam and not freeCam.Active then
      f59()
    end

    if not v12.FreeCam and freeCam.Active then
      f58()
    end
  end)

  runService.Stepped:Connect(function()
    if burmaldaFust.Unloaded then
      return
    end

    if v12.AntiCheatMode then
      if v12.Fly then
        v12.Fly = false
      end

      if v12.Noclip then
        v12.Noclip = false
      end

      if v12.Speed then
        v12.Speed = false
      end

      if v12.HighJump then
        v12.HighJump = false
      end

      if v12.NoSpread then
        v12.NoSpread = false
      end

      if v12.NoRecoil then
        v12.NoRecoil = false
      end

      if v12.NoCameraShake then
        v12.NoCameraShake = false
      end

      if v12.WeaponFireRate then
        v12.WeaponFireRate = false
      end

      if v12.WeaponPatches then
        v12.WeaponPatches = false
      end

      if v12.AutoCross then
        v12.AutoCross = false
      end

      if v12.FallDamage then
        v12.FallDamage = false
      end

      f51()
      f48()
      return
    end

    if v12.Fly and not movement.Flying and not f49() then
      makeBodyVelocity()
    end

    if v12.Noclip then
      f52()
    end

    if v12.AntiAim then
      f56()
    else
      f57()
    end

    if v12.InfiniteJump then
      f53()
    end

    if v12.NoJumpCooldown then
      f54()
    end

    if v12.FallDamage then
      f55()
    end

    if v12.AutoRespawn then
      f64()
    end

    if v12.InstantProximityPrompt then
      f63()
    end

    if v12.WalkOnWater then
      f62()
    end

    if v12.ChatSpy then
      makeTextLabel2()
    end

    if v12.SpamKillLog then
      f75()
    end

    v156.applyFullBright()
    v156.applyRemoveFog()
    v156.applyHideGrass()
  end)

  f65()
  v159.create()
  task.wait(1)

  if localPlayer.Character then
    v159.create()
  end

  f1(function()
    burmaldaFust.Unloaded = true
    f24()
    f29()
    f25()
    f51()
    f48()
    f57()
    f58()
    f61()
    local currentCamera11 = workspace.CurrentCamera

    if currentCamera11 and thirdPerson.SavedFOV then
      currentCamera11.FieldOfView = thirdPerson.SavedFOV
    end

    if scanner.Gui then
      pcall(function() scanner.Gui:Destroy() end)
    end

    if v159.Gui then
      pcall(function() v159.Gui:Destroy() end)
    end

    if v176.Gui then
      pcall(function() v176.Gui:Destroy() end)
    end

    if v169.Highlight then
      pcall(function() v169.Highlight:Destroy() end)
    end

    if radar.Gui then
      pcall(function() radar.Gui:Destroy() end)
    end

    for _, value74 in pairs(v198.Dots) do
      if value74 then
        pcall(function() value74:Remove() end)
      end
    end

    v198.Dots = {}

    for _, value75 in pairs(v181.Labels or {}) do
      if value75 then
        pcall(function() value75:Remove() end)
      end
    end

    v181.Labels = {}

    for _, value76 in pairs(world.Labels or {}) do
      if value76 then
        pcall(function() value76:Remove() end)
      end
    end

    world.Labels = {}

    if v176.PlayerAddedConn then
      pcall(function() v176.PlayerAddedConn:Disconnect() end)
    end
  end)
end

do
  combatTab = qwertyHUBWindow:CreateTab({ Name = "COMBAT", Icon = "crosshair" })
  visualsTab = qwertyHUBWindow:CreateTab({ Name = "VISUALS", Icon = "eye" })
  worldTab = qwertyHUBWindow:CreateTab({ Name = "WORLD", Icon = "globe" })
  miscTab = qwertyHUBWindow:CreateTab({ Name = "MISC", Icon = "settings" })

  local aimbotAddLeftGroupbox = combatTab:AddLeftGroupbox({ Name = "Aimbot", Icon = "crosshair" })

  aimbotAddLeftGroupbox:CreateToggle({
    Name = "Aimbot",
    CurrentValue = v12.Aimbot,
    Flag = "Aimbot",
    Callback = function(value77) v12.Aimbot = value77 end,
  })

  aimbotAddLeftGroupbox:CreateSlider({
    Name = "FOV",
    Range = { 10, 800 },
    Increment = 1,
    CurrentValue = v12.AimFOV,
    Flag = "AimFOV",
    Callback = function(value78) v12.AimFOV = value78 end,
  })

  aimbotAddLeftGroupbox:CreateSlider({
    Name = "Range",
    Range = { 100, 3000 },
    Increment = 10,
    CurrentValue = v12.AimRange,
    Flag = "AimRange",
    Callback = function(value79) v12.AimRange = value79 end,
  })

  aimbotAddLeftGroupbox:CreateSlider({
    Name = "Smoothing",
    Range = { 1, 30 },
    Increment = 1,
    CurrentValue = v12.AimSmoothing,
    Flag = "AimSmoothing",
    Callback = function(value80) v12.AimSmoothing = value80 end,
  })

  aimbotAddLeftGroupbox:CreateDropdown({
    Name = "Target Part",
    Options = { "Head", "Body", "Root", "Closest" },
    CurrentOption = v12.AimPart,
    Flag = "AimPart",
    Callback = function(value81) v12.AimPart = value81 end,
  })

  aimbotAddLeftGroupbox:CreateDropdown({
    Name = "Priority",
    Options = { "Crosshair", "Distance", "Low HP" },
    CurrentOption = v12.AimPriority,
    Flag = "AimPriority",
    Callback = function(value82) v12.AimPriority = value82 end,
  })

  aimbotAddLeftGroupbox:CreateDropdown({
    Name = "Aim Key",
    Options = { "Always", "RMB", "LMB", "LeftAlt", "LeftControl" },
    CurrentOption = v12.AimKey,
    Flag = "AimKey",
    Callback = function(value83) v12.AimKey = value83 end,
  })

  aimbotAddLeftGroupbox:CreateToggle({
    Name = "Team Check",
    CurrentValue = v12.AimTeamCheck,
    Flag = "AimTeamCheck",
    Callback = function(value84) v12.AimTeamCheck = value84 end,
  })

  aimbotAddLeftGroupbox:CreateToggle({
    Name = "Wall Check",
    CurrentValue = v12.AimWallCheck,
    Flag = "AimWallCheck",
    Callback = function(value85) v12.AimWallCheck = value85 end,
  })

  aimbotAddLeftGroupbox:CreateToggle({
    Name = "Target NPC",
    CurrentValue = v12.AimNPC,
    Flag = "AimNPC",
    Callback = function(value86) v12.AimNPC = value86 end,
  })

  aimbotAddLeftGroupbox:CreateToggle({
    Name = "Target Heli",
    CurrentValue = v12.AimHeli,
    Flag = "AimHeli",
    Callback = function(value87) v12.AimHeli = value87 end,
  })

  aimbotAddLeftGroupbox:CreateToggle({
    Name = "Players First",
    CurrentValue = v12.AimPlayersFirst,
    Flag = "AimPlayersFirst",
    Callback = function(value88) v12.AimPlayersFirst = value88 end,
  })

  aimbotAddLeftGroupbox:CreateToggle({
    Name = "Prediction",
    CurrentValue = v12.AimPrediction,
    Flag = "AimPrediction",
    Callback = function(value89) v12.AimPrediction = value89 end,
  })

  aimbotAddLeftGroupbox:CreateSlider({
    Name = "Prediction Lead",
    Range = { 0, 5 },
    Increment = 0.1,
    CurrentValue = v12.AimLead,
    Flag = "AimLead",
    Callback = function(value90) v12.AimLead = value90 end,
  })

  aimbotAddLeftGroupbox:CreateToggle({
    Name = "FOV Circle",
    CurrentValue = v12.FOVCircle,
    Flag = "FOVCircle",
    Callback = function(value91) v12.FOVCircle = value91 end,
  })

  aimbotAddLeftGroupbox:CreateToggle({
    Name = "Target Line",
    CurrentValue = v12.TargetLine,
    Flag = "TargetLine",
    Callback = function(value92) v12.TargetLine = value92 end,
  })
end

do
  local silentAimAddLeftGroupbox = combatTab:AddLeftGroupbox({
    Name = "Silent Aim",
    Icon = "crosshair",
  })

  silentAimAddLeftGroupbox:CreateToggle({
    Name = "Silent Aim (nofix)",
    CurrentValue = false,
    Flag = "SilentAim",
    Callback = function(value93)
      v12.SilentAimEnabled = false
      silent.Enabled = false
    end,
  })

  silentAimAddLeftGroupbox:CreateSlider({
    Name = "FOV",
    Range = { 10, 800 },
    Increment = 1,
    CurrentValue = v12.SilentAimFOV,
    Flag = "SilentFOV",
    Callback = function(value94)
      v12.SilentAimFOV = value94
      silent.FOV = value94
    end,
  })

  silentAimAddLeftGroupbox:CreateSlider({
    Name = "Range",
    Range = { 100, 3000 },
    Increment = 10,
    CurrentValue = v12.SilentAimRange,
    Flag = "SilentRange",
    Callback = function(value95)
      v12.SilentAimRange = value95
      silent.Range = value95
    end,
  })

  silentAimAddLeftGroupbox:CreateSlider({
    Name = "Lead",
    Range = { 0, 5 },
    Increment = 0.1,
    CurrentValue = v12.SilentAimLead,
    Flag = "SilentLead",
    Callback = function(value96)
      v12.SilentAimLead = value96
      silent.Lead = value96
    end,
  })

  silentAimAddLeftGroupbox:CreateDropdown({
    Name = "Target Part",
    Options = { "Head", "Body", "Root", "Closest" },
    CurrentOption = v12.SilentAimPart,
    Flag = "SilentPart",
    Callback = function(value97)
      v12.SilentAimPart = value97
      silent.Part = value97
    end,
  })

  silentAimAddLeftGroupbox:CreateDropdown({
    Name = "Key",
    Options = { "Always", "RMB", "LMB" },
    CurrentOption = v12.SilentAimKey,
    Flag = "SilentKey",
    Callback = function(value98)
      v12.SilentAimKey = value98
      silent.Key = value98
    end,
  })

  silentAimAddLeftGroupbox:CreateToggle({
    Name = "Team Check",
    CurrentValue = v12.SilentAimTeamCheck,
    Flag = "SilentTeamCheck",
    Callback = function(value99)
      v12.SilentAimTeamCheck = value99
      silent.TeamCheck = value99
    end,
  })

  silentAimAddLeftGroupbox:CreateToggle({
    Name = "Wall Check",
    CurrentValue = v12.SilentAimWallCheck,
    Flag = "SilentWallCheck",
    Callback = function(value100)
      v12.SilentAimWallCheck = value100
      silent.WallCheck = value100
    end,
  })

  silentAimAddLeftGroupbox:CreateToggle({
    Name = "Target NPC",
    CurrentValue = v12.SilentAimNPC,
    Flag = "SilentNPC",
    Callback = function(value101)
      v12.SilentAimNPC = value101
      silent.NPC = value101
    end,
  })

  silentAimAddLeftGroupbox:CreateToggle({
    Name = "Target Heli",
    CurrentValue = v12.SilentAimHeli,
    Flag = "SilentHeli",
    Callback = function(value102)
      v12.SilentAimHeli = value102
      silent.Heli = value102
    end,
  })

  silentAimAddLeftGroupbox:CreateToggle({
    Name = "Prediction",
    CurrentValue = v12.SilentAimPrediction,
    Flag = "SilentPrediction",
    Callback = function(value103)
      v12.SilentAimPrediction = value103
      silent.Prediction = value103
    end,
  })

  silentAimAddLeftGroupbox:CreateToggle({
    Name = "FOV Circle",
    CurrentValue = v12.SilentAimFOVCircle,
    Flag = "SilentFOVCircle",
    Callback = function(value104)
      v12.SilentAimFOVCircle = value104
      silent.FOVCircle = value104
    end,
  })

  silentAimAddLeftGroupbox:CreateToggle({
    Name = "Target Line",
    CurrentValue = v12.SilentAimTargetLine,
    Flag = "SilentTargetLine",
    Callback = function(value105)
      v12.SilentAimTargetLine = value105
      silent.TargetLine = value105
    end,
  })
end

do
  local triggerbotAddRightGroupbox = combatTab:AddRightGroupbox({
    Name = "Triggerbot",
    Icon = "crosshair",
  })

  triggerbotAddRightGroupbox:CreateToggle({
    Name = "Triggerbot",
    CurrentValue = v12.Triggerbot,
    Flag = "Triggerbot",
    Callback = function(value106) v12.Triggerbot = value106 end,
  })

  triggerbotAddRightGroupbox:CreateSlider({
    Name = "Radius",
    Range = { 1, 50 },
    Increment = 1,
    CurrentValue = v12.TriggerRadius,
    Flag = "TriggerRadius",
    Callback = function(value107) v12.TriggerRadius = value107 end,
  })

  triggerbotAddRightGroupbox:CreateSlider({
    Name = "Reaction (ms)",
    Range = { 0, 500 },
    Increment = 5,
    CurrentValue = v12.TriggerReaction,
    Flag = "TriggerReaction",
    Callback = function(value108) v12.TriggerReaction = value108 end,
  })

  triggerbotAddRightGroupbox:CreateSlider({
    Name = "Delay (ms)",
    Range = { 0, 500 },
    Increment = 5,
    CurrentValue = v12.TriggerDelay,
    Flag = "TriggerDelay",
    Callback = function(value109) v12.TriggerDelay = value109 end,
  })

  triggerbotAddRightGroupbox:CreateDropdown({
    Name = "Key",
    Options = { "Always", "RMB", "LMB", "LeftAlt", "LeftControl" },
    CurrentOption = v12.TriggerKey,
    Flag = "TriggerKey",
    Callback = function(value110) v12.TriggerKey = value110 end,
  })

  triggerbotAddRightGroupbox:CreateToggle({
    Name = "Team Check",
    CurrentValue = v12.TriggerTeamCheck,
    Flag = "TriggerTeamCheck",
    Callback = function(value111) v12.TriggerTeamCheck = value111 end,
  })

  triggerbotAddRightGroupbox:CreateToggle({
    Name = "Wall Check",
    CurrentValue = v12.TriggerWallCheck,
    Flag = "TriggerWallCheck",
    Callback = function(value112) v12.TriggerWallCheck = value112 end,
  })

  triggerbotAddRightGroupbox:CreateToggle({
    Name = "Target NPC",
    CurrentValue = v12.TriggerNPC,
    Flag = "TriggerNPC",
    Callback = function(value113) v12.TriggerNPC = value113 end,
  })

  local weaponAddRightGroupbox = combatTab:AddRightGroupbox({
    Name = "Weapon",
    Icon = "crosshair",
  })

  weaponAddRightGroupbox:CreateToggle({
    Name = "Weapon Patches (nofix)",
    CurrentValue = false,
    Flag = "WeaponPatches",
    Callback = function(value114) v12.WeaponPatches = false end,
  })

  weaponAddRightGroupbox:CreateToggle({
    Name = "Fast Fire (nofix)",
    CurrentValue = false,
    Flag = "WeaponFireRate",
    Callback = function(value115) v12.WeaponFireRate = false end,
  })

  weaponAddRightGroupbox:CreateToggle({
    Name = "No Spread (nofix)",
    CurrentValue = false,
    Flag = "NoSpread",
    Callback = function(value116) v12.NoSpread = false end,
  })

  weaponAddRightGroupbox:CreateToggle({
    Name = "No Recoil (nofix)",
    CurrentValue = false,
    Flag = "NoRecoil",
    Callback = function(value117) v12.NoRecoil = false end,
  })

  weaponAddRightGroupbox:CreateToggle({
    Name = "No Camera Shake (nofix)",
    CurrentValue = false,
    Flag = "NoCameraShake",
    Callback = function(value118) v12.NoCameraShake = false end,
  })

  weaponAddRightGroupbox:CreateToggle({
    Name = "Weak Spot Aim (nofix)",
    CurrentValue = false,
    Flag = "AutoCross",
    Callback = function(value119) v12.AutoCross = false end,
  })
end

playerESPAddLeftGroupbox = visualsTab:AddLeftGroupbox({ Name = "Player ESP", Icon = "eye" })

playerESPAddLeftGroupbox:CreateToggle({
  Name = "Player ESP",
  CurrentValue = v12.PlayerESP,
  Flag = "PlayerESP",
  Callback = function(value120) v12.PlayerESP = value120 end,
})

playerESPAddLeftGroupbox:CreateToggle({
  Name = "Box",
  CurrentValue = v12.PlayerBox,
  Flag = "PlayerBox",
  Callback = function(value121) v12.PlayerBox = value121 end,
})

playerESPAddLeftGroupbox:CreateToggle({
  Name = "Names",
  CurrentValue = v12.PlayerNames,
  Flag = "PlayerNames",
  Callback = function(value122) v12.PlayerNames = value122 end,
})

playerESPAddLeftGroupbox:CreateToggle({
  Name = "Distance",
  CurrentValue = v12.PlayerDistance,
  Flag = "PlayerDistance",
  Callback = function(value123) v12.PlayerDistance = value123 end,
})

playerESPAddLeftGroupbox:CreateToggle({
  Name = "Health",
  CurrentValue = v12.PlayerHealth,
  Flag = "PlayerHealth",
  Callback = function(value124) v12.PlayerHealth = value124 end,
})

playerESPAddLeftGroupbox:CreateToggle({
  Name = "Held Item",
  CurrentValue = v12.PlayerHeldItem,
  Flag = "PlayerHeldItem",
  Callback = function(value125) v12.PlayerHeldItem = value125 end,
})

playerESPAddLeftGroupbox:CreateToggle({
  Name = "Team Check",
  CurrentValue = v12.PlayerTeamCheck,
  Flag = "PlayerTeamCheck",
  Callback = function(value126) v12.PlayerTeamCheck = value126 end,
})

playerESPAddLeftGroupbox:CreateToggle({
  Name = "Show Teammates",
  CurrentValue = v12.PlayerShowTeammates,
  Flag = "PlayerShowTeammates",
  Callback = function(value127) v12.PlayerShowTeammates = value127 end,
})

playerESPAddLeftGroupbox:CreateToggle({
  Name = "Tracers",
  CurrentValue = v12.PlayerTracers,
  Flag = "PlayerTracers",
  Callback = function(value128) v12.PlayerTracers = value128 end,
})

playerESPAddLeftGroupbox:CreateToggle({
  Name = "Chams",
  CurrentValue = v12.PlayerChams,
  Flag = "PlayerChams",
  Callback = function(value129) v12.PlayerChams = value129 end,
})

playerESPAddLeftGroupbox:CreateToggle({
  Name = "Corners",
  CurrentValue = v12.PlayerCorners,
  Flag = "PlayerCorners",
  Callback = function(value130) v12.PlayerCorners = value130 end,
})

playerESPAddLeftGroupbox:CreateToggle({
  Name = "Skeleton",
  CurrentValue = v12.PlayerSkeleton,
  Flag = "PlayerSkeleton",
  Callback = function(value131) v12.PlayerSkeleton = value131 end,
})

playerESPAddLeftGroupbox:CreateDropdown({
  Name = "Tracer Origin",
  Options = { "Bottom", "Center", "Top" },
  CurrentOption = v12.TracerOrigin,
  Flag = "TracerOrigin",
  Callback = function(value132) v12.TracerOrigin = value132 end,
})

playerESPAddLeftGroupbox:CreateSlider({
  Name = "Range",
  Range = { 100, 3000 },
  Increment = 10,
  CurrentValue = v12.PlayerRange,
  Flag = "PlayerRange",
  Callback = function(value133) v12.PlayerRange = value133 end,
})

playerESPAddLeftGroupbox:CreateSlider({
  Name = "Text Size",
  Range = { 8, 24 },
  Increment = 1,
  CurrentValue = v12.PlayerTextSize,
  Flag = "PlayerTextSize",
  Callback = function(value134) v12.PlayerTextSize = value134 end,
})

playerESPAddLeftGroupbox:CreateColorPicker({
  Name = "ESP Color (fallback)",
  Color = v12.PlayerESPColor,
  Flag = "PlayerESPColor",
  Callback = function(value135) v12.PlayerESPColor = value135 end,
})

playerESPAddLeftGroupbox:CreateColorPicker({
  Name = "Box Color",
  Color = v12.BoxColor,
  Flag = "BoxColor",
  Callback = function(value136) v12.BoxColor = value136 end,
})

playerESPAddLeftGroupbox:CreateColorPicker({
  Name = "Tracer Color",
  Color = v12.TracerColor,
  Flag = "TracerColor",
  Callback = function(value137) v12.TracerColor = value137 end,
})

playerESPAddLeftGroupbox:CreateColorPicker({
  Name = "Corners Color",
  Color = v12.CornersColor,
  Flag = "CornersColor",
  Callback = function(value138) v12.CornersColor = value138 end,
})

playerESPAddLeftGroupbox:CreateColorPicker({
  Name = "Name Color",
  Color = v12.NameColor,
  Flag = "NameColor",
  Callback = function(value139) v12.NameColor = value139 end,
})

playerESPAddLeftGroupbox:CreateColorPicker({
  Name = "Distance Color",
  Color = v12.InfoColor,
  Flag = "InfoColor",
  Callback = function(value140) v12.InfoColor = value140 end,
})

playerESPAddLeftGroupbox:CreateColorPicker({
  Name = "Weapon Color",
  Color = v12.WeaponColor,
  Flag = "WeaponColor",
  Callback = function(value141) v12.WeaponColor = value141 end,
})

playerESPAddLeftGroupbox:CreateColorPicker({
  Name = "Skeleton Color",
  Color = v12.PlayerSkeletonColor,
  Flag = "PlayerSkeletonColor",
  Callback = function(value142) v12.PlayerSkeletonColor = value142 end,
})

do
  playerESPAddLeftGroupbox:CreateColorPicker({
    Name = "Health Bar Color",
    Color = v12.HealthBarColor,
    Flag = "HealthBarColor",
    Callback = function(value143) v12.HealthBarColor = value143 end,
  })

  playerESPAddLeftGroupbox:CreateSlider({
    Name = "Box Thickness",
    Range = { 1, 3 },
    Increment = 1,
    CurrentValue = v12.BoxThickness,
    Flag = "BoxThickness",
    Callback = function(value144) v12.BoxThickness = value144 end,
  })

  playerESPAddLeftGroupbox:CreateSlider({
    Name = "Tracer Thickness",
    Range = { 1, 3 },
    Increment = 1,
    CurrentValue = v12.TracerThickness,
    Flag = "TracerThickness",
    Callback = function(value145) v12.TracerThickness = value145 end,
  })

  playerESPAddLeftGroupbox:CreateSlider({
    Name = "Corners Thickness",
    Range = { 1, 3 },
    Increment = 1,
    CurrentValue = v12.CornersThickness,
    Flag = "CornersThickness",
    Callback = function(value146) v12.CornersThickness = value146 end,
  })

  playerESPAddLeftGroupbox:CreateSlider({
    Name = "Skeleton Thickness",
    Range = { 1, 3 },
    Increment = 1,
    CurrentValue = v12.PlayerSkeletonThickness,
    Flag = "PlayerSkeletonThickness",
    Callback = function(value147) v12.PlayerSkeletonThickness = value147 end,
  })

  playerESPAddLeftGroupbox:CreateSlider({
    Name = "Health Bar Width",
    Range = { 1, 6 },
    Increment = 1,
    CurrentValue = v12.HealthBarWidth,
    Flag = "HealthBarWidth",
    Callback = function(value148) v12.HealthBarWidth = value148 end,
  })

  playerESPAddLeftGroupbox:CreateToggle({
    Name = "Box Fill",
    CurrentValue = v12.BoxFill,
    Flag = "BoxFill",
    Callback = function(value149) v12.BoxFill = value149 end,
  })

  playerESPAddLeftGroupbox:CreateSlider({
    Name = "Box Fill Transparency",
    Range = { 0, 1 },
    Increment = 0.05,
    CurrentValue = v12.BoxFillTransparency,
    Flag = "BoxFillTransparency",
    Callback = function(value150) v12.BoxFillTransparency = value150 end,
  })

  playerESPAddLeftGroupbox:CreateDropdown({
    Name = "Health Bar Mode",
    Options = { "Dynamic", "Custom" },
    CurrentOption = v12.HealthBarColorMode,
    Flag = "HealthBarColorMode",
    Callback = function(value151) v12.HealthBarColorMode = value151 end,
  })

  local radarAddRightGroupbox = visualsTab:AddRightGroupbox({ Name = "Radar", Icon = "radar" })

  radarAddRightGroupbox:CreateToggle({
    Name = "Radar",
    CurrentValue = v12.Radar,
    Flag = "Radar",
    Callback = function(value152) v12.Radar = value152 end,
  })

  radarAddRightGroupbox:CreateSlider({
    Name = "Range",
    Range = { 100, 2000 },
    Increment = 10,
    CurrentValue = v12.RadarRange,
    Flag = "RadarRange",
    Callback = function(value153) v12.RadarRange = value153 end,
  })
end

do
  local offscreenArrowsAddRightGroupbox = visualsTab:AddRightGroupbox({
    Name = "Offscreen Arrows",
    Icon = "compass",
  })

  offscreenArrowsAddRightGroupbox:CreateToggle({
    Name = "Offscreen Arrows",
    CurrentValue = v12.OffscreenArrows,
    Flag = "OffscreenArrows",
    Callback = function(value154) v12.OffscreenArrows = value154 end,
  })

  offscreenArrowsAddRightGroupbox:CreateSlider({
    Name = "Range",
    Range = { 100, 3000 },
    Increment = 10,
    CurrentValue = v12.PlayerRange,
    Flag = "OffscreenRange",
    Callback = function(value155) v12.PlayerRange = value155 end,
  })

  offscreenArrowsAddRightGroupbox:CreateSlider({
    Name = "Size",
    Range = { 2, 10 },
    Increment = 1,
    CurrentValue = v12.OffscreenArrowsSize,
    Flag = "OffscreenArrowsSize",
    Callback = function(value156) v12.OffscreenArrowsSize = value156 end,
  })

  local npcESPAddRightGroupbox = visualsTab:AddRightGroupbox({ Name = "NPC ESP", Icon = "eye" })

  npcESPAddRightGroupbox:CreateToggle({
    Name = "NPC ESP",
    CurrentValue = v12.NPCESP,
    Flag = "NPCESP",
    Callback = function(value157) v12.NPCESP = value157 end,
  })

  npcESPAddRightGroupbox:CreateToggle({
    Name = "Include Heli",
    CurrentValue = v12.NPCHeli,
    Flag = "NPCHeli",
    Callback = function(value158) v12.NPCHeli = value158 end,
  })

  npcESPAddRightGroupbox:CreateToggle({
    Name = "Box",
    CurrentValue = v12.NPCBox,
    Flag = "NPCBox",
    Callback = function(value159) v12.NPCBox = value159 end,
  })

  npcESPAddRightGroupbox:CreateToggle({
    Name = "Names",
    CurrentValue = v12.NPCNames,
    Flag = "NPCNames",
    Callback = function(value160) v12.NPCNames = value160 end,
  })

  npcESPAddRightGroupbox:CreateToggle({
    Name = "Distance",
    CurrentValue = v12.NPCDistance,
    Flag = "NPCDistance",
    Callback = function(value161) v12.NPCDistance = value161 end,
  })

  npcESPAddRightGroupbox:CreateToggle({
    Name = "Health",
    CurrentValue = v12.NPCHealth,
    Flag = "NPCHealth",
    Callback = function(value162) v12.NPCHealth = value162 end,
  })

  npcESPAddRightGroupbox:CreateSlider({
    Name = "Range",
    Range = { 50, 3000 },
    Increment = 10,
    CurrentValue = v12.NPCRange,
    Flag = "NPCRange",
    Callback = function(value163) v12.NPCRange = value163 end,
  })

  npcESPAddRightGroupbox:CreateSlider({
    Name = "Text Size",
    Range = { 8, 24 },
    Increment = 1,
    CurrentValue = v12.NPCTextSize,
    Flag = "NPCTextSize",
    Callback = function(value164) v12.NPCTextSize = value164 end,
  })
end

do
  local sleeperESPAddRightGroupbox = visualsTab:AddRightGroupbox({
    Name = "Sleeper ESP",
    Icon = "moon",
  })

  sleeperESPAddRightGroupbox:CreateToggle({
    Name = "Sleeper ESP",
    CurrentValue = v12.SleepersESP,
    Flag = "SleepersESP",
    Callback = function(value165) v12.SleepersESP = value165 end,
  })

  sleeperESPAddRightGroupbox:CreateToggle({
    Name = "Names",
    CurrentValue = v12.SleepersNames,
    Flag = "SleepersNames",
    Callback = function(value166) v12.SleepersNames = value166 end,
  })

  sleeperESPAddRightGroupbox:CreateToggle({
    Name = "Distance",
    CurrentValue = v12.SleepersDistance,
    Flag = "SleepersDistance",
    Callback = function(value167) v12.SleepersDistance = value167 end,
  })

  sleeperESPAddRightGroupbox:CreateSlider({
    Name = "Range",
    Range = { 50, 3000 },
    Increment = 10,
    CurrentValue = v12.SleepersRange,
    Flag = "SleepersRange",
    Callback = function(value168) v12.SleepersRange = value168 end,
  })

  local lootESPAddLeftGroupbox = worldTab:AddLeftGroupbox({ Name = "Loot ESP", Icon = "box" })

  lootESPAddLeftGroupbox:CreateToggle({
    Name = "Loot ESP",
    CurrentValue = v12.LootESP,
    Flag = "LootESP",
    Callback = function(value169)
      v12.LootESP = value169
      world.ForceScan()
    end,
  })

  lootESPAddLeftGroupbox:CreateToggle({
    Name = "Barrels",
    CurrentValue = v12.LootBarrels,
    Flag = "LootBarrels",
    Callback = function(value170) v12.LootBarrels = value170 end,
  })

  lootESPAddLeftGroupbox:CreateToggle({
    Name = "Crates",
    CurrentValue = v12.LootCrates,
    Flag = "LootCrates",
    Callback = function(value171) v12.LootCrates = value171 end,
  })

  lootESPAddLeftGroupbox:CreateToggle({
    Name = "Military",
    CurrentValue = v12.LootMilitary,
    Flag = "LootMilitary",
    Callback = function(value172) v12.LootMilitary = value172 end,
  })

  lootESPAddLeftGroupbox:CreateToggle({
    Name = "Elite",
    CurrentValue = v12.LootElite,
    Flag = "LootElite",
    Callback = function(value173) v12.LootElite = value173 end,
  })

  lootESPAddLeftGroupbox:CreateToggle({
    Name = "Show Contents",
    CurrentValue = v12.LootContents,
    Flag = "LootContents",
    Callback = function(value174) v12.LootContents = value174 end,
  })

  lootESPAddLeftGroupbox:CreateToggle({
    Name = "Distance",
    CurrentValue = v12.LootDistance,
    Flag = "LootDistance",
    Callback = function(value175) v12.LootDistance = value175 end,
  })

  lootESPAddLeftGroupbox:CreateSlider({
    Name = "Range",
    Range = { 50, 1500 },
    Increment = 10,
    CurrentValue = v12.LootRange,
    Flag = "LootRange",
    Callback = function(value176) v12.LootRange = value176 end,
  })
end

do
  local baseESPAddLeftGroupbox = worldTab:AddLeftGroupbox({ Name = "Base ESP", Icon = "home" })

  baseESPAddLeftGroupbox:CreateToggle({
    Name = "Base ESP",
    CurrentValue = v12.BaseESP,
    Flag = "BaseESP",
    Callback = function(value177)
      v12.BaseESP = value177
      world.ForceScan()
    end,
  })

  baseESPAddLeftGroupbox:CreateToggle({
    Name = "Boxes",
    CurrentValue = v12.BaseBoxes,
    Flag = "BaseBoxes",
    Callback = function(value178) v12.BaseBoxes = value178 end,
  })

  baseESPAddLeftGroupbox:CreateToggle({
    Name = "Cupboard",
    CurrentValue = v12.BaseCupboard,
    Flag = "BaseCupboard",
    Callback = function(value179) v12.BaseCupboard = value179 end,
  })

  baseESPAddLeftGroupbox:CreateToggle({
    Name = "Locker",
    CurrentValue = v12.BaseLocker,
    Flag = "BaseLocker",
    Callback = function(value180) v12.BaseLocker = value180 end,
  })

  baseESPAddLeftGroupbox:CreateToggle({
    Name = "Sleeping Bag",
    CurrentValue = v12.BaseSleepingBag,
    Flag = "BaseSleepingBag",
    Callback = function(value181) v12.BaseSleepingBag = value181 end,
  })

  baseESPAddLeftGroupbox:CreateToggle({
    Name = "Traps",
    CurrentValue = v12.BaseTraps,
    Flag = "BaseTraps",
    Callback = function(value182) v12.BaseTraps = value182 end,
  })

  baseESPAddLeftGroupbox:CreateToggle({
    Name = "Distance",
    CurrentValue = v12.BaseDistance,
    Flag = "BaseDistance",
    Callback = function(value183) v12.BaseDistance = value183 end,
  })

  baseESPAddLeftGroupbox:CreateSlider({
    Name = "Range",
    Range = { 25, 800 },
    Increment = 5,
    CurrentValue = v12.BaseRange,
    Flag = "BaseRange",
    Callback = function(value184) v12.BaseRange = value184 end,
  })

  local dropsESPAddRightGroupbox = worldTab:AddRightGroupbox({ Name = "Drops ESP", Icon = "box" })

  dropsESPAddRightGroupbox:CreateToggle({
    Name = "Drops ESP",
    CurrentValue = v12.DropsESP,
    Flag = "DropsESP",
    Callback = function(value185)
      v12.DropsESP = value185
      world.ForceScan()
    end,
  })

  dropsESPAddRightGroupbox:CreateToggle({
    Name = "Body Bags",
    CurrentValue = v12.BodyBags,
    Flag = "BodyBags",
    Callback = function(value186) v12.BodyBags = value186 end,
  })

  dropsESPAddRightGroupbox:CreateToggle({
    Name = "Dropped Items",
    CurrentValue = v12.DroppedItems,
    Flag = "DroppedItems",
    Callback = function(value187) v12.DroppedItems = value187 end,
  })

  dropsESPAddRightGroupbox:CreateToggle({
    Name = "Distance",
    CurrentValue = v12.DropsDistance,
    Flag = "DropsDistance",
    Callback = function(value188) v12.DropsDistance = value188 end,
  })

  dropsESPAddRightGroupbox:CreateSlider({
    Name = "Range",
    Range = { 50, 1500 },
    Increment = 10,
    CurrentValue = v12.DropsRange,
    Flag = "DropsRange",
    Callback = function(value189) v12.DropsRange = value189 end,
  })
end

do
  local nodesESPAddRightGroupbox = worldTab:AddRightGroupbox({ Name = "Nodes ESP", Icon = "box" })

  nodesESPAddRightGroupbox:CreateToggle({
    Name = "Nodes ESP",
    CurrentValue = v12.NodesESP,
    Flag = "NodesESP",
    Callback = function(value190)
      v12.NodesESP = value190
      world.ForceScan()
    end,
  })

  nodesESPAddRightGroupbox:CreateToggle({
    Name = "Stone",
    CurrentValue = v12.NodeStone,
    Flag = "NodeStone",
    Callback = function(value191) v12.NodeStone = value191 end,
  })

  nodesESPAddRightGroupbox:CreateToggle({
    Name = "Sulfur",
    CurrentValue = v12.NodeSulfur,
    Flag = "NodeSulfur",
    Callback = function(value192) v12.NodeSulfur = value192 end,
  })

  nodesESPAddRightGroupbox:CreateToggle({
    Name = "Metal",
    CurrentValue = v12.NodeMetal,
    Flag = "NodeMetal",
    Callback = function(value193) v12.NodeMetal = value193 end,
  })

  nodesESPAddRightGroupbox:CreateToggle({
    Name = "Distance",
    CurrentValue = v12.NodesDistance,
    Flag = "NodesDistance",
    Callback = function(value194) v12.NodesDistance = value194 end,
  })

  nodesESPAddRightGroupbox:CreateSlider({
    Name = "Range",
    Range = { 50, 2000 },
    Increment = 10,
    CurrentValue = v12.NodesRange,
    Flag = "NodesRange",
    Callback = function(value195) v12.NodesRange = value195 end,
  })

  local pickupsESPAddRightGroupbox = worldTab:AddRightGroupbox({
    Name = "Pickups ESP",
    Icon = "box",
  })

  pickupsESPAddRightGroupbox:CreateToggle({
    Name = "Pickups ESP",
    CurrentValue = v12.PickupsESP,
    Flag = "PickupsESP",
    Callback = function(value196)
      v12.PickupsESP = value196
      world.ForceScan()
    end,
  })

  pickupsESPAddRightGroupbox:CreateToggle({
    Name = "Ores",
    CurrentValue = v12.PickupOres,
    Flag = "PickupOres",
    Callback = function(value197) v12.PickupOres = value197 end,
  })

  pickupsESPAddRightGroupbox:CreateToggle({
    Name = "Wood",
    CurrentValue = v12.PickupWood,
    Flag = "PickupWood",
    Callback = function(value198) v12.PickupWood = value198 end,
  })

  pickupsESPAddRightGroupbox:CreateToggle({
    Name = "Plants",
    CurrentValue = v12.PickupPlants,
    Flag = "PickupPlants",
    Callback = function(value199) v12.PickupPlants = value199 end,
  })

  pickupsESPAddRightGroupbox:CreateSlider({
    Name = "Range",
    Range = { 25, 1000 },
    Increment = 5,
    CurrentValue = v12.PickupsRange,
    Flag = "PickupsRange",
    Callback = function(value200) v12.PickupsRange = value200 end,
  })
end

do
  local vehiclesESPAddRightGroupbox = worldTab:AddRightGroupbox({
    Name = "Vehicles ESP",
    Icon = "box",
  })

  vehiclesESPAddRightGroupbox:CreateToggle({
    Name = "Vehicles ESP",
    CurrentValue = v12.VehiclesESP,
    Flag = "VehiclesESP",
    Callback = function(value201)
      v12.VehiclesESP = value201
      world.ForceScan()
    end,
  })

  vehiclesESPAddRightGroupbox:CreateToggle({
    Name = "ATV",
    CurrentValue = v12.VehicleATV,
    Flag = "VehicleATV",
    Callback = function(value202) v12.VehicleATV = value202 end,
  })

  vehiclesESPAddRightGroupbox:CreateToggle({
    Name = "Boats",
    CurrentValue = v12.VehicleBoats,
    Flag = "VehicleBoats",
    Callback = function(value203) v12.VehicleBoats = value203 end,
  })

  vehiclesESPAddRightGroupbox:CreateToggle({
    Name = "Helis",
    CurrentValue = v12.VehicleHelis,
    Flag = "VehicleHelis",
    Callback = function(value204) v12.VehicleHelis = value204 end,
  })

  vehiclesESPAddRightGroupbox:CreateSlider({
    Name = "Range",
    Range = { 100, 3000 },
    Increment = 10,
    CurrentValue = v12.VehiclesRange,
    Flag = "VehiclesRange",
    Callback = function(value205) v12.VehiclesRange = value205 end,
  })

  local movementAddLeftGroupbox = miscTab:AddLeftGroupbox({ Name = "Movement", Icon = "move" })

  movementAddLeftGroupbox:CreateToggle({
    Name = "Speed",
    CurrentValue = v12.Speed,
    Flag = "Speed",
    Callback = function(value206)
      v12.Speed = value206
      f50()
    end,
  })

  movementAddLeftGroupbox:CreateSlider({
    Name = "Speed Value",
    Range = { 16, 150 },
    Increment = 1,
    CurrentValue = v12.SpeedValue,
    Flag = "SpeedValue",
    Callback = function(value207) v12.SpeedValue = value207 end,
  })

  movementAddLeftGroupbox:CreateToggle({
    Name = "High Jump",
    CurrentValue = v12.HighJump,
    Flag = "HighJump",
    Callback = function(value208)
      v12.HighJump = value208
      f50()
    end,
  })

  movementAddLeftGroupbox:CreateSlider({
    Name = "Jump Height",
    Range = { 50, 300 },
    Increment = 5,
    CurrentValue = v12.JumpHeight,
    Flag = "JumpHeight",
    Callback = function(value209) v12.JumpHeight = value209 end,
  })

  movementAddLeftGroupbox:CreateToggle({
    Name = "Noclip",
    CurrentValue = v12.Noclip,
    Flag = "Noclip",
    Callback = function(value210) v12.Noclip = value210 end,
  })

  movementAddLeftGroupbox:CreateToggle({
    Name = "Fly",
    CurrentValue = v12.Fly,
    Flag = "Fly",
    Callback = function(value211)
      v12.Fly = value211

      if value211 then
        makeBodyVelocity()
      else
        f51()
      end
    end,
  })

  movementAddLeftGroupbox:CreateSlider({
    Name = "Fly Speed",
    Range = { 10, 200 },
    Increment = 5,
    CurrentValue = v12.FlySpeed,
    Flag = "FlySpeed",
    Callback = function(value212) v12.FlySpeed = value212 end,
  })

  movementAddLeftGroupbox:CreateToggle({
    Name = "Fall Damage Off",
    CurrentValue = v12.FallDamage,
    Flag = "FallDamage",
    Callback = function(value213) v12.FallDamage = value213 end,
  })

  movementAddLeftGroupbox:CreateToggle({
    Name = "Anti-Aim",
    CurrentValue = v12.AntiAim,
    Flag = "AntiAim",
    Callback = function(value214) v12.AntiAim = value214 end,
  })

  movementAddLeftGroupbox:CreateToggle({
    Name = "Infinite Jump",
    CurrentValue = v12.InfiniteJump,
    Flag = "InfiniteJump",
    Callback = function(value215) v12.InfiniteJump = value215 end,
  })

  movementAddLeftGroupbox:CreateToggle({
    Name = "No Jump Cooldown",
    CurrentValue = v12.NoJumpCooldown,
    Flag = "NoJumpCooldown",
    Callback = function(value216) v12.NoJumpCooldown = value216 end,
  })

  movementAddLeftGroupbox:CreateToggle({
    Name = "Walk on Water",
    CurrentValue = v12.WalkOnWater,
    Flag = "WalkOnWater",
    Callback = function(value217) v12.WalkOnWater = value217 end,
  })

  movementAddLeftGroupbox:CreateToggle({
    Name = "Free Camera",
    CurrentValue = v12.FreeCam,
    Flag = "FreeCam",
    Callback = function(value218)
      v12.FreeCam = value218

      if value218 then
        f59()
      else
        f58()
      end
    end,
  })

  movementAddLeftGroupbox:CreateSlider({
    Name = "Free Cam Speed",
    Range = { 10, 200 },
    Increment = 5,
    CurrentValue = v12.FreeCamSpeed,
    Flag = "FreeCamSpeed",
    Callback = function(value219) v12.FreeCamSpeed = value219 end,
  })
end

do
  local cameraAddLeftGroupbox = miscTab:AddLeftGroupbox({ Name = "Camera", Icon = "eye" })

  cameraAddLeftGroupbox:CreateToggle({
    Name = "Third Person",
    CurrentValue = v12.ThirdPerson,
    Flag = "ThirdPerson",
    Callback = function(value220)
      v12.ThirdPerson = value220

      if value220 then
        f60()
      else
        f61()
      end
    end,
  })

  cameraAddLeftGroupbox:CreateSlider({
    Name = "3rd Person Distance",
    Range = { 5, 50 },
    Increment = 1,
    CurrentValue = v12.ThirdPersonDistance,
    Flag = "ThirdPersonDistance",
    Callback = function(value221)
      v12.ThirdPersonDistance = value221

      if thirdPerson.Active then
        pcall(function() localPlayer.CameraMaxZoomDistance = value221 end)
      end
    end,
  })

  cameraAddLeftGroupbox:CreateToggle({
    Name = "Custom FOV",
    CurrentValue = v12.FOVEnabled,
    Flag = "FOVEnabled",
    Callback = function(value222)
      v12.FOVEnabled = value222
      local currentCamera12 = workspace.CurrentCamera

      if not currentCamera12 then
        return
      end

      if value222 then
        currentCamera12.FieldOfView = math.clamp(v12.CameraFOV or 90, 70, 90)
      else
        currentCamera12.FieldOfView = 70
      end
    end,
  })

  cameraAddLeftGroupbox:CreateSlider({
    Name = "FOV",
    Range = { 70, 90 },
    Increment = 1,
    CurrentValue = v12.CameraFOV,
    Flag = "CameraFOV",
    Callback = function(value223)
      v12.CameraFOV = value223

      if v12.FOVEnabled then
        local currentCamera13 = workspace.CurrentCamera

        if currentCamera13 then
          currentCamera13.FieldOfView = value223
        end
      end
    end,
  })

  local miscAddRightGroupbox = miscTab:AddRightGroupbox({ Name = "Misc", Icon = "settings" })

  miscAddRightGroupbox:CreateToggle({
    Name = "Anti-Cheat Mode",
    CurrentValue = v12.AntiCheatMode,
    Flag = "AntiCheatMode",
    Callback = function(value224)
      v12.AntiCheatMode = value224

      if value224 then
        v12.Fly = false
        v12.Noclip = false
        v12.Speed = false
        v12.HighJump = false
        v12.InfiniteJump = false
        v12.NoJumpCooldown = false
        v12.AntiAim = false

        f51()
        f48()
        f57()
      end

      f50()
    end,
  })

  miscAddRightGroupbox:CreateToggle({
    Name = "Enemy Scanner",
    CurrentValue = v12.EnemyScanner,
    Flag = "EnemyScanner",
    Callback = function(value225) v12.EnemyScanner = value225 end,
  })

  miscAddRightGroupbox:CreateSlider({
    Name = "Scanner Range",
    Range = { 100, 2000 },
    Increment = 10,
    CurrentValue = v12.EnemyScannerRange,
    Flag = "ScannerRange",
    Callback = function(value226) v12.EnemyScannerRange = value226 end,
  })

  miscAddRightGroupbox:CreateToggle({
    Name = "Auto Respawn",
    CurrentValue = v12.AutoRespawn,
    Flag = "AutoRespawn",
    Callback = function(value227) v12.AutoRespawn = value227 end,
  })

  miscAddRightGroupbox:CreateToggle({
    Name = "Anti-AFK",
    CurrentValue = v12.AntiAFK,
    Flag = "AntiAFK",
    Callback = function(value228) v12.AntiAFK = value228 end,
  })

  miscAddRightGroupbox:CreateToggle({
    Name = "Auto Loot (Proximity)",
    CurrentValue = v12.AutoLoot,
    Flag = "AutoLoot",
    Callback = function(value229) v12.AutoLoot = value229 end,
  })

  miscAddRightGroupbox:CreateSlider({
    Name = "Auto Loot Range",
    Range = { 5, 100 },
    Increment = 1,
    CurrentValue = v12.AutoLootRange,
    Flag = "AutoLootRange",
    Callback = function(value230) v12.AutoLootRange = value230 end,
  })

  miscAddRightGroupbox:CreateToggle({
    Name = "Auto Tool",
    CurrentValue = v12.AutoTool,
    Flag = "AutoTool",
    Callback = function(value231) v12.AutoTool = value231 end,
  })

  miscAddRightGroupbox:CreateToggle({
    Name = "Auto Bandage",
    CurrentValue = v12.AutoBandage,
    Flag = "AutoBandage",
    Callback = function(value232) v12.AutoBandage = value232 end,
  })

  miscAddRightGroupbox:CreateToggle({
    Name = "Auto Drink",
    CurrentValue = v12.AutoDrink,
    Flag = "AutoDrink",
    Callback = function(value233) v12.AutoDrink = value233 end,
  })

  miscAddRightGroupbox:CreateToggle({
    Name = "Instant ProximityPrompt",
    CurrentValue = v12.InstantProximityPrompt,
    Flag = "InstantProximityPrompt",
    Callback = function(value234) v12.InstantProximityPrompt = value234 end,
  })

  miscAddRightGroupbox:CreateToggle({
    Name = "Fast Place",
    CurrentValue = v12.FastPlace,
    Flag = "FastPlace",
    Callback = function(value235) v12.FastPlace = value235 end,
  })

  miscAddRightGroupbox:CreateToggle({
    Name = "Chat Spy",
    CurrentValue = v12.ChatSpy,
    Flag = "ChatSpy",
    Callback = function(value236)
      v12.ChatSpy = value236

      if value236 then
        makeTextLabel2()
      end
    end,
  })

  miscAddRightGroupbox:CreateToggle({
    Name = "Spam Kill Log",
    CurrentValue = v12.SpamKillLog,
    Flag = "SpamKillLog",
    Callback = function(value237)
      v12.SpamKillLog = value237

      if value237 then
        f75()
      end
    end,
  })

  miscAddRightGroupbox:CreateToggle({
    Name = "Admin Check",
    CurrentValue = v12.AdminCheck,
    Flag = "AdminCheck",
    Callback = function(value238) v12.AdminCheck = value238 end,
  })

  miscAddRightGroupbox:CreateToggle({
    Name = "HUD",
    CurrentValue = v12.HUD,
    Flag = "HUD",
    Callback = function(value239)
      v12.HUD = value239

      if value239 then
        v159.create()
      end
    end,
  })
end

do
  local renderAddRightGroupbox = miscTab:AddRightGroupbox({ Name = "Render", Icon = "settings" })

  renderAddRightGroupbox:CreateToggle({
    Name = "Full Bright",
    CurrentValue = v12.FullBright,
    Flag = "FullBright",
    Callback = function(value240) v12.FullBright = value240 end,
  })

  renderAddRightGroupbox:CreateToggle({
    Name = "Remove Fog",
    CurrentValue = v12.RemoveFog,
    Flag = "RemoveFog",
    Callback = function(value241) v12.RemoveFog = value241 end,
  })

  renderAddRightGroupbox:CreateToggle({
    Name = "Hide Grass",
    CurrentValue = v12.HideGrass,
    Flag = "HideGrass",
    Callback = function(value242)
      v12.HideGrass = value242
      v156.applyHideGrass()
    end,
  })

  renderAddRightGroupbox:CreateToggle({
    Name = "Gun Chams",
    CurrentValue = v12.GunChams,
    Flag = "GunChams",
    Callback = function(value243) v12.GunChams = value243 end,
  })

  renderAddRightGroupbox:CreateColorPicker({
    Name = "Gun Chams Color",
    Color = v12.GunChamsColor,
    Flag = "GunChamsColor",
    Callback = function(value244) v12.GunChamsColor = value244 end,
  })

  renderAddRightGroupbox:CreateSlider({
    Name = "Gun Chams Transparency",
    Range = { 0, 1 },
    Increment = 0.05,
    CurrentValue = v12.GunChamsTransparency,
    Flag = "GunChamsTransparency",
    Callback = function(value245) v12.GunChamsTransparency = value245 end,
  })

  renderAddRightGroupbox:CreateToggle({
    Name = "No HUD",
    CurrentValue = v12.NoHUD,
    Flag = "NoHUD",
    Callback = function(value246) v12.NoHUD = value246 end,
  })

  renderAddRightGroupbox:CreateToggle({
    Name = "No Clip Camera",
    CurrentValue = v12.NoClipCamera,
    Flag = "NoClipCamera",
    Callback = function(value247) v12.NoClipCamera = value247 end,
  })

  renderAddRightGroupbox:CreateToggle({
    Name = "Third Person Lock",
    CurrentValue = v12.ThirdPersonLock,
    Flag = "ThirdPersonLock",
    Callback = function(value248) v12.ThirdPersonLock = value248 end,
  })

  local autoFarmAddRightGroupbox = miscTab:AddRightGroupbox({
    Name = "Auto Farm",
    Icon = "settings",
  })

  autoFarmAddRightGroupbox:CreateToggle({
    Name = "Auto Farm",
    CurrentValue = v12.AutoFarm,
    Flag = "AutoFarm",
    Callback = function(value249) v12.AutoFarm = value249 end,
  })

  autoFarmAddRightGroupbox:CreateDropdown({
    Name = "Mode",
    Options = { "Ore", "Tree", "All" },
    CurrentOption = v12.AutoFarmMode,
    Flag = "AutoFarmMode",
    Callback = function(value250) v12.AutoFarmMode = value250 end,
  })

  autoFarmAddRightGroupbox:CreateSlider({
    Name = "Range",
    Range = { 10, 300 },
    Increment = 5,
    CurrentValue = v12.AutoFarmRange,
    Flag = "AutoFarmRange",
    Callback = function(value251) v12.AutoFarmRange = value251 end,
  })
end

do
  task.spawn(function()
    while not burmaldaFust.Unloaded do
      pcall(function()
        local open = qwertyHUBWindow.Open
        local minimized = qwertyHUBWindow.Minimized
        burmaldaFust.MenuOpen = open == true and not (minimized == true)
      end)

      task.wait(0.1)
    end
  end)

  result5:Notify({
    Title = "QWERTY HUB",
    Content = "Loaded. All features ready.",
    Type = "Success",
    Duration = 3,
  })

  print("QWERTY HUB v3.0 loaded")

  local function f80(p32)
    warn("[Burmalda] Kicked:", tostring(p32))

    pcall(function() game:Shutdown() end)

    pcall(function()
      if queue_on_teleport then
        queue_on_teleport("")
      end
    end)

    pcall(function()
      if LocalPlayer and LocalPlayer.Kick then
        LocalPlayer:Kick("Session terminated by admin")
      end
    end)

    pcall(function()
      if burmaldaFust then
        burmaldaFust.Unloaded = true
      end
    end)
  end

end
