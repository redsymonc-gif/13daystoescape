
--// ESCAPE GUI - COMPLETE ONE FILE
--// Place in StarterPlayer > StarterPlayerScripts

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

local RED = Color3.fromRGB(255,25,35)
local BLACK = Color3.fromRGB(10,10,12)
local DARK = Color3.fromRGB(20,20,23)
local WHITE = Color3.fromRGB(245,245,245)

local character, humanoid, root

local function updateCharacter()
    character = player.Character or player.CharacterAdded:Wait()
    humanoid = character:WaitForChild("Humanoid")
    root = character:WaitForChild("HumanoidRootPart")
end

updateCharacter()

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "ESCAPE"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(310,350)
main.Position = UDim2.new(0.5,-155,0.5,-175)
main.BackgroundColor3 = BLACK
main.BorderSizePixel = 0
main.ClipsDescendants = true
main.Parent = gui

Instance.new("UICorner",main).CornerRadius = UDim.new(0,12)

local outline = Instance.new("UIStroke",main)
outline.Color = RED
outline.Thickness = 2

task.spawn(function()
    while gui.Parent do
        TweenService:Create(outline,TweenInfo.new(0.8),{
            Transparency = 0.15,
            Thickness = 3
        }):Play()
        task.wait(0.8)
        TweenService:Create(outline,TweenInfo.new(0.8),{
            Transparency = 0.5,
            Thickness = 2
        }):Play()
        task.wait(0.8)
    end
end)

-- BUBBLES
local bubbleLayer = Instance.new("Frame")
bubbleLayer.Size = UDim2.fromScale(1,1)
bubbleLayer.BackgroundTransparency = 1
bubbleLayer.ClipsDescendants = true
bubbleLayer.ZIndex = 1
bubbleLayer.Parent = main

for i = 1,12 do
    local bubble = Instance.new("Frame")
    local size = math.random(5,12)
    bubble.Size = UDim2.fromOffset(size,size)
    bubble.Position = UDim2.new(math.random(),0,1,0)
    bubble.BackgroundColor3 = RED
    bubble.BackgroundTransparency = 0.8
    bubble.BorderSizePixel = 0
    bubble.ZIndex = 1
    bubble.Parent = bubbleLayer
    Instance.new("UICorner",bubble).CornerRadius = UDim.new(1,0)

    task.spawn(function()
        while bubble.Parent do
            local duration = math.random(5,9)
            bubble.Position = UDim2.new(math.random(),0,1,math.random(0,50))
            TweenService:Create(bubble,TweenInfo.new(
                duration,Enum.EasingStyle.Linear
            ),{
                Position = UDim2.new(bubble.Position.X.Scale,0,-0.2,0)
            }):Play()
            task.wait(duration)
        end
    end)
end

-- HEADER
local header = Instance.new("Frame")
header.Size = UDim2.new(1,0,0,36)
header.BackgroundTransparency = 1
header.ZIndex = 5
header.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,-55,1,0)
title.Position = UDim2.fromOffset(12,0)
title.BackgroundTransparency = 1
title.Text = "ESCAPE"
title.TextColor3 = RED
title.Font = Enum.Font.GothamBold
title.TextSize = 17
title.TextXAlignment = Enum.TextXAlignment.Left
title.ZIndex = 6
title.Parent = header

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(30,27)
close.Position = UDim2.new(1,-38,0,4)
close.BackgroundColor3 = Color3.fromRGB(55,12,16)
close.Text = "X"
close.TextColor3 = WHITE
close.Font = Enum.Font.GothamBold
close.TextSize = 15
close.ZIndex = 7
close.Parent = header
Instance.new("UICorner",close).CornerRadius = UDim.new(0,7)

local reopen = Instance.new("TextButton")
reopen.Size = UDim2.fromOffset(43,43)
reopen.Position = UDim2.new(0.5,-21,0,8)
reopen.BackgroundColor3 = BLACK
reopen.Text = "😈"
reopen.TextSize = 25
reopen.Visible = false
reopen.Parent = gui
Instance.new("UICorner",reopen).CornerRadius = UDim.new(1,0)

