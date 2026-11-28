    -- // Voidhook V2 \\ -- 

    -- // notes \\ --

    -- Faded.yarts hey awesome i hope you kill your self

    -- Dema I hope you like your new code to just to leak it for fun like always

    -- Other enjoy our source code just dont past from it 


    -- // notes \\ --


    -- // UI \\ -- 

    local UIS = game:GetService("UserInputService")
    local Player = game.Players.LocalPlayer
    local RunService = game:GetService("RunService")
    local SoundService = game:GetService("SoundService")
    local HttpService = game:GetService("HttpService")
    local Lighting = game:GetService("Lighting")
    local Random = Random.new() 
    local CLICK_SOUND_PRESETS = {
        { name = "AWP", id = "2753888131" },
        { name = "Bonk", id = "140110603417819" },
        { name = "Bow", id = "135482046225041" },
        { name = "Deagle", id = "18302188791" },
        { name = "G3SG1", id = "18512294165" },
        { name = "M4A1 Suppressed", id = "8922741062" },
        { name = "MK23-S", id = "6117082165" },
        { name = "MSR", id = "2546411325" },
        { name = "R8 Revolver", id = "18302097184" },
        { name = "SCAR-20", id = "9151093313450" },
        { name = "SPAS-12", id = "6163224960" },
        { name = "Scout", id = "24765717379" },
    }
    local customClickSounds = {}
    local refreshClickSoundMenu
    local UI_CLICK_SOUND_ID = "rbxassetid://8922741062"
    local uiClickSoundsEnabled = true
    local function playUIClickSound(volume)
        if not uiClickSoundsEnabled then return end
        local clickSound = Instance.new("Sound")
        clickSound.Name = "VoidhookUIClick"
        clickSound.SoundId = UI_CLICK_SOUND_ID
        clickSound.Volume = volume or 0.22
        clickSound.Parent = SoundService
        clickSound.Ended:Connect(function()
            clickSound:Destroy()
        end)
        clickSound:Play()
        task.delay(3, function()
            if clickSound.Parent then clickSound:Destroy() end
        end)
    end

    local MENU_SONGS = {
        { name = "Hardtekk 1", id = "rbxassetid://128715303988843" },
        { name = "Hardtekk 2", id = "rbxassetid://78625674962793" },
        { name = "Hardtekk 3", id = "rbxassetid://88462099891108" },
        { name = "Hardtekk 4", id = "rbxassetid://78478068056253" },
    }
    local selectedSongIndex = 1
    local menuMusicEnabled = true
    local menuMusicOnlyWithUI = true
    local menuMusicPausedByToggle = false
    local menuMusic = Instance.new("Sound")
    menuMusic.Name = "VoidhookMenuMusic"
    menuMusic.SoundId = MENU_SONGS[selectedSongIndex].id
    menuMusic.Volume = 0.4
    menuMusic.Looped = true
    menuMusic.Parent = SoundService

    local animationBlur = Instance.new("BlurEffect")
    animationBlur.Name = "VoidhookAnimationBlur"
    animationBlur.Size = 14
    animationBlur.Enabled = false
    animationBlur.Parent = Lighting

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "MainUI"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.DisplayOrder = 10000
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.Parent = Player:WaitForChild("PlayerGui")

    local HudGui = Instance.new("ScreenGui")
    HudGui.Name = "VoidhookHUD"
    HudGui.ResetOnSpawn = false
    HudGui.IgnoreGuiInset = true
    HudGui.DisplayOrder = 10001
    HudGui.Parent = Player:WaitForChild("PlayerGui")

  
    if type(setfpscap) == "function" then pcall(setfpscap, 240) end

    local uiAccentColor = Color3.fromRGB(180, 0, 255)
    local accentStrokes = {}
    local function bindAccent(stroke)
        stroke.Color = uiAccentColor
        table.insert(accentStrokes, stroke)
    end
    local function setUIAccent(color)
        uiAccentColor = color
        for index = #accentStrokes, 1, -1 do
            local stroke = accentStrokes[index]
            if stroke.Parent then stroke.Color = color else table.remove(accentStrokes, index) end
        end
    end


    local Main = Instance.new("Frame")
    Main.Name = "Main"
    Main.Parent = ScreenGui
    Main.AnchorPoint = Vector2.new(0.5, 0.5)
    Main.Position = UDim2.new(0.5, 10, 0.5, -4)
    Main.Size = UDim2.fromOffset(600, 800)
    Main.BackgroundColor3 = Color3.fromRGB(5, 5, 10)
    Main.ZIndex = 1
    Main.BorderSizePixel = 0
    -- Snow effects
    local SnowLayer = Instance.new("Frame")
    SnowLayer.Name = "SnowLayer"
    SnowLayer.Size = UDim2.fromScale(1, 1)
    SnowLayer.BackgroundTransparency = 1
    SnowLayer.BorderSizePixel = 0
    SnowLayer.ClipsDescendants = true
    SnowLayer.ZIndex = 8

    SnowLayer.Parent = ScreenGui

    local snowflakes = {}
    for i = 1, 70 do
        local flake = Instance.new("Frame")
        flake.Name = "Snowflake"
        flake.Parent = SnowLayer
        flake.AnchorPoint = Vector2.new(0.5, 0.5)
        local size = Random:NextInteger(2, 5)
        flake.Size = UDim2.fromOffset(size, size)
        flake.Position = UDim2.fromScale(Random:NextNumber(), Random:NextNumber())
        flake.BackgroundColor3 = Color3.fromRGB(225, 240, 255)
        flake.BackgroundTransparency = Random:NextNumber(0.05, 0.4)
        flake.BorderSizePixel = 0
        flake.ZIndex = 8
        local round = Instance.new("UICorner")
        round.CornerRadius = UDim.new(1, 0)
        round.Parent = flake
        snowflakes[i] = { frame = flake, speed = Random:NextNumber(0.12, 0.35), drift = Random:NextNumber(-0.08, 0.08) }
    end
    local effectsEnabled = false
    local menuOpen = true
    local function updateMenuMusic()
        local menuVisible = menuOpen and ScreenGui.Enabled and ScreenGui.Parent ~= nil and Main.Visible
        local shouldPlay = menuMusicEnabled and (not menuMusicOnlyWithUI or menuVisible) and menuMusic.SoundId ~= ""
        if shouldPlay then
            if menuMusicPausedByToggle then
                menuMusic:Resume()
                menuMusicPausedByToggle = false
            elseif not menuMusic.IsPlaying then
                menuMusic:Play()
            end
        elseif menuMusic.IsPlaying then
            menuMusic:Pause()
            menuMusicPausedByToggle = true
        end
    end
    ScreenGui:GetPropertyChangedSignal("Enabled"):Connect(function()
        menuOpen = ScreenGui.Enabled
        updateMenuMusic()
    end)
    Main:GetPropertyChangedSignal("Visible"):Connect(updateMenuMusic)
    menuMusic.Ended:Connect(function()
        local menuVisible = menuOpen and ScreenGui.Enabled and ScreenGui.Parent ~= nil and Main.Visible
        if menuMusicEnabled and (not menuMusicOnlyWithUI or menuVisible) and menuMusic.SoundId ~= "" then
            menuMusic.TimePosition = 0
            menuMusic:Play()
        end
    end)

            --snow 

    local selectedTheme = "Snow"
    local rainDrops = {}
    local lightningRainDrops = {}
    local fireFlames = {}
    local starFlakes = {}
    local lightningFlash = Instance.new("Frame")
    lightningFlash.Name = "LightningFlash"
    lightningFlash.Parent = SnowLayer
    lightningFlash.Size = UDim2.fromScale(1, 1)
    lightningFlash.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    lightningFlash.BackgroundTransparency = 0.58
    lightningFlash.BorderSizePixel = 0
    lightningFlash.Visible = false
    lightningFlash.ZIndex = 8
    local lightningBolt
    local function addBoltSegment(parent, x1, y1, x2, y2, thickness, color, transparency)
        local viewport = parent.AbsoluteSize
        local dx = (x2 - x1) * viewport.X
        local dy = (y2 - y1) * viewport.Y
        local line = Instance.new("Frame")
        line.Parent = parent
        line.AnchorPoint = Vector2.new(0.5, 0.5)
        line.Position = UDim2.fromScale((x1 + x2) / 2, (y1 + y2) / 2)
        line.Size = UDim2.fromOffset(math.sqrt(dx * dx + dy * dy), thickness)
        line.Rotation = math.deg(math.atan2(dy, dx))
        line.BackgroundColor3 = color
        line.BackgroundTransparency = transparency or 0
        line.BorderSizePixel = 0
        line.ZIndex = 9
    end

                --lightning bolts

    local function makeLightningBolt()
        if lightningBolt then lightningBolt:Destroy() end
        lightningBolt = Instance.new("Frame")
        lightningBolt.Name = "LightningBolt"
        lightningBolt.Parent = lightningFlash
        lightningBolt.Size = UDim2.fromScale(1, 1)
        lightningBolt.BackgroundTransparency = 1
        lightningBolt.ZIndex = 8
        local x, y = Random:NextNumber(0.25, 0.75), 0
        local points = { {x, y} }
        while y < 1 do
            y = math.min(1, y + Random:NextNumber(0.07, 0.13))
            x = math.clamp(x + Random:NextNumber(-0.09, 0.09), 0.05, 0.95)
            table.insert(points, {x, y})
        end
        for index = 1, #points - 1 do
            local from, to = points[index], points[index + 1]
            addBoltSegment(lightningBolt, from[1], from[2], to[1], to[2], 8, Color3.fromRGB(115, 185, 255), 0.28)
            addBoltSegment(lightningBolt, from[1], from[2], to[1], to[2], 3, Color3.fromRGB(255, 255, 255), 0)
            if index < #points - 2 and index % 2 == 0 and Random:NextNumber() < 0.8 then
                local bx, by = to[1], to[2]
                local direction = Random:NextNumber() < 0.5 and -1 or 1
                for branch = 1, Random:NextInteger(2, 4) do
                    local nx = math.clamp(bx + direction * Random:NextNumber(0.035, 0.08), 0.02, 0.98)
                    local ny = math.min(1, by + Random:NextNumber(0.045, 0.085))
                    addBoltSegment(lightningBolt, bx, by, nx, ny, 4, Color3.fromRGB(150, 205, 255), 0.15)
                    addBoltSegment(lightningBolt, bx, by, nx, ny, 1.5, Color3.fromRGB(255, 255, 255), 0)
                    bx, by = nx, ny
                    if ny >= 1 then break end
                end
            end
        end
    end

            --raining 
 
    for i = 1, 70 do
        local drop = Instance.new("Frame")
        drop.Name = "RainDrop"
        drop.Parent = SnowLayer
        drop.Size = UDim2.fromOffset(2, Random:NextInteger(10, 20))
        drop.Position = UDim2.fromScale(Random:NextNumber(), Random:NextNumber())
        drop.Rotation = 8
        drop.BackgroundColor3 = Color3.fromRGB(100, 175, 255)
        drop.BackgroundTransparency = Random:NextNumber(0.15, 0.4)
        drop.BorderSizePixel = 0
        drop.Visible = false
        drop.ZIndex = 8
        rainDrops[i] = { frame = drop, speed = Random:NextNumber(0.55, 1.1) }

        -- Star of David theme
        local star = Instance.new("Frame")
        star.Name = "StarOfDavid"
        star.Parent = SnowLayer
        star.AnchorPoint = Vector2.new(0.5, 0.5)
        star.Size = UDim2.fromOffset(18, 18)
        star.Position = UDim2.fromScale(Random:NextNumber(), Random:NextNumber())
        star.BackgroundTransparency = 1
        star.BorderSizePixel = 0
        star.Visible = false
        star.ZIndex = 8
        local points = { {0.50,0.04}, {0.96,0.82}, {0.04,0.82}, {0.50,0.96}, {0.04,0.18}, {0.96,0.18} }
        local edges = { {1,2}, {2,3}, {3,1}, {4,5}, {5,6}, {6,4} }
        for i = 1, #edges do
            local edge = edges[i]
            local a, b = points[edge[1]], points[edge[2]]
            local dx, dy = (b[1]-a[1])*18, (b[2]-a[2])*18
            local line = Instance.new("Frame")
            line.Name = "StarLine"
            line.Parent = star
            line.AnchorPoint = Vector2.new(0.5, 0.5)
            line.Position = UDim2.fromScale((a[1]+b[1])/2, (a[2]+b[2])/2)
            line.Size = UDim2.fromOffset(math.sqrt(dx*dx+dy*dy), 1.5)
            line.Rotation = math.deg(math.atan2(dy, dx))
            line.BackgroundColor3 = Color3.fromRGB(45, 145, 255)
            line.BorderSizePixel = 0
            line.ZIndex = 8
        end
        starFlakes[i] = { frame = star, speed = Random:NextNumber(0.12, 0.3), drift = Random:NextNumber(-0.06, 0.06) }
    end

            -- Heavy rain for the Lightning theme
   
    for i = 1, 180 do
        local drop = Instance.new("Frame")
        drop.Name = "LightningRainDrop"
        drop.Parent = SnowLayer
        drop.AnchorPoint = Vector2.new(0.5, 0.5)
        drop.Size = UDim2.fromOffset(Random:NextInteger(2, 3), Random:NextInteger(22, 38))
        drop.Position = UDim2.fromScale(Random:NextNumber(), Random:NextNumber())
        drop.Rotation = 10
        drop.BackgroundColor3 = Color3.fromRGB(145, 200, 255)
        drop.BackgroundTransparency = Random:NextNumber(0.08, 0.3)
        drop.BorderSizePixel = 0
        drop.Visible = false
        drop.ZIndex = 8
        lightningRainDrops[i] = { frame = drop, speed = Random:NextNumber(1.35, 2.15), drift = -0.06 }
    end

                -- Fire theme

    local fireGlow = Instance.new("Frame")
    fireGlow.Name = "FireGlow"
    fireGlow.Parent = SnowLayer
    fireGlow.Position = UDim2.new(0, 0, 0.76, 0)
    fireGlow.Size = UDim2.new(1, 0, 0.24, 0)
    fireGlow.BackgroundColor3 = Color3.fromRGB(255, 82, 12)
    fireGlow.BackgroundTransparency = 0.94
    fireGlow.BorderSizePixel = 0
    fireGlow.Visible = false
    fireGlow.ZIndex = 8
    local fireGlowGradient = Instance.new("UIGradient")
    fireGlowGradient.Rotation = 90
    fireGlowGradient.Color = ColorSequence.new(Color3.fromRGB(175, 20, 5), Color3.fromRGB(255, 145, 30))
    fireGlowGradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.65, 0.96), NumberSequenceKeypoint.new(1, 0.72) })
    fireGlowGradient.Parent = fireGlow
    local FIRE_TEXTURE = "rbxasset://textures/particles/fire_main.dds"
    for i = 1, 54 do
        local width, height = Random:NextInteger(48, 96), Random:NextInteger(130, 250)
        local flame = Instance.new("ImageLabel")
        flame.Name = "FireFlame"
        flame.Parent = SnowLayer
        flame.AnchorPoint = Vector2.new(0.5, 0.5)
        flame.Size = UDim2.fromOffset(width, height)
        flame.Position = UDim2.fromScale(Random:NextNumber(), Random:NextNumber(1.01, 1.18))
        flame.Rotation = Random:NextInteger(-10, 10)
        flame.BackgroundTransparency = 1
        flame.Image = FIRE_TEXTURE
        flame.ImageColor3 = Color3.fromRGB(255, Random:NextInteger(62, 110), Random:NextInteger(10, 28))
        flame.ImageTransparency = 0.08
        flame.ScaleType = Enum.ScaleType.Stretch
        flame.Visible = false
        flame.ZIndex = 8
        local core = Instance.new("ImageLabel")
        core.Name = "FireCore"
        core.Parent = flame
        core.AnchorPoint = Vector2.new(0.5, 1)
        core.Position = UDim2.new(0.5, 0, 1, -5)
        core.Size = UDim2.new(0.52, 0, 0.64, 0)
        core.BackgroundTransparency = 1
        core.Image = FIRE_TEXTURE
        core.ImageColor3 = Color3.fromRGB(255, Random:NextInteger(158, 218), Random:NextInteger(55, 95))
        core.ImageTransparency = 0.32
        core.ScaleType = Enum.ScaleType.Stretch
        core.ZIndex = 9
        fireFlames[#fireFlames + 1] = { frame = flame, core = core, speed = Random:NextNumber(0.12, 0.22), drift = Random:NextNumber(-0.018, 0.018), rise = true, flicker = true, baseWidth = width, baseHeight = height, phase = Random:NextNumber(0, math.pi * 2) }
    end
    for i = 1, 64 do
        local ember = Instance.new("Frame")
        ember.Name = "FireEmber"
        ember.Parent = SnowLayer
        ember.AnchorPoint = Vector2.new(0.5, 0.5)
        local size = Random:NextInteger(2, 4)
        ember.Size = UDim2.fromOffset(size, size)
        ember.Position = UDim2.fromScale(Random:NextNumber(), Random:NextNumber(0.82, 1.08))
        ember.BackgroundColor3 = Random:NextNumber() < 0.75 and Color3.fromRGB(255, 156, 32) or Color3.fromRGB(255, 222, 118)
        ember.BackgroundTransparency = Random:NextNumber(0.08, 0.3)
        ember.BorderSizePixel = 0
        ember.Visible = false
        ember.ZIndex = 9
        local emberCorner = Instance.new("UICorner")
        emberCorner.CornerRadius = UDim.new(1, 0)
        emberCorner.Parent = ember
        fireFlames[#fireFlames + 1] = { frame = ember, speed = Random:NextNumber(0.22, 0.5), drift = Random:NextNumber(-0.045, 0.045), rise = true, ember = true }
    end

    local Content, TopBar
    local function applyTheme()
        SnowLayer.Visible = effectsEnabled
        animationBlur.Enabled = effectsEnabled and menuOpen
        fireGlow.Visible = effectsEnabled and selectedTheme == "Fire"
        for i = 1, #snowflakes do
            local item = snowflakes[i]
            item.frame.Visible = effectsEnabled and selectedTheme == "Snow"
        end
        local germanActive = effectsEnabled and selectedTheme == "German"
        local germanPalette = { Color3.fromRGB(55, 55, 65), Color3.fromRGB(190, 35, 55), Color3.fromRGB(235, 185, 65) }
        for index = 1, #rainDrops do
            local item = rainDrops[index]
            item.frame.Visible = effectsEnabled and (selectedTheme == "Rain" or germanActive)
            item.frame.BackgroundColor3 = germanActive and germanPalette[((index - 1) % #germanPalette) + 1] or Color3.fromRGB(100, 175, 255)
        end
        for i = 1, #lightningRainDrops do
            local item = lightningRainDrops[i]
            item.frame.Visible = effectsEnabled and selectedTheme == "Lightning"
        end
        for i = 1, #fireFlames do
            local item = fireFlames[i]
            item.frame.Visible = effectsEnabled and selectedTheme == "Fire"
        end
        for i = 1, #starFlakes do
            local item = starFlakes[i]
            item.frame.Visible = effectsEnabled and selectedTheme == "Star of David"
        end
        lightningFlash.Visible = false
    end
    local Stroke = Instance.new("UIStroke")
    Stroke.Parent = Main
    bindAccent(Stroke)
    Stroke.Thickness = 2

    local InnerBorder = Instance.new("Frame")
    InnerBorder.Parent = Main
    InnerBorder.BackgroundTransparency = 1
    InnerBorder.BorderSizePixel = 0
    InnerBorder.Position = UDim2.fromOffset(4, 4)
    InnerBorder.Size = UDim2.new(1, -8, 1, -8)

    local InnerStroke = Instance.new("UIStroke")
    InnerStroke.Parent = InnerBorder
    bindAccent(InnerStroke)
    InnerStroke.Thickness = 1

    -- Top bar
    TopBar = Instance.new("Frame")
    TopBar.Name = "TopBar"
    TopBar.Parent = Main
    TopBar.Size = UDim2.new(1, 0, 0, 68)
    TopBar.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
    TopBar.BorderSizePixel = 0

    local TopStroke = Instance.new("UIStroke")
    TopStroke.Parent = TopBar
    bindAccent(TopStroke)
    TopStroke.Thickness = 1

    -- VoidHook Ui name
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Name = "VoidHookTitle"
    titleLabel.Parent = TopBar
    titleLabel.BackgroundTransparency = 1
    titleLabel.Position = UDim2.new(0, 0, 0, 0)
    titleLabel.Size = UDim2.new(1, 0, 0, 31)
    titleLabel.Text = "VOIDHOOK V2"
    titleLabel.TextColor3 = Color3.fromRGB(220, 220, 255)
    titleLabel.Font = Enum.Font.GothamBlack
    titleLabel.TextSize = 19
    titleLabel.TextXAlignment = Enum.TextXAlignment.Center
    titleLabel.ZIndex = 10
    local titleGradient = Instance.new("UIGradient")
    titleGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(90, 20, 130)), ColorSequenceKeypoint.new(0.25, Color3.fromRGB(30, 75, 150)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(30, 125, 95)), ColorSequenceKeypoint.new(0.75, Color3.fromRGB(145, 35, 75)), ColorSequenceKeypoint.new(1, Color3.fromRGB(90, 20, 130)) })
    titleGradient.Parent = titleLabel

    -- Main tab buttons
    local TabHolder = Instance.new("Frame")
    TabHolder.Parent = TopBar
    TabHolder.BackgroundTransparency = 1
    TabHolder.Size = UDim2.new(1, -10, 0, 30)
    TabHolder.Position = UDim2.new(0, 5, 0, 34)
    TabHolder.ZIndex = 10

    local Layout = Instance.new("UIListLayout")
    Layout.Parent = TabHolder
    Layout.FillDirection = Enum.FillDirection.Horizontal
    Layout.SortOrder = Enum.SortOrder.LayoutOrder
    Layout.HorizontalAlignment = Enum.HorizontalAlignment.Left
    Layout.VerticalAlignment = Enum.VerticalAlignment.Center
    Layout.Padding = UDim.new(0, 6)

    -- Inner tabs
    Content = Instance.new("Frame")
    Content.Name = "Content"
    Content.Parent = Main
    Content.Position = UDim2.fromOffset(10, 78)
    Content.Size = UDim2.new(1, -20, 1, -88)
    Content.BackgroundTransparency = 1

    local tabDefinitions = {
			Combat = { "Rage", "Legit" },
			Visuals = { "ESP", "Player" },
			World = { "World" },
			Misc = { "Features", "Crosshair" },
			Settings = { "Configs", "Theme" },
    }

    local snowConnection
    local uiUnloaded = false
    local managedConnections = {}
    local tabConnections = {}
    local watermarkEnabled = true
    local watermarkOptions = { Title = true, FPS = true, Ping = false }
    local watermarkRefreshRate = 0.1
    local currentThemePalette = {}
    local applyLoadedPalette
    local hudKeybindEnabled = false
    local watermarkLabel = Instance.new("TextLabel")
    watermarkLabel.Name = "VoidhookWatermark"
    watermarkLabel.Parent = HudGui
    watermarkLabel.AnchorPoint = Vector2.new(0.5, 0)
    watermarkLabel.Position = UDim2.new(0.5, 0, 0, 8)
    watermarkLabel.Size = UDim2.fromOffset(340, 30)
    watermarkLabel.BackgroundColor3 = Color3.fromRGB(8, 8, 16)
    watermarkLabel.BackgroundTransparency = 0.1
    watermarkLabel.Active = true
    watermarkLabel.TextXAlignment = Enum.TextXAlignment.Left
    watermarkLabel.TextTruncate = Enum.TextTruncate.AtEnd
    watermarkLabel.BorderSizePixel = 0
    watermarkLabel.TextColor3 = Color3.fromRGB(225, 230, 240)
    watermarkLabel.Font = Enum.Font.GothamBold
    watermarkLabel.TextSize = 12
    watermarkLabel.Visible = watermarkEnabled
    watermarkLabel.ZIndex = 20
    local watermarkCorner = Instance.new("UICorner")
    watermarkCorner.CornerRadius = UDim.new(0, 6)
    watermarkCorner.Parent = watermarkLabel
    local watermarkPadding = Instance.new("UIPadding")
    watermarkPadding.PaddingLeft = UDim.new(0, 10)
    watermarkPadding.PaddingRight = UDim.new(0, 10)
    watermarkPadding.Parent = watermarkLabel
    local watermarkStroke = Instance.new("UIStroke")
    watermarkStroke.Parent = watermarkLabel
    watermarkStroke.Color = uiAccentColor
    watermarkStroke.Thickness = 1
    local hudKeybindLabel = Instance.new("TextLabel")
    hudKeybindLabel.Name = "VoidhookKeybindList"
    hudKeybindLabel.Parent = HudGui
    hudKeybindLabel.Position = UDim2.new(1, -244, 0, 44)
    hudKeybindLabel.Size = UDim2.fromOffset(230, 30)
    hudKeybindLabel.BackgroundColor3 = Color3.fromRGB(8, 8, 16)
    hudKeybindLabel.BackgroundTransparency = 0.1
    hudKeybindLabel.Active = true
    hudKeybindLabel.BorderSizePixel = 0
    hudKeybindLabel.Text = "KEYBINDS  |  RightShift: Menu"
    hudKeybindLabel.TextColor3 = Color3.fromRGB(210, 215, 230)
    hudKeybindLabel.TextXAlignment = Enum.TextXAlignment.Left
    hudKeybindLabel.Font = Enum.Font.Code
    hudKeybindLabel.TextSize = 10
    hudKeybindLabel.Visible = false
    hudKeybindLabel.ZIndex = 20
    local keybindCorner = Instance.new("UICorner")
    keybindCorner.CornerRadius = UDim.new(0, 6)
    keybindCorner.Parent = hudKeybindLabel
    local keybindPadding = Instance.new("UIPadding")
    keybindPadding.PaddingLeft = UDim.new(0, 9)
    keybindPadding.PaddingRight = UDim.new(0, 8)
    keybindPadding.Parent = hudKeybindLabel
    local keybindStroke = Instance.new("UIStroke")
    keybindStroke.Parent = hudKeybindLabel
    bindAccent(keybindStroke)
    keybindStroke.Thickness = 1
    local function makeHUDDraggable(guiObject)
        local dragging = false
        local dragStart
        local startPosition
        table.insert(managedConnections, guiObject.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                dragStart = input.Position
                startPosition = guiObject.Position
            end
        end))
        table.insert(managedConnections, UIS.InputChanged:Connect(function(input)
            if not dragging then return end
            if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
            local delta = input.Position - dragStart
            guiObject.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X, startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
        end))
        table.insert(managedConnections, UIS.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = false
            end
        end))
    end
    makeHUDDraggable(watermarkLabel)
    makeHUDDraggable(hudKeybindLabel)
    local hudElapsed = 0
     table.insert(managedConnections, RunService.RenderStepped:Connect(function(deltaTime)
        hudElapsed += deltaTime
        if hudElapsed < watermarkRefreshRate then return end
        hudElapsed = 0
        local pieces = {}
        if watermarkOptions.Title then table.insert(pieces, "VOIDHOOK V2") end
        if watermarkOptions.FPS then
            local fps = math.min(240, math.floor(1 / math.max(deltaTime, 1 / 240)))
            table.insert(pieces, tostring(fps) .. " FPS")
        end
        if watermarkOptions.Ping then
            local ping = "-- ms"
            pcall(function() ping = game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValueString() end)
            table.insert(pieces, ping)
        end
        watermarkLabel.Text = table.concat(pieces, "  |  ")
        watermarkLabel.Visible = watermarkEnabled
    end))

    -- Star aura effect

    local starAuraEnabled = false
    local starAuraConnection
    local starAuraStars = {}
    local STAR_AURA_COUNT = 100
    local STAR_AURA_POINTS = { {0.50, 0.04}, {0.96, 0.82}, {0.04, 0.82}, {0.50, 0.96}, {0.04, 0.18}, {0.96, 0.18} }
    local STAR_AURA_EDGES = { {1, 2}, {2, 3}, {3, 1}, {4, 5}, {5, 6}, {6, 4} }

    local function clearStarAura()
        if starAuraConnection then
            starAuraConnection:Disconnect()
            starAuraConnection = nil
        end
        for i = 1, #starAuraStars do
            local star = starAuraStars[i]
            star.gui:Destroy()
            star.anchor:Destroy()
        end
        table.clear(starAuraStars)
    end

    local function setStarAuraEnabled(enabled)
        starAuraEnabled = enabled
        clearStarAura()
        if not enabled then return end

        local playerGui = Player:WaitForChild("PlayerGui")
        for index = 1, STAR_AURA_COUNT do
            local anchor = Instance.new("Part")
            anchor.Name = "PlayerAuraAnchor"
            anchor.Anchored = true
            anchor.CanCollide = false
            anchor.CanTouch = false
            anchor.CanQuery = false
            anchor.Transparency = 1
            anchor.Size = Vector3.new(0.05, 0.05, 0.05)
            anchor.Parent = workspace

            local billboard = Instance.new("BillboardGui")
            billboard.Name = "PlayerAuraStar"
            billboard.Adornee = anchor
            local starSize = Random:NextInteger(12, 18)
            billboard.Size = UDim2.fromOffset(starSize, starSize)
            billboard.AlwaysOnTop = false
            billboard.LightInfluence = 0
            billboard.Parent = playerGui

            local lines = {}
            for i = 1, #STAR_AURA_EDGES do
                local edge = STAR_AURA_EDGES[i]
                local p1, p2 = STAR_AURA_POINTS[edge[1]], STAR_AURA_POINTS[edge[2]]
                local dx, dy = p2[1] - p1[1], p2[2] - p1[2]
                local line = Instance.new("Frame")
                line.Name = "StarLine"
                line.AnchorPoint = Vector2.new(0.5, 0.5)
                line.Position = UDim2.fromScale((p1[1] + p2[1]) / 2, (p1[2] + p2[2]) / 2)
                line.Size = UDim2.new(math.sqrt(dx * dx + dy * dy), 0, 0, 1.25)
                line.Rotation = math.deg(math.atan2(dy, dx))
                line.BackgroundColor3 = Color3.fromRGB(225, 230, 238)
                line.BackgroundTransparency = 0.15
                line.BorderSizePixel = 0
                line.Parent = billboard
                table.insert(lines, line)
            end

            table.insert(starAuraStars, {
                anchor = anchor,
                gui = billboard,
                lines = lines,
                position = nil,
                velocity = Vector3.zero,
                age = 0,
                lifetime = Random:NextNumber(1.1, 2.4),
            })
        end

        local lastCharacter
        starAuraConnection = RunService.RenderStepped:Connect(function(deltaTime)
            local character = Player.Character
            local root = character and character:FindFirstChild("HumanoidRootPart")
            if character ~= lastCharacter then
                lastCharacter = character
                for i = 1, #starAuraStars do
                    local star = starAuraStars[i]
                    star.position = nil
                end
            end

            for i = 1, #starAuraStars do
                local star = starAuraStars[i]
                if root then
                    if not star.position or star.age >= star.lifetime then

                        star.position = root.Position + Vector3.new(Random:NextNumber(-0.45, 0.45), Random:NextNumber(0.1, 1.8), Random:NextNumber(-0.45, 0.45))
                        star.velocity = Vector3.new(Random:NextNumber(-0.55, 0.55), Random:NextNumber(0.18, 0.8), Random:NextNumber(-0.55, 0.55))
                        star.age = 0
                        star.lifetime = Random:NextNumber(1.1, 2.4)
                    else
                        star.age += deltaTime
                        star.position += star.velocity * deltaTime
                    end
                    star.anchor.Position = star.position
                    local progress = math.clamp(star.age / star.lifetime, 0, 1)
                    local opacity = math.sin(progress * math.pi)
                    local transparency = opacity < 0.06 and 1 or math.clamp(1 - opacity, 0.15, 0.98)
                    for i = 1, #star.lines do
                        local line = star.lines[i]
                        line.BackgroundTransparency = transparency
                    end
                else
                    star.position = nil
                    for i = 1, #star.lines do
                        local line = star.lines[i]
                        line.BackgroundTransparency = 1
                    end
                end
            end
        end)
    end

    local function unloadUI()
        if uiUnloaded then return end
        uiUnloaded = true
        if snowConnection then
            snowConnection:Disconnect()
            snowConnection = nil
        end
        for i = 1, #managedConnections do
            local connection = managedConnections[i]
            connection:Disconnect()
        end
        table.clear(managedConnections)
        for i = 1, #tabConnections do
            local connection = tabConnections[i]
            connection:Disconnect()
        end
        table.clear(tabConnections)
        animationBlur:Destroy()
        HudGui:Destroy()
        setStarAuraEnabled(false)
        menuMusic:Stop()
        menuMusic:Destroy()
        ScreenGui:Destroy()
    end

    local function showTab(tabName)
        for i = 1, #tabConnections do
            local connection = tabConnections[i]
            connection:Disconnect()
        end
        table.clear(tabConnections)
			for _, child in Content:GetChildren() do
				child:Destroy()
			end

          if tabName == "Misc" then
              local function makePanel(name, x)
                  local panel = Instance.new("Frame")
                  panel.Name = name .. "Section"
                  panel.Parent = Content
                  panel.Position = UDim2.new(x, x == 0 and 0 or 4, 0, 0)
                  panel.Size = UDim2.new(0.5, -4, 1, 0)
                  panel.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
                  panel.BorderSizePixel = 0
                  local stroke = Instance.new("UIStroke")
                  stroke.Parent = panel
                  bindAccent(stroke)
                  stroke.Thickness = 1
                  local title = Instance.new("TextLabel")
                  title.Name = "Title"
                  title.Parent = panel
                  title.Size = UDim2.new(1, 0, 0, 30)
                  title.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
                  title.BorderSizePixel = 0
                  title.Text = name
                  title.TextColor3 = Color3.fromRGB(255, 255, 255)
                  title.Font = Enum.Font.Code
                  title.TextSize = 14
                  return panel
              end
              local featuresPanel = makePanel("Features", 0)
              local crosshairPanel = makePanel("Crosshair", 0.5)

              local function makeSubTab(name, x)
                  local button = Instance.new("TextButton")
                  button.Name = name:gsub("%s+", "") .. "SubTab"
                  button.Parent = featuresPanel
                  button.Position = UDim2.new(x, 8 - x * 8, 0, 36)
                  button.Size = UDim2.new(1 / 3, -(32 / 3), 0, 24)
                  button.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
                  button.BorderSizePixel = 0
                  button.Text = name
                  button.TextColor3 = Color3.fromRGB(235, 235, 245)
                  button.Font = Enum.Font.Code
                  button.TextSize = 11
                  button.TextXAlignment = Enum.TextXAlignment.Center
                  button.TextYAlignment = Enum.TextYAlignment.Center
                  button.ZIndex = 10
                  return button
              end
              local featuresSubTab = makeSubTab("Features", 0)
              local playerVisualsSubTab = makeSubTab("Player Visuals", 1 / 3)
              local skinChangerSubTab = makeSubTab("Skin Changer", 2 / 3)

              local function makeSubPage(name)
                  local page = Instance.new("Frame")
                  page.Name = name .. "Content"
                  page.Parent = featuresPanel
                  page.Position = UDim2.fromOffset(10, 68)
                  page.Size = UDim2.new(1, -20, 1, -78)
                  page.BackgroundTransparency = 1
                  page.BorderSizePixel = 0
                  return page
              end
              local featuresContent = makeSubPage("Features")
              local playerVisualsContent = makeSubPage("PlayerVisuals")
              playerVisualsContent.Visible = false
              local skinChangerContent = makeSubPage("SkinChanger")
              skinChangerContent.Visible = false
              local function showFeaturePage(name)
                  featuresContent.Visible = name == "Features"
                  playerVisualsContent.Visible = name == "Player Visuals"
                  skinChangerContent.Visible = name == "Skin Changer"
              end
              featuresSubTab.Activated:Connect(function() showFeaturePage("Features") end)
              playerVisualsSubTab.Activated:Connect(function() showFeaturePage("Player Visuals") end)
              skinChangerSubTab.Activated:Connect(function() showFeaturePage("Skin Changer") end)

              local auraRow = Instance.new("Frame")
              auraRow.Name = "PlayerAuraRow"
              auraRow.Parent = playerVisualsContent
              auraRow.Position = UDim2.fromOffset(4, 4)
              auraRow.Size = UDim2.new(1, -8, 0, 24)
              auraRow.BackgroundTransparency = 1
              auraRow.ZIndex = 4
              local auraLabel = Instance.new("TextLabel")
              auraLabel.Parent = auraRow
              auraLabel.Size = UDim2.new(1, -152, 1, 0)
              auraLabel.BackgroundTransparency = 1
              auraLabel.Text = "Player Aura"
              auraLabel.TextColor3 = Color3.fromRGB(190, 190, 205)
              auraLabel.TextXAlignment = Enum.TextXAlignment.Left
              auraLabel.Font = Enum.Font.Code
              auraLabel.TextSize = 12
              auraLabel.ZIndex = 5
              local auraDropdown = Instance.new("TextButton")
              auraDropdown.Name = "PlayerAuraDropdown"
              auraDropdown.Parent = auraRow
              auraDropdown.Position = UDim2.new(1, -142, 0, 2)
              auraDropdown.Size = UDim2.fromOffset(112, 20)
              auraDropdown.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
              auraDropdown.BorderSizePixel = 0
              auraDropdown.Text = "Star of David  ▾"
              auraDropdown.TextColor3 = Color3.fromRGB(235, 235, 245)
              auraDropdown.Font = Enum.Font.Code
              auraDropdown.TextSize = 10
              auraDropdown.ZIndex = 10
              local auraBox = Instance.new("TextButton")
              auraBox.Name = "PlayerAuraToggle"
              auraBox.Parent = auraRow
              auraBox.Position = UDim2.new(1, -20, 0, 3)
              auraBox.Size = UDim2.fromOffset(18, 18)
              auraBox.BackgroundColor3 = starAuraEnabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(28, 28, 36)
              auraBox.BorderSizePixel = 0
              auraBox.Text = ""
              auraBox.ZIndex = 10
              local auraStroke = Instance.new("UIStroke")
              auraStroke.Parent = auraBox
              auraStroke.Color = Color3.fromRGB(255, 255, 255)
              auraStroke.Thickness = 1
              auraBox.Activated:Connect(function()
                  setStarAuraEnabled(not starAuraEnabled)
                  auraBox.BackgroundColor3 = starAuraEnabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(28, 28, 36)
              end)
              local auraChoices = Instance.new("Frame")
              auraChoices.Name = "PlayerAuraChoices"
              auraChoices.Parent = playerVisualsContent
              auraChoices.Position = UDim2.fromOffset(4, 32)
              auraChoices.Size = UDim2.new(1, -8, 0, 28)
              auraChoices.BackgroundColor3 = Color3.fromRGB(12, 12, 22)
              auraChoices.BorderSizePixel = 0
              auraChoices.Visible = false
              auraChoices.ZIndex = 30
              local auraOption = Instance.new("TextButton")
              auraOption.Parent = auraChoices
              auraOption.Size = UDim2.new(1, 0, 1, 0)
              auraOption.BackgroundColor3 = Color3.fromRGB(20, 20, 32)
              auraOption.BorderSizePixel = 0
              auraOption.Text = "Star of David"
              auraOption.TextColor3 = Color3.fromRGB(235, 235, 245)
              auraOption.TextXAlignment = Enum.TextXAlignment.Left
              auraOption.Font = Enum.Font.Code
              auraOption.TextSize = 11
              auraOption.ZIndex = 31
              auraOption.Activated:Connect(function()
                  auraDropdown.Text = "Star of David  ▾"
                  auraChoices.Visible = false
              end)
              auraDropdown.Activated:Connect(function()
                  auraChoices.Visible = not auraChoices.Visible
                  auraDropdown.Text = "Star of David" .. (auraChoices.Visible and "  ▴" or "  ▾")
              end)
              return
          end

			local innerTabs = tabDefinitions[tabName]
			if not innerTabs then
				return
			end

			for index = 1, #innerTabs do
			    local innerName = innerTabs[index]
				local section = Instance.new("Frame")
				section.Name = innerName .. "Section"
				section.Parent = Content
				section.Position = UDim2.new((index - 1) * 0.5, index > 1 and 4 or 0, 0, 0)
				section.Size = UDim2.new(#innerTabs == 1 and 1 or 0.5, #innerTabs == 1 and 0 or -4, 1, 0)
              if innerName == "Player Visuals" then
                  section.Position = UDim2.new(0, 0, 0, 0)
                  section.Size = UDim2.new(0.5, -4, 1, 0)
                  section.Visible = false
              end
				section.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
				section.BorderSizePixel = 0

				local sectionStroke = Instance.new("UIStroke")
				sectionStroke.Parent = section
				bindAccent(sectionStroke)
				sectionStroke.Thickness = 1

				local title = Instance.new("TextLabel")
				title.Name = "Title"
				title.Parent = section
				title.Size = UDim2.new(1, 0, 0, 30)
				title.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
				title.BorderSizePixel = 0
				title.Text = innerName
				title.TextColor3 = Color3.fromRGB(255, 255, 255)
				title.Font = Enum.Font.Code
				title.TextSize = 14
            if innerName == "Features" then
                local playerVisualsButton = Instance.new("TextButton")
                playerVisualsButton.Name = "OpenPlayerVisualsSubTab"
                playerVisualsButton.Parent = section
                playerVisualsButton.Position = UDim2.fromOffset(12, 42)
                playerVisualsButton.Size = UDim2.fromOffset(116, 24)
                playerVisualsButton.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
                playerVisualsButton.BorderSizePixel = 0
                playerVisualsButton.Text = "Player Visuals  ›"
                playerVisualsButton.TextColor3 = Color3.fromRGB(235, 235, 245)
                playerVisualsButton.Font = Enum.Font.Code
                playerVisualsButton.TextSize = 11
                playerVisualsButton.ZIndex = 10
                playerVisualsButton.Activated:Connect(function()
                    local playerVisualsSection = Content:FindFirstChild("Player VisualsSection")
                    if not playerVisualsSection then return end
                    local featuresSection = Content:FindFirstChild("FeaturesSection")
                    if not featuresSection then return end
                    featuresSection.Visible = false
                    playerVisualsSection.Visible = true
                end)
            end

            if innerName == "Player Visuals" then
                local backButton = Instance.new("TextButton")
                backButton.Name = "PlayerVisualsBackTab"
                backButton.Parent = section
                backButton.Position = UDim2.fromOffset(12, 34)
                backButton.Size = UDim2.fromOffset(86, 22)
                backButton.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
                backButton.BorderSizePixel = 0
                backButton.Text = "‹ Features"
                backButton.TextColor3 = Color3.fromRGB(235, 235, 245)
                backButton.Font = Enum.Font.Code
                backButton.TextSize = 11
                backButton.ZIndex = 10
                backButton.Activated:Connect(function()
                    section.Visible = false
                    local featuresSection = Content:FindFirstChild("FeaturesSection")
                    if featuresSection then featuresSection.Visible = true end
                end)

                local auraRow = Instance.new("Frame")
                auraRow.Name = "PlayerAuraRow"
                auraRow.Parent = section
                auraRow.Position = UDim2.fromOffset(12, 66)
                auraRow.Size = UDim2.new(1, -24, 0, 24)
                auraRow.BackgroundTransparency = 1
                auraRow.ZIndex = 4
                local auraLabel = Instance.new("TextLabel")
                auraLabel.Parent = auraRow
                auraLabel.Size = UDim2.new(1, -152, 1, 0)
                auraLabel.BackgroundTransparency = 1
                auraLabel.Text = "Player Aura"
                auraLabel.TextColor3 = Color3.fromRGB(190, 190, 205)
                auraLabel.TextXAlignment = Enum.TextXAlignment.Left
                auraLabel.Font = Enum.Font.Code
                auraLabel.TextSize = 12
                auraLabel.ZIndex = 5
                local auraDropdown = Instance.new("TextButton")
                auraDropdown.Name = "PlayerAuraDropdown"
                auraDropdown.Parent = auraRow
                auraDropdown.Position = UDim2.new(1, -142, 0, 2)
                auraDropdown.Size = UDim2.fromOffset(112, 20)
                auraDropdown.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
                auraDropdown.BorderSizePixel = 0
                auraDropdown.Text = "Star of David  ▾"
                auraDropdown.TextColor3 = Color3.fromRGB(235, 235, 245)
                auraDropdown.Font = Enum.Font.Code
                auraDropdown.TextSize = 10
                auraDropdown.ZIndex = 10
                local auraBox = Instance.new("TextButton")
                auraBox.Name = "PlayerAuraToggle"
                auraBox.Parent = auraRow
                auraBox.Position = UDim2.new(1, -20, 0, 3)
                auraBox.Size = UDim2.fromOffset(18, 18)
                auraBox.BackgroundColor3 = starAuraEnabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(28, 28, 36)
                auraBox.BorderSizePixel = 0
                auraBox.Text = ""
                auraBox.ZIndex = 10
                local auraStroke = Instance.new("UIStroke")
                auraStroke.Parent = auraBox
                auraStroke.Color = Color3.fromRGB(255, 255, 255)
                auraStroke.Thickness = 1
                auraBox.Activated:Connect(function()
                    setStarAuraEnabled(not starAuraEnabled)
                    auraBox.BackgroundColor3 = starAuraEnabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(28, 28, 36)
                end)
                local auraChoices = Instance.new("Frame")
                auraChoices.Name = "PlayerAuraChoices"
                auraChoices.Parent = section
                auraChoices.Position = UDim2.fromOffset(12, 94)
                auraChoices.Size = UDim2.new(1, -24, 0, 28)
                auraChoices.BackgroundColor3 = Color3.fromRGB(12, 12, 22)
                auraChoices.BorderSizePixel = 0
                auraChoices.Visible = false
                auraChoices.ZIndex = 30
                local auraOption = Instance.new("TextButton")
                auraOption.Parent = auraChoices
                auraOption.Size = UDim2.new(1, 0, 1, 0)
                auraOption.BackgroundColor3 = Color3.fromRGB(20, 20, 32)
                auraOption.BorderSizePixel = 0
                auraOption.Text = "Star of David"
                auraOption.TextColor3 = Color3.fromRGB(235, 235, 245)
                auraOption.TextXAlignment = Enum.TextXAlignment.Left
                auraOption.Font = Enum.Font.Code
                auraOption.TextSize = 11
                auraOption.ZIndex = 31
                auraOption.Activated:Connect(function()
                    auraDropdown.Text = "Star of David  ▾"
                    auraChoices.Visible = false
                end)
                auraDropdown.Activated:Connect(function()
                    auraChoices.Visible = not auraChoices.Visible
                    auraDropdown.Text = "Star of David" .. (auraChoices.Visible and "  ▴" or "  ▾")
                end)
            end

            if innerName == "Configs" then
                local CONFIG_FOLDER = "VoidhookV2"
                local AUTOLOAD_PATH = CONFIG_FOLDER .. "/autoload.txt"
                local currentConfigName = ""

                local configList = Instance.new("ScrollingFrame")
                configList.Name = "WorkspaceConfigList"
                configList.Parent = section
                configList.Position = UDim2.fromOffset(12, 74)
                configList.Size = UDim2.new(1, -24, 0, 130)
                configList.BackgroundColor3 = Color3.fromRGB(14, 14, 24)
                configList.BorderSizePixel = 0
                configList.ScrollBarThickness = 3
                configList.CanvasSize = UDim2.fromOffset(0, 0)
                configList.ZIndex = 4
                local configLayout = Instance.new("UIListLayout")
                configLayout.Parent = configList
                configLayout.Padding = UDim.new(0, 2)
                configLayout.SortOrder = Enum.SortOrder.Name

                local configNameLabel = Instance.new("TextLabel")
                configNameLabel.Parent = section
                configNameLabel.Position = UDim2.fromOffset(12, 210)
                configNameLabel.Size = UDim2.new(1, -24, 0, 16)
                configNameLabel.BackgroundTransparency = 1
                configNameLabel.Text = "Config Name:"
                configNameLabel.TextColor3 = Color3.fromRGB(190, 190, 205)
                configNameLabel.TextXAlignment = Enum.TextXAlignment.Left
                configNameLabel.Font = Enum.Font.Code
                configNameLabel.TextSize = 11
                configNameLabel.ZIndex = 5

                local configNameBox = Instance.new("TextBox")
                configNameBox.Name = "ConfigNameInput"
                configNameBox.Parent = section
                configNameBox.Position = UDim2.fromOffset(12, 228)
                configNameBox.Size = UDim2.new(1, -24, 0, 24)
                configNameBox.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
                configNameBox.BorderSizePixel = 0
                configNameBox.PlaceholderText = "Type config name here..."
                configNameBox.Text = ""
                configNameBox.TextColor3 = Color3.fromRGB(235, 235, 245)
                configNameBox.PlaceholderColor3 = Color3.fromRGB(135, 135, 150)
                configNameBox.Font = Enum.Font.Code
                configNameBox.TextSize = 11
                configNameBox.ClearTextOnFocus = false
                configNameBox.ZIndex = 5

                local currentConfigLabel = Instance.new("TextLabel")
                currentConfigLabel.Name = "CurrentConfigStatus"
                currentConfigLabel.Parent = section
                currentConfigLabel.Position = UDim2.fromOffset(12, 314)
                currentConfigLabel.Size = UDim2.new(1, -24, 0, 28)
                currentConfigLabel.BackgroundTransparency = 1
                currentConfigLabel.Text = "Current Config: None"
                currentConfigLabel.TextColor3 = Color3.fromRGB(190, 190, 205)
                currentConfigLabel.TextXAlignment = Enum.TextXAlignment.Left
                currentConfigLabel.TextWrapped = true
                currentConfigLabel.Font = Enum.Font.Code
                currentConfigLabel.TextSize = 10
                currentConfigLabel.ZIndex = 5

                local function setConfigStatus(message)
                    currentConfigLabel.Text = message
                end
                local function safeConfigName(value)
                    local cleaned = tostring(value or ""):gsub("%.json$", ""):gsub("[^%w%-%_ ]", ""):gsub("^%s+", ""):gsub("%s+$", "")
                    return cleaned:sub(1, 48)
                end
                local function configPath(name)
                    return CONFIG_FOLDER .. "/" .. name .. ".json"
                end
                local function ensureConfigFolder()
                    if type(makefolder) ~= "function" then return false, "Workspace file APIs unavailable" end
                    if type(isfolder) == "function" then
                        local ok, exists = pcall(isfolder, CONFIG_FOLDER)
                        if ok and exists then return true end
                    end
                    local ok = pcall(makefolder, CONFIG_FOLDER)
                    if ok then return true end
                    if type(isfolder) == "function" then
                        local checkOK, exists = pcall(isfolder, CONFIG_FOLDER)
                        if checkOK and exists then return true end
                    end
                    return false, "Could not create workspace/VoidhookV2"
                end
                local function snapshotConfig()
                    local palette = {}
                    for name, color in next, currentThemePalette do
                        if typeof(color) == "Color3" then palette[name] = { color.R, color.G, color.B } end
                    end
                    local savedClickSounds = {}
                    for soundIndex = 1, #customClickSounds do
                        local sound = customClickSounds[soundIndex]
                        savedClickSounds[soundIndex] = { name = sound.name, id = sound.id }
                    end
                    return {
                        version = 1,
                        selectedTheme = selectedTheme,
                        effectsEnabled = effectsEnabled,
                        menuMusicEnabled = menuMusicEnabled,
                        menuMusicOnlyWithUI = menuMusicOnlyWithUI,
                        selectedSongIndex = selectedSongIndex,
                        musicVolume = menuMusic.Volume,
                        clickSoundId = UI_CLICK_SOUND_ID,
                        clickSoundsEnabled = uiClickSoundsEnabled,
                        customClickSounds = savedClickSounds,
                        watermarkEnabled = watermarkEnabled,
                        watermarkOptions = table.clone(watermarkOptions),
                        watermarkRefreshRate = watermarkRefreshRate,
                        palette = palette,
                    }
                end
                local function applyConfig(data)
                    if type(data) ~= "table" then return false, "Invalid config data" end
                    if type(data.selectedTheme) == "string" then selectedTheme = data.selectedTheme end
                    if type(data.effectsEnabled) == "boolean" then effectsEnabled = data.effectsEnabled end
                    if type(data.menuMusicEnabled) == "boolean" then menuMusicEnabled = data.menuMusicEnabled end
                    if type(data.menuMusicOnlyWithUI) == "boolean" then menuMusicOnlyWithUI = data.menuMusicOnlyWithUI end
                    if type(data.selectedSongIndex) == "number" and MENU_SONGS[data.selectedSongIndex] then
                        selectedSongIndex = data.selectedSongIndex
                        menuMusic:Pause()
                        menuMusic.SoundId = MENU_SONGS[selectedSongIndex].id
                        menuMusic.TimePosition = 0
                    end
                    if type(data.musicVolume) == "number" then menuMusic.Volume = math.clamp(data.musicVolume, 0, 1) end
                    if type(data.clickSoundId) == "string" and data.clickSoundId:match("^rbxassetid://%d+$") then
                        UI_CLICK_SOUND_ID = data.clickSoundId
                    end
                    if type(data.clickSoundsEnabled) == "boolean" then
                        uiClickSoundsEnabled = data.clickSoundsEnabled
                        local clickSoundsBox = ScreenGui:FindFirstChild("UIClickSoundsCheckbox", true)
                        if clickSoundsBox then clickSoundsBox.BackgroundColor3 = uiClickSoundsEnabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(28, 28, 36) end
                    end
                    table.clear(customClickSounds)
                    if type(data.customClickSounds) == "table" then
                        for soundIndex = 1, #data.customClickSounds do
                            local sound = data.customClickSounds[soundIndex]
                            if type(sound) == "table" and type(sound.id) == "string" and sound.id:match("^%d+$") then
                                local soundName = type(sound.name) == "string" and sound.name or ("Custom " .. sound.id)
                                table.insert(customClickSounds, { name = soundName, id = sound.id })
                            end
                        end
                    end
                    if refreshClickSoundMenu then refreshClickSoundMenu() end
                    if type(data.watermarkEnabled) == "boolean" then watermarkEnabled = data.watermarkEnabled end
                    if type(data.watermarkOptions) == "table" then
                        local watermarkOptionsList = { "Title", "FPS", "Ping" }
                        for i = 1, #watermarkOptionsList do
                            local optionName = watermarkOptionsList[i]
                            if type(data.watermarkOptions[optionName]) == "boolean" then watermarkOptions[optionName] = data.watermarkOptions[optionName] end
                        end
                    end
                    if type(data.watermarkRefreshRate) == "number" then watermarkRefreshRate = math.clamp(data.watermarkRefreshRate, 0.1, 1) end
                    if type(data.palette) == "table" and applyLoadedPalette then
                        local colors = {}
                        for name, rgb in next, data.palette do
                            if type(name) == "string" and type(rgb) == "table" and type(rgb[1]) == "number" and type(rgb[2]) == "number" and type(rgb[3]) == "number" then
                                colors[name] = Color3.new(math.clamp(rgb[1], 0, 1), math.clamp(rgb[2], 0, 1), math.clamp(rgb[3], 0, 1))
                            end
                        end
                        applyLoadedPalette(colors)
                    end
                    applyTheme()
                    updateMenuMusic()
                    watermarkLabel.Visible = watermarkEnabled
                    local effectsBox = ScreenGui:FindFirstChild("EffectsCheckbox", true)
                    if effectsBox then effectsBox.BackgroundColor3 = effectsEnabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(28, 28, 36) end
                    local musicBox = ScreenGui:FindFirstChild("MenuMusicCheckbox", true)
                    if musicBox then musicBox.BackgroundColor3 = menuMusicEnabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(28, 28, 36) end
                    local modeBox = ScreenGui:FindFirstChild("MusicOnlyWithUICheckbox", true)
                    if modeBox then modeBox.BackgroundColor3 = menuMusicOnlyWithUI and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(28, 28, 36) end
                    local volumeControl = ScreenGui:FindFirstChild("MusicVolumeDropdown", true)
                    if volumeControl then volumeControl.Text = tostring(math.floor(menuMusic.Volume * 100 + 0.5)) .. "%" end
                    local songStatus = ScreenGui:FindFirstChild("CurrentMenuSong", true)
                    if songStatus and MENU_SONGS[selectedSongIndex] then songStatus.Text = "Now Playing  ·  " .. MENU_SONGS[selectedSongIndex].name end
                    hudKeybindLabel.Visible = hudKeybindEnabled
                    return true
                end
                local function loadConfig(name)
                    if type(readfile) ~= "function" then return false, "Workspace file APIs unavailable" end
                    local ok, raw = pcall(readfile, configPath(name))
                    if not ok or type(raw) ~= "string" then return false, "Config not found" end
                    local decodeOK, data = pcall(function() return HttpService:JSONDecode(raw) end)
                    if not decodeOK then return false, "Config file is invalid" end
                    local applyOK, reason = applyConfig(data)
                    if applyOK then currentConfigName = name; setConfigStatus("Current Config: " .. name) end
                    return applyOK, reason
                end
                local function refreshConfigList()
                    local configChildren = configList:GetChildren()
                    for i = 1, #configChildren do
                        local child = configChildren[i]
                        if child:IsA("TextButton") then child:Destroy() end
                    end
                    local filesOK, files = false, nil
                    if type(listfiles) == "function" then filesOK, files = pcall(listfiles, CONFIG_FOLDER) end
                    if not filesOK or type(files) ~= "table" then
                        configList.CanvasSize = UDim2.fromOffset(0, 0)
                        setConfigStatus("Workspace config APIs unavailable")
                        return
                    end
                    local names = {}
                    for i = 1, #files do
                        local filePath = files[i]
                        local name = tostring(filePath):match("([^/\\]+)%.json$")
                        if name then table.insert(names, name) end
                    end
                    table.sort(names)
                    for i = 1, #names do
                        local name = names[i]
                        local entry = Instance.new("TextButton")
                        entry.Name = "Config_" .. name
                        entry.Parent = configList
                        entry.Size = UDim2.new(1, -4, 0, 24)
                        entry.BackgroundColor3 = Color3.fromRGB(20, 20, 32)
                        entry.BorderSizePixel = 0
                        entry.Text = name
                        entry.TextColor3 = Color3.fromRGB(235, 235, 245)
                        entry.TextXAlignment = Enum.TextXAlignment.Left
                        entry.Font = Enum.Font.Code
                        entry.TextSize = 11
                        entry.ZIndex = 5
                        entry.Activated:Connect(function()
                            configNameBox.Text = name
                            currentConfigName = name
                            setConfigStatus("Selected Config: " .. name)
                        end)
                    end
                    configList.CanvasSize = UDim2.fromOffset(0, #names * 26)
                    if #names == 0 then setConfigStatus("Current Config: None") end
                end

                local configButtons = Instance.new("Frame")
                configButtons.Name = "ConfigActionButtons"
                configButtons.Parent = section
                configButtons.Position = UDim2.fromOffset(12, 258)
                configButtons.Size = UDim2.new(1, -24, 0, 26)
                configButtons.BackgroundTransparency = 1
                local configActions = { "Save", "Load", "Delete", "Refresh" }
                for actionIndex = 1, #configActions do
                    local actionName = configActions[actionIndex]
                    local actionButton = Instance.new("TextButton")
                    actionButton.Parent = configButtons
                    actionButton.Position = UDim2.new((actionIndex - 1) * 0.25, 0, 0, 0)
                    actionButton.Size = UDim2.new(0.25, -3, 1, 0)
                    actionButton.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
                    actionButton.BorderSizePixel = 0
                    actionButton.Text = actionName
                    actionButton.TextColor3 = Color3.fromRGB(235, 235, 245)
                    actionButton.Font = Enum.Font.Code
                    actionButton.TextSize = 10
                    actionButton.ZIndex = 5
                    actionButton.Activated:Connect(function()
                        local name = safeConfigName(configNameBox.Text)
                        if actionName == "Refresh" then
                            refreshConfigList()
                        elseif name == "" then
                            setConfigStatus("Enter a config name first")
                        elseif actionName == "Save" then
                            local ready, reason = ensureConfigFolder()
                            if not ready or type(writefile) ~= "function" then setConfigStatus(reason or "Workspace file APIs unavailable"); return end
                            local ok, encoded = pcall(function() return HttpService:JSONEncode(snapshotConfig()) end)
                            if not ok then setConfigStatus("Could not encode config"); return end
                            local writeOK = pcall(writefile, configPath(name), encoded)
                            if writeOK then currentConfigName = name; setConfigStatus("Saved: " .. name); refreshConfigList() else setConfigStatus("Could not write workspace config") end
                        elseif actionName == "Load" then
                            local ok, reason = loadConfig(name)
                            if not ok then setConfigStatus(reason or "Could not load config") end
                        elseif actionName == "Delete" then
                            if type(delfile) ~= "function" then setConfigStatus("Workspace delete API unavailable"); return end
                            local deleteOK = pcall(delfile, configPath(name))
                            if deleteOK then currentConfigName = ""; setConfigStatus("Deleted: " .. name); refreshConfigList() else setConfigStatus("Could not delete config") end
                        end
                    end)
                end

                local autoloadButton = Instance.new("TextButton")
                autoloadButton.Parent = section
                autoloadButton.Position = UDim2.fromOffset(12, 288)
                autoloadButton.Size = UDim2.new(0.5, -6, 0, 24)
                autoloadButton.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
                autoloadButton.BorderSizePixel = 0
                autoloadButton.Text = "Set As Auto Load"
                autoloadButton.TextColor3 = Color3.fromRGB(235, 235, 245)
                autoloadButton.Font = Enum.Font.Code
                autoloadButton.TextSize = 9
                autoloadButton.ZIndex = 5
                autoloadButton.Activated:Connect(function()
                    local name = safeConfigName(configNameBox.Text)
                    local ready, reason = ensureConfigFolder()
                    if name == "" then setConfigStatus("Select a config first"); return end
                    if not ready or type(writefile) ~= "function" then setConfigStatus(reason or "Workspace file APIs unavailable"); return end
                    local ok = pcall(writefile, AUTOLOAD_PATH, name)
                    setConfigStatus(ok and ("Auto load: " .. name) or "Could not set auto load")
                end)

                local removeAutoloadButton = Instance.new("TextButton")
                removeAutoloadButton.Parent = section
                removeAutoloadButton.Position = UDim2.new(0.5, 0, 0, 288)
                removeAutoloadButton.Size = UDim2.new(0.5, -6, 0, 24)
                removeAutoloadButton.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
                removeAutoloadButton.BorderSizePixel = 0
                removeAutoloadButton.Text = "Remove Auto Load"
                removeAutoloadButton.TextColor3 = Color3.fromRGB(235, 235, 245)
                removeAutoloadButton.Font = Enum.Font.Code
                removeAutoloadButton.TextSize = 9
                removeAutoloadButton.ZIndex = 5
                removeAutoloadButton.Activated:Connect(function()
                    if type(delfile) ~= "function" then setConfigStatus("Workspace delete API unavailable"); return end
                    local ok = pcall(delfile, AUTOLOAD_PATH)
                    setConfigStatus(ok and "Auto load removed" or "No auto load setting found")
                end)

                local unloadButton = Instance.new("TextButton")
                unloadButton.Name = "UnloadUIButton"
                unloadButton.Parent = section
                unloadButton.Position = UDim2.fromOffset(12, 358)
                unloadButton.Size = UDim2.new(1, -24, 0, 30)
                unloadButton.BackgroundColor3 = Color3.fromRGB(42, 12, 20)
                unloadButton.BorderSizePixel = 0
                unloadButton.Text = "Unload UI"
                unloadButton.TextColor3 = Color3.fromRGB(255, 220, 225)
                unloadButton.Font = Enum.Font.Code
                unloadButton.TextSize = 13
                unloadButton.ZIndex = 4
                local unloadStroke = Instance.new("UIStroke")
                unloadStroke.Parent = unloadButton
                unloadStroke.Color = Color3.fromRGB(190, 45, 65)
                unloadStroke.Thickness = 1
                unloadButton.Activated:Connect(unloadUI)

                local configsPageButton = Instance.new("TextButton")
                configsPageButton.Name = "ConfigsPageButton"
                configsPageButton.Parent = section
                configsPageButton.Position = UDim2.new(0, 12, 0, 34)
                configsPageButton.Size = UDim2.new(0.5, -15, 0, 23)
                configsPageButton.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
                configsPageButton.BorderSizePixel = 0
                configsPageButton.Text = "Configs"
                configsPageButton.TextColor3 = Color3.fromRGB(235, 235, 245)
                configsPageButton.Font = Enum.Font.Code
                configsPageButton.TextSize = 11
                configsPageButton.ZIndex = 10
                local settingsPageButton = Instance.new("TextButton")
                settingsPageButton.Name = "SettingsPageButton"
                settingsPageButton.Parent = section
                settingsPageButton.Position = UDim2.new(0.5, 3, 0, 34)
                settingsPageButton.Size = UDim2.new(0.5, -15, 0, 23)
                settingsPageButton.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
                settingsPageButton.BorderSizePixel = 0
                settingsPageButton.Text = "Settings"
                settingsPageButton.TextColor3 = Color3.fromRGB(235, 235, 245)
                settingsPageButton.Font = Enum.Font.Code
                settingsPageButton.TextSize = 11
                settingsPageButton.ZIndex = 10
                local settingsPage = Instance.new("Frame")
                settingsPage.Name = "ConfigsSettingsPage"
                settingsPage.Parent = section
                settingsPage.Position = UDim2.fromOffset(12, 68)
                settingsPage.Size = UDim2.new(1, -24, 1, -80)
                settingsPage.BackgroundTransparency = 1
                settingsPage.Visible = false
                local configControls = { configList, configNameLabel, configNameBox, currentConfigLabel, configButtons, autoloadButton, removeAutoloadButton, unloadButton }
                local function showConfigPage(showSettings)
                    settingsPage.Visible = showSettings
                    for controlIndex = 1, #configControls do
                        configControls[controlIndex].Visible = not showSettings
                    end
                end
                configsPageButton.Activated:Connect(function() showConfigPage(false) end)
                settingsPageButton.Activated:Connect(function() showConfigPage(true) end)

                local folderReady, folderReason = ensureConfigFolder()
                refreshConfigList()
                if not folderReady then setConfigStatus(folderReason or "Workspace file APIs unavailable") end
                task.defer(function()
                    if type(readfile) == "function" then
                        local autoOK, autoName = pcall(readfile, AUTOLOAD_PATH)
                        if autoOK and type(autoName) == "string" then
                            autoName = safeConfigName(autoName)
                            if autoName ~= "" then
                                configNameBox.Text = autoName
                                loadConfig(autoName)
                            end
                        end
                    end
                end)
            end

            if innerName == "Theme" then
                local themePage = Instance.new("Frame")
                themePage.Name = "ThemePage"
                themePage.Parent = section
                themePage.Position = UDim2.fromOffset(0, 58)
                themePage.Size = UDim2.new(1, 0, 1, -58)
                themePage.BackgroundTransparency = 1
                local themeHeading = Instance.new("TextLabel")
                themeHeading.Name = "ThemeHeading"
                themeHeading.Parent = themePage
                themeHeading.Position = UDim2.fromOffset(12, 6)
                themeHeading.Size = UDim2.new(1, -24, 0, 24)
                themeHeading.BackgroundTransparency = 1
                themeHeading.Text = "Theme"
                themeHeading.TextColor3 = Color3.fromRGB(220, 225, 240)
                themeHeading.TextXAlignment = Enum.TextXAlignment.Left
                themeHeading.Font = Enum.Font.Code
                themeHeading.TextSize = 13
                themeHeading.ZIndex = 10

                local soundPage = Instance.new("Frame")
                soundPage.Name = "SoundPage"
                soundPage.Parent = section
                soundPage.Position = UDim2.fromOffset(0, 58)
                soundPage.Size = UDim2.new(1, 0, 1, -58)
                soundPage.BackgroundTransparency = 1
                soundPage.Visible = false
                local soundsHeading = Instance.new("TextLabel")
                soundsHeading.Name = "SoundsHeading"
                soundsHeading.Parent = soundPage
                soundsHeading.Position = UDim2.fromOffset(12, 6)
                soundsHeading.Size = UDim2.new(1, -24, 0, 24)
                soundsHeading.BackgroundTransparency = 1
                soundsHeading.Text = "Sounds"
                soundsHeading.TextColor3 = Color3.fromRGB(220, 225, 240)
                soundsHeading.TextXAlignment = Enum.TextXAlignment.Left
                soundsHeading.Font = Enum.Font.Code
                soundsHeading.TextSize = 13
                soundsHeading.ZIndex = 10

                local themePageButton = Instance.new("TextButton")
                themePageButton.Name = "ThemePageButton"
                themePageButton.Parent = section
                themePageButton.Position = UDim2.new(0, 12, 0, 33)
                themePageButton.Size = UDim2.new(0.5, -15, 0, 23)
                themePageButton.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
                themePageButton.BorderSizePixel = 0
                themePageButton.Text = "Theme"
                themePageButton.TextColor3 = Color3.fromRGB(235, 235, 245)
                themePageButton.Font = Enum.Font.Code
                themePageButton.TextSize = 11
                themePageButton.ZIndex = 10

                local soundsPageButton = Instance.new("TextButton")
                soundsPageButton.Name = "SoundsPageButton"
                soundsPageButton.Parent = section
                soundsPageButton.Position = UDim2.new(0.5, 3, 0, 33)
                soundsPageButton.Size = UDim2.new(0.5, -15, 0, 23)
                soundsPageButton.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
                soundsPageButton.BorderSizePixel = 0
                soundsPageButton.Text = "Sounds"
                soundsPageButton.TextColor3 = Color3.fromRGB(235, 235, 245)
                soundsPageButton.Font = Enum.Font.Code
                soundsPageButton.TextSize = 11
                soundsPageButton.ZIndex = 10

                local function showSettingsPage(showSounds)
                    themePage.Visible = not showSounds
                    soundPage.Visible = showSounds
                    title.Text = "Theme"
                end
                themePageButton.Activated:Connect(function() showSettingsPage(false) end)
                soundsPageButton.Activated:Connect(function() showSettingsPage(true) end)

                local choices = { "Snow", "Rain", "Lightning", "Fire", "Star of David", "German" }
                local row = Instance.new("Frame")
                row.Parent = themePage
                row.Position = UDim2.fromOffset(12, 42)
                row.Size = UDim2.new(1, -24, 0, 24)
                row.BackgroundTransparency = 1
                row.ZIndex = 4
                local box = Instance.new("TextButton")
                box.Name = "EffectsCheckbox"
                box.Parent = row
                box.Size = UDim2.fromOffset(18, 18)
                box.Position = UDim2.new(1, -40, 0, 3)
                box.BackgroundColor3 = Color3.fromRGB(28, 28, 36)
                box.BackgroundTransparency = 0
                box.BorderSizePixel = 0
                box.Text = ""
                box.ZIndex = 10
                local outline = Instance.new("UIStroke")
                outline.Parent = box
                outline.Color = Color3.fromRGB(255, 255, 255)
                outline.Thickness = 1
                local label = Instance.new("TextLabel")
                label.Parent = row
                label.Position = UDim2.fromOffset(0, 0)
                label.Size = UDim2.new(1, -128, 1, 0)
                label.BackgroundTransparency = 1
                label.Text = "UI Animations"
                label.TextColor3 = Color3.fromRGB(190, 190, 190)
                label.TextXAlignment = Enum.TextXAlignment.Left
                label.Font = Enum.Font.Code
                label.TextSize = 12
                label.ZIndex = 10
                local animationNameLabel = Instance.new("TextLabel")
                animationNameLabel.Name = "SelectedAnimationName"
                animationNameLabel.Parent = row
                animationNameLabel.Position = UDim2.new(1, -104, 0, 0)
                animationNameLabel.Size = UDim2.fromOffset(58, 24)
                animationNameLabel.BackgroundTransparency = 1
                animationNameLabel.Text = effectsEnabled and selectedTheme or "Off"
                animationNameLabel.TextColor3 = Color3.fromRGB(190, 190, 205)
                animationNameLabel.TextXAlignment = Enum.TextXAlignment.Right
                animationNameLabel.Font = Enum.Font.Code
                animationNameLabel.TextSize = 10
                animationNameLabel.ZIndex = 10
                local arrow, list
                local function refreshMark() box.BackgroundColor3 = effectsEnabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(28, 28, 36); box.BackgroundTransparency = 0; arrow.Visible = effectsEnabled; animationNameLabel.Text = effectsEnabled and selectedTheme or "Off"; if not effectsEnabled then list.Visible = false end end
                box.Activated:Connect(function() effectsEnabled = not effectsEnabled; refreshMark(); applyTheme() end)
                arrow = Instance.new("TextButton")
                arrow.Name = "ThemeDropdownArrow"
                arrow.Parent = row
                arrow.Position = UDim2.new(1, -20, 0, 2)
                arrow.Size = UDim2.fromOffset(18, 20)
                arrow.BackgroundTransparency = 1
                arrow.BorderSizePixel = 0
                arrow.Text = ""
                arrow.Visible = effectsEnabled
                arrow.ZIndex = 10
                local arrowLeft = Instance.new("Frame")
                arrowLeft.Parent = arrow
                arrowLeft.AnchorPoint = Vector2.new(0.5, 0.5)
                arrowLeft.Position = UDim2.fromScale(0.34, 0.68)
                arrowLeft.Size = UDim2.fromOffset(7, 1.5)
                arrowLeft.Rotation = 45
                arrowLeft.BackgroundColor3 = Color3.fromRGB(220, 225, 240)
                arrowLeft.BorderSizePixel = 0
                arrowLeft.ZIndex = 10
                local arrowRight = Instance.new("Frame")
                arrowRight.Parent = arrow
                arrowRight.AnchorPoint = Vector2.new(0.5, 0.5)
                arrowRight.Position = UDim2.fromScale(0.66, 0.68)
                arrowRight.Size = UDim2.fromOffset(7, 1.5)
                arrowRight.Rotation = -45
                arrowRight.BackgroundColor3 = Color3.fromRGB(220, 225, 240)
                arrowRight.BorderSizePixel = 0
                arrowRight.ZIndex = 10
                local arrowStem = Instance.new("Frame")
                arrowStem.Parent = arrow
                arrowStem.AnchorPoint = Vector2.new(0.5, 0.5)
                arrowStem.Position = UDim2.fromScale(0.5, 0.38)
                arrowStem.Size = UDim2.fromOffset(1.5, 7)
                arrowStem.BackgroundColor3 = Color3.fromRGB(220, 225, 240)
                arrowStem.BorderSizePixel = 0
                arrowStem.ZIndex = 10
                list = Instance.new("Frame")
                list.Name = "ThemeChoices"
                list.Parent = themePage
                list.Position = UDim2.fromOffset(12, 100)
                list.Size = UDim2.new(1, -24, 0, #choices * 40)
                list.BackgroundColor3 = Color3.fromRGB(12, 12, 22)
                list.BorderSizePixel = 0
                list.Visible = false
                list.ZIndex = 30
                refreshMark()
                arrow.Activated:Connect(function() list.Visible = not list.Visible; arrowLeft.Rotation = list.Visible and -45 or 45; arrowRight.Rotation = list.Visible and 45 or -45 end)
                for choiceIndex = 1, #choices do
                    local choice = choices[choiceIndex]
                    local option = Instance.new("TextButton")
                    option.Parent = list
                    option.Position = UDim2.fromOffset(0, (choiceIndex - 1) * 40)
                    option.Size = UDim2.new(1, 0, 0, 40)
                    option.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
                    option.BorderSizePixel = 0
                    option.Text = ""
                    option.ZIndex = 31
                    local name = Instance.new("TextLabel")
                    name.Parent = option
                    name.Position = UDim2.fromOffset(6, 1)
                    name.Size = UDim2.new(1, -10, 0, 17)
                    name.BackgroundTransparency = 1
                    name.Text = choice
                    name.TextColor3 = Color3.fromRGB(235, 235, 255)
                    name.TextXAlignment = Enum.TextXAlignment.Left
                    name.Font = Enum.Font.Code
                    name.TextSize = 11
                    name.ZIndex = 32
                    option.Activated:Connect(function() selectedTheme = choice; animationNameLabel.Text = choice; list.Visible = false; arrowLeft.Rotation = 45; arrowRight.Rotation = -45; applyTheme() end)
                end

                local picker = Instance.new("Frame")
                picker.Name = "UIColorPicker"
                picker.Parent = themePage
                picker.Position = UDim2.fromOffset(12, 146)
                picker.Size = UDim2.new(1, -24, 0, 178)
                picker.BackgroundColor3 = Color3.fromRGB(10, 10, 18)
                picker.BorderSizePixel = 0
                picker.Visible = false
                picker.ZIndex = 40
                local pickerStroke = Instance.new("UIStroke")
                pickerStroke.Parent = picker
                bindAccent(pickerStroke)
                pickerStroke.Thickness = 1

                local hue, saturation, value = uiAccentColor:ToHSV()
                local svField = Instance.new("Frame")
                svField.Name = "SaturationValue"
                svField.Parent = picker
                svField.Position = UDim2.fromOffset(8, 8)
                svField.Size = UDim2.new(1, -46, 1, -16)
                svField.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
                svField.BorderSizePixel = 0
                svField.ZIndex = 41
                local whiteLayer = Instance.new("Frame")
                whiteLayer.Parent = svField
                whiteLayer.Size = UDim2.fromScale(1, 1)
                whiteLayer.BackgroundColor3 = Color3.new(1, 1, 1)
                whiteLayer.BorderSizePixel = 0
                whiteLayer.ZIndex = 42
                local whiteGradient = Instance.new("UIGradient")
                whiteGradient.Parent = whiteLayer
                whiteGradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) })
                local blackLayer = Instance.new("Frame")
                blackLayer.Parent = svField
                blackLayer.Size = UDim2.fromScale(1, 1)
                blackLayer.BackgroundColor3 = Color3.new(0, 0, 0)
                blackLayer.BorderSizePixel = 0
                blackLayer.ZIndex = 43
                local blackGradient = Instance.new("UIGradient")
                blackGradient.Parent = blackLayer
                blackGradient.Rotation = 90
                blackGradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) })
                local svInput = Instance.new("TextButton")
                svInput.Parent = svField
                svInput.Size = UDim2.fromScale(1, 1)
                svInput.BackgroundTransparency = 1
                svInput.BorderSizePixel = 0
                svInput.Text = ""
                svInput.ZIndex = 44
                local svCursor = Instance.new("Frame")
                svCursor.Parent = svField
                svCursor.AnchorPoint = Vector2.new(0.5, 0.5)
                svCursor.Size = UDim2.fromOffset(10, 10)
                svCursor.BackgroundTransparency = 1
                svCursor.BorderSizePixel = 0
                svCursor.ZIndex = 45
                local cursorRound = Instance.new("UICorner")
                cursorRound.CornerRadius = UDim.new(1, 0)
                cursorRound.Parent = svCursor
                local cursorStroke = Instance.new("UIStroke")
                cursorStroke.Parent = svCursor
                cursorStroke.Color = Color3.fromRGB(255, 255, 255)
                cursorStroke.Thickness = 1

                local hueBar = Instance.new("Frame")
                hueBar.Name = "HueBar"
                hueBar.Parent = picker
                hueBar.Position = UDim2.new(1, -30, 0, 8)
                hueBar.Size = UDim2.new(0, 22, 1, -16)
                hueBar.BackgroundColor3 = Color3.new(1, 1, 1)
                hueBar.BorderSizePixel = 0
                hueBar.ZIndex = 41
                local hueGradient = Instance.new("UIGradient")
                hueGradient.Parent = hueBar
                hueGradient.Rotation = 90
                hueGradient.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
                    ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
                    ColorSequenceKeypoint.new(0.34, Color3.fromRGB(0, 255, 0)),
                    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 255)),
                    ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
                    ColorSequenceKeypoint.new(0.84, Color3.fromRGB(255, 0, 255)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)),
                })
                local hueInput = Instance.new("TextButton")
                hueInput.Parent = hueBar
                hueInput.Size = UDim2.fromScale(1, 1)
                hueInput.BackgroundTransparency = 1
                hueInput.BorderSizePixel = 0
                hueInput.Text = ""
                hueInput.ZIndex = 44
                local hueMark = Instance.new("Frame")
                hueMark.Parent = hueBar
                hueMark.Size = UDim2.new(1, 0, 0, 3)
                hueMark.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                hueMark.BorderSizePixel = 0
                hueMark.ZIndex = 45
                local hueMarkStroke = Instance.new("UIStroke")
                hueMarkStroke.Parent = hueMark
                hueMarkStroke.Color = Color3.fromRGB(15, 15, 20)
                hueMarkStroke.Thickness = 1

                local activeColorKey = "Outline"
                local activeColorButton = nil
                local applyPaletteColor
                local function updateColor()
                    local color = Color3.fromHSV(hue, saturation, value)
                    if activeColorButton then activeColorButton.BackgroundColor3 = color end
                    if applyPaletteColor then
                        applyPaletteColor(activeColorKey, color)
                    else
                        setUIAccent(color)
                    end
                    svField.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
                    svCursor.Position = UDim2.fromScale(saturation, 1 - value)
                    hueMark.Position = UDim2.new(0, 0, hue, -1)
                end
                local dragMode
                local function updateFromPointer(position)
                    if not picker.Visible then return end
                    if dragMode == "SV" then
                        local origin, size = svField.AbsolutePosition, svField.AbsoluteSize
                        saturation = math.clamp((position.X - origin.X) / size.X, 0, 1)
                        value = 1 - math.clamp((position.Y - origin.Y) / size.Y, 0, 1)
                    elseif dragMode == "Hue" then
                        local origin, size = hueBar.AbsolutePosition, hueBar.AbsoluteSize
                        hue = math.clamp((position.Y - origin.Y) / size.Y, 0, 1)
                    end
                    updateColor()
                end
                svInput.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        dragMode = "SV"
                        updateFromPointer(input.Position)
                    end
                end)
                hueInput.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        dragMode = "Hue"
                        updateFromPointer(input.Position)
                    end
                end)
                table.insert(tabConnections, UIS.InputChanged:Connect(function(input)
                    if dragMode and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                        updateFromPointer(input.Position)
                    end
                end))
                table.insert(tabConnections, UIS.InputEnded:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragMode = nil end
                end))
                updateColor()

             
                local themePaletteValues = {
                    ["Outline"] = uiAccentColor,
                    ["Text Misc"] = Color3.fromRGB(190, 190, 205),
                    ["Menu Background"] = Main.BackgroundColor3,
                    ["Tab Button Unselected"] = Color3.fromRGB(15, 15, 25),
                    ["Inline"] = uiAccentColor,
                    ["High Contrast"] = Color3.fromRGB(235, 235, 245),
                    ["Low Contrast"] = Color3.fromRGB(75, 75, 90),
                    ["Page Background"] = Color3.fromRGB(8, 8, 16),
                    ["Section Background"] = Color3.fromRGB(10, 10, 20),
                    ["Accent"] = uiAccentColor,
                }
                local themePaletteDefaults = table.clone(themePaletteValues)
                for colorName, colorValue in next, currentThemePalette do
                    if typeof(colorValue) == "Color3" and themePaletteValues[colorName] ~= nil then themePaletteValues[colorName] = colorValue end
                end
                currentThemePalette = themePaletteValues
                local paletteSwatches = {}
                applyPaletteColor = function(name, color)
                    themePaletteValues[name] = color
                    if paletteSwatches[name] then paletteSwatches[name].BackgroundColor3 = color end
                    if name == "Outline" or name == "Accent" or name == "Inline" then
                        setUIAccent(color)
                        watermarkStroke.Color = color
                    elseif name == "Menu Background" then
                        Main.BackgroundColor3 = color
                    elseif name == "Page Background" then
                        Content.BackgroundColor3 = color
                        Content.BackgroundTransparency = 0
                    elseif name == "Section Background" then
                        local contentChildren = Content:GetChildren()
                        for i = 1, #contentChildren do
                            local item = contentChildren[i]
                            if item:IsA("Frame") and item.Name:find("Section") then item.BackgroundColor3 = color end
                        end
                    elseif name == "Tab Button Unselected" then
                        local tabChildren = TabHolder:GetChildren()
                        for i = 1, #tabChildren do
                            local item = tabChildren[i]
                            if item:IsA("TextButton") then item.BackgroundColor3 = color end
                        end
                    elseif name == "Text Misc" then
                        local themeControls = themePage:GetDescendants()
                        for i = 1, #themeControls do
                            local item = themeControls[i]
                            if item:IsA("TextLabel") or item:IsA("TextButton") then item.TextColor3 = color end
                        end
                    elseif name == "High Contrast" or name == "Low Contrast" then
                        local transparency = name == "High Contrast" and 0.35 or 0.8
                        local screenControls = ScreenGui:GetDescendants()
                        for i = 1, #screenControls do
                            local item = screenControls[i]
                            if item:IsA("TextLabel") or item:IsA("TextButton") then
                                item.TextStrokeColor3 = color
                                item.TextStrokeTransparency = transparency
                            end
                        end
                    end
                end
                applyLoadedPalette = function(values)
                    for colorName, colorValue in next, values do
                        if themePaletteValues[colorName] and typeof(colorValue) == "Color3" then
                            applyPaletteColor(colorName, colorValue)
                        end
                    end
                end

                local paletteScroll = Instance.new("ScrollingFrame")
                paletteScroll.Name = "ThemePaletteSettings"
                paletteScroll.Parent = themePage
                paletteScroll.Position = UDim2.fromOffset(12, 78)
                paletteScroll.Size = UDim2.new(1, -24, 1, -78)
                paletteScroll.BackgroundTransparency = 1
                paletteScroll.BorderSizePixel = 0
                paletteScroll.ScrollBarThickness = 3
                paletteScroll.CanvasSize = UDim2.fromOffset(0, 500)
                paletteScroll.ZIndex = 4

                local hudRowY = 0
                local function makeHudRow(rowName, labelText, controlText, checked, callback)
                    local hudRow = Instance.new("Frame")
                    hudRow.Parent = paletteScroll
                    hudRow.Position = UDim2.fromOffset(0, hudRowY)
                    hudRow.Size = UDim2.new(1, -4, 0, 22)
                    hudRow.BackgroundTransparency = 1
                    hudRow.ZIndex = 4
                    local hudLabel = Instance.new("TextLabel")
                    hudLabel.Parent = hudRow
                    hudLabel.Size = UDim2.new(1, -92, 1, 0)
                    hudLabel.BackgroundTransparency = 1
                    hudLabel.Text = labelText
                    hudLabel.TextColor3 = Color3.fromRGB(190, 190, 205)
                    hudLabel.TextXAlignment = Enum.TextXAlignment.Left
                    hudLabel.Font = Enum.Font.Code
                    hudLabel.TextSize = 11
                    hudLabel.ZIndex = 5
                    local control = Instance.new("TextButton")
                    control.Parent = hudRow
                    control.Position = UDim2.new(1, -90, 0, 1)
                    control.Size = UDim2.fromOffset(88, 20)
                    control.BackgroundColor3 = checked and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(18, 18, 30)
                    control.BorderSizePixel = 0
                    control.Text = controlText
                    control.TextColor3 = checked and Color3.fromRGB(20, 20, 25) or Color3.fromRGB(235, 235, 245)
                    control.Font = Enum.Font.Code
                    control.TextSize = 10
                    control.ZIndex = 5
                    control.Activated:Connect(function() callback(control) end)
                    hudRowY += 24
                    return control
                end

                makeHudRow("Watermark", "Watermark", "ON", true, function(control)
                    watermarkEnabled = not watermarkEnabled
                    watermarkLabel.Visible = watermarkEnabled
                    control.Text = watermarkEnabled and "ON" or "OFF"
                    control.BackgroundColor3 = watermarkEnabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(18, 18, 30)
                    control.TextColor3 = watermarkEnabled and Color3.fromRGB(20, 20, 25) or Color3.fromRGB(235, 235, 245)
                end)

                local optionsButton = makeHudRow("Options", "Options", "Title, FPS, Ping", false, function(control)
                    local optionsList = paletteScroll:FindFirstChild("WatermarkOptions")
                    if optionsList then optionsList.Visible = not optionsList.Visible end
                end)
                local optionsList = Instance.new("Frame")
                optionsList.Name = "WatermarkOptions"
                optionsList.Parent = paletteScroll
                optionsList.Position = UDim2.fromOffset(0, 48)
                optionsList.Size = UDim2.new(1, -4, 0, 3 * 22)
                optionsList.BackgroundColor3 = Color3.fromRGB(12, 12, 22)
                optionsList.BorderSizePixel = 0
                optionsList.Visible = false
                optionsList.ZIndex = 30
                local watermarkOptionsList = { "Title", "FPS", "Ping" }
                for optionIndex = 1, #watermarkOptionsList do
                    local optionName = watermarkOptionsList[optionIndex]
                    local optionButton = Instance.new("TextButton")
                    optionButton.Parent = optionsList
                    optionButton.Position = UDim2.fromOffset(0, (optionIndex - 1) * 22)
                    optionButton.Size = UDim2.new(1, 0, 0, 22)
                    optionButton.BackgroundColor3 = Color3.fromRGB(20, 20, 32)
                    optionButton.BorderSizePixel = 0
                    optionButton.Text = optionName .. (watermarkOptions[optionName] and "  ✓" or "")
                    optionButton.TextColor3 = Color3.fromRGB(235, 235, 245)
                    optionButton.TextXAlignment = Enum.TextXAlignment.Left
                    optionButton.Font = Enum.Font.Code
                    optionButton.TextSize = 10
                    optionButton.ZIndex = 31
                    optionButton.Activated:Connect(function()
                        watermarkOptions[optionName] = not watermarkOptions[optionName]
                        optionButton.Text = optionName .. (watermarkOptions[optionName] and "  ✓" or "  ")
                    end)
                end
                optionsButton.ZIndex = 32

                local refreshRates = { 0.1, 0.2, 0.5, 1 }
                local refreshIndex = 1
                makeHudRow("RefreshRate", "Refresh Rate", "0.1s", false, function(control)
                    refreshIndex = refreshIndex % #refreshRates + 1
                    watermarkRefreshRate = refreshRates[refreshIndex]
                    control.Text = tostring(watermarkRefreshRate) .. "s"
                end)
                makeHudRow("KeybindList", "Keybind List", "OFF", false, function(control)
                    hudKeybindEnabled = not hudKeybindEnabled
                    hudKeybindLabel.Visible = hudKeybindEnabled
                    control.Text = hudKeybindEnabled and "ON" or "OFF"
                    control.BackgroundColor3 = hudKeybindEnabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(18, 18, 30)
                    control.TextColor3 = hudKeybindEnabled and Color3.fromRGB(20, 20, 25) or Color3.fromRGB(235, 235, 245)
                end)


                local themeHeader = Instance.new("TextLabel")
                themeHeader.Parent = paletteScroll
                themeHeader.Position = UDim2.fromOffset(0, 100)
                themeHeader.Size = UDim2.new(1, -4, 0, 18)
                themeHeader.BackgroundTransparency = 1
                themeHeader.Text = "THEMING"
                themeHeader.TextColor3 = Color3.fromRGB(235, 235, 245)
                themeHeader.TextXAlignment = Enum.TextXAlignment.Left
                themeHeader.Font = Enum.Font.Code
                themeHeader.TextSize = 10
                themeHeader.ZIndex = 5

                local paletteNames = { "Outline", "Text Misc", "Menu Background", "Tab Button Unselected", "Inline", "High Contrast", "Low Contrast", "Page Background", "Section Background", "Accent" }
                for paletteIndex = 1, #paletteNames do
                    local paletteName = paletteNames[paletteIndex]
                    local paletteRow = Instance.new("Frame")
                    paletteRow.Name = "Palette_" .. string.gsub(paletteName, " ", "")
                    paletteRow.Parent = paletteScroll
                    paletteRow.Position = UDim2.fromOffset(0, 120 + (paletteIndex - 1) * 24)
                    paletteRow.Size = UDim2.new(1, -4, 0, 22)
                    paletteRow.BackgroundTransparency = 1
                    paletteRow.ZIndex = 4

                    local paletteLabel = Instance.new("TextLabel")
                    paletteLabel.Parent = paletteRow
                    paletteLabel.Size = UDim2.new(1, -38, 1, 0)
                    paletteLabel.BackgroundTransparency = 1
                    paletteLabel.Text = paletteName
                    paletteLabel.TextColor3 = Color3.fromRGB(190, 190, 205)
                    paletteLabel.TextXAlignment = Enum.TextXAlignment.Left
                    paletteLabel.Font = Enum.Font.Code
                    paletteLabel.TextSize = 11
                    paletteLabel.ZIndex = 5

                    local paletteSwatch = Instance.new("TextButton")
                    paletteSwatch.Name = "ColorSwatch"
                    paletteSwatch.Parent = paletteRow
                    paletteSwatch.Position = UDim2.new(1, -24, 0, 2)
                    paletteSwatch.Size = UDim2.fromOffset(18, 18)
                    paletteSwatch.BackgroundColor3 = themePaletteValues[paletteName]
                    paletteSwatch.BorderSizePixel = 0
                    paletteSwatch.Text = ""
                    paletteSwatch.ZIndex = 5
                    paletteSwatches[paletteName] = paletteSwatch
                    paletteSwatch.Activated:Connect(function()
                        if picker.Visible and activeColorKey == paletteName then
                            picker.Visible = false
                            return
                        end
                        activeColorKey = paletteName
                        activeColorButton = paletteSwatch
                        hue, saturation, value = themePaletteValues[paletteName]:ToHSV()
                        local pickerY = paletteRow.AbsolutePosition.Y - themePage.AbsolutePosition.Y + paletteRow.AbsoluteSize.Y + 4
                        pickerY = math.clamp(pickerY, 4, math.max(4, themePage.AbsoluteSize.Y - 182))
                        picker.Position = UDim2.fromOffset(12, pickerY)
                        picker.Visible = true
                        updateColor()
                    end)
                end

                local presetButton = Instance.new("TextButton")
                presetButton.Name = "ThemePresetDropdown"
                presetButton.Parent = paletteScroll
                presetButton.Position = UDim2.fromOffset(0, 390)
                presetButton.Size = UDim2.new(1, -4, 0, 24)
                presetButton.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
                presetButton.BorderSizePixel = 0
                presetButton.Text = "Themes  ▾"
                presetButton.TextColor3 = Color3.fromRGB(235, 235, 245)
                presetButton.Font = Enum.Font.Code
                presetButton.TextSize = 11
                presetButton.ZIndex = 5

                local presetList = Instance.new("ScrollingFrame")
                presetList.Name = "ThemePresets"
                presetList.Parent = themePage
                presetList.Position = UDim2.fromOffset(12, 468)
                presetList.Size = UDim2.new(1, -24, 0, 4 * 24)
                presetList.BackgroundColor3 = Color3.fromRGB(12, 12, 22)
                presetList.BorderSizePixel = 0
                presetList.ScrollBarThickness = 3
                presetList.CanvasSize = UDim2.fromOffset(0, 0)
                presetList.Visible = false
                presetList.ZIndex = 30
                local builtInPresetNames = { "VoidHook", "Midnight", "Rain", "Ember" }
                local presetPalettes = {
                    VoidHook = themePaletteDefaults,
                    Midnight = { Outline = Color3.fromRGB(100, 130, 200), Accent = Color3.fromRGB(100, 130, 200), ["Menu Background"] = Color3.fromRGB(7, 10, 20), ["Page Background"] = Color3.fromRGB(9, 13, 24), ["Section Background"] = Color3.fromRGB(12, 16, 29) },
                    Rain = { Outline = Color3.fromRGB(75, 160, 220), Accent = Color3.fromRGB(75, 160, 220), ["Menu Background"] = Color3.fromRGB(5, 12, 20), ["Page Background"] = Color3.fromRGB(8, 16, 25), ["Section Background"] = Color3.fromRGB(12, 24, 34) },
                    Ember = { Outline = Color3.fromRGB(225, 85, 35), Accent = Color3.fromRGB(225, 85, 35), ["Menu Background"] = Color3.fromRGB(18, 7, 6), ["Page Background"] = Color3.fromRGB(20, 9, 8), ["Section Background"] = Color3.fromRGB(29, 13, 10) },
                }
                local THEME_FOLDER = "VoidhookV2/Themes"
                local themeNameBox = Instance.new("TextBox")
                themeNameBox.Name = "CustomThemeName"
                themeNameBox.Parent = paletteScroll
                themeNameBox.Position = UDim2.fromOffset(0, 420)
                themeNameBox.Size = UDim2.new(1, -4, 0, 24)
                themeNameBox.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
                themeNameBox.BorderSizePixel = 0
                themeNameBox.PlaceholderText = "Theme name..."
                themeNameBox.Text = ""
                themeNameBox.TextColor3 = Color3.fromRGB(235, 235, 245)
                themeNameBox.PlaceholderColor3 = Color3.fromRGB(135, 135, 150)
                themeNameBox.Font = Enum.Font.Code
                themeNameBox.TextSize = 11
                themeNameBox.ClearTextOnFocus = false
                themeNameBox.ZIndex = 5

                local customThemeStatus = Instance.new("TextLabel")
                customThemeStatus.Name = "CustomThemeStatus"
                customThemeStatus.Parent = paletteScroll
                customThemeStatus.Position = UDim2.fromOffset(0, 478)
                customThemeStatus.Size = UDim2.new(1, -4, 0, 16)
                customThemeStatus.BackgroundTransparency = 1
                customThemeStatus.Text = "Themes save in workspace/VoidhookV2/Themes"
                customThemeStatus.TextColor3 = Color3.fromRGB(160, 160, 175)
                customThemeStatus.TextXAlignment = Enum.TextXAlignment.Left
                customThemeStatus.Font = Enum.Font.Code
                customThemeStatus.TextSize = 9
                customThemeStatus.ZIndex = 5
                paletteScroll.CanvasSize = UDim2.fromOffset(0, 510)

                local function cleanThemeName(value)
                    return tostring(value or ""):gsub("%.json$", ""):gsub("[^%w%-%_ ]", ""):gsub("^%s+", ""):gsub("%s+$", ""):sub(1, 48)
                end
                local function themeFilePath(name)
                    return THEME_FOLDER .. "/" .. name .. ".json"
                end
                local function ensureThemeFolder()
                    if type(makefolder) ~= "function" then return false end
                    if type(isfolder) == "function" then
                        local ok, exists = pcall(isfolder, THEME_FOLDER)
                        if ok and exists then return true end
                    end
                    if type(isfolder) == "function" then
                        local ok, exists = pcall(isfolder, "VoidhookV2")
                        if (not ok or not exists) and not pcall(makefolder, "VoidhookV2") then return false end
                    end
                    local made = pcall(makefolder, THEME_FOLDER)
                    if made then return true end
                    if type(isfolder) == "function" then
                        local ok, exists = pcall(isfolder, THEME_FOLDER)
                        return ok and exists
                    end
                    return false
                end
                local function encodeThemePalette()
                    local palette = {}
                    for name, color in next, themePaletteValues do palette[name] = { color.R, color.G, color.B } end
                    return {
                        version = 1,
                        palette = palette,
                        animation = {
                            theme = selectedTheme,
                            enabled = effectsEnabled or selectedTheme ~= "Snow",
                        },
                        animationTheme = selectedTheme,
                        animationsEnabled = effectsEnabled or selectedTheme ~= "Snow",
                    }
                end
                local function decodeThemePalette(data)
                    if type(data) ~= "table" or type(data.palette) ~= "table" then return nil end
                    local colors = {}
                    for name, rgb in next, data.palette do
                        if type(name) == "string" and type(rgb) == "table" and type(rgb[1]) == "number" and type(rgb[2]) == "number" and type(rgb[3]) == "number" and themePaletteValues[name] ~= nil then
                            colors[name] = Color3.new(math.clamp(rgb[1], 0, 1), math.clamp(rgb[2], 0, 1), math.clamp(rgb[3], 0, 1))
                        end
                    end
                    return colors
                end
                local function loadCustomTheme(name)
                    if type(readfile) ~= "function" then return false, "Workspace file APIs unavailable" end
                    local ok, raw = pcall(readfile, themeFilePath(name))
                    if not ok or type(raw) ~= "string" then return false, "Saved theme not found" end
                    local decodedOK, data = pcall(function() return HttpService:JSONDecode(raw) end)
                    if not decodedOK then return false, "Theme file is invalid" end
                    local colors = decodeThemePalette(data)
                    if not colors then return false, "Theme file is invalid" end
                    applyLoadedPalette(colors)
                  
                    local savedAnimation = type(data.animation) == "table" and data.animation or nil
                    local savedAnimationName = savedAnimation and savedAnimation.theme or data.animationTheme
                    local savedAnimationEnabled = savedAnimation and savedAnimation.enabled
                    if savedAnimationEnabled == nil then savedAnimationEnabled = data.animationsEnabled end
                    selectedTheme = "Snow"
                    for i = 1, #choices do
                        local availableAnimation = choices[i]
                        if availableAnimation == savedAnimationName then selectedTheme = availableAnimation; break end
                    end
                    effectsEnabled = type(savedAnimationEnabled) == "boolean" and savedAnimationEnabled or false
                    applyTheme()
                    local effectsBox = ScreenGui:FindFirstChild("EffectsCheckbox", true)
                    if effectsBox then effectsBox.BackgroundColor3 = effectsEnabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(28, 28, 36) end
                    local animationLabel = ScreenGui:FindFirstChild("SelectedAnimationName", true)
                    if animationLabel then animationLabel.Text = effectsEnabled and selectedTheme or "Off" end
                    local effectsArrow = ScreenGui:FindFirstChild("ThemeDropdownArrow", true)
                    if effectsArrow then effectsArrow.Visible = effectsEnabled end
                    local effectsList = ScreenGui:FindFirstChild("ThemeChoices", true)
                    if effectsList and not effectsEnabled then effectsList.Visible = false end
                    presetButton.Text = "Themes  ·  " .. name .. "  ▾"
                    local animationStatus = effectsEnabled and (selectedTheme .. " ON") or (selectedTheme .. " OFF")
                    customThemeStatus.Text = "Loaded: " .. name .. " · Animation: " .. animationStatus
                    return true
                end
                local function refreshThemeList()
                    local presetChildren = presetList:GetChildren()
                    for i = 1, #presetChildren do
                        local child = presetChildren[i]
                        if child:IsA("TextButton") then child:Destroy() end
                    end
                    local names = table.clone(builtInPresetNames)
                    local seen = {}
                    for i = 1, #names do
                        local name = names[i]
                        seen[name:lower()] = true
                    end
                    if type(listfiles) == "function" then
                        local ok, files = pcall(listfiles, THEME_FOLDER)
                        if ok and type(files) == "table" then
                            for i = 1, #files do
                                local filePath = files[i]
                                local name = tostring(filePath):match("([^/\\]+)%.json$")
                                if name and not seen[name:lower()] then table.insert(names, name); seen[name:lower()] = true end
                            end
                        end
                    end
                    table.sort(names, function(a, b)
                        local aBuiltIn, bBuiltIn = presetPalettes[a] ~= nil, presetPalettes[b] ~= nil
                        if aBuiltIn ~= bBuiltIn then return aBuiltIn end
                        return a:lower() < b:lower()
                    end)
                    presetList.CanvasSize = UDim2.fromOffset(0, #names * 24)
                    presetList.Size = UDim2.new(1, -24, 0, math.min(#names * 24, 6 * 24))
                    for presetIndex = 1, #names do
                        local presetName = names[presetIndex]
                        local presetOption = Instance.new("TextButton")
                        presetOption.Parent = presetList
                        presetOption.Position = UDim2.fromOffset(0, (presetIndex - 1) * 24)
                        presetOption.Size = UDim2.new(1, -4, 0, 24)
                        presetOption.BackgroundColor3 = Color3.fromRGB(20, 20, 32)
                        presetOption.BorderSizePixel = 0
                        presetOption.Text = presetName
                        presetOption.TextColor3 = Color3.fromRGB(235, 235, 245)
                        presetOption.Font = Enum.Font.Code
                        presetOption.TextSize = 11
                        presetOption.ZIndex = 31
                        presetOption.Activated:Connect(function()
                            if presetPalettes[presetName] then
                       
                                selectedTheme = "Snow"
                                effectsEnabled = false
                                applyTheme()
                                local effectsBox = ScreenGui:FindFirstChild("EffectsCheckbox", true)
                                if effectsBox then effectsBox.BackgroundColor3 = Color3.fromRGB(28, 28, 36) end
                                local effectsArrow = ScreenGui:FindFirstChild("ThemeDropdownArrow", true)
                                if effectsArrow then effectsArrow.Visible = false end
                                local effectsList = ScreenGui:FindFirstChild("ThemeChoices", true)
                                if effectsList then effectsList.Visible = false end
                                for colorName, colorValue in next, presetPalettes[presetName] do applyPaletteColor(colorName, colorValue) end
                                presetButton.Text = "Themes  ·  " .. presetName .. "  ▾"
                                customThemeStatus.Text = "Selected theme: " .. presetName
                                presetList.Visible = false
                            else
                                local ok, reason = loadCustomTheme(presetName)
                                if not ok then customThemeStatus.Text = reason end
                                presetList.Visible = false
                            end
                        end)
                    end
                end
                presetButton.Activated:Connect(function() presetList.Visible = not presetList.Visible end)

                local themeActions = { "Save Theme", "Delete", "Refresh" }
                local themeActionsRow = Instance.new("Frame")
                themeActionsRow.Name = "CustomThemeActions"
                themeActionsRow.Parent = paletteScroll
                themeActionsRow.Position = UDim2.fromOffset(0, 450)
                themeActionsRow.Size = UDim2.new(1, -4, 0, 24)
                themeActionsRow.BackgroundTransparency = 1
                for actionIndex = 1, #themeActions do
                    local actionName = themeActions[actionIndex]
                    local actionButton = Instance.new("TextButton")
                    actionButton.Parent = themeActionsRow
                    actionButton.Position = UDim2.new((actionIndex - 1) / 3, 0, 0, 0)
                    actionButton.Size = UDim2.new(1 / 3, -3, 1, 0)
                    actionButton.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
                    actionButton.BorderSizePixel = 0
                    actionButton.Text = actionName
                    actionButton.TextColor3 = Color3.fromRGB(235, 235, 245)
                    actionButton.Font = Enum.Font.Code
                    actionButton.TextSize = 9
                    actionButton.ZIndex = 6
                    actionButton.Activated:Connect(function()
                        local name = cleanThemeName(themeNameBox.Text)
                        if actionName == "Refresh" then
                            local ready = ensureThemeFolder()
                            refreshThemeList()
                            customThemeStatus.Text = ready and "Saved themes refreshed" or "Workspace file APIs unavailable"
                        elseif name == "" then
                            customThemeStatus.Text = "Enter a theme name first"
                        elseif presetPalettes[name] then
                            customThemeStatus.Text = "That name is reserved for a built-in theme"
                        elseif actionName == "Save Theme" then
                            local ready = ensureThemeFolder()
                            if not ready or type(writefile) ~= "function" then customThemeStatus.Text = "Workspace file APIs unavailable"; return end
                            local encodedOK, raw = pcall(function() return HttpService:JSONEncode(encodeThemePalette()) end)
                            if not encodedOK then customThemeStatus.Text = "Could not encode theme"; return end
                            local writeOK = pcall(writefile, themeFilePath(name), raw)
                            if writeOK then
                                presetButton.Text = "Themes  ·  " .. name .. "  ▾"
                                local savedAnimationEnabled = effectsEnabled or selectedTheme ~= "Snow"
                                local animationStatus = savedAnimationEnabled and (selectedTheme .. " ON") or (selectedTheme .. " OFF")
                                customThemeStatus.Text = "Saved: " .. name .. " · Animation: " .. animationStatus
                                refreshThemeList()
                            else
                                customThemeStatus.Text = "Could not save theme"
                            end
                        elseif actionName == "Delete" then
                            if type(delfile) ~= "function" then customThemeStatus.Text = "Workspace delete API unavailable"; return end
                            local deleteOK = pcall(delfile, themeFilePath(name))
                            customThemeStatus.Text = deleteOK and ("Deleted theme: " .. name) or "Saved theme not found"
                            refreshThemeList()
                        end
                    end)
                end
                local themeFolderReady = ensureThemeFolder()
                refreshThemeList()
                if not themeFolderReady then customThemeStatus.Text = "Workspace file APIs unavailable" end

                local menuMusicRow = Instance.new("Frame")
                menuMusicRow.Name = "MenuMusicRow"
                menuMusicRow.Parent = soundPage
                menuMusicRow.Position = UDim2.fromOffset(12, 42)
                menuMusicRow.Size = UDim2.new(1, -24, 0, 24)
                menuMusicRow.BackgroundTransparency = 1
                menuMusicRow.ZIndex = 9

                local menuMusicLabel = Instance.new("TextLabel")
                menuMusicLabel.Parent = menuMusicRow
                menuMusicLabel.Size = UDim2.new(1, -64, 1, 0)
                menuMusicLabel.BackgroundTransparency = 1
                menuMusicLabel.Text = "Menu Music"
                menuMusicLabel.TextColor3 = Color3.fromRGB(190, 190, 205)
                menuMusicLabel.TextXAlignment = Enum.TextXAlignment.Left
                menuMusicLabel.Font = Enum.Font.Code
                menuMusicLabel.TextSize = 12
                menuMusicLabel.ZIndex = 10

                local menuMusicBox = Instance.new("TextButton")
                menuMusicBox.Name = "MenuMusicCheckbox"
                menuMusicBox.Parent = menuMusicRow
                menuMusicBox.Size = UDim2.fromOffset(18, 18)
                menuMusicBox.Position = UDim2.new(1, -40, 0, 3)
                menuMusicBox.BackgroundColor3 = menuMusicEnabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(28, 28, 36)
                menuMusicBox.BackgroundTransparency = 0
                menuMusicBox.BorderSizePixel = 0
                menuMusicBox.Text = ""
                menuMusicBox.ZIndex = 10
                local menuMusicBoxStroke = Instance.new("UIStroke")
                menuMusicBoxStroke.Parent = menuMusicBox
                menuMusicBoxStroke.Color = Color3.fromRGB(255, 255, 255)
                menuMusicBoxStroke.Thickness = 1.5

                local menuSongArrow = Instance.new("TextButton")
                menuSongArrow.Name = "MenuSongDropdownArrow"
                menuSongArrow.Parent = menuMusicRow
                menuSongArrow.Position = UDim2.new(1, -20, 0, 2)
                menuSongArrow.Size = UDim2.fromOffset(18, 20)
                menuSongArrow.BackgroundTransparency = 1
                menuSongArrow.BorderSizePixel = 0
                menuSongArrow.Text = ""
                menuSongArrow.ZIndex = 10
                local songArrowLeft = Instance.new("Frame")
                songArrowLeft.Parent = menuSongArrow
                songArrowLeft.AnchorPoint = Vector2.new(0.5, 0.5)
                songArrowLeft.Position = UDim2.fromScale(0.34, 0.62)
                songArrowLeft.Size = UDim2.fromOffset(7, 1.5)
                songArrowLeft.Rotation = 45
                songArrowLeft.BackgroundColor3 = Color3.fromRGB(220, 225, 240)
                songArrowLeft.BorderSizePixel = 0
                songArrowLeft.ZIndex = 10
                local songArrowRight = Instance.new("Frame")
                songArrowRight.Parent = menuSongArrow
                songArrowRight.AnchorPoint = Vector2.new(0.5, 0.5)
                songArrowRight.Position = UDim2.fromScale(0.66, 0.62)
                songArrowRight.Size = UDim2.fromOffset(7, 1.5)
                songArrowRight.Rotation = -45
                songArrowRight.BackgroundColor3 = Color3.fromRGB(220, 225, 240)
                songArrowRight.BorderSizePixel = 0
                songArrowRight.ZIndex = 10

                local songStatus = Instance.new("TextLabel")
                songStatus.Name = "CurrentMenuSong"
                songStatus.Parent = soundPage
                songStatus.Position = UDim2.fromOffset(12, 98)
                songStatus.Size = UDim2.new(1, -24, 0, 22)
                songStatus.BackgroundTransparency = 1
                songStatus.Text = "Now Playing  •  " .. MENU_SONGS[selectedSongIndex].name
                songStatus.TextColor3 = Color3.fromRGB(190, 190, 205)
                songStatus.TextXAlignment = Enum.TextXAlignment.Left
                songStatus.Font = Enum.Font.Code
                songStatus.TextSize = 12
                songStatus.ZIndex = 10

                local songList = Instance.new("Frame")
                songList.Name = "MenuSongChoices"
                songList.Parent = soundPage
                songList.Position = UDim2.fromOffset(12, 124)
                songList.Size = UDim2.new(1, -24, 0, #MENU_SONGS * 30)
                songList.BackgroundColor3 = Color3.fromRGB(12, 12, 22)
                songList.BorderSizePixel = 0
                songList.Visible = false
                songList.ZIndex = 30
                local songLayout = Instance.new("UIListLayout")
                songLayout.Parent = songList
                songLayout.SortOrder = Enum.SortOrder.LayoutOrder
                for songIndex = 1, #MENU_SONGS do
                    local song = MENU_SONGS[songIndex]
                    local songOption = Instance.new("TextButton")
                    songOption.Name = "SongOption" .. songIndex
                    songOption.Parent = songList
                    songOption.LayoutOrder = songIndex
                    songOption.Size = UDim2.new(1, 0, 0, 30)
                    songOption.BackgroundColor3 = Color3.fromRGB(20, 20, 32)
                    songOption.BorderSizePixel = 0
                    songOption.Text = song.name
                    songOption.TextColor3 = Color3.fromRGB(235, 235, 245)
                    songOption.TextXAlignment = Enum.TextXAlignment.Left
                    songOption.Font = Enum.Font.Code
                    songOption.TextSize = 12
                    songOption.ZIndex = 31
                    songOption.Activated:Connect(function()
                        selectedSongIndex = songIndex
                        menuMusic:Pause()
                        menuMusic.TimePosition = 0
                        menuMusic.SoundId = song.id
                        songStatus.Text = "Now Playing  •  " .. song.name
                        songList.Visible = false
                        songArrowLeft.Rotation = 45
                        songArrowRight.Rotation = -45
                        menuMusicPausedByToggle = false
                        updateMenuMusic()
                    end)
                end
                local function toggleSongList()
                    songList.Visible = not songList.Visible
                    songArrowLeft.Rotation = songList.Visible and -45 or 45
                    songArrowRight.Rotation = songList.Visible and 45 or -45
                end
                menuSongArrow.Activated:Connect(toggleSongList)
                menuMusicBox.Activated:Connect(function()
                    menuMusicEnabled = not menuMusicEnabled
                    menuMusicBox.BackgroundColor3 = menuMusicEnabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(28, 28, 36)
                    if not menuMusicEnabled then
                        menuMusic:Pause()
                        menuMusicPausedByToggle = true
                    end
                    updateMenuMusic()
                end)

                local clickSoundsRow = Instance.new("Frame")
                clickSoundsRow.Name = "UIClickSoundsRow"
                clickSoundsRow.Parent = soundPage
                clickSoundsRow.Position = UDim2.fromOffset(12, 126)
                clickSoundsRow.Size = UDim2.new(1, -24, 0, 24)
                clickSoundsRow.BackgroundTransparency = 1
                clickSoundsRow.ZIndex = 9
                local clickSoundsLabel = Instance.new("TextLabel")
                clickSoundsLabel.Parent = clickSoundsRow
                clickSoundsLabel.Size = UDim2.new(1, -30, 1, 0)
                clickSoundsLabel.BackgroundTransparency = 1
                clickSoundsLabel.Text = "Click Sounds"
                clickSoundsLabel.TextColor3 = Color3.fromRGB(190, 190, 205)
                clickSoundsLabel.TextXAlignment = Enum.TextXAlignment.Left
                clickSoundsLabel.Font = Enum.Font.Code
                clickSoundsLabel.TextSize = 12
                clickSoundsLabel.ZIndex = 10
                local clickSoundsBox = Instance.new("TextButton")
                clickSoundsBox.Name = "UIClickSoundsCheckbox"
                clickSoundsBox.Parent = clickSoundsRow
                clickSoundsBox.Size = UDim2.fromOffset(18, 18)
                clickSoundsBox.Position = UDim2.new(1, -18, 0, 3)
                clickSoundsBox.BackgroundColor3 = uiClickSoundsEnabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(28, 28, 36)
                clickSoundsBox.BorderSizePixel = 0
                clickSoundsBox.Text = ""
                clickSoundsBox.ZIndex = 10
                local clickSoundsStroke = Instance.new("UIStroke")
                clickSoundsStroke.Parent = clickSoundsBox
                clickSoundsStroke.Color = Color3.fromRGB(255, 255, 255)
                clickSoundsStroke.Thickness = 1.5
                clickSoundsBox.Activated:Connect(function()
                    uiClickSoundsEnabled = not uiClickSoundsEnabled
                    clickSoundsBox.BackgroundColor3 = uiClickSoundsEnabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(28, 28, 36)
                    if uiClickSoundsEnabled then playUIClickSound() end
                end)

                local musicModeRow = Instance.new("Frame")
                musicModeRow.Name = "MusicPlaybackModeRow"
                musicModeRow.Parent = soundPage
                musicModeRow.Position = UDim2.fromOffset(12, 72)
                musicModeRow.Size = UDim2.new(1, -24, 0, 24)
                musicModeRow.BackgroundTransparency = 1
                musicModeRow.ZIndex = 9
                local musicModeLabel = Instance.new("TextLabel")
                musicModeLabel.Parent = musicModeRow
                musicModeLabel.Size = UDim2.new(1, -30, 1, 0)
                musicModeLabel.BackgroundTransparency = 1
                musicModeLabel.Text = "Only Play With UI Open"
                musicModeLabel.TextColor3 = Color3.fromRGB(190, 190, 205)
                musicModeLabel.TextXAlignment = Enum.TextXAlignment.Left
                musicModeLabel.Font = Enum.Font.Code
                musicModeLabel.TextSize = 12
                musicModeLabel.ZIndex = 10
                local musicModeBox = Instance.new("TextButton")
                musicModeBox.Name = "MusicOnlyWithUICheckbox"
                musicModeBox.Parent = musicModeRow
                musicModeBox.Size = UDim2.fromOffset(18, 18)
                musicModeBox.Position = UDim2.new(1, -18, 0, 3)
                musicModeBox.BackgroundColor3 = menuMusicOnlyWithUI and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(28, 28, 36)
                musicModeBox.BackgroundTransparency = 0
                musicModeBox.BorderSizePixel = 0
                musicModeBox.Text = ""
                musicModeBox.ZIndex = 10
                local musicModeStroke = Instance.new("UIStroke")
                musicModeStroke.Parent = musicModeBox
                musicModeStroke.Color = Color3.fromRGB(255, 255, 255)
                musicModeStroke.Thickness = 1.5
                musicModeBox.Activated:Connect(function()
                    menuMusicOnlyWithUI = not menuMusicOnlyWithUI
                    musicModeBox.BackgroundColor3 = menuMusicOnlyWithUI and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(28, 28, 36)
                    updateMenuMusic()
                end)

                local volumeRowY = 154
                local volumeRow = Instance.new("Frame")
                volumeRow.Name = "MusicVolumeRow"
                volumeRow.Parent = soundPage
                volumeRow.Position = UDim2.fromOffset(12, volumeRowY)
                volumeRow.Size = UDim2.new(1, -24, 0, 24)
                volumeRow.BackgroundTransparency = 1
                volumeRow.ZIndex = 9

                local volumeLabel = Instance.new("TextLabel")
                volumeLabel.Parent = volumeRow
                volumeLabel.Size = UDim2.new(1, -64, 1, 0)
                volumeLabel.BackgroundTransparency = 1
                volumeLabel.Text = "Song Volume"
                volumeLabel.TextColor3 = Color3.fromRGB(190, 190, 205)
                volumeLabel.TextXAlignment = Enum.TextXAlignment.Left
                volumeLabel.Font = Enum.Font.Code
                volumeLabel.TextSize = 12
                volumeLabel.ZIndex = 10

                local volumeButton = Instance.new("TextButton")
                volumeButton.Name = "MusicVolumeDropdown"
                volumeButton.Parent = volumeRow
                volumeButton.Position = UDim2.new(1, -62, 0, 2)
                volumeButton.Size = UDim2.fromOffset(40, 20)
                volumeButton.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
                volumeButton.BorderSizePixel = 0
                volumeButton.Text = "40%"
                volumeButton.TextColor3 = Color3.fromRGB(235, 235, 245)
                volumeButton.Font = Enum.Font.Code
                volumeButton.TextSize = 11
                volumeButton.ZIndex = 10
                local volumeButtonStroke = Instance.new("UIStroke")
                volumeButtonStroke.Parent = volumeButton
                volumeButtonStroke.Color = uiAccentColor
                volumeButtonStroke.Thickness = 1
                table.insert(accentStrokes, volumeButtonStroke)

                local volumeArrow = Instance.new("TextButton")
                volumeArrow.Name = "MusicVolumeArrow"
                volumeArrow.Parent = volumeRow
                volumeArrow.Position = UDim2.new(1, -20, 0, 2)
                volumeArrow.Size = UDim2.fromOffset(18, 20)
                volumeArrow.BackgroundTransparency = 1
                volumeArrow.BorderSizePixel = 0
                volumeArrow.Text = ""
                volumeArrow.ZIndex = 10
                local volumeArrowLeft = Instance.new("Frame")
                volumeArrowLeft.Parent = volumeArrow
                volumeArrowLeft.AnchorPoint = Vector2.new(0.5, 0.5)
                volumeArrowLeft.Position = UDim2.fromScale(0.34, 0.62)
                volumeArrowLeft.Size = UDim2.fromOffset(7, 1.5)
                volumeArrowLeft.Rotation = 45
                volumeArrowLeft.BackgroundColor3 = Color3.fromRGB(220, 225, 240)
                volumeArrowLeft.BorderSizePixel = 0
                volumeArrowLeft.ZIndex = 10
                local volumeArrowRight = Instance.new("Frame")
                volumeArrowRight.Parent = volumeArrow
                volumeArrowRight.AnchorPoint = Vector2.new(0.5, 0.5)
                volumeArrowRight.Position = UDim2.fromScale(0.66, 0.62)
                volumeArrowRight.Size = UDim2.fromOffset(7, 1.5)
                volumeArrowRight.Rotation = -45
                volumeArrowRight.BackgroundColor3 = Color3.fromRGB(220, 225, 240)
                volumeArrowRight.BorderSizePixel = 0
                volumeArrowRight.ZIndex = 10
                local volumeList = Instance.new("Frame")
                volumeList.Name = "MusicVolumeChoices"
                volumeList.Parent = soundPage
                volumeList.Position = UDim2.fromOffset(12, volumeRowY + 28)
                volumeList.Size = UDim2.new(1, -24, 0, 6 * 30)
                volumeList.BackgroundColor3 = Color3.fromRGB(12, 12, 22)
                volumeList.BorderSizePixel = 0
                volumeList.Visible = false
                volumeList.ZIndex = 30
                local volumeLayout = Instance.new("UIListLayout")
                volumeLayout.Parent = volumeList
                volumeLayout.SortOrder = Enum.SortOrder.LayoutOrder
                local volumeChoices = { {"0%", 0}, {"20%", 0.2}, {"40%", 0.4}, {"60%", 0.6}, {"80%", 0.8}, {"100%", 1} }
                for volumeIndex = 1, #volumeChoices do
                    local volumeChoice = volumeChoices[volumeIndex]
                    local volumeOption = Instance.new("TextButton")
                    volumeOption.Name = "Volume" .. volumeChoice[1]
                    volumeOption.Parent = volumeList
                    volumeOption.LayoutOrder = volumeIndex
                    volumeOption.Size = UDim2.new(1, 0, 0, 30)
                    volumeOption.BackgroundColor3 = Color3.fromRGB(20, 20, 32)
                    volumeOption.BorderSizePixel = 0
                    volumeOption.Text = volumeChoice[1]
                    volumeOption.TextColor3 = Color3.fromRGB(235, 235, 245)
                    volumeOption.Font = Enum.Font.Code
                    volumeOption.TextSize = 12
                    volumeOption.ZIndex = 31
                    volumeOption.Activated:Connect(function()
                        menuMusic.Volume = volumeChoice[2]
                        volumeButton.Text = volumeChoice[1]
                        volumeList.Visible = false
                        volumeArrowLeft.Rotation = 45
                        volumeArrowRight.Rotation = -45
                    end)
                end
                local function toggleVolumeList()
                    volumeList.Visible = not volumeList.Visible
                    volumeArrowLeft.Rotation = volumeList.Visible and -45 or 45
                    volumeArrowRight.Rotation = volumeList.Visible and 45 or -45
                end
                volumeButton.Activated:Connect(toggleVolumeList)
                volumeArrow.Activated:Connect(toggleVolumeList)

                local clickSoundRow = Instance.new("Frame")
                clickSoundRow.Name = "ClickSoundRow"
                clickSoundRow.Parent = soundPage
                clickSoundRow.Position = UDim2.fromOffset(12, 194)
                clickSoundRow.Size = UDim2.new(1, -24, 0, 24)
                clickSoundRow.BackgroundTransparency = 1
                clickSoundRow.ZIndex = 9
                local clickSoundLabel = Instance.new("TextLabel")
                clickSoundLabel.Parent = clickSoundRow
                clickSoundLabel.Size = UDim2.new(1, -116, 1, 0)
                clickSoundLabel.BackgroundTransparency = 1
                clickSoundLabel.Text = "Click Sound"
                clickSoundLabel.TextColor3 = Color3.fromRGB(190, 190, 205)
                clickSoundLabel.TextXAlignment = Enum.TextXAlignment.Left
                clickSoundLabel.Font = Enum.Font.Code
                clickSoundLabel.TextSize = 12
                clickSoundLabel.ZIndex = 10
                local clickSoundButton = Instance.new("TextButton")
                clickSoundButton.Name = "ClickSoundDropdown"
                clickSoundButton.Parent = clickSoundRow
                clickSoundButton.Position = UDim2.new(1, -104, 0, 2)
                clickSoundButton.Size = UDim2.fromOffset(84, 20)
                clickSoundButton.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
                clickSoundButton.BorderSizePixel = 0
                clickSoundButton.TextColor3 = Color3.fromRGB(235, 235, 245)
                clickSoundButton.Font = Enum.Font.Code
                clickSoundButton.TextSize = 9
                clickSoundButton.ZIndex = 10
                local clickSoundArrow = Instance.new("TextButton")
                clickSoundArrow.Name = "ClickSoundDropdownArrow"
                clickSoundArrow.Parent = clickSoundRow
                clickSoundArrow.Position = UDim2.new(1, -20, 0, 2)
                clickSoundArrow.Size = UDim2.fromOffset(18, 20)
                clickSoundArrow.BackgroundTransparency = 1
                clickSoundArrow.BorderSizePixel = 0
                clickSoundArrow.Text = "⌄"
                clickSoundArrow.TextColor3 = Color3.fromRGB(220, 225, 240)
                clickSoundArrow.Font = Enum.Font.Code
                clickSoundArrow.TextSize = 16
                clickSoundArrow.ZIndex = 10
                local clickSoundList = Instance.new("ScrollingFrame")
                clickSoundList.Name = "ClickSoundChoices"
                clickSoundList.Parent = soundPage
                clickSoundList.Position = UDim2.fromOffset(12, 222)
                clickSoundList.Size = UDim2.new(1, -24, 0, 156)
                clickSoundList.BackgroundColor3 = Color3.fromRGB(12, 12, 22)
                clickSoundList.BorderSizePixel = 0
                clickSoundList.ScrollBarThickness = 3
                clickSoundList.CanvasSize = UDim2.fromOffset(0, 0)
                clickSoundList.Visible = false
                clickSoundList.ZIndex = 30
                local clickSoundLayout = Instance.new("UIListLayout")
                clickSoundLayout.Parent = clickSoundList
                clickSoundLayout.SortOrder = Enum.SortOrder.LayoutOrder
                clickSoundLayout.Padding = UDim.new(0, 1)
                local clickSoundInputRow = Instance.new("Frame")
                clickSoundInputRow.Name = "AddClickSoundRow"
                clickSoundInputRow.Parent = soundPage
                clickSoundInputRow.Position = UDim2.fromOffset(12, 230)
                clickSoundInputRow.Size = UDim2.new(1, -24, 0, 24)
                clickSoundInputRow.BackgroundTransparency = 1
                clickSoundInputRow.ZIndex = 9
                local clickSoundInputLabel = Instance.new("TextLabel")
                clickSoundInputLabel.Parent = clickSoundInputRow
                clickSoundInputLabel.Size = UDim2.new(1, -116, 1, 0)
                clickSoundInputLabel.BackgroundTransparency = 1
                clickSoundInputLabel.Text = "Add Asset ID"
                clickSoundInputLabel.TextColor3 = Color3.fromRGB(190, 190, 205)
                clickSoundInputLabel.TextXAlignment = Enum.TextXAlignment.Left
                clickSoundInputLabel.Font = Enum.Font.Code
                clickSoundInputLabel.TextSize = 11
                clickSoundInputLabel.ZIndex = 10
                local clickSoundInput = Instance.new("TextBox")
                clickSoundInput.Name = "ClickSoundIdInput"
                clickSoundInput.Parent = clickSoundInputRow
                clickSoundInput.Position = UDim2.new(1, -104, 0, 2)
                clickSoundInput.Size = UDim2.fromOffset(68, 20)
                clickSoundInput.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
                clickSoundInput.BorderSizePixel = 0
                clickSoundInput.Text = ""
                clickSoundInput.PlaceholderText = "Asset ID"
                clickSoundInput.TextColor3 = Color3.fromRGB(235, 235, 245)
                clickSoundInput.Font = Enum.Font.Code
                clickSoundInput.TextSize = 9
                clickSoundInput.ClearTextOnFocus = false
                clickSoundInput.ZIndex = 10
                local addClickSoundButton = Instance.new("TextButton")
                addClickSoundButton.Name = "AddClickSound"
                addClickSoundButton.Parent = clickSoundInputRow
                addClickSoundButton.Position = UDim2.new(1, -32, 0, 2)
                addClickSoundButton.Size = UDim2.fromOffset(32, 20)
                addClickSoundButton.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
                addClickSoundButton.BorderSizePixel = 0
                addClickSoundButton.Text = "Add"
                addClickSoundButton.TextColor3 = Color3.fromRGB(235, 235, 245)
                addClickSoundButton.Font = Enum.Font.Code
                addClickSoundButton.TextSize = 9
                addClickSoundButton.ZIndex = 10
                local function getClickSoundName()
                    for presetIndex = 1, #CLICK_SOUND_PRESETS do
                        local sound = CLICK_SOUND_PRESETS[presetIndex]
                        if UI_CLICK_SOUND_ID == "rbxassetid://" .. sound.id then return sound.name end
                    end
                    for customIndex = 1, #customClickSounds do
                        local sound = customClickSounds[customIndex]
                        if UI_CLICK_SOUND_ID == "rbxassetid://" .. sound.id then return sound.name end
                    end
                    return "Custom"
                end
                refreshClickSoundMenu = function()
                    local children = clickSoundList:GetChildren()
                    for childIndex = 1, #children do
                        local child = children[childIndex]
                        if child:IsA("TextButton") then child:Destroy() end
                    end
                    local optionCount = #CLICK_SOUND_PRESETS + #customClickSounds
                    clickSoundList.CanvasSize = UDim2.fromOffset(0, optionCount * 25)
                    for presetIndex = 1, #CLICK_SOUND_PRESETS do
                        local sound = CLICK_SOUND_PRESETS[presetIndex]
                        local option = Instance.new("TextButton")
                        option.Name = "ClickSoundPreset" .. presetIndex
                        option.Parent = clickSoundList
                        option.LayoutOrder = presetIndex
                        option.Size = UDim2.new(1, 0, 0, 24)
                        option.BackgroundColor3 = Color3.fromRGB(20, 20, 32)
                        option.BorderSizePixel = 0
                        option.Text = sound.name
                        option.TextColor3 = Color3.fromRGB(235, 235, 245)
                        option.Font = Enum.Font.Code
                        option.TextSize = 10
                        option.ZIndex = 31
                        option.Activated:Connect(function()
                            UI_CLICK_SOUND_ID = "rbxassetid://" .. sound.id
                            clickSoundButton.Text = sound.name
                            clickSoundList.Visible = false
                        end)
                    end
                    for customIndex = 1, #customClickSounds do
                        local sound = customClickSounds[customIndex]
                        local option = Instance.new("TextButton")
                        option.Name = "ClickSoundCustom" .. customIndex
                        option.Parent = clickSoundList
                        option.LayoutOrder = #CLICK_SOUND_PRESETS + customIndex
                        option.Size = UDim2.new(1, 0, 0, 24)
                        option.BackgroundColor3 = Color3.fromRGB(20, 20, 32)
                        option.BorderSizePixel = 0
                        option.Text = sound.name
                        option.TextColor3 = Color3.fromRGB(235, 235, 245)
                        option.Font = Enum.Font.Code
                        option.TextSize = 10
                        option.ZIndex = 31
                        option.Activated:Connect(function()
                            UI_CLICK_SOUND_ID = "rbxassetid://" .. sound.id
                            clickSoundButton.Text = sound.name
                            clickSoundList.Visible = false
                        end)
                    end
                    clickSoundButton.Text = getClickSoundName()
                end
                local function addClickSound()
                    local assetId = clickSoundInput.Text:match("^%s*(%d+)%s*$")
                    if not assetId then return end
                    local found = false
                    for presetIndex = 1, #CLICK_SOUND_PRESETS do
                        local sound = CLICK_SOUND_PRESETS[presetIndex]
                        if sound.id == assetId then
                            UI_CLICK_SOUND_ID = "rbxassetid://" .. sound.id
                            found = true
                            break
                        end
                    end
                    for customIndex = 1, #customClickSounds do
                        local sound = customClickSounds[customIndex]
                        if sound.id == assetId then
                            UI_CLICK_SOUND_ID = "rbxassetid://" .. sound.id
                            found = true
                            break
                        end
                    end
                    if not found then
                        table.insert(customClickSounds, { name = "Custom " .. assetId, id = assetId })
                        UI_CLICK_SOUND_ID = "rbxassetid://" .. assetId
                    end
                    clickSoundInput.Text = ""
                    refreshClickSoundMenu()
                end
                local function toggleClickSoundList()
                    clickSoundList.Visible = not clickSoundList.Visible
                end
                addClickSoundButton.Activated:Connect(addClickSound)
                clickSoundInput.FocusLost:Connect(function(enterPressed)
                    if enterPressed then addClickSound() end
                end)
                clickSoundButton.Activated:Connect(toggleClickSoundList)
                clickSoundArrow.Activated:Connect(toggleClickSoundList)
                refreshClickSoundMenu()


            end
			end
    end

    local tabOrder = { Combat = 1, Visuals = 2, World = 3, Misc = 4, Settings = 5 }

    -- Tabs

    local function CreateTab(tabName)
			local button = Instance.new("TextButton")
			button.Name = tabName .. "Tab"
			button.LayoutOrder = tabOrder[tabName] or 999
			button.Parent = TabHolder
			button.ZIndex = 10
			button.Size = UDim2.fromOffset(105, 30)
			button.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
			button.BorderSizePixel = 0
			button.Text = tabName
			button.TextColor3 = Color3.fromRGB(255, 255, 255)
			button.Font = Enum.Font.Code
			button.TextSize = 14

			local buttonStroke = Instance.new("UIStroke")
			buttonStroke.Parent = button
			bindAccent(buttonStroke)
			buttonStroke.Thickness = 1

			button.Activated:Connect(function()
				showTab(tabName)
			end)
    end

    local function bindUIClickSound(instance)
        if instance:IsA("GuiButton") and not instance:GetAttribute("VoidhookClickSoundBound") then
            instance:SetAttribute("VoidhookClickSoundBound", true)
            instance.Activated:Connect(function()
                playUIClickSound()
            end)
        end
    end
    ScreenGui.DescendantAdded:Connect(bindUIClickSound)
    local existingUIObjects = ScreenGui:GetDescendants()
    for i = 1, #existingUIObjects do
        bindUIClickSound(existingUIObjects[i])
    end

    CreateTab("Combat")
    CreateTab("Visuals")
    CreateTab("World")
    CreateTab("Misc")
    CreateTab("Settings")

    showTab("Settings") 
    showTab("Combat")

    -- Right Shift toggles the menu
    local function startSnow()
        if snowConnection then snowConnection:Disconnect() end
        applyTheme()
        snowConnection = RunService.RenderStepped:Connect(function(deltaTime)
            if not effectsEnabled then return end
            if selectedTheme == "Lightning" and not lightningFlash.Visible and Random:NextNumber() < 0.004 then
                makeLightningBolt()
                lightningFlash.Visible = true
                lightningFlash.BackgroundTransparency = 0.52
                task.delay(0.045, function()
                    if lightningFlash.Parent then lightningFlash.BackgroundTransparency = 0.82 end
                end)
                task.delay(0.13, function()
                    lightningFlash.Visible = false
                    if lightningBolt then lightningBolt:Destroy(); lightningBolt = nil end
                end)
            end
            local activeItems = selectedTheme == "Snow" and snowflakes or ((selectedTheme == "Rain" or selectedTheme == "German") and rainDrops or (selectedTheme == "Lightning" and lightningRainDrops or (selectedTheme == "Fire" and fireFlames or starFlakes)))
            for i = 1, #activeItems do
                local item = activeItems[i]
                local position = item.frame.Position
                local direction = item.rise and -1 or 1
                local y = position.Y.Scale + item.speed * deltaTime * direction
                local drift = item.drift or -0.08
                local x = position.X.Scale + drift * deltaTime
                if item.rise and y < -0.1 then y = 1.08; x = Random:NextNumber() elseif not item.rise and y > 1.05 then y = -0.05; x = Random:NextNumber() end
                if x < -0.05 then x = 1.05 elseif x > 1.05 then x = -0.05 end
                item.frame.Position = UDim2.fromScale(x, y)
                if item.flicker then
                    local pulse = 0.84 + 0.16 * math.sin(os.clock() * 12 + item.phase)
                    local heightFade = math.clamp((0.62 - y) / 0.62, 0, 1)
                    item.frame.Size = UDim2.fromOffset(item.baseWidth * pulse, item.baseHeight * (0.9 + 0.1 * pulse))
                    item.frame.Rotation = math.sin(os.clock() * 5 + item.phase) * 10
                    item.frame.ImageTransparency = 0.05 + 0.76 * heightFade + 0.08 * (1 - pulse)
                    item.core.ImageTransparency = 0.28 + 0.65 * heightFade + 0.06 * (1 - pulse)
                elseif item.ember then
                    item.frame.BackgroundTransparency = 0.12 + 0.5 * math.abs(math.sin(os.clock() * 6 + x * 20))
                end
            end
        end)
    end

    local function setMenuOpen(isOpen)
        menuOpen = isOpen
        ScreenGui.Enabled = isOpen
        updateMenuMusic()
        if isOpen then
            startSnow()
        else
            if menuMusicOnlyWithUI and menuMusic.IsPlaying then
                menuMusic:Pause()
                menuMusicPausedByToggle = true
            end
            if snowConnection then
                snowConnection:Disconnect()
                snowConnection = nil
            end
            SnowLayer.Visible = false
            animationBlur.Enabled = false
        end
    end

    applyTheme()
    startSnow()
    updateMenuMusic()
    playUIClickSound(1)
    table.insert(managedConnections, UIS.InputBegan:Connect(function(input, gameProcessed)
        if uiUnloaded or gameProcessed then return end
        if input.KeyCode == Enum.KeyCode.RightShift then
            setMenuOpen(not menuOpen)
        end
    end))

    -- Dragging
    local dragging = false
    local dragInput
    local dragStart
    local startPos

    TopBar.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				dragging = true
				dragStart = input.Position
				startPos = Main.Position

				input.Changed:Connect(function()
					if input.UserInputState == Enum.UserInputState.End then
						dragging = false
					end
				end)
			end
    end)

    TopBar.InputChanged:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseMovement then
				dragInput = input
			end
    end)

    table.insert(managedConnections, UIS.InputChanged:Connect(function(input)
			if input == dragInput and dragging then
				local delta = input.Position - dragStart
				Main.Position = UDim2.new(
					startPos.X.Scale,
					startPos.X.Offset + delta.X,
					startPos.Y.Scale,
					startPos.Y.Offset + delta.Y
				)
			end
    end))

