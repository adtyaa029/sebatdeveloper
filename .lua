-- Noctis-like GUI (template)
-- Reference image (uploaded): /mnt/data/34c2455c-03fe-42ad-9e74-bbea5f0eaa0d.png

-- ====== Utility & safe parent for executors ======
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

local function safeParent(gui)
    -- Try common executor helpers, fallback to CoreGui
    if type(gethui) == "function" then
        pcall(function() gui.Parent = gethui() end)
        if gui.Parent ~= nil then return end
    end
    if syn and syn.protect_gui then
        pcall(function() syn.protect_gui(gui) end)
    end
    gui.Parent = CoreGui
end

-- ====== Create main ScreenGui ======
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NoctisLikeGUI"
ScreenGui.ResetOnSpawn = false
safeParent(ScreenGui)

-- ====== Basic UI style helper ======
local function Round(frame, radius)
    local u = Instance.new("UICorner")
    u.CornerRadius = UDim.new(0, radius or 8)
    u.Parent = frame
end
local function MakeText(label, props)
    for k,v in pairs(props) do label[k] = v end
end

-- ====== Main container ======
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.AnchorPoint = Vector2.new(0.5,0.5)
MainFrame.Position = UDim2.new(0.5,0.5)
MainFrame.Size = UDim2.new(0.7,0,0.75,0)
MainFrame.BackgroundColor3 = Color3.fromRGB(20,20,23)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui
Round(MainFrame, 12)

-- Top bar (title + close/minimize)
local TopBar = Instance.new("Frame", MainFrame)
TopBar.Name = "TopBar"
TopBar.Size = UDim2.new(1,0,0,36)
TopBar.Position = UDim2.new(0,0,0,0)
TopBar.BackgroundTransparency = 1

local Title = Instance.new("TextLabel", TopBar)
Title.Size = UDim2.new(0.6,0,1,0)
Title.Position = UDim2.new(0,12,0,0)
MakeText(Title, {
    Text = "NoctisLike • Premium",
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Center,
    Font = Enum.Font.GothamBold,
    TextSize = 18,
    BackgroundTransparency = 1,
    TextColor3 = Color3.fromRGB(235,235,235)
})

local CloseBtn = Instance.new("TextButton", TopBar)
CloseBtn.Name = "CloseBtn"
CloseBtn.AnchorPoint = Vector2.new(1,0.5)
CloseBtn.Position = UDim2.new(1,-12,0.5,0)
CloseBtn.Size = UDim2.new(0,60,0,24)
MakeText(CloseBtn, {
    Text = "Close",
    Font = Enum.Font.Gotham,
    TextSize = 14,
    BackgroundTransparency = 0,
    BackgroundColor3 = Color3.fromRGB(40,40,46),
    TextColor3 = Color3.fromRGB(220,220,220)
})
Round(CloseBtn, 6)

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Left sidebar
local Sidebar = Instance.new("Frame", MainFrame)
Sidebar.Name = "Sidebar"
Sidebar.Size = UDim2.new(0,200,1,-36)
Sidebar.Position = UDim2.new(0,0,0,36)
Sidebar.BackgroundColor3 = Color3.fromRGB(14,14,15)
Sidebar.BorderSizePixel = 0
Round(Sidebar, 10)

local SidebarList = Instance.new("UIListLayout", Sidebar)
SidebarList.Padding = UDim.new(0,8)
SidebarList.HorizontalAlignment = Enum.HorizontalAlignment.Center
SidebarList.VerticalAlignment = Enum.VerticalAlignment.Top
SidebarList.SortOrder = Enum.SortOrder.LayoutOrder
SidebarList.Padding = UDim.new(0,10)

local header = Instance.new("TextLabel", Sidebar)
header.Size = UDim2.new(1,-20,0,40)
header.Position = UDim2.new(0,10,0,10)
MakeText(header, {
    Text = "NoctisLike",
    Font = Enum.Font.GothamSemibold,
    TextSize = 16,
    BackgroundTransparency = 1,
    TextColor3 = Color3.fromRGB(220,220,220),
    TextXAlignment = Enum.TextXAlignment.Left
})

-- Tab creation helper
local tabs = {}
local function createTabButton(name, order)
    local btn = Instance.new("TextButton", Sidebar)
    btn.Size = UDim2.new(1,-20,0,36)
    btn.Position = UDim2.new(0,10,0, (order-1)*44 + 60)
    btn.BackgroundColor3 = Color3.fromRGB(24,24,28)
    btn.BorderSizePixel = 0
    btn.AutoButtonColor = true
    btn.Name = name.."Btn"
    MakeText(btn, {
        Text = name,
        Font = Enum.Font.Gotham,
        TextSize = 14,
        TextColor3 = Color3.fromRGB(200,200,200)
    })
    Round(btn, 8)
    return btn