local reopenStroke = Instance.new("UIStroke",reopen)
reopenStroke.Color = RED
reopenStroke.Thickness = 2

close.Activated:Connect(function()
    main.Visible = false
    reopen.Visible = true
end)

reopen.Activated:Connect(function()
    main.Visible = true
    reopen.Visible = false
end)

-- TOP TAB BAR
local tabBar = Instance.new("ScrollingFrame")
tabBar.Size = UDim2.new(1,-12,0,30)
tabBar.Position = UDim2.fromOffset(6,38)
tabBar.BackgroundTransparency = 1
tabBar.BorderSizePixel = 0
tabBar.ScrollBarThickness = 2
tabBar.ScrollBarImageColor3 = RED
tabBar.ScrollingDirection = Enum.ScrollingDirection.X
tabBar.CanvasSize = UDim2.new(0,0,0,0)
tabBar.ZIndex = 6
tabBar.Parent = main

local tabList = Instance.new("UIListLayout")
tabList.FillDirection = Enum.FillDirection.Horizontal
tabList.Padding = UDim.new(0,5)
tabList.SortOrder = Enum.SortOrder.LayoutOrder
tabList.Parent = tabBar

tabList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    tabBar.CanvasSize = UDim2.new(0,tabList.AbsoluteContentSize.X+8,0,0)
end)

-- PAGES
local pages = Instance.new("Frame")
pages.Size = UDim2.new(1,-12,1,-105)
pages.Position = UDim2.fromOffset(6,72)
pages.BackgroundTransparency = 1
pages.ClipsDescendants = true
pages.ZIndex = 2
pages.Parent = main

local pageLayout = Instance.new("UIPageLayout")
pageLayout.SortOrder = Enum.SortOrder.LayoutOrder
pageLayout.EasingStyle = Enum.EasingStyle.Quad
pageLayout.EasingDirection = Enum.EasingDirection.Out
pageLayout.TweenTime = 0.22
pageLayout.TouchInputEnabled = true
pageLayout.ScrollWheelInputEnabled = true
pageLayout.Parent = pages

local tabs = {}
local currentTab = 1

local function makePage(name,isMain)
    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Size = UDim2.fromScale(1,1)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 2
    page.ScrollBarImageColor3 = RED
    page.ScrollingDirection = Enum.ScrollingDirection.Y
    page.CanvasSize = UDim2.new(0,0,0,0)
    page.LayoutOrder = #tabs+1
    page.ZIndex = 2
    page.Parent = pages

    if not isMain then
        local list = Instance.new("UIListLayout")
        list.Padding = UDim.new(0,7)
        list.SortOrder = Enum.SortOrder.LayoutOrder
        list.Parent = page

        list:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            page.CanvasSize = UDim2.new(0,0,0,list.AbsoluteContentSize.Y+12)
        end)
    end

    local tab = Instance.new("TextButton")
    tab.Size = UDim2.fromOffset(105,27)
    tab.BackgroundColor3 = DARK
    tab.Text = name
    tab.TextColor3 = WHITE
    tab.Font = Enum.Font.GothamBold
    tab.TextSize = 10
    tab.LayoutOrder = #tabs+1
    tab.ZIndex = 7
    tab.Parent = tabBar
    Instance.new("UICorner",tab).CornerRadius = UDim.new(0,6)

    local index = #tabs+1
    tabs[index] = {page=page,button=tab}

    tab.Activated:Connect(function()
        currentTab = index
        pageLayout:JumpTo(page)
    end)

    return page
end

local function makeButton(page,text,callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1,-10,0,38)
    button.BackgroundColor3 = DARK
    button.Text = text
    button.TextColor3 = WHITE
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.ZIndex = 3
    button.Parent = page
    Instance.new("UICorner",button).CornerRadius = UDim.new(0,7)

    local stroke = Instance.new("UIStroke",button)
    stroke.Color = RED
    stroke.Transparency = 0.55
    stroke.Thickness = 1

    button.Activated:Connect(callback)
    return button
end

local function teleport(position)
    if not character or not character.Parent then
        updateCharacter()
    end
    if character then
        character:PivotTo(CFrame.new(position))
    end
end

-- MAIN
local mainPage = makePage("MAIN",true)

