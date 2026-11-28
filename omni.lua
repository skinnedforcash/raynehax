    -- // Omni \\ --

-- // notes \\ --

    -- Faded.yarts hey awesome i hope you kill your self

    -- Dema I hope you like your new code to just to leak it for fun like always

    -- Other enjoy our source code just dont past from it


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
    local uiClickSound = Instance.new("Sound")
    uiClickSound.Name = "OmniUIClick"
    uiClickSound.SoundId = UI_CLICK_SOUND_ID
    uiClickSound.Volume = 0.22
    uiClickSound.Parent = SoundService

    local function playUIClickSound(volume)
        if not uiClickSoundsEnabled then return end
        if uiClickSound.SoundId ~= UI_CLICK_SOUND_ID then
            uiClickSound.SoundId = UI_CLICK_SOUND_ID
        end
        uiClickSound.Volume = volume or 0.22
        uiClickSound.TimePosition = 0
        uiClickSound:Play()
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
    menuMusic.Name = "OmniMenuMusic"
    menuMusic.SoundId = MENU_SONGS[selectedSongIndex].id
    menuMusic.Volume = 0.4
    menuMusic.Looped = true
    menuMusic.Parent = SoundService

    local animationBlur = Instance.new("BlurEffect")
    animationBlur.Name = "OmniAnimationBlur"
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
    HudGui.Name = "OmniHUD"
    HudGui.ResetOnSpawn = false
    HudGui.IgnoreGuiInset = true
    HudGui.DisplayOrder = 10001
    HudGui.Parent = Player:WaitForChild("PlayerGui")

    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local TweenService = game:GetService("TweenService")

    -- UAC report watcher
    local reportState = { count = 0, known = false, alerts = false }

    local reportDing = Instance.new("Sound")
    reportDing.Name = "OmniReportDing"
    reportDing.SoundId = "rbxasset://sounds/electronicpingshort.wav"
    reportDing.Volume = 0.55
    reportDing.PlaybackSpeed = 1.1
    reportDing.Parent = SoundService

    local reportDingHigh = reportDing:Clone()
    reportDingHigh.Name = "OmniReportDingHigh"
    reportDingHigh.Volume = 0.4
    reportDingHigh.PlaybackSpeed = 1.55
    reportDingHigh.Parent = SoundService

    local reportPopup = Instance.new("Frame")
    reportPopup.Name = "OmniReportPopup"
    reportPopup.Parent = HudGui
    reportPopup.AnchorPoint = Vector2.new(0.5, 0)
    reportPopup.Position = UDim2.new(0.5, 0, 0, 46)
    reportPopup.Size = UDim2.fromOffset(340, 56)
    reportPopup.BackgroundColor3 = Color3.fromRGB(30, 10, 14)
    reportPopup.BackgroundTransparency = 0.05
    reportPopup.BorderSizePixel = 0
    reportPopup.Visible = false
    reportPopup.ZIndex = 20

    local reportPopupCorner = Instance.new("UICorner")
    reportPopupCorner.CornerRadius = UDim.new(0, 8)
    reportPopupCorner.Parent = reportPopup

    local reportPopupStroke = Instance.new("UIStroke")
    reportPopupStroke.Parent = reportPopup
    reportPopupStroke.Color = Color3.fromRGB(255, 64, 72)
    reportPopupStroke.Thickness = 1.5

    local reportPopupTitle = Instance.new("TextLabel")
    reportPopupTitle.Parent = reportPopup
    reportPopupTitle.Position = UDim2.fromOffset(0, 7)
    reportPopupTitle.Size = UDim2.new(1, 0, 0, 18)
    reportPopupTitle.BackgroundTransparency = 1
    reportPopupTitle.Text = "YOU HAVE BEEN REPORTED"
    reportPopupTitle.TextColor3 = Color3.fromRGB(255, 96, 104)
    reportPopupTitle.Font = Enum.Font.GothamBold
    reportPopupTitle.TextSize = 13
    reportPopupTitle.ZIndex = 21

    local reportPopupBody = Instance.new("TextLabel")
    reportPopupBody.Parent = reportPopup
    reportPopupBody.Position = UDim2.fromOffset(0, 27)
    reportPopupBody.Size = UDim2.new(1, 0, 0, 20)
    reportPopupBody.BackgroundTransparency = 1
    reportPopupBody.Text = "+1 new report  |  1 total"
    reportPopupBody.TextColor3 = Color3.fromRGB(238, 238, 246)
    reportPopupBody.Font = Enum.Font.Code
    reportPopupBody.TextSize = 12
    reportPopupBody.ZIndex = 21

    local reportCounterLabel = Instance.new("TextLabel")
    reportCounterLabel.Name = "OmniReportCounter"
    reportCounterLabel.Parent = HudGui
    reportCounterLabel.Position = UDim2.new(0, 16, 1, -46)
    reportCounterLabel.Size = UDim2.fromOffset(150, 28)
    reportCounterLabel.BackgroundColor3 = Color3.fromRGB(22, 8, 12)
    reportCounterLabel.BackgroundTransparency = 0.1
    reportCounterLabel.BorderSizePixel = 0
    reportCounterLabel.Text = "REPORTS: 0"
    reportCounterLabel.TextColor3 = Color3.fromRGB(255, 80, 90)
    reportCounterLabel.Font = Enum.Font.Code
    reportCounterLabel.TextSize = 12
    reportCounterLabel.Visible = false
    reportCounterLabel.ZIndex = 20

    local reportCounterCorner = Instance.new("UICorner")
    reportCounterCorner.CornerRadius = UDim.new(0, 6)
    reportCounterCorner.Parent = reportCounterLabel

    local reportCounterStroke = Instance.new("UIStroke")
    reportCounterStroke.Parent = reportCounterLabel
    reportCounterStroke.Color = Color3.fromRGB(255, 64, 72)
    reportCounterStroke.Thickness = 1

    local reportPopupToken = 0

    local function playReportDing()
        pcall(function()
            reportDing.TimePosition = 0
            reportDing:Play()
        end)
        task.delay(0.16, function()
            pcall(function()
                reportDingHigh.TimePosition = 0
                reportDingHigh:Play()
            end)
        end)
    end

    local function showReportPopup(delta, total)
        reportPopupToken = reportPopupToken + 1
        local token = reportPopupToken
        reportPopupBody.Text = string.format("+%d new report%s  |  %d total", delta, delta == 1 and "" or "s", total)
        reportPopup.Visible = true
        reportPopup.BackgroundTransparency = 0.05
        reportPopupStroke.Transparency = 0
        reportPopupTitle.TextTransparency = 0
        reportPopupBody.TextTransparency = 0
        task.delay(4.2, function()
            if token ~= reportPopupToken then
                return
            end
            pcall(function()
                TweenService:Create(reportPopup, TweenInfo.new(0.4), { BackgroundTransparency = 1 }):Play()
                TweenService:Create(reportPopupStroke, TweenInfo.new(0.4), { Transparency = 1 }):Play()
                TweenService:Create(reportPopupTitle, TweenInfo.new(0.4), { TextTransparency = 1 }):Play()
                TweenService:Create(reportPopupBody, TweenInfo.new(0.4), { TextTransparency = 1 }):Play()
            end)
            task.delay(0.45, function()
                if token == reportPopupToken then
                    reportPopup.Visible = false
                end
            end)
        end)
    end

    local function readReportCount()
        local count = 0
        local reports
        pcall(function()
            local playersFolder = ReplicatedStorage:FindFirstChild("Players")
            local myData = playersFolder and playersFolder:FindFirstChild(Player.Name)
            local status = myData and myData:FindFirstChild("Status")
            local uac = status and status:FindFirstChild("UAC")
            reports = uac and uac:FindFirstChild("Reports")
        end)
        if not reports then
            return 0
        end
        pcall(function()
            local total = reports:GetAttribute("Count")
            if type(total) == "number" then
                count = total
            else
                for _, value in pairs(reports:GetAttributes()) do
                    if type(value) == "number" then
                        count = count + value
                    end
                end
            end
        end)
        return math.max(0, math.floor(count))
    end

    task.spawn(function()
        local known = false
        while HudGui.Parent do
            local current = readReportCount()
            if known and current > reportState.count and reportState.alerts then
                local delta = current - reportState.count
                showReportPopup(delta, current)
                playReportDing()
            end
            reportState.count = current
            reportState.known = true
            known = true
            reportCounterLabel.Visible = reportState.alerts
            if reportState.alerts then
                reportCounterLabel.Text = "REPORTS: " .. tostring(current)
            end
            task.wait(0.5)
        end
    end)

    -- Hide name in chat
    local hideChatName = false
    local chatOriginalText = setmetatable({}, { __mode = "k" })

    local function findChatWindows()
        local windows = {}
        local playerGui = Player:FindFirstChildOfClass("PlayerGui")
        if not playerGui then
            return windows
        end
        local function scan(instance, depth)
            if depth > 8 then
                return
            end
            for _, child in ipairs(instance:GetChildren()) do
                if child.Name == "ChatWindow" then
                    table.insert(windows, child)
                elseif child:IsA("GuiObject") or child:IsA("ScreenGui") or child:IsA("Folder") then
                    scan(child, depth + 1)
                end
            end
        end
        scan(playerGui, 0)
        return windows
    end

    local function scrubChatWindow()
        local names = { Player.Name }
        if Player.DisplayName ~= Player.Name then
            table.insert(names, Player.DisplayName)
        end
        local windows = findChatWindows()
        for windowIndex = 1, #windows do
            local window = windows[windowIndex]
            for _, line in ipairs(window:GetChildren()) do
                local message = line:IsA("TextLabel") and line:FindFirstChild("Message")
                if message and message:IsA("TextLabel") then
                    local original = chatOriginalText[message]
                    if hideChatName then
                        if original and message.Text ~= original and not string.find(message.Text, "Hidden", 1, true) then
                            original = nil
                            chatOriginalText[message] = nil
                        end
                        if not original then
                            chatOriginalText[message] = message.Text
                            original = message.Text
                        end
                        local replaced = original
                        for nameIndex = 1, #names do
                            local pattern = names[nameIndex]:gsub("%p", "%%%0")
                            replaced = string.gsub(replaced, pattern, "Hidden")
                        end
                        if replaced ~= message.Text then
                            message.Text = replaced
                        end
                    elseif original then
                        message.Text = original
                        chatOriginalText[message] = nil
                    end
                end
            end
        end
    end

    task.spawn(function()
        while HudGui.Parent do
            pcall(scrubChatWindow)
            task.wait(0.5)
        end
    end)

    if type(setfpscap) == "function" then pcall(setfpscap, 240) end

    local uiAccentColor = Color3.fromRGB(180, 0, 255)
    local accentStrokes = {}
    local accentGradients = {}
    local function bindAccent(stroke)
        stroke.Color = uiAccentColor
        table.insert(accentStrokes, stroke)
    end
    local function bindAccentGradient(gradient)
        gradient.Color = ColorSequence.new(uiAccentColor, Color3.fromRGB(223, 57, 137))
        table.insert(accentGradients, gradient)
    end
    local function setUIAccent(color)
        uiAccentColor = color
        for index = #accentStrokes, 1, -1 do
            local stroke = accentStrokes[index]
            if stroke.Parent then stroke.Color = color else table.remove(accentStrokes, index) end
        end
        for index = #accentGradients, 1, -1 do
            local gradient = accentGradients[index]
            if gradient.Parent then
                gradient.Color = ColorSequence.new(color, Color3.fromRGB(223, 57, 137))
            else
                table.remove(accentGradients, index)
            end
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

    -- Keeps the 600x800 layout usable on small viewports and phones.
    local uiScale = Instance.new("UIScale")
    uiScale.Name = "OmniScale"
    uiScale.Parent = Main

    local function refreshUIScale()
        local camera = workspace.CurrentCamera
        local viewport = camera and camera.ViewportSize or Vector2.new(1920, 1080)
        local fit = math.min(viewport.X / 640, viewport.Y / 880)
        uiScale.Scale = math.clamp(fit, 0.6, 1)
    end
    refreshUIScale()

    local function clampToViewport(frame)
        local camera = workspace.CurrentCamera
        local viewport = camera and camera.ViewportSize or Vector2.new(1920, 1080)
        local size = frame.AbsoluteSize
        local position = frame.AbsolutePosition
        local targetX = math.clamp(position.X, 48 - size.X, viewport.X - 48)
        local targetY = math.clamp(position.Y, 0, viewport.Y - 48)
        if targetX ~= position.X then
            frame.Position = UDim2.new(
                frame.Position.X.Scale + (targetX - position.X) / math.max(viewport.X, 1),
                frame.Position.X.Offset,
                frame.Position.Y.Scale,
                frame.Position.Y.Offset
            )
        end
        if targetY ~= position.Y then
            frame.Position = UDim2.new(
                frame.Position.X.Scale,
                frame.Position.X.Offset,
                frame.Position.Y.Scale + (targetY - position.Y) / math.max(viewport.Y, 1),
                frame.Position.Y.Offset
            )
        end
    end

    -- Snow effects
    local SnowLayer = Instance.new("Frame")
    SnowLayer.Name = "SnowLayer"
    SnowLayer.Size = UDim2.fromScale(1, 1)
    SnowLayer.BackgroundTransparency = 1
    SnowLayer.BorderSizePixel = 0
    SnowLayer.ClipsDescendants = true
    SnowLayer.ZIndex = 2
    SnowLayer.Active = false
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
        flake.ZIndex = 60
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
    lightningFlash.ZIndex = 60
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
        line.ZIndex = 61
    end

                --lightning bolts

    local function makeLightningBolt()
        if lightningBolt then lightningBolt:Destroy() end
        lightningBolt = Instance.new("Frame")
        lightningBolt.Name = "LightningBolt"
        lightningBolt.Parent = lightningFlash
        lightningBolt.Size = UDim2.fromScale(1, 1)
        lightningBolt.BackgroundTransparency = 1
        lightningBolt.ZIndex = 60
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
        drop.ZIndex = 60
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
        star.ZIndex = 60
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
            line.ZIndex = 60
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
        drop.ZIndex = 60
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
    fireGlow.ZIndex = 60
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
        flame.ZIndex = 60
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
        core.ZIndex = 61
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
        ember.ZIndex = 61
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
        for index = 1, #rainDrops do
            local item = rainDrops[index]
            item.frame.Visible = effectsEnabled and selectedTheme == "Rain"
            item.frame.BackgroundColor3 = Color3.fromRGB(100, 175, 255)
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

    -- Omni UI name
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Name = "OmniTitle"
    titleLabel.Parent = TopBar
    titleLabel.BackgroundTransparency = 1
    titleLabel.Position = UDim2.new(0, 0, 0, 0)
    titleLabel.Size = UDim2.new(1, 0, 0, 31)
    titleLabel.Text = "OMNI"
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
			Misc = { "Features", "Crosshair", "Player Visuals", "Skin Changer" },
			Settings = { "Configs", "Theme" },
    }

    local snowConnection
    local uiUnloaded = false
    local managedConnections = {}
    local tabConnections = {}

    local function trackCameraViewport()
        refreshUIScale()
        local camera = workspace.CurrentCamera
        if camera then
            table.insert(managedConnections, camera:GetPropertyChangedSignal("ViewportSize"):Connect(refreshUIScale))
        end
    end
    table.insert(managedConnections, workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(trackCameraViewport))
    trackCameraViewport()
    local watermarkEnabled = true
    local watermarkOptions = { Title = true, FPS = true, Ping = false }
    local watermarkRefreshRate = 0.1
    local currentThemePalette = {}
    local applyLoadedPalette
    local hudKeybindEnabled = false
    local watermarkRoot = Instance.new("Frame")
    watermarkRoot.Name = "OmniWatermark"
    watermarkRoot.Parent = HudGui
    watermarkRoot.Position = UDim2.fromOffset(10, 12)
    watermarkRoot.Size = UDim2.fromOffset(240, 24)
    watermarkRoot.BackgroundTransparency = 1
    watermarkRoot.BorderSizePixel = 0
    watermarkRoot.Active = true
    watermarkRoot.Visible = watermarkEnabled
    watermarkRoot.ZIndex = 20

    local watermarkOutline = Instance.new("Frame")
    watermarkOutline.Name = "WatermarkOutline"
    watermarkOutline.Parent = watermarkRoot
    watermarkOutline.Size = UDim2.fromScale(1, 1)
    watermarkOutline.BorderSizePixel = 0
    watermarkOutline.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    watermarkOutline.ZIndex = 20
    local watermarkOutlineGradient = Instance.new("UIGradient")
    watermarkOutlineGradient.Rotation = 45
    bindAccentGradient(watermarkOutlineGradient)
    watermarkOutlineGradient.Parent = watermarkOutline

    local watermarkBackground = Instance.new("Frame")
    watermarkBackground.Name = "WatermarkBackground"
    watermarkBackground.Parent = watermarkRoot
    watermarkBackground.Position = UDim2.fromOffset(1, 1)
    watermarkBackground.Size = UDim2.new(1, -2, 1, -2)
    watermarkBackground.BorderSizePixel = 0
    watermarkBackground.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    watermarkBackground.ZIndex = 21
    local watermarkBackgroundGradient = Instance.new("UIGradient")
    watermarkBackgroundGradient.Rotation = 90
    watermarkBackgroundGradient.Color = ColorSequence.new(Color3.fromRGB(30, 30, 30), Color3.fromRGB(18, 18, 18))
    watermarkBackgroundGradient.Parent = watermarkBackground

    local watermarkAccent = Instance.new("Frame")
    watermarkAccent.Name = "WatermarkAccent"
    watermarkAccent.Parent = watermarkBackground
    watermarkAccent.Size = UDim2.new(1, 0, 0, 2)
    watermarkAccent.BorderSizePixel = 0
    watermarkAccent.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    watermarkAccent.ZIndex = 22
    local watermarkAccentGradient = Instance.new("UIGradient")
    watermarkAccentGradient.Rotation = 0
    bindAccentGradient(watermarkAccentGradient)
    watermarkAccentGradient.Parent = watermarkAccent

    local watermarkLabel = Instance.new("TextLabel")
    watermarkLabel.Name = "WatermarkText"
    watermarkLabel.Parent = watermarkRoot
    watermarkLabel.Position = UDim2.fromOffset(8, 2)
    watermarkLabel.Size = UDim2.new(1, -16, 1, -4)
    watermarkLabel.BackgroundTransparency = 1
    watermarkLabel.Text = ""
    watermarkLabel.TextColor3 = Color3.fromRGB(210, 210, 210)
    watermarkLabel.TextXAlignment = Enum.TextXAlignment.Left
    watermarkLabel.TextYAlignment = Enum.TextYAlignment.Center
    watermarkLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
    watermarkLabel.TextStrokeTransparency = 0
    watermarkLabel.Font = Enum.Font.Code
    watermarkLabel.TextSize = 14
    watermarkLabel.RichText = true
    watermarkLabel.TextWrapped = false
    watermarkLabel.ZIndex = 23
    local hudKeybindLabel = Instance.new("TextLabel")
    hudKeybindLabel.Name = "OmniKeybindList"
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
    makeHUDDraggable(watermarkRoot)
    makeHUDDraggable(hudKeybindLabel)
    local hudElapsed = 0
     table.insert(managedConnections, RunService.RenderStepped:Connect(function(deltaTime)
        hudElapsed += deltaTime
        if hudElapsed < watermarkRefreshRate then return end
        hudElapsed = 0
        local pieces = {}
        if watermarkOptions.Title then
            table.insert(pieces, '<font color="#FFFFFF">OMNI</font>')
        end
        if watermarkOptions.FPS then
            local fps = math.min(240, math.floor(1 / math.max(deltaTime, 1 / 240)))
            table.insert(pieces, "FPS: " .. tostring(fps))
        end
        if watermarkOptions.Ping then
            local ping = 0
            pcall(function() ping = math.floor(Player:GetNetworkPing() * 1000 + 0.5) end)
            table.insert(pieces, "Ping: " .. tostring(ping) .. "ms")
        end
        table.insert(pieces, os.date("%Y-%m-%d %H:%M:%S"))
        watermarkLabel.Text = table.concat(pieces, ' <font color="#D2D2D2">|</font> ')
        local watermarkWidth = math.clamp(watermarkLabel.TextBounds.X + 24, 190, 900)
        watermarkRoot.Size = UDim2.fromOffset(watermarkWidth, 24)
        watermarkRoot.Visible = watermarkEnabled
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
        uiClickSound:Destroy()
    animationBlur:Destroy()
        HudGui:Destroy()
        setStarAuraEnabled(false)
        menuMusic:Stop()
        menuMusic:Destroy()
        ScreenGui:Destroy()
    end

    local tabButtons = {}
    local function setActiveTab(tabName)
        for name, button in next, tabButtons do
            local on = name == tabName
            button.BackgroundColor3 = on and Color3.fromRGB(30, 22, 44) or Color3.fromRGB(15, 15, 25)
            button.TextColor3 = on and uiAccentColor or Color3.fromRGB(200, 200, 215)
            local stroke = button:FindFirstChildOfClass("UIStroke")
            if stroke then stroke.Transparency = on and 0 or 0.55 end
        end
    end

    local function makeSubTabs(container, names, topOffset)
        topOffset = topOffset or 36
        local bar = Instance.new("Frame")
        bar.Name = "SubTabBar"
        bar.Parent = container
        bar.Position = UDim2.fromOffset(10, topOffset)
        bar.Size = UDim2.new(1, -20, 0, 24)
        bar.BackgroundTransparency = 1
        bar.ZIndex = 10

        local layout = Instance.new("UIListLayout")
        layout.FillDirection = Enum.FillDirection.Horizontal
        layout.Padding = UDim.new(0, 4)
        layout.Parent = bar

        local pages, buttons = {}, {}

        local function select(name)
            for pageName, page in next, pages do
                page.Visible = pageName == name
            end
            for buttonName, button in next, buttons do
                local on = buttonName == name
                button.BackgroundColor3 = on and Color3.fromRGB(34, 27, 48) or Color3.fromRGB(18, 18, 30)
                button.TextColor3 = on and uiAccentColor or Color3.fromRGB(225, 225, 235)
            end
        end

        for index = 1, #names do
            local name = names[index]
            local button = Instance.new("TextButton")
            button.Name = name:gsub("%s+", "") .. "SubTab"
            button.Parent = bar
            button.LayoutOrder = index
            button.Size = UDim2.new(1 / #names, -3, 1, 0)
            button.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
            button.BorderSizePixel = 0
            button.Text = name
            button.TextColor3 = Color3.fromRGB(225, 225, 235)
            button.Font = Enum.Font.Code
            button.TextSize = 11
            button.ZIndex = 11
            buttons[name] = button

            local page = Instance.new("ScrollingFrame")
            page.Name = name:gsub("%s+", "") .. "Page"
            page.Parent = container
            page.Position = UDim2.fromOffset(6, topOffset + 28)
            page.Size = UDim2.new(1, -12, 1, -(topOffset + 34))
            page.BackgroundTransparency = 1
            page.BorderSizePixel = 0
            page.ScrollBarThickness = 3
            page.CanvasSize = UDim2.fromOffset(0, 0)
            page.AutomaticCanvasSize = Enum.AutomaticSize.Y
            page.Visible = false
            page.ZIndex = 4

            local pageLayout = Instance.new("UIListLayout")
            pageLayout.Parent = page
            pageLayout.Padding = UDim.new(0, 4)
            pageLayout.SortOrder = Enum.SortOrder.LayoutOrder

            pages[name] = page
            button.Activated:Connect(function() select(name) end)
        end

        select(names[1])
        return pages
    end

    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local MELEE_SKINS = {
        "None", "Karambit", "ButterflyKnife", "IceAxe", "PlasmaNinjato",
        "Greatsword", "Longsword", "Cutlass", "IceDagger", "M9Fade", "M9XR7",
        "AnarchyTomahawk", "FlipKnifeShark", "Kukri", "Scythe", "GoldenDV2",
    }
    local RANGED_PART_TOKENS = {
        "receiver", "barrel", "mag", "slide", "stock", "sight", "muzzle", "handguard",
        "m4", "ak", "makarov", "mosin", "shotgun", "front", "picatinny", "bolt",
    }
    local skinState = {
        meleeSkin = "None",
        weaponItem = nil,
        weaponSkin = nil,
    }
    local originalMeleeRefs = {}
    local knownMeleeSkins = {}
    for index = 1, #MELEE_SKINS do
        local skinName = MELEE_SKINS[index]
        if skinName ~= "None" then knownMeleeSkins[skinName] = true end
    end

    local function gameDataFolder()
        local playersFolder = ReplicatedStorage:FindFirstChild("Players")
        return playersFolder and playersFolder:FindFirstChild(Player.Name)
    end

    local function applyNativeMeleeSkin(skinName)
        local playerFolder = gameDataFolder()
        local inventory = playerFolder and playerFolder:FindFirstChild("Inventory")
        if not inventory then return end
        local itemsList = ReplicatedStorage:FindFirstChild("ItemsList")
        local targetItem = nil
        if skinName and skinName ~= "None" and itemsList then
            targetItem = itemsList:FindFirstChild(skinName)
        end
        for _, item in ipairs(inventory:GetChildren()) do
            if item:IsA("ObjectValue") then
                if originalMeleeRefs[item.Name] == nil then
                    originalMeleeRefs[item.Name] = item.Value
                end
                local originalRef = originalMeleeRefs[item.Name]
                local originalName = originalRef and originalRef.Name or ""
                local properties = originalRef and originalRef:FindFirstChild("ItemProperties")
                local slotType = properties and properties:FindFirstChild("SlotType") and properties.SlotType.Value or ""
                local lowerName = string.lower(originalName)
                local isMelee = slotType == "Melee"
                    or string.find(lowerName, "knife", 1, true)
                    or string.find(lowerName, "cleaver", 1, true)
                    or string.find(lowerName, "axe", 1, true)
                    or string.find(lowerName, "crowbar", 1, true)
                    or string.find(lowerName, "karambit", 1, true)
                    or originalName == "DV2"
                if isMelee then
                    if targetItem then
                        pcall(function() item.Value = targetItem end)
                    elseif originalRef then
                        pcall(function() item.Value = originalRef end)
                    end
                end
            end
        end
    end

    local function isHoldingMelee()
        local playerFolder = gameDataFolder()
        local status = playerFolder and playerFolder:FindFirstChild("Status")
        local gameplay = status and status:FindFirstChild("GameplayVariables")
        local equippedSlot = gameplay and gameplay:FindFirstChild("EquippedSlot")
        if equippedSlot and equippedSlot.Value then
            local slotName = string.lower(tostring(equippedSlot.Value))
            if string.find(slotName, "back", 1, true) or string.find(slotName, "hip", 1, true)
                or string.find(slotName, "hotbar", 1, true) or string.find(slotName, "primary", 1, true)
                or string.find(slotName, "secondary", 1, true) or string.find(slotName, "equipment", 1, true) then
                return false
            end
            if string.find(slotName, "melee", 1, true) then return true end
        end
        local equippedTool = gameplay and gameplay:FindFirstChild("EquippedTool") and gameplay.EquippedTool.Value
        if equippedTool then
            local itemsList = ReplicatedStorage:FindFirstChild("ItemsList")
            local itemRef = itemsList and itemsList:FindFirstChild(equippedTool.Name)
            local properties = itemRef and itemRef:FindFirstChild("ItemProperties")
            local itemType = properties and (properties:GetAttribute("ItemType") or "") or ""
            local itemSlot = properties and (properties:GetAttribute("Slot") or "") or ""
            itemType, itemSlot = string.lower(tostring(itemType)), string.lower(tostring(itemSlot))
            if string.find(itemType, "ranged", 1, true) or string.find(itemSlot, "back", 1, true)
                or string.find(itemSlot, "hip", 1, true) or string.find(itemSlot, "primary", 1, true)
                or string.find(itemSlot, "secondary", 1, true) or string.find(itemSlot, "hotbar", 1, true) then
                return false
            end
            if string.find(itemType, "melee", 1, true) or string.find(itemSlot, "melee", 1, true) then return true end
        end
        local camera = workspace.CurrentCamera
        local viewmodel = camera and (camera:FindFirstChild("ViewModel") or camera:FindFirstChildOfClass("Model"))
        local item = viewmodel and viewmodel:FindFirstChild("Item")
        if not item then return false end
        for _, descendant in ipairs(item:GetDescendants()) do
            local partName = string.lower(descendant.Name)
            for tokenIndex = 1, #RANGED_PART_TOKENS do
                if string.find(partName, RANGED_PART_TOKENS[tokenIndex], 1, true) then
                    return false
                end
            end
        end
        return false
    end

    local function viewmodelItem()
        local camera = workspace.CurrentCamera
        local viewmodel = camera and (camera:FindFirstChild("ViewModel") or camera:FindFirstChildOfClass("Model"))
        return viewmodel and viewmodel:FindFirstChild("Item")
    end

    local function clearMeleeSkinVisual()
        local item = viewmodelItem()
        if not item then return end
        for _, child in ipairs(item:GetChildren()) do
            if child:IsA("Model") and knownMeleeSkins[child.Name] then
                child:Destroy()
            end
        end
        local itemRoot = item:FindFirstChild("ItemRoot")
        if itemRoot and itemRoot:IsA("BasePart") then
            itemRoot.Transparency = 0
        end
    end

    local lastMeleeUpdate = 0
    table.insert(managedConnections, RunService.RenderStepped:Connect(function()
        local now = os.clock()
        if now - lastMeleeUpdate < 0.2 then return end
        lastMeleeUpdate = now

        local item = viewmodelItem()
        local itemRoot = item and item:FindFirstChild("ItemRoot")
        if not isHoldingMelee() then
            if item then
                for _, child in ipairs(item:GetChildren()) do
                    if child:IsA("Model") and knownMeleeSkins[child.Name] then
                        child:Destroy()
                    end
                end
            end
            return
        end

        local skinName = skinState.meleeSkin
        if not skinName or skinName == "None" then return end
        if not (item and itemRoot and itemRoot:IsA("BasePart")) then return end

        for _, child in ipairs(item:GetChildren()) do
            if child:IsA("BasePart") and child.Name ~= skinName then
                child.Transparency = 1
            end
        end

        local skinContainer = item:FindFirstChild(skinName)
        if not skinContainer then
            local modelsFolder = ReplicatedStorage:FindFirstChild("ItemsListModels")
            local template = modelsFolder and modelsFolder:FindFirstChild(skinName)
            if template then
                local clone = template:Clone()
                clone.Name = skinName
                local cloneRoot = clone:FindFirstChild("ItemRoot")
                if cloneRoot and cloneRoot:IsA("BasePart") then
                    pcall(function() clone:PivotTo(itemRoot.CFrame) end)
                    local weld = Instance.new("WeldConstraint")
                    weld.Name = "SkinToVMWeld"
                    weld.Part0 = cloneRoot
                    weld.Part1 = itemRoot
                    weld.Parent = cloneRoot
                end
                clone.Parent = item
                skinContainer = clone
            end
        end

        if skinContainer then
            for _, descendant in ipairs(skinContainer:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Transparency = descendant.Name == "ItemRoot" and 1 or 0
                end
            end
        end
    end))

    local function skinsFolder()
        return ReplicatedStorage:FindFirstChild("Skins")
    end

    local function skinItemNames()
        local folder = skinsFolder()
        local out = {}
        if folder then
            for _, child in ipairs(folder:GetChildren()) do out[#out + 1] = child.Name end
        end
        table.sort(out)
        return out
    end

    local function skinNamesFor(itemName)
        local folder = skinsFolder()
        local itemFolder = folder and folder:FindFirstChild(itemName)
        local out = {}
        if itemFolder then
            for _, child in ipairs(itemFolder:GetChildren()) do out[#out + 1] = child.Name end
        end
        table.sort(out)
        if #out == 0 then out = { "Default" } end
        return out
    end

    local iconCache = {}

    local function imageFrom(value)
        if type(value) == "number" then return "rbxassetid://" .. tostring(math.floor(value)) end
        if type(value) ~= "string" or value == "" then return nil end
        if string.find(value, "://", 1, true) then return value end
        local id = tonumber(value)
        if id then return "rbxassetid://" .. tostring(math.floor(id)) end
        return nil
    end

    local function iconFrom(container)
        if not container then return nil end
        local image = imageFrom(container:GetAttribute("ItemIcon") or container:GetAttribute("Icon"))
        if image then return image end
        local function fromChild(child)
            if child:IsA("ImageLabel") or child:IsA("ImageButton") then
                if child.Image ~= "" then return child.Image end
            elseif child:IsA("StringValue") or child:IsA("NumberValue") then
                local childName = child.Name
                if childName == "ItemIcon" or childName == "Icon" or childName == "Image" then
                    return imageFrom(child.Value)
                end
            end
            return nil
        end
        for _, child in ipairs(container:GetChildren()) do
            image = fromChild(child)
            if image then return image end
        end
        for _, descendant in ipairs(container:GetDescendants()) do
            image = fromChild(descendant)
            if image then return image end
        end
        return nil
    end

    local iconOf = iconFrom

    local function itemIcon(name)
        if iconCache[name] then return iconCache[name] end
        local function remember(image)
            if image then iconCache[name] = image end
            return image or ""
        end
        local list = ReplicatedStorage:FindFirstChild("ItemsList")
        local models = ReplicatedStorage:FindFirstChild("ItemsListModels")
        local image = list and iconOf(list:FindFirstChild(name))
        if image then return remember(image) end
        local model = models and models:FindFirstChild(name)
        if model then
            image = iconFrom(model)
            if image then return remember(image) end
            local vm = model:FindFirstChild("Viewmodel") or model:FindFirstChild("ViewModel")
            image = vm and iconFrom(vm)
            if image then return remember(image) end
        end
        local folder = skinsFolder()
        local itemFolder = folder and folder:FindFirstChild(name)
        if itemFolder then
            for _, skin in ipairs(itemFolder:GetChildren()) do
                image = iconFrom(skin)
                if image then return remember(image) end
            end
        end
        local base = string.gsub(string.gsub(tostring(name), "_unlocked$", ""), "_T%d+$", "")
        if base == "" then return "" end
        if base ~= name then
            image = list and iconOf(list:FindFirstChild(base))
            if image then return remember(image) end
            model = models and models:FindFirstChild(base)
            image = model and iconFrom(model)
            if image then return remember(image) end
        end
        if list then
            for _, entry in ipairs(list:GetChildren()) do
                if entry.Name == base or string.find(entry.Name, base, 1, true) or string.find(base, entry.Name, 1, true) then
                    image = iconOf(entry)
                    if image then return remember(image) end
                end
            end
        end
        if models then
            for _, candidate in ipairs(models:GetChildren()) do
                local candidateName = candidate.Name
                if candidateName == base or string.find(candidateName, base, 1, true) or string.find(base, candidateName, 1, true) then
                    image = iconFrom(candidate)
                    if image then return remember(image) end
                end
            end
        end
        return ""
    end

    local function skinIcon(itemName, skinName)
        local folder = skinsFolder()
        local itemFolder = folder and folder:FindFirstChild(itemName)
        local skin = itemFolder and itemFolder:FindFirstChild(skinName)
        return iconFrom(skin) or itemIcon(itemName)
    end

    local function meleeModel(name)
        local models = ReplicatedStorage:FindFirstChild("ItemsListModels")
        local model = models and models:FindFirstChild(name)
        if model and model:IsA("Model") then return model end
        local list = ReplicatedStorage:FindFirstChild("ItemsList")
        local item = list and list:FindFirstChild(name)
        if item then
            if item:IsA("Model") then return item end
            local nested = item:FindFirstChild("Model", true)
            if nested and nested:IsA("Model") then return nested end
        end
        return nil
    end

    local function dressModel(model, itemName, skinName)
        local folder = skinsFolder()
        if not model or not folder then return end
        local itemFolder = folder:FindFirstChild(itemName)
        local skin = itemFolder and itemFolder:FindFirstChild(skinName)
        if not skin then return end
        local textures = skin:FindFirstChild("Textures")
        local materials = skin:FindFirstChild("Materials")
        if not textures and not materials then return end
        local parts = {}
        for _, child in ipairs(model:GetChildren()) do
            parts[#parts + 1] = child
            for _, nested in ipairs(child:GetChildren()) do parts[#parts + 1] = nested end
        end
        for _, part in ipairs(parts) do
            local key = part:GetAttribute("Skinnable")
            local texture = key and textures and textures:FindFirstChild(key)
            if texture then
                pcall(function()
                    for _, old in ipairs(part:GetChildren()) do
                        if old:IsA(texture.ClassName) then old:Destroy() end
                    end
                    local copy = texture:Clone()
                    copy.Name = "SurfaceAppearance"
                    copy.Parent = part
                    local transparency = copy:GetAttribute("Transparency")
                    if transparency and part:IsA("BasePart") and part.Transparency ~= 1 then
                        part.Transparency = transparency
                    end
                end)
            end
            local materialEntry = key and materials and materials:FindFirstChild(key)
            if materialEntry and part:IsA("BasePart") then
                pcall(function()
                    for _, old in ipairs(part:GetChildren()) do
                        if old:IsA("SurfaceAppearance") then old:Destroy() end
                    end
                    local color = materialEntry:GetAttribute("Color")
                    local transparency = materialEntry:GetAttribute("Transparency")
                    local materialName = materialEntry:GetAttribute("Name")
                    if color then part.Color = color end
                    if transparency then part.Transparency = transparency end
                    if materialName and Enum.Material[materialName] then part.Material = Enum.Material[materialName] end
                end)
            end
        end
    end

    local function refKey(objectValue)
        if typeof(objectValue) ~= "Instance" or not objectValue:IsA("ObjectValue") then return nil end
        local ref = objectValue.Value
        if not ref then return nil end
        local properties = ref:FindFirstChild("ItemProperties")
        local special = properties and properties:GetAttribute("SpecialSkinItem")
        if type(special) == "string" and special ~= "" then return special end
        return ref.Name
    end

    local function ownedSkinRefs(itemName)
        local out, seen = {}, {}
        local playerFolder = gameDataFolder()
        if not playerFolder then return out end
        local valid = { [itemName] = true }
        local folder = skinsFolder()
        local itemFolder = folder and folder:FindFirstChild(itemName)
        if itemFolder then
            for _, skin in ipairs(itemFolder:GetChildren()) do
                local modelSkin = skin:GetAttribute("ModelSkin")
                if type(modelSkin) == "string" and modelSkin ~= "" then valid[modelSkin] = true end
            end
        end
        local function scan(root)
            if not root then return end
            for _, child in ipairs(root:GetChildren()) do
                if not seen[child] and child:IsA("ObjectValue") and (valid[child.Name] or valid[refKey(child) or ""]) then
                    seen[child] = true
                    out[#out + 1] = child
                end
                local nested = child:FindFirstChild("Inventory")
                if nested then scan(nested) end
            end
        end
        scan(playerFolder:FindFirstChild("Inventory"))
        scan(playerFolder:FindFirstChild("Hotbar"))
        return out
    end

    local function stampSkinRef(objectValue, itemName, skinName)
        local list = ReplicatedStorage:FindFirstChild("ItemsList")
        local folder = skinsFolder()
        local itemFolder = folder and folder:FindFirstChild(itemName)
        local skin = itemFolder and itemFolder:FindFirstChild(skinName)
        local modelSkin = skin and skin:GetAttribute("ModelSkin")
        local target = (type(modelSkin) == "string" and modelSkin ~= "" and modelSkin) or nil
        if not target and list and list:FindFirstChild(itemName) then target = itemName end
        if objectValue:GetAttribute("Skin") == skinName and (not target or objectValue.Name == target) then
            return false
        end
        if target and objectValue.Name ~= target then
            objectValue.Name = target
            local ref = list and list:FindFirstChild(target)
            if ref then objectValue.Value = ref end
        end
        objectValue:SetAttribute("Skin", skinName)
        return true
    end

    local function applyWeaponSkin(itemName, skinName)
        local applied = 0
        local refs = ownedSkinRefs(itemName)
        for index = 1, #refs do
            if stampSkinRef(refs[index], itemName, skinName) then applied += 1 end
        end
        local camera = workspace.CurrentCamera
        local viewmodel = camera and camera:FindFirstChildOfClass("Model")
        if viewmodel then dressModel(viewmodel, itemName, skinName) end
        local character = Player.Character
        local tool = character and character:FindFirstChildOfClass("Tool")
        if tool then dressModel(tool, itemName, skinName) end
        return applied
    end

    -- ========================================= ESP SETTINGS =========================================
    local espSettings = {
        enabled = false,
        boxMath = true,
        elements = {Name = true, Distance = true, Box = true, Health = true, Weapon = true, Skeleton = false, Chams = false},
        colors = {Name = Color3.new(1, 1, 1), Distance = Color3.new(1, 1, 1), Box = Color3.new(1, 1, 1), Health = Color3.fromRGB(0, 255, 0), Weapon = Color3.new(1, 1, 1), Chams = Color3.fromRGB(255, 0, 255), Skeleton = Color3.new(1, 1, 1)},
    }
    -- ========================================= ESP LAYER =========================================
    local espLayer = Instance.new("Frame")
    espLayer.Name = "PlayerESP"
    espLayer.Size = UDim2.fromScale(1, 1)
    espLayer.BackgroundTransparency = 1
    espLayer.Parent = HudGui
    local espObjects = {}
    local function espFrame(parent, color)
        local frame = Instance.new("Frame")
        frame.BackgroundColor3 = color
        frame.BorderSizePixel = 0
        frame.Parent = parent
        return frame
    end
    -- ========================================= ESP TEXT =========================================
    local function espText(parent, y)
        local label = Instance.new("TextLabel")
        label.Parent = parent
        label.Position = UDim2.new(0, -75, y, y == 0 and -21 or 5)
        label.Size = UDim2.new(1, 150, 0, 16)
        label.BackgroundTransparency = 1
        label.Font = Enum.Font.Code
        label.TextSize = 9
        label.TextStrokeTransparency = 0
        return label
    end
    -- ========================================= PLAYER ESP =========================================
    local function makePlayerESP(target)
        local container = espFrame(espLayer, Color3.new(0, 0, 0))
        container.BackgroundTransparency = 1
        local box = espFrame(container, Color3.new(0, 0, 0))
        box.Size = UDim2.fromScale(1, 1)
        box.BackgroundTransparency = 1
        local outline = Instance.new("UIStroke")
        outline.Color = Color3.new(0, 0, 0)
        outline.Thickness = 1
        outline.Parent = box
        local inner = espFrame(box, Color3.new(1, 1, 1))
        inner.Position = UDim2.fromOffset(1, 1)
        inner.Size = UDim2.new(1, -2, 1, -2)
        inner.BackgroundTransparency = 1
        local stroke = Instance.new("UIStroke")
        stroke.Thickness = 1
        stroke.Parent = inner
        local inside = espFrame(inner, Color3.new(0, 0, 0))
        inside.Position = UDim2.fromOffset(1, 1)
        inside.Size = UDim2.new(1, -2, 1, -2)
        inside.BackgroundTransparency = 1
        local innerOutline = Instance.new("UIStroke")
        innerOutline.Color = Color3.new(0, 0, 0)
        innerOutline.Thickness = 1
        innerOutline.Parent = inside
        local healthOutline = espFrame(container, Color3.new(0, 0, 0))
        healthOutline.Position = UDim2.new(0, -17, 0, -3)
        healthOutline.Size = UDim2.new(0, 12, 1, 7)
        local health = espFrame(healthOutline, Color3.new(0, 1, 0))
        health.AnchorPoint = Vector2.new(0, 1)
        health.Position = UDim2.new(0, 1, 1, -1)
        espObjects[target] = {container = container, box = box, stroke = stroke, healthOutline = healthOutline, health = health, name = espText(container, 0), distance = espText(container, 1), weapon = espText(container, 1)}
    end
    -- ========================================= ESP PLAYER REMOVAL =========================================
    table.insert(managedConnections, game.Players.PlayerRemoving:Connect(function(target)
        if espObjects[target] then if espObjects[target].chams then espObjects[target].chams:Destroy() end if espObjects[target].skeleton then for _, line in ipairs(espObjects[target].skeleton) do line:Destroy() end end espObjects[target].container:Destroy() espObjects[target] = nil end
    end))
    -- ========================================= ESP RENDER =========================================
    table.insert(managedConnections, RunService.RenderStepped:Connect(function()
        local camera = workspace.CurrentCamera
        local localRoot = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
        for _, target in ipairs(game.Players:GetPlayers()) do
            if target ~= Player then
                if not espObjects[target] then makePlayerESP(target) end
                local entry = espObjects[target]
                local character = target.Character
                if entry.chamsCharacter ~= character then
                    if entry.chams then entry.chams:Destroy() end
                    entry.chams = nil
                    entry.chamsCharacter = character
                end
                if character and not entry.chams then
                    entry.chams = Instance.new("Highlight")
                    entry.chams.Name = "OmniESPChams"
                    entry.chams.Adornee = character
                    entry.chams.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    entry.chams.Parent = espLayer
                end
                if entry.chams then
                    entry.chams.Enabled = espSettings.enabled and espSettings.elements.Chams
                    entry.chams.FillColor = espSettings.colors.Chams
                    entry.chams.OutlineColor = espSettings.colors.Chams
                    entry.chams.FillTransparency = 0.5
                    entry.chams.OutlineTransparency = 0
                end
                if not entry.skeleton then entry.skeleton = {} end
                local pairsToDraw = {
                    {"Head", "UpperTorso"}, {"UpperTorso", "LowerTorso"},
                    {"UpperTorso", "LeftUpperArm"}, {"LeftUpperArm", "LeftLowerArm"}, {"LeftLowerArm", "LeftHand"},
                    {"UpperTorso", "RightUpperArm"}, {"RightUpperArm", "RightLowerArm"}, {"RightLowerArm", "RightHand"},
                    {"LowerTorso", "LeftUpperLeg"}, {"LeftUpperLeg", "LeftLowerLeg"}, {"LeftLowerLeg", "LeftFoot"},
                    {"LowerTorso", "RightUpperLeg"}, {"RightUpperLeg", "RightLowerLeg"}, {"RightLowerLeg", "RightFoot"},
                    {"Head", "Torso"}, {"Torso", "Left Arm"}, {"Torso", "Right Arm"}, {"Torso", "Left Leg"}, {"Torso", "Right Leg"},
                }
                for i, pair in ipairs(pairsToDraw) do
                    if not entry.skeleton[i] then
                        entry.skeleton[i] = espFrame(espLayer, Color3.new(1, 1, 1))
                        entry.skeleton[i].AnchorPoint = Vector2.new(0.5, 0.5)
                    end
                    local line = entry.skeleton[i]
                    local one = character and character:FindFirstChild(pair[1])
                    local two = character and character:FindFirstChild(pair[2])
                    line.Visible = false
                    if espSettings.enabled and espSettings.elements.Skeleton and camera and one and two and one:IsA("BasePart") and two:IsA("BasePart") then
                        local p1, visible1 = camera:WorldToViewportPoint(one.Position)
                        local p2, visible2 = camera:WorldToViewportPoint(two.Position)
                        if visible1 and visible2 and p1.Z > 0 and p2.Z > 0 then
                            local offset1 = Vector2.new((i % 3 - 1) * 5, (i % 4 - 2) * 4)
                            local offset2 = Vector2.new((i % 4 - 2) * 6, (i % 3 - 1) * 5)
                            local startPoint = Vector2.new(p1.X, p1.Y) + offset1
                            local endPoint = Vector2.new(p2.X, p2.Y) + offset2
                            local delta = endPoint - startPoint
                            line.Position = UDim2.fromOffset((startPoint.X + endPoint.X) / 2, (startPoint.Y + endPoint.Y) / 2)
                            line.Size = UDim2.fromOffset(delta.Magnitude, 4)
                            line.Rotation = math.deg(math.atan2(delta.Y, delta.X))
                            line.BackgroundColor3 = espSettings.colors.Skeleton
                            line.Visible = true
                        end
                    end
                end
                local humanoid = character and character:FindFirstChildOfClass("Humanoid")
                local root = character and character:FindFirstChild("HumanoidRootPart")
                entry.container.Visible = false
                if espSettings.enabled and camera and localRoot and root and humanoid and humanoid.Health > 0 then
                    local distance = (root.Position - localRoot.Position).Magnitude
                    local left, right, top, bottom = math.huge, -math.huge, math.huge, -math.huge
                    local found = false
                    for _, part in ipairs(character:GetDescendants()) do
                        if part:IsA("BasePart") and part.Transparency < 1 and not part:FindFirstAncestorOfClass("Accessory") and not part:FindFirstAncestorOfClass("Tool") then
                            for x = -1, 1, 2 do
                                for y = -1, 1, 2 do
                                    for z = -1, 1, 2 do
                                        local point = part.CFrame:PointToWorldSpace(Vector3.new(part.Size.X * x / 2, part.Size.Y * y / 2, part.Size.Z * z / 2))
                                        local projected = camera:WorldToViewportPoint(point)
                                        if projected.Z > 0 then
                                            left = math.min(left, projected.X)
                                            right = math.max(right, projected.X)
                                            top = math.min(top, projected.Y)
                                            bottom = math.max(bottom, projected.Y)
                                            found = true
                                        end
                                    end
                                end
                            end
                        end
                    end
                    if not espSettings.boxMath then
                        local center = camera:WorldToViewportPoint(root.Position)
                        if center.Z > 0 then
                            local h = camera.ViewportSize.Y / center.Z * 4
                            local w = h * 0.55
                            left, right = center.X - w / 2, center.X + w / 2
                            top, bottom = center.Y - h / 2, center.Y + h / 2
                            found = true
                        else
                            found = false
                        end
                    end
                    local viewport = camera.ViewportSize
                    if found and right >= 0 and left <= viewport.X and bottom >= 0 and top <= viewport.Y then
                        left = math.floor(left)
                        right = math.ceil(right)
                        top = math.floor(top)
                        bottom = math.ceil(bottom)
                        entry.container.Position = UDim2.fromOffset(left, top)
                        entry.container.Size = UDim2.fromOffset(math.max(1, right - left), math.max(1, bottom - top))
                        entry.container.Visible = true
                        entry.box.Visible = espSettings.elements.Box
                        entry.stroke.Color = espSettings.colors.Box
                        entry.name.Visible = espSettings.elements.Name
                        entry.name.Text = target.Name
                        entry.name.TextColor3 = espSettings.colors.Name
                        entry.distance.Visible = espSettings.elements.Distance
                        entry.distance.Text = math.floor(distance + 0.5) .. " studs"
                        entry.distance.TextColor3 = espSettings.colors.Distance
                        entry.weapon.Visible = espSettings.elements.Weapon
                        entry.weapon.Position = UDim2.new(0, -75, 1, espSettings.elements.Distance and 26 or 5)
                        local tool = character:FindFirstChildOfClass("Tool")
                        local playersData = ReplicatedStorage:FindFirstChild("Players")
                        local targetData = playersData and playersData:FindFirstChild(target.Name)
                        local status = targetData and targetData:FindFirstChild("Status")
                        local gameplay = status and status:FindFirstChild("GameplayVariables")
                        local equipped = gameplay and gameplay:FindFirstChild("EquippedTool")
                        local value = equipped and equipped:IsA("ValueBase") and equipped.Value
                        local weaponName = tool and tool.Name
                        if typeof(value) == "Instance" then weaponName = value.Name elseif type(value) == "string" and value ~= "" then weaponName = value end
                        entry.weapon.Text = weaponName or "Unarmed"
                        entry.weapon.TextColor3 = espSettings.colors.Weapon
                        entry.healthOutline.Visible = espSettings.elements.Health
                        local ratio = math.clamp(humanoid.Health / math.max(humanoid.MaxHealth, 1), 0, 1)
                        entry.health.Size = UDim2.new(0, 10, ratio, -2 * ratio)
                        entry.health.BackgroundColor3 = espSettings.colors.Health
                    end
                end
            end
        end
    end))

    local function showTab(tabName)
        setActiveTab(tabName)
        for i = 1, #tabConnections do
            local connection = tabConnections[i]
            connection:Disconnect()
        end
        table.clear(tabConnections)
			for _, child in Content:GetChildren() do
				child:Destroy()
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
              if innerName == "Skin Changer" then
                  section.Position = UDim2.new(0, 0, 0, 0)
                  section.Size = UDim2.new(1, 0, 1, 0)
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

            if innerName == "ESP" then
                local pages = makeSubTabs(section, { "ESP", "Inventory", "Loot" }, 36)
                -- Rows for each page go here, e.g.:
                --   local row = Instance.new("TextButton")
                --   row.Parent = pages["ESP"]
                --   row.LayoutOrder = 1
                pages["ESP"].Name = "ESPPage"
    -- ========================================= ESP CONTROLS =========================================
                local controls = Instance.new("Frame")
                controls.Parent = section
                controls.Position = UDim2.fromOffset(10, 68)
                controls.Size = UDim2.new(1, -20, 0, 220)
                controls.BackgroundTransparency = 1
                controls.Visible = pages["ESP"].Visible
                pages["ESP"]:GetPropertyChangedSignal("Visible"):Connect(function()
                    controls.Visible = pages["ESP"].Visible
                end)
                local function button(text, y)
                    local label = Instance.new("TextLabel")
                    label.Parent = controls
                    label.Position = UDim2.fromOffset(0, y)
                    label.Size = UDim2.new(1, -60, 0, 24)
                    label.BackgroundTransparency = 1
                    label.Text = text
                    label.TextXAlignment = Enum.TextXAlignment.Left
                    label.TextColor3 = Color3.fromRGB(190, 190, 205)
                    label.Font = Enum.Font.Code
                    label.TextSize = 11
                    label.ZIndex = 20
                    local b = Instance.new("TextButton")
                    b.Parent = controls
                    b.Position = UDim2.new(1, -48, 0, y + 3)
                    b.Size = UDim2.fromOffset(18, 18)
                    b.BorderSizePixel = 0
                    b.Text = ""
                    b.ZIndex = 20
                    return b
                end
                local master = button("Player ESP", 0)
                local function refreshMaster()
                    master.BackgroundColor3 = espSettings.enabled and uiAccentColor or Color3.fromRGB(28, 28, 36)
                end
                master.Activated:Connect(function() espSettings.enabled = not espSettings.enabled refreshMaster() end)
                refreshMaster()
                local boxMathToggle = button("Enable box mathematics", 28)
                local function refreshBoxMath()
                    boxMathToggle.BackgroundColor3 = espSettings.boxMath and uiAccentColor or Color3.fromRGB(28, 28, 36)
                end
                boxMathToggle.Activated:Connect(function() espSettings.boxMath = not espSettings.boxMath refreshBoxMath() end)
                refreshBoxMath()
                local picker = Instance.new("Frame")
                picker.Name = "UIColorPicker"
                picker.Parent = section
                picker.Position = UDim2.fromOffset(12, 320)
                picker.Size = UDim2.new(1, -24, 0, 178)
                picker.BackgroundColor3 = Color3.fromRGB(10, 10, 18)
                picker.BorderSizePixel = 0
                picker.Visible = false
                picker.ZIndex = 40
                local pickerStroke = Instance.new("UIStroke")
                pickerStroke.Parent = picker
                bindAccent(pickerStroke)
                pickerStroke.Thickness = 1

                local hue, saturation, value = Color3.new(1, 1, 1):ToHSV()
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
                    espSettings.colors[activeColorKey] = color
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
                pages["ESP"]:GetPropertyChangedSignal("Visible"):Connect(function()
                    if not pages["ESP"].Visible then picker.Visible = false end
                end)
    -- ========================================= ESP COLOR PICKER =========================================
                local function openESPColor(key, swatch)
                    if picker.Visible and activeColorKey == key then picker.Visible = false return end
                    activeColorKey = key
                    activeColorButton = swatch
                    hue, saturation, value = espSettings.colors[key]:ToHSV()
                    picker.Visible = true
                    updateColor()
                end
                for i, key in ipairs({"Name", "Distance", "Box", "Health", "Weapon", "Skeleton", "Chams"}) do
                    local y = (i + 1) * 28
                    local toggle = button(key, y)
                    local function refresh()
                        toggle.BackgroundColor3 = espSettings.elements[key] and uiAccentColor or Color3.fromRGB(28, 28, 36)
                    end
                    toggle.Activated:Connect(function() espSettings.elements[key] = not espSettings.elements[key] refresh() end)
                    refresh()
                    local color = Instance.new("TextButton")
                    color.Parent = controls
                    color.Position = UDim2.new(1, -18, 0, y + 3)
                    color.Size = UDim2.fromOffset(18, 18)
                    color.BackgroundColor3 = espSettings.colors[key]
                    color.Text = ""
                    color.ZIndex = 20
                    color.Activated:Connect(function() openESPColor(key, color) end)
                end

            end

            if innerName == "Features" then
                local featuresCard = Instance.new("Frame")
                featuresCard.Name = "FeaturesCard"
                featuresCard.Parent = section
                featuresCard.Size = UDim2.fromScale(1, 1)
                featuresCard.BackgroundTransparency = 1
                featuresCard.ZIndex = 4

                local playerVisualsButton = Instance.new("TextButton")
                playerVisualsButton.Name = "OpenPlayerVisualsSubTab"
                playerVisualsButton.Parent = featuresCard
                playerVisualsButton.Position = UDim2.new(0, 12, 0, 42)
                playerVisualsButton.Size = UDim2.new(0.5, -18, 0, 24)
                playerVisualsButton.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
                playerVisualsButton.BorderSizePixel = 0
                playerVisualsButton.Text = "Player Visuals ›"
                playerVisualsButton.TextColor3 = Color3.fromRGB(235, 235, 245)
                playerVisualsButton.Font = Enum.Font.Code
                playerVisualsButton.TextSize = 10
                playerVisualsButton.TextTruncate = Enum.TextTruncate.AtEnd
                playerVisualsButton.ZIndex = 10
                playerVisualsButton.Activated:Connect(function()
                    local playerVisualsSection = Content:FindFirstChild("Player VisualsSection")
                    if not playerVisualsSection then return end
                    local featuresSection = Content:FindFirstChild("FeaturesSection")
                    if not featuresSection then return end
                    local skinSection = Content:FindFirstChild("Skin ChangerSection")
                    if skinSection then skinSection.Visible = false end
                    featuresSection.Visible = false
                    playerVisualsSection.Visible = true
                end)

                local skinChangerButton = Instance.new("TextButton")
                skinChangerButton.Name = "OpenSkinChangerSubTab"
                skinChangerButton.Parent = featuresCard
                skinChangerButton.Position = UDim2.new(0.5, 6, 0, 42)
                skinChangerButton.Size = UDim2.new(0.5, -18, 0, 24)
                skinChangerButton.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
                skinChangerButton.BorderSizePixel = 0
                skinChangerButton.Text = "Skin Changer ›"
                skinChangerButton.TextColor3 = Color3.fromRGB(235, 235, 245)
                skinChangerButton.Font = Enum.Font.Code
                skinChangerButton.TextSize = 10
                skinChangerButton.TextTruncate = Enum.TextTruncate.AtEnd
                skinChangerButton.ZIndex = 10
                skinChangerButton.Activated:Connect(function()
                    local skinSection = Content:FindFirstChild("Skin ChangerSection")
                    if not skinSection then return end
                    local featuresSection = Content:FindFirstChild("FeaturesSection")
                    if not featuresSection then return end
                    local playerVisualsSection = Content:FindFirstChild("Player VisualsSection")
                    if playerVisualsSection then playerVisualsSection.Visible = false end
                    featuresSection.Visible = false
                    skinSection.Visible = true
                end)

                local uacRow = Instance.new("Frame")
                uacRow.Name = "UacReportsRow"
                uacRow.Parent = featuresCard
                uacRow.Position = UDim2.new(0, 12, 0, 72)
                uacRow.Size = UDim2.new(1, -24, 0, 24)
                uacRow.BackgroundTransparency = 1
                uacRow.ZIndex = 10
                local uacLabel = Instance.new("TextLabel")
                uacLabel.Parent = uacRow
                uacLabel.Size = UDim2.new(1, -30, 1, 0)
                uacLabel.BackgroundTransparency = 1
                uacLabel.Text = "UAC Reports"
                uacLabel.TextColor3 = Color3.fromRGB(190, 190, 205)
                uacLabel.TextXAlignment = Enum.TextXAlignment.Left
                uacLabel.Font = Enum.Font.Code
                uacLabel.TextSize = 11
                uacLabel.ZIndex = 10
                local uacToggle = Instance.new("TextButton")
                uacToggle.Name = "UacReportsToggle"
                uacToggle.Parent = uacRow
                uacToggle.Position = UDim2.new(1, -18, 0, 3)
                uacToggle.Size = UDim2.fromOffset(18, 18)
                uacToggle.BackgroundColor3 = reportState.alerts and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(28, 28, 36)
                uacToggle.BorderSizePixel = 0
                uacToggle.Text = ""
                uacToggle.ZIndex = 11
                local uacToggleStroke = Instance.new("UIStroke")
                uacToggleStroke.Parent = uacToggle
                uacToggleStroke.Color = Color3.fromRGB(255, 255, 255)
                uacToggleStroke.Thickness = 1
                uacToggle.Activated:Connect(function()
                    reportState.alerts = not reportState.alerts
                    uacToggle.BackgroundColor3 = reportState.alerts and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(28, 28, 36)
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

            if innerName == "Skin Changer" then
                local backButton = Instance.new("TextButton")
                backButton.Name = "SkinChangerBackTab"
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

                local pages = makeSubTabs(section, { "Melee", "Weapons" }, 62)

                local function makeHeader(parent, text, order)
                    local label = Instance.new("TextLabel")
                    label.Parent = parent
                    label.LayoutOrder = order
                    label.Size = UDim2.new(1, -8, 0, 18)
                    label.BackgroundTransparency = 1
                    label.Text = text
                    label.TextColor3 = Color3.fromRGB(160, 160, 175)
                    label.TextXAlignment = Enum.TextXAlignment.Left
                    label.Font = Enum.Font.Code
                    label.TextSize = 10
                    label.ZIndex = 5
                    return label
                end

                local function makeStatus(parent, order)
                    local label = Instance.new("TextLabel")
                    label.Parent = parent
                    label.LayoutOrder = order
                    label.Size = UDim2.new(1, -8, 0, 20)
                    label.BackgroundTransparency = 1
                    label.Text = ""
                    label.TextColor3 = Color3.fromRGB(170, 170, 190)
                    label.TextXAlignment = Enum.TextXAlignment.Left
                    label.TextTruncate = Enum.TextTruncate.AtEnd
                    label.Font = Enum.Font.Code
                    label.TextSize = 10
                    label.ZIndex = 5
                    return label
                end

                local function makeGrid(parent, order, height)
                    local frame = Instance.new("ScrollingFrame")
                    frame.Parent = parent
                    frame.LayoutOrder = order
                    frame.Size = UDim2.new(1, -8, 0, height)
                    frame.BackgroundColor3 = Color3.fromRGB(12, 12, 22)
                    frame.BorderSizePixel = 0
                    frame.ScrollBarThickness = 3
                    frame.CanvasSize = UDim2.fromOffset(0, 0)
                    frame.AutomaticCanvasSize = Enum.AutomaticSize.Y
                    frame.ZIndex = 5
                    local grid = Instance.new("UIGridLayout")
                    grid.Parent = frame
                    grid.CellSize = UDim2.fromOffset(54, 54)
                    grid.CellPadding = UDim2.fromOffset(4, 4)
                    grid.SortOrder = Enum.SortOrder.LayoutOrder
                    local padding = Instance.new("UIPadding")
                    padding.Parent = frame
                    padding.PaddingLeft = UDim.new(0, 6)
                    padding.PaddingTop = UDim.new(0, 4)
                    padding.PaddingBottom = UDim.new(0, 4)
                    return frame
                end

                local function mountModelPreview(parent, template)
                    if not template or not template:IsA("Model") then return false end
                    local viewport = Instance.new("ViewportFrame")
                    viewport.Parent = parent
                    viewport.Size = UDim2.new(1, 0, 1, -14)
                    viewport.BackgroundTransparency = 1
                    viewport.Ambient = Color3.fromRGB(225, 225, 235)
                    viewport.LightColor = Color3.fromRGB(255, 255, 255)
                    viewport.ZIndex = 6
                    local ok = pcall(function()
                        local clone = template:Clone()
                        for _, descendant in ipairs(clone:GetDescendants()) do
                            if descendant:IsA("Script") or descendant:IsA("LocalScript") then
                                descendant:Destroy()
                            end
                        end
                        clone:PivotTo(CFrame.new(0, 0, 0))
                        clone.Parent = viewport
                        local center, size = clone:GetBoundingBox()
                        local distance = math.max(size.Magnitude, 1) * 1.4
                        local camera = Instance.new("Camera")
                        camera.FieldOfView = 40
                        camera.Parent = viewport
                        camera.CFrame = CFrame.lookAt(
                            center.Position + Vector3.new(distance * 0.35, distance * 0.4, distance),
                            center.Position
                        )
                        viewport.CurrentCamera = camera
                    end)
                    if not ok then
                        viewport:Destroy()
                        return false
                    end
                    return true
                end

                local function makeCell(parent, index, image, caption, placeholderText, modelTemplate)
                    local cell = Instance.new("ImageButton")
                    cell.Name = caption
                    cell.Parent = parent
                    cell.LayoutOrder = index
                    cell.BackgroundColor3 = Color3.fromRGB(20, 20, 32)
                    cell.BorderSizePixel = 0
                    cell.Image = image or ""
                    if (image == nil or image == "") and not mountModelPreview(cell, modelTemplate) then
                        local placeholder = Instance.new("TextLabel")
                        placeholder.Parent = cell
                        placeholder.Size = UDim2.new(1, 0, 1, -14)
                        placeholder.BackgroundTransparency = 1
                        placeholder.Text = placeholderText or string.upper(string.sub(caption, 1, 2))
                        placeholder.TextColor3 = Color3.fromRGB(110, 110, 130)
                        placeholder.Font = Enum.Font.Code
                        placeholder.TextSize = 14
                        placeholder.ZIndex = 7
                    end
                    cell.ScaleType = Enum.ScaleType.Fit
                    cell.ZIndex = 6
                    local stroke = Instance.new("UIStroke")
                    stroke.Color = Color3.fromRGB(70, 70, 70)
                    stroke.Thickness = 1
                    stroke.Parent = cell
                    local label = Instance.new("TextLabel")
                    label.Parent = cell
                    label.AnchorPoint = Vector2.new(0, 1)
                    label.Position = UDim2.new(0, 0, 1, 0)
                    label.Size = UDim2.new(1, 0, 0, 14)
                    label.BackgroundTransparency = 1
                    label.Text = caption
                    label.TextColor3 = Color3.fromRGB(220, 220, 220)
                    label.TextStrokeTransparency = 0.5
                    label.TextTruncate = Enum.TextTruncate.AtEnd
                    label.Font = Enum.Font.Code
                    label.TextSize = 9
                    label.ZIndex = 7
                    return cell, stroke
                end

                local meleePage = pages["Melee"]
                local meleeStatus = makeStatus(meleePage, 6)

                makeHeader(meleePage, "Melee skin", 2)
                local meleeList = makeGrid(meleePage, 3, 170)

                local meleeButtons = {}

                local function highlightMelee()
                    for name, entry in pairs(meleeButtons) do
                        entry[2].Color = name == skinState.meleeSkin and uiAccentColor or Color3.fromRGB(70, 70, 70)
                    end
                end

                local function buildMeleeList()
                    for index = 1, #MELEE_SKINS do
                        local name = MELEE_SKINS[index]
                        local cell, stroke = makeCell(
                            meleeList, index, itemIcon(name), name,
                            name == "None" and "X" or nil, meleeModel(name)
                        )
                        meleeButtons[name] = { cell, stroke }
                        cell.Activated:Connect(function()
                            skinState.meleeSkin = name
                            if name == "None" then clearMeleeSkinVisual() end
                            applyNativeMeleeSkin(name)
                            meleeStatus.Text = name == "None" and "Melee skin cleared" or ("Melee skin: " .. name)
                            highlightMelee()
                        end)
                    end
                    highlightMelee()
                end
                buildMeleeList()

                local weaponsPage = pages["Weapons"]
                local weaponStatus = makeStatus(weaponsPage, 7)
                local selectedWeapon = skinState.weaponItem
                local selectedSkin = skinState.weaponSkin

                local filterBox = Instance.new("TextBox")
                filterBox.Parent = weaponsPage
                filterBox.LayoutOrder = 1
                filterBox.Size = UDim2.new(1, -8, 0, 24)
                filterBox.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
                filterBox.BorderSizePixel = 0
                filterBox.PlaceholderText = "Search weapons..."
                filterBox.Text = ""
                filterBox.TextColor3 = Color3.fromRGB(235, 235, 245)
                filterBox.PlaceholderColor3 = Color3.fromRGB(135, 135, 150)
                filterBox.Font = Enum.Font.Code
                filterBox.TextSize = 11
                filterBox.ClearTextOnFocus = false
                filterBox.ZIndex = 5

                makeHeader(weaponsPage, "Weapon", 2)
                local weaponList = makeGrid(weaponsPage, 3, 150)
                makeHeader(weaponsPage, "Skin", 4)
                local weaponSkinList = makeGrid(weaponsPage, 5, 220)

                local weaponButtons = {}
                local skinButtons = {}

                local function highlightSkins()
                    for name, entry in pairs(skinButtons) do
                        entry[2].Color = name == selectedSkin and uiAccentColor or Color3.fromRGB(70, 70, 70)
                    end
                end

                local function highlightWeapons()
                    for name, entry in pairs(weaponButtons) do
                        entry[2].Color = name == selectedWeapon and uiAccentColor or Color3.fromRGB(70, 70, 70)
                    end
                end

                local function refreshWeaponSkinList()
                    for _, child in ipairs(weaponSkinList:GetChildren()) do
                        if child:IsA("ImageButton") then child:Destroy() end
                    end
                    table.clear(skinButtons)
                    if not selectedWeapon then return end
                    local names = skinNamesFor(selectedWeapon)
                    if not selectedSkin or not table.find(names, selectedSkin) then
                        selectedSkin = names[1]
                        skinState.weaponSkin = selectedSkin
                    end
                    for index = 1, #names do
                        local name = names[index]
                        local cell, stroke = makeCell(weaponSkinList, index, skinIcon(selectedWeapon, name), name)
                        skinButtons[name] = { cell, stroke }
                        cell.Activated:Connect(function()
                            selectedSkin = name
                            skinState.weaponSkin = name
                            highlightSkins()
                            local applied = applyWeaponSkin(selectedWeapon, name)
                            weaponStatus.Text = string.format("Applied %s · %d item(s)", name, applied)
                        end)
                    end
                    highlightSkins()
                end

                local function refreshWeaponList()
                    for _, child in ipairs(weaponList:GetChildren()) do
                        if child:IsA("ImageButton") then child:Destroy() end
                    end
                    table.clear(weaponButtons)
                    local filter = string.lower(filterBox.Text)
                    local names = skinItemNames()
                    local visible = 0
                    for index = 1, #names do
                        local name = names[index]
                        if filter == "" or string.find(string.lower(name), filter, 1, true) then
                            visible += 1
                            local cell, stroke = makeCell(weaponList, visible, itemIcon(name), name)
                            weaponButtons[name] = { cell, stroke }
                            cell.Activated:Connect(function()
                                selectedWeapon = name
                                skinState.weaponItem = name
                                highlightWeapons()
                                refreshWeaponSkinList()
                                weaponStatus.Text = "Selected: " .. name
                            end)
                        end
                    end
                    highlightWeapons()
                    if visible == 0 then
                        weaponStatus.Text = "No weapons found in ReplicatedStorage.Skins"
                    end
                end

                filterBox:GetPropertyChangedSignal("Text"):Connect(refreshWeaponList)

                refreshWeaponList()
                refreshWeaponSkinList()
            end

            if innerName == "Configs" then
                local CONFIG_FOLDER = "Omni"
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
                    return false, "Could not create workspace/Omni"
                end
                local function snapshotConfig()
                    local palette = {}
                    local paletteKeys = {}
                    for name, color in next, currentThemePalette do
                        if typeof(color) == "Color3" then table.insert(paletteKeys, name) end
                    end
                    table.sort(paletteKeys)
                    for keyIndex = 1, #paletteKeys do
                        local name = paletteKeys[keyIndex]
                        local color = currentThemePalette[name]
                        palette[name] = { color.R, color.G, color.B }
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
                    watermarkRoot.Visible = watermarkEnabled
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

                local hideNameRow = Instance.new("Frame")
                hideNameRow.Name = "HideChatNameRow"
                hideNameRow.Parent = settingsPage
                hideNameRow.Size = UDim2.new(1, 0, 0, 24)
                hideNameRow.BackgroundTransparency = 1
                hideNameRow.ZIndex = 10
                local hideNameLabel = Instance.new("TextLabel")
                hideNameLabel.Parent = hideNameRow
                hideNameLabel.Size = UDim2.new(1, -30, 1, 0)
                hideNameLabel.BackgroundTransparency = 1
                hideNameLabel.Text = "Hide name in chat"
                hideNameLabel.TextColor3 = Color3.fromRGB(190, 190, 205)
                hideNameLabel.TextXAlignment = Enum.TextXAlignment.Left
                hideNameLabel.Font = Enum.Font.Code
                hideNameLabel.TextSize = 12
                hideNameLabel.ZIndex = 10
                local hideNameBox = Instance.new("TextButton")
                hideNameBox.Parent = hideNameRow
                hideNameBox.Position = UDim2.new(1, -18, 0, 3)
                hideNameBox.Size = UDim2.fromOffset(18, 18)
                hideNameBox.BorderSizePixel = 0
                hideNameBox.Text = ""
                hideNameBox.ZIndex = 11
                local hideNameStroke = Instance.new("UIStroke")
                hideNameStroke.Parent = hideNameBox
                hideNameStroke.Color = Color3.fromRGB(255, 255, 255)
                hideNameStroke.Thickness = 1
                local function paintHideName()
                    hideNameBox.BackgroundColor3 = hideChatName and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(28, 28, 36)
                end
                hideNameBox.Activated:Connect(function()
                    hideChatName = not hideChatName
                    paintHideName()
                end)
                paintHideName()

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

                local choices = { "Snow", "Rain", "Lightning", "Fire", "Star of David" }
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
                    watermarkRoot.Visible = watermarkEnabled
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
                local builtInPresetNames = { "Omni", "Midnight", "Rain", "Ember" }
                local presetPalettes = {
                    Omni = themePaletteDefaults,
                    Midnight = { Outline = Color3.fromRGB(100, 130, 200), Accent = Color3.fromRGB(100, 130, 200), ["Menu Background"] = Color3.fromRGB(7, 10, 20), ["Page Background"] = Color3.fromRGB(9, 13, 24), ["Section Background"] = Color3.fromRGB(12, 16, 29) },
                    Rain = { Outline = Color3.fromRGB(75, 160, 220), Accent = Color3.fromRGB(75, 160, 220), ["Menu Background"] = Color3.fromRGB(5, 12, 20), ["Page Background"] = Color3.fromRGB(8, 16, 25), ["Section Background"] = Color3.fromRGB(12, 24, 34) },
                    Ember = { Outline = Color3.fromRGB(225, 85, 35), Accent = Color3.fromRGB(225, 85, 35), ["Menu Background"] = Color3.fromRGB(18, 7, 6), ["Page Background"] = Color3.fromRGB(20, 9, 8), ["Section Background"] = Color3.fromRGB(29, 13, 10) },
                }
                local THEME_FOLDER = "Omni/Themes"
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
                customThemeStatus.Text = "Themes save in workspace/Omni/Themes"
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
                        local ok, exists = pcall(isfolder, "Omni")
                        if (not ok or not exists) and not pcall(makefolder, "Omni") then return false end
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
                    local paletteKeys = {}
                    for name, color in next, themePaletteValues do
                        if typeof(color) == "Color3" then table.insert(paletteKeys, name) end
                    end
                    table.sort(paletteKeys)
                    for keyIndex = 1, #paletteKeys do
                        local name = paletteKeys[keyIndex]
                        local color = themePaletteValues[name]
                        palette[name] = { color.R, color.G, color.B }
                    end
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
			tabButtons[tabName] = button

			local buttonStroke = Instance.new("UIStroke")
			buttonStroke.Parent = button
			bindAccent(buttonStroke)
			buttonStroke.Thickness = 1

			button.Activated:Connect(function()
				showTab(tabName)
			end)
    end

    local function bindUIClickSound(instance)
        if instance:IsA("GuiButton") and not instance:GetAttribute("OmniClickSoundBound") then
            instance:SetAttribute("OmniClickSoundBound", true)
            instance.Activated:Connect(function()
                playUIClickSound()
            end)
        end
    end
    table.insert(managedConnections, ScreenGui.DescendantAdded:Connect(bindUIClickSound))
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
            local activeItems = selectedTheme == "Snow" and snowflakes
                or (selectedTheme == "Rain" and rainDrops)
                or (selectedTheme == "Lightning" and lightningRainDrops)
                or (selectedTheme == "Fire" and fireFlames)
                or starFlakes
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
            refreshUIScale()
            clampToViewport(Main)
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
				clampToViewport(Main)
			end
    end))