end

local tabNames = {"Home","Main","Backpack","Automation","Shop","Teleport","Misc","Setting"}
local tabButtons = {}
for i,name in ipairs(tabNames) do
    tabButtons[name] = createTabButton(name, i)
end

-- Right content area
local Content = Instance.new("Frame", MainFrame)
Content.Name = "Content"
Content.Position = UDim2.new(0,200,0,36)
Content.Size = UDim2.new(1,-200,1,-36)
Content.BackgroundColor3 = Color3.fromRGB(15,15,17)
Content.BorderSizePixel = 0
Round(Content, 10)

local ContentTitle = Instance.new("TextLabel", Content)
ContentTitle.Size = UDim2.new(1, -24, 0, 36)
ContentTitle.Position = UDim2.new(0,12,0,12)
MakeText(ContentTitle, {
    Text = "Home",
    Font = Enum.Font.GothamBold,
    TextSize = 18,
    TextColor3 = Color3.fromRGB(240,240,240),
    BackgroundTransparency = 1,
    TextXAlignment = Enum.TextXAlignment.Left
})

local ContentBody = Instance.new("ScrollingFrame", Content)
ContentBody.Size = UDim2.new(1, -24, 1, -60)
ContentBody.Position = UDim2.new(0,12,0,52)
ContentBody.BackgroundTransparency = 1
ContentBody.BorderSizePixel = 0
ContentBody.CanvasSize = UDim2.new(0,0,0,0)
local bodyList = Instance.new("UIListLayout", ContentBody)
bodyList.SortOrder = Enum.SortOrder.LayoutOrder
bodyList.Padding = UDim.new(0,8)

-- Function to set content (clears previous widgets)
local function clearContent()
    for i,v in ipairs(ContentBody:GetChildren()) do
        if v:IsA("Frame") or v:IsA("TextLabel") or v:IsA("TextButton") then
            v:Destroy()
        end
    end
    ContentBody.CanvasSize = UDim2.new(0,0,0,0)
end

local function updateCanvas()
    wait()
    ContentBody.CanvasSize = UDim2.new(0,0,0,bodyList.AbsoluteContentSize.Y + 12)
end

-- Example content creators
local function makeInfoBlock(title, desc)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1,0,0,80)
    frame.BackgroundColor3 = Color3.fromRGB(24,24,28)
    frame.BorderSizePixel = 0
    Round(frame, 8)

    local t = Instance.new("TextLabel", frame)
    t.Size = UDim2.new(1,-16,0,28)
    t.Position = UDim2.new(0,8,0,6)
    MakeText(t, {
        Text = title, Font = Enum.Font.GothamSemibold, TextSize = 15, BackgroundTransparency = 1,
        TextColor3 = Color3.fromRGB(235,235,235), TextXAlignment = Enum.TextXAlignment.Left
    })

    local d = Instance.new("TextLabel", frame)
    d.Size = UDim2.new(1,-16,0,40)
    d.Position = UDim2.new(0,8,0,32)
    MakeText(d, {
        Text = desc, Font = Enum.Font.Gotham, TextSize = 13, BackgroundTransparency = 1,
        TextColor3 = Color3.fromRGB(180,180,180), TextXAlignment = Enum.TextXAlignment.Left
    })

    return frame
end

-- Fill Home content
local function showHome()
    clearContent()
    ContentTitle.Text = "Home"
    local c1 = makeInfoBlock("Information", "Welcome to NoctisLike GUI.\nThis is a template — edit functions to match your game (Fish It).")
    c1.Parent = ContentBody

    local c2 = makeInfoBlock("Changelog", "- Template v1.0\n- Sidebar navigation\n- Placeholder actions")
    c2.Parent = ContentBody

    updateCanvas()
end