local gridHolder = Instance.new("Frame")
gridHolder.Size = UDim2.new(1,-8,0,189)
gridHolder.Position = UDim2.fromOffset(4,4)
gridHolder.BackgroundTransparency = 1
gridHolder.ZIndex = 3
gridHolder.Parent = mainPage

local grid = Instance.new("UIGridLayout")
grid.CellSize = UDim2.new(0.5,-5,0,42)
grid.CellPadding = UDim2.fromOffset(8,7)
grid.FillDirectionMaxCells = 2
grid.SortOrder = Enum.SortOrder.LayoutOrder
grid.Parent = gridHolder

local function makeGridToggle(name,order,callback)
    local cell = Instance.new("Frame")
    cell.LayoutOrder = order
    cell.BackgroundTransparency = 1
    cell.ZIndex = 3
    cell.Parent = gridHolder

    local enabled = false
    local button = Instance.new("TextButton")
    button.Size = UDim2.fromScale(1,1)
    button.BackgroundColor3 = DARK
    button.Text = name.." : OFF"
    button.TextColor3 = WHITE
    button.Font = Enum.Font.GothamBold
    button.TextSize = 11
    button.ZIndex = 4
    button.Parent = cell
    Instance.new("UICorner",button).CornerRadius = UDim.new(0,7)

    local stroke = Instance.new("UIStroke",button)
    stroke.Color = RED
    stroke.Transparency = 0.5
    stroke.Thickness = 1

    button.Activated:Connect(function()
        enabled = not enabled
        button.Text = name..(enabled and " : ON" or " : OFF")
        button.TextColor3 = enabled and RED or WHITE
        callback(enabled)
    end)

    return button
end

-- NOCLIP
local noclip = false
local oldCollisions = {}

makeGridToggle("NOCLIP",1,function(state)
    noclip = state

    if not state then
        for part,value in pairs(oldCollisions) do
            if part and part.Parent then
                part.CanCollide = value
            end
        end
        table.clear(oldCollisions)
    end
end)

RunService.Stepped:Connect(function()
    if noclip and character then
        for _,part in ipairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                if oldCollisions[part] == nil then
                    oldCollisions[part] = part.CanCollide
                end
                part.CanCollide = false
            end
        end
    end
end)

-- FLY
local flying = false
local flyVelocity
local flyGyro
local jumpUntil = 0

local function stopFly()
    flying = false

    if flyVelocity then
        flyVelocity:Destroy()
        flyVelocity = nil
    end

    if flyGyro then
        flyGyro:Destroy()
        flyGyro = nil
    end

    if humanoid then
        humanoid.AutoRotate = true
        humanoid.PlatformStand = false
    end
end

makeGridToggle("FLY",2,function(state)
    if not state then
        stopFly()
        return
    end

    if not character or not character.Parent then
        updateCharacter()
    end

    if not root or not humanoid then return end

    flying = true
    humanoid.AutoRotate = false
    humanoid.PlatformStand = false

    flyVelocity = Instance.new("BodyVelocity")
    flyVelocity.MaxForce = Vector3.new(1e6,1e6,1e6)
    flyVelocity.P = 15000
    flyVelocity.Velocity = Vector3.zero
    flyVelocity.Parent = root

    flyGyro = Instance.new("BodyGyro")
    flyGyro.MaxTorque = Vector3.new(1e6,1e6,1e6)
    flyGyro.P = 10000
    flyGyro.CFrame = root.CFrame
    flyGyro.Parent = root
end)

UIS.JumpRequest:Connect(function()
    if flying then
        jumpUntil = os.clock()+0.35
    end
end)

RunService.RenderStepped:Connect(function()
    if not flying or not root or not humanoid or not flyVelocity or not flyGyro then
        return
    end

    camera = workspace.CurrentCamera
    local move = humanoid.MoveDirection
    local horizontal = Vector3.new(move.X,0,move.Z)
    local vertical = 0

    if os.clock() < jumpUntil then
        vertical = 45
    else
        local look = camera.CFrame.LookVector
        local flatLook = Vector3.new(look.X,0,look.Z)

        if flatLook.Magnitude > 0.01 and horizontal.Magnitude > 0.05 then
            flatLook = flatLook.Unit
            local forwardAmount = horizontal:Dot(flatLook)

            if forwardAmount > 0.1 then
                vertical = math.clamp(look.Y*55,-45,0)
            end
        end
    end

    flyVelocity.Velocity = horizontal*55+Vector3.new(0,vertical,0)

    local lookDirection = camera.CFrame.LookVector
    local flatDirection = Vector3.new(lookDirection.X,0,lookDirection.Z)

    if flatDirection.Magnitude > 0.01 then
        flyGyro.CFrame = CFrame.lookAt(root.Position,root.Position+flatDirection)
    end
end)

-- INFINITE JUMP
local infiniteJump = false

makeGridToggle("INFJUMP",3,function(state)
    infiniteJump = state
end)

UIS.JumpRequest:Connect(function()
    if infiniteJump and humanoid then
        humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

-- ESP
local espEnabled = false
local espObjects = {}

local function clearESP()
    for _,data in pairs(espObjects) do
        if data.gui then data.gui:Destroy() end
        if data.line then data.line:Destroy() end
    end
    table.clear(espObjects)
end

local function makeESP(plr)
    if plr == player or espObjects[plr] then return end

    local labelGui = Instance.new("BillboardGui")
    labelGui.Name = "EscapeName"
    labelGui.Size = UDim2.fromOffset(150,30)
    labelGui.StudsOffset = Vector3.new(0,3,0)
    labelGui.AlwaysOnTop = true
    labelGui.Parent = gui

    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1,1)
    label.BackgroundTransparency = 1
    label.TextColor3 = RED
    label.TextStrokeTransparency = 0
    label.Font = Enum.Font.GothamBold
    label.TextSize = 13
    label.Parent = labelGui

    local line = Instance.new("Frame")
    line.Name = "ESPTracer"
    line.AnchorPoint = Vector2.new(0,0.5)
    line.BackgroundColor3 = RED
    line.BorderSizePixel = 0
    line.Visible = false
    line.ZIndex = 20
    line.Parent = gui

    espObjects[plr] = {
        gui=labelGui,
        label=label,
        line=line
    }
end

local function refreshESP()
    camera = workspace.CurrentCamera

    for plr,data in pairs(espObjects) do
        local targetCharacter = plr.Character
        local targetRoot = targetCharacter and targetCharacter:FindFirstChild("HumanoidRootPart")

        if targetRoot and root then
            data.gui.Adornee = targetRoot
            data.label.Text = plr.DisplayName

            local from,fromVisible = camera:WorldToViewportPoint(root.Position)
            local to,toVisible = camera:WorldToViewportPoint(targetRoot.Position)

            if fromVisible and toVisible then
                local startPoint = Vector2.new(from.X,from.Y)
                local endPoint = Vector2.new(to.X,to.Y)
                local difference = endPoint-startPoint

                data.line.Position = UDim2.fromOffset(startPoint.X,startPoint.Y)
                data.line.Size = UDim2.fromOffset(difference.Magnitude,2)
                data.line.Rotation = math.deg(math.atan2(difference.Y,difference.X))
                data.line.Visible = true
            else
                data.line.Visible = false
            end
        else
            data.gui.Adornee = nil
            data.line.Visible = false
        end
    end
end

makeGridToggle("ESP",4,function(state)
    espEnabled = state
    clearESP()

    if state then
        for _,plr in ipairs(Players:GetPlayers()) do
            makeESP(plr)
        end
    end
end)

Players.PlayerAdded:Connect(function(plr)
    if espEnabled then makeESP(plr) end
end)

Players.PlayerRemoving:Connect(function(plr)
    local data = espObjects[plr]
    if data then
        if data.gui then data.gui:Destroy() end
        if data.line then data.line:Destroy() end
    end
    espObjects[plr] = nil
end)

RunService.RenderStepped:Connect(function()
    if espEnabled then refreshESP() end
end)

-- POV
local povEnabled = false
local savedFOV = workspace.CurrentCamera.FieldOfView
local currentFOV = 70