-- Fill Main content
local function showMain()
    clearContent()
    ContentTitle.Text = "Main"

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1,0,0,120)
    frame.BackgroundTransparency = 1
    frame.Parent = ContentBody

    local speedBtn = Instance.new("TextButton", frame)
    speedBtn.Position = UDim2.new(0,0,0,0)
    speedBtn.Size = UDim2.new(0,200,0,36)
    MakeText(speedBtn, {Text="Example: Set WalkSpeed", Font=Enum.Font.Gotham, TextSize=14, BackgroundColor3=Color3.fromRGB(28,28,32), TextColor3=Color3.fromRGB(235,235,235)})
    Round(speedBtn, 8)

    speedBtn.MouseButton1Click:Connect(function()
        pcall(function()
            if LocalPlayer and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                LocalPlayer.Character.Humanoid.WalkSpeed = 200
            end
        end)
    end)

    local resetBtn = Instance.new("TextButton", frame)
    resetBtn.Position = UDim2.new(0,210,0,0)
    resetBtn.Size = UDim2.new(0,120,0,36)
    MakeText(resetBtn, {Text="Reset", Font=Enum.Font.Gotham, TextSize=14, BackgroundColor3=Color3.fromRGB(28,28,32), TextColor3=Color3.fromRGB(235,235,235)})
    Round(resetBtn, 8)
    resetBtn.MouseButton1Click:Connect(function()
        pcall(function()
            if LocalPlayer and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                LocalPlayer.Character.Humanoid.WalkSpeed = 16
            end
        end)
    end)

    updateCanvas()
end

-- Fill Automation content (example toggles)
local automationLoop = false
local automationThread
local function showAutomation()
    clearContent()
    ContentTitle.Text = "Automation"

    local autoBtn = Instance.new("TextButton", ContentBody)
    autoBtn.Size = UDim2.new(0,160,0,36)
    autoBtn.Text = "Toggle Auto Example"
    autoBtn.Font = Enum.Font.Gotham
    autoBtn.TextSize = 14
    autoBtn.BackgroundColor3 = Color3.fromRGB(28,28,32)
    Round(autoBtn, 8)

    autoBtn.MouseButton1Click:Connect(function()
        automationLoop = not automationLoop
        autoBtn.Text = automationLoop and "Auto: ON" or "Auto: OFF"
        if automationLoop then
            automationThread = coroutine.create(function()
                while automationLoop do
                    -- Contoh aksi otomatis (gantikan dengan aksi Fish It)
                    pcall(function()
                        -- misal: fire server event atau klik tombol
                    end)
                    wait(1)
                end
            end)
            coroutine.resume(automationThread)
        end
    end)

    updateCanvas()
end

-- Fill Shop content (placeholder buttons)
local function showShop()
    clearContent()
    ContentTitle.Text = "Shop"
    local b = makeInfoBlock("Shop", "This area is for shop purchases. Replace with actual remote calls.")
    b.Parent = ContentBody
    updateCanvas()
end

-- Teleport example
local function showTeleport()
    clearContent()
    ContentTitle.Text = "Teleport"

    local tp1 = Instance.new("TextButton", ContentBody)
    tp1.Size = UDim2.new(0,180,0,36)
    tp1.Text = "Teleport to Spawn"
    tp1.Font = Enum.Font.Gotham
    tp1.TextSize = 14
    tp1.BackgroundColor3 = Color3.fromRGB(28,28,32)
    Round(tp1, 8)
    tp1.MouseButton1Click:Connect(function()
        pcall(function()
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(0,10,0)
            end
        end)
    end)

    updateCanvas()
end

local function showBackpack()
    clearContent()
    ContentTitle.Text = "Backpack"
    local b = makeInfoBlock("Backpack", "Placeholder for inventory actions.")
    b.Parent = ContentBody
    updateCanvas()
end

local function showMisc()
    clearContent()
    ContentTitle.Text = "Misc"
    local b = makeInfoBlock("Misc", "Misc utilities.")
    b.Parent = ContentBody
    updateCanvas()
end

local function showSetting()
    clearContent()
    ContentTitle.Text = "Setting"
    local b = makeInfoBlock("Settings", "Theme and preferences.")
    b.Parent = ContentBody
    updateCanvas()
end

-- Connect tab buttons
tabButtons["Home"].MouseButton1Click:Connect(showHome)
tabButtons["Main"].MouseButton1Click:Connect(showMain)
tabButtons["Automation"].MouseButton1Click:Connect(showAutomation)
tabButtons["Shop"].MouseButton1Click:Connect(showShop)
tabButtons["Teleport"].MouseButton1Click:Connect(showTeleport)
tabButtons["Backpack"].MouseButton1Click:Connect(showBackpack)
tabButtons["Misc"].MouseButton1Click:Connect(showMisc)
tabButtons["Setting"].MouseButton1Click:Connect(showSetting)

-- Start with Home
pcall(showHome)

-- Dragging (drag main frame by top)
local dragging, dragInput, dragStart, startPos
TopBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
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
RunService.Heartbeat:Connect(function()
    if dragging and dragInput then
        local delta = dragInput.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