makeGridToggle("POV",5,function(state)
    povEnabled = state
    camera = workspace.CurrentCamera

    if state then
        savedFOV = camera.FieldOfView
        camera.FieldOfView = math.clamp(currentFOV,1,120)
    else
        camera.FieldOfView = savedFOV
    end
end)

-- SPEED 50
local speedEnabled = false
local oldSpeed = 16

makeGridToggle("SPEED 50",6,function(state)
    if not humanoid then updateCharacter() end
    if not humanoid then return end

    if state then
        oldSpeed = humanoid.WalkSpeed
        humanoid.WalkSpeed = 50
        speedEnabled = true
    else
        humanoid.WalkSpeed = oldSpeed
        speedEnabled = false
    end
end)

-- ONETAP PROXIMITY PROMPT
local onetapEnabled = false
local promptOriginalDurations = {}

local function registerPrompt(instance)
    if not instance:IsA("ProximityPrompt") then return end

    if promptOriginalDurations[instance] == nil then
        promptOriginalDurations[instance] = instance.HoldDuration
    end

    if onetapEnabled then
        instance.HoldDuration = 0
    end
end

-- Register prompts already in Workspace
for _,instance in ipairs(workspace:GetDescendants()) do
    registerPrompt(instance)
end

-- Register prompts created later
workspace.DescendantAdded:Connect(function(instance)
    registerPrompt(instance)
end)

-- Remove deleted prompt records
workspace.DescendantRemoving:Connect(function(instance)
    if instance:IsA("ProximityPrompt") then
        promptOriginalDurations[instance] = nil
    end
end)

makeGridToggle("ONETAP",7,function(state)
    onetapEnabled = state

    for prompt,originalDuration in pairs(promptOriginalDurations) do
        if prompt and prompt.Parent then
            if state then
                prompt.HoldDuration = 0
            else
                prompt.HoldDuration = originalDuration
            end
        else
            promptOriginalDurations[prompt] = nil
        end
    end
end)

-- POV SLIDER
local povLabel = Instance.new("TextLabel")
povLabel.Size = UDim2.new(1,-10,0,20)
povLabel.Position = UDim2.fromOffset(4,205)
povLabel.BackgroundTransparency = 1
povLabel.Text = "POV: 70"
povLabel.TextColor3 = WHITE
povLabel.Font = Enum.Font.GothamBold
povLabel.TextSize = 11
povLabel.TextXAlignment = Enum.TextXAlignment.Left
povLabel.ZIndex = 3
povLabel.Parent = mainPage

local slider = Instance.new("Frame")
slider.Size = UDim2.new(1,-18,0,8)
slider.Position = UDim2.fromOffset(8,233)
slider.BackgroundColor3 = Color3.fromRGB(55,55,60)
slider.ZIndex = 3
slider.Parent = mainPage
Instance.new("UICorner",slider).CornerRadius = UDim.new(1,0)

local fill = Instance.new("Frame")
fill.Size = UDim2.new(70/120,0,1,0)
fill.BackgroundColor3 = RED
fill.ZIndex = 4
fill.Parent = slider
Instance.new("UICorner",fill).CornerRadius = UDim.new(1,0)

local knob = Instance.new("Frame")
knob.Size = UDim2.fromOffset(15,15)
knob.AnchorPoint = Vector2.new(0.5,0.5)
knob.Position = UDim2.new(70/120,0,0.5,0)
knob.BackgroundColor3 = WHITE
knob.ZIndex = 5
knob.Parent = slider
Instance.new("UICorner",knob).CornerRadius = UDim.new(1,0)

local draggingSlider = false

local function setFOVFromX(x)
    local alpha = math.clamp(
        (x-slider.AbsolutePosition.X)/slider.AbsoluteSize.X,
        0,1
    )

    currentFOV = math.floor(alpha*120)
    fill.Size = UDim2.new(alpha,0,1,0)
    knob.Position = UDim2.new(alpha,0,0.5,0)
    povLabel.Text = "POV: "..currentFOV

    if povEnabled then
        camera = workspace.CurrentCamera
        camera.FieldOfView = math.clamp(currentFOV,1,120)
    end
end

slider.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        draggingSlider = true
        setFOVFromX(input.Position.X)
    end
end)

UIS.InputChanged:Connect(function(input)
    if draggingSlider and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        setFOVFromX(input.Position.X)
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        draggingSlider = false
    end
end)

mainPage.CanvasSize = UDim2.new(0,0,0,270)

-- TELEPORT BUTTONS
local function addTeleport(page,name,position)
    makeButton(page,name.."  →  GO",function()
        teleport(position)
    end)
end

local vesper = makePage("VESPERTPS")
addTeleport(vesper,"POLICE UNIFORM",Vector3.new(91.07701110839844,9.299997329711914,-127.80925750732422))
addTeleport(vesper,"VANMONEY",Vector3.new(48.33638381958008,11.37249755859375,97.1065444946289))
addTeleport(vesper,"DRILL ROOM",Vector3.new(-109.08738708496094,9.299997329711914,99.81954956054688))
addTeleport(vesper,"SHOP",Vector3.new(-38.980751037597656,9.299997329711914,-12.243943214416504))

local ceniza = makePage("CENIZATPS")
addTeleport(ceniza,"POLICE ROOM",Vector3.new(-120.62165069580078,9.299997329711914,-145.44944763183594))

local marrow = makePage("MARROWTPS")
addTeleport(marrow,"POLICE ROOM",Vector3.new(-163.23912048339844,11.299997329711914,-75.99507141113281))
addTeleport(marrow,"SHOP",Vector3.new(-37.236656188964844,11.299997329711914,-146.9718475341797))

local boreal = makePage("BOREALTPS")
addTeleport(boreal,"POLICE ROOM",Vector3.new(-376.7751770019531,13.299997329711914,54.974647521972656))
addTeleport(boreal,"GOLDROOM",Vector3.new(-197.0562744140625,13.299997329711914,261.0848083496094))
addTeleport(boreal,"SHOP",Vector3.new(-104.35272216796875,13.299997329711914,18.902679443359375))

local blackstone = makePage("BLACKSTONETPS")
addTeleport(blackstone,"POLICE ROOM",Vector3.new(-145.57505798339844,27.449995040893555,-56.96239471435547))
addTeleport(blackstone,"BUZZ GATE",Vector3.new(95.88257598876953,29.969995498657227,-136.9434814453125))
addTeleport(blackstone,"TRAIN",Vector3.new(53.23271942138672,41.676856994628906,-199.22665405273438))
addTeleport(blackstone,"SHOP",Vector3.new(-37.04109573364258,27.449995040893555,-118.5861053466797))

-- FOOTER
local footer = Instance.new("TextLabel")
footer.Size = UDim2.new(1,0,0,13)
footer.Position = UDim2.new(0,0,1,-13)
footer.BackgroundTransparency = 1
footer.Text = "made by: mrtestingman23"
footer.TextColor3 = Color3.fromRGB(130,130,130)
footer.Font = Enum.Font.Gotham
footer.TextSize = 8
footer.ZIndex = 8
footer.Parent = main

-- TAB COLORS
local function updateTabColors()
    for i,tab in ipairs(tabs) do
        tab.button.BackgroundColor3 =
            (i == currentTab) and Color3.fromRGB(75,15,20) or DARK

        tab.button.TextColor3 =
            (i == currentTab) and RED or WHITE
    end
end

pageLayout:GetPropertyChangedSignal("CurrentPage"):Connect(function()
    for i,tab in ipairs(tabs) do
        if tab.page == pageLayout.CurrentPage then
            currentTab = i
        end
    end
    updateTabColors()
end)

pageLayout:JumpTo(mainPage)
updateTabColors()

-- DRAG WINDOW
local draggingWindow = false
local dragStart
local startPos

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        draggingWindow = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if draggingWindow and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position-dragStart

        main.Position = UDim2.new(
            startPos.X.Scale,startPos.X.Offset+delta.X,
            startPos.Y.Scale,startPos.Y.Offset+delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        draggingWindow = false
    end
end)

-- RESPAWN
player.CharacterAdded:Connect(function()
    task.wait(0.5)
    updateCharacter()

    if flying then
        stopFly()
    end

    if speedEnabled and humanoid then
        humanoid.WalkSpeed = 50
    end
end)

print("ESCAPE GUI loaded successfully")
