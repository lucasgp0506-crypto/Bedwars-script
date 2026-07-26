local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- REMOVE UI DUPLICADA
if player:WaitForChild("PlayerGui"):FindFirstChild("BeyondHubUI") then
    player.PlayerGui.BeyondHubUI:Destroy()
end

-- SCREEN GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BeyondHubUI"
ScreenGui.Parent = player.PlayerGui
ScreenGui.ResetOnSpawn = false

-- MAIN FRAME
local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.Size = UDim2.new(0, 260, 0, 380)
MainFrame.Position = UDim2.new(0.5, -130, 0.5, -190)
MainFrame.BackgroundColor3 = Color3.fromRGB(15,15,20)
MainFrame.Active = true
MainFrame.Draggable = true

Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0,12)

-- TITLE
local Title = Instance.new("TextLabel")
Title.Parent = MainFrame
Title.Size = UDim2.new(1,-80,0,35)
Title.Position = UDim2.new(0,10,0,5)
Title.BackgroundTransparency = 1
Title.Text = "BEYOND HUB 🌌"
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.TextXAlignment = Enum.TextXAlignment.Left

-- CLOSE (X)
local Close = Instance.new("TextButton")
Close.Parent = MainFrame
Close.Size = UDim2.new(0,25,0,22)
Close.Position = UDim2.new(1,-30,0,8)
Close.Text = "X"
Close.BackgroundColor3 = Color3.fromRGB(200,60,60)
Close.TextColor3 = Color3.fromRGB(255,255,255)
Close.Font = Enum.Font.GothamBold
Close.TextSize = 12
Instance.new("UICorner", Close).CornerRadius = UDim.new(0,6)

Close.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- MINIMIZE (-)
local Min = Instance.new("TextButton")
Min.Parent = MainFrame
Min.Size = UDim2.new(0,25,0,22)
Min.Position = UDim2.new(1,-60,0,8)
Min.Text = "-"
Min.BackgroundColor3 = Color3.fromRGB(80,80,90)
Min.TextColor3 = Color3.fromRGB(255,255,255)
Min.Font = Enum.Font.GothamBold
Min.TextSize = 16
Instance.new("UICorner", Min).CornerRadius = UDim.new(0,6)

-- SCROLL
local Scroll = Instance.new("ScrollingFrame")
Scroll.Parent = MainFrame
Scroll.Position = UDim2.new(0,10,0,45)
Scroll.Size = UDim2.new(1,-20,0,295)
Scroll.BackgroundTransparency = 1
Scroll.ScrollBarThickness = 2

local Layout = Instance.new("UIListLayout")
Layout.Parent = Scroll
Layout.Padding = UDim.new(0,6)

-- STATUS
local Status = Instance.new("TextLabel")
Status.Parent = MainFrame
Status.Size = UDim2.new(1,-20,0,20)
Status.Position = UDim2.new(0,10,1,-20)
Status.BackgroundTransparency = 1
Status.Text = "Beyond Hub • Ready"
Status.TextColor3 = Color3.fromRGB(120,120,140)
Status.Font = Enum.Font.Gotham
Status.TextSize = 9
Status.TextXAlignment = Enum.TextXAlignment.Left

-- MINIMIZE LOGIC
local minimized = false
local fullSize = MainFrame.Size

Min.MouseButton1Click:Connect(function()
    minimized = not minimized
    Scroll.Visible = not minimized
    Status.Visible = not minimized
    if minimized then
        MainFrame.Size = UDim2.new(0,260,0,50)
    else
        MainFrame.Size = fullSize
    end
end)

local function CreateToggle(name, order)
    local Frame = Instance.new("TextButton")
    Frame.Parent = Scroll
    Frame.Size = UDim2.new(1,0,0,40)
    Frame.BackgroundColor3 = Color3.fromRGB(22,22,30)
    Frame.LayoutOrder = order
    Frame.Text = ""
    Frame.AutoButtonColor = false
    Instance.new("UICorner", Frame).CornerRadius = UDim.new(0,6)

    local Label = Instance.new("TextLabel")
    Label.Parent = Frame
    Label.BackgroundTransparency = 1
    Label.Size = UDim2.new(1,-50,1,0)
    Label.Position = UDim2.new(0,12,0,0)
    Label.Text = name .. ": OFF"
    Label.TextColor3 = Color3.fromRGB(180,180,200)
    Label.Font = Enum.Font.GothamSemibold
    Label.TextSize = 11
    Label.TextXAlignment = Enum.TextXAlignment.Left

    local Indicator = Instance.new("Frame")
    Indicator.Parent = Frame
    Indicator.Size = UDim2.new(0,18,0,18)
    Indicator.Position = UDim2.new(1,-30,0.5,-9)
    Indicator.BackgroundColor3 = Color3.fromRGB(40,40,50)
    Instance.new("UICorner", Indicator).CornerRadius = UDim.new(0,4)

    return Frame, Label, Indicator
end
local _G = getgenv and getgenv() or _G
_G.AutoBreakEnabled = false
_G.AutoMineEnabled = false
_G.AutoGeneratorEnabled = false
_G.KillAuraEnabled = false
_G.ScaffoldEnabled = false
_G.ActionDelay = 0.03

local LocalPlayer = Players.LocalPlayer
local MineEvent = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("BedWarsRemotes"):WaitForChild("Mine_AttemptHit")
local AttackEvent = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("CombatRemotes"):WaitForChild("Combat_RequestAttack")
local PlaceRemote = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("BedWarsRemotes"):WaitForChild("Build_Place")

local TeamBlockNames = { ["Block"] = true, ["Blue"] = true, ["Yellow"] = true, ["Red"] = true, ["Green"] = true }
local OreNames = { ["GoldOreBrick"] = true, ["DiamondOreBrick"] = true }

local function getCurrentSwordName()
    local targetTool = nil
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Tool") then
        local tool = LocalPlayer.Character:FindFirstChildOfClass("Tool")
        if tool.Name:find("Sword") or tool.Name:find("Blade") or tool.Name:find("Dao") then targetTool = tool.Name end
    end
    if not targetTool and LocalPlayer:FindFirstChild("Backpack") then
        for _, tool in ipairs(LocalPlayer.Backpack:GetChildren()) do
            if tool.Name:find("Sword") or tool.Name:find("Blade") or tool.Name:find("Dao") then
                targetTool = tool.Name
                break
            end
        end
    end
    if targetTool then
        local material = targetTool:match("%[(.-)%]")
        if material then return material .. " Sword" end
        return targetTool
    end
    return "Wooden Sword"
end

local function attackTarget(enemyCharacter)
    local sword = getCurrentSwordName()
    if LocalPlayer:FindFirstChild("Backpack") and LocalPlayer.Backpack:FindFirstChildOfClass("Tool") then
        local tool = LocalPlayer.Backpack:FindFirstChildOfClass("Tool")
        if tool.Name:find("Sword") then tool.Parent = LocalPlayer.Character end
    end
    pcall(function()
        AttackEvent:FireServer(sword, enemyCharacter)
    end)
end

local function getClosestEnemy()
    local closestEnemy = nil
    local shortestDistance = 18
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local myPos = LocalPlayer.Character.HumanoidRootPart.Position
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Team ~= LocalPlayer.Team and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character:FindFirstChildOfClass("Humanoid") then
                if p.Character:FindFirstChildOfClass("Humanoid").Health > 0 then
                    local distance = (myPos - p.Character.HumanoidRootPart.Position).Magnitude
                    if distance < shortestDistance then
                        shortestDistance = distance
                        closestEnemy = p.Character
                    end
                end
            end
        end
    end
    return closestEnemy
end

local function getNilOrWorkspaceTargets(nameTable)
    local targets = {}
    if getnilinstances then
        for _, obj in ipairs(getnilinstances()) do
            if nameTable[obj.Name] then table.insert(targets, obj) end
        end
    end
    for _, obj in ipairs(workspace:GetDescendants()) do
        if nameTable[obj.Name] then table.insert(targets, obj) end
    end
    return targets
end
local RunService = game:GetService("RunService")
local ScaffoldConnection = nil

local function startKillAura()
    task.spawn(function()
        while _G.KillAuraEnabled do
            local enemy = getClosestEnemy()
            if enemy then attackTarget(enemy) end
            task.wait(0.03)
        end
    end)
end

local function updateScaffold()
    if not _G.ScaffoldEnabled then 
        if ScaffoldConnection then 
            ScaffoldConnection:Disconnect() 
            ScaffoldConnection = nil 
        end
        return 
    end

    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local root = LocalPlayer.Character.HumanoidRootPart
        local rawPos = root.Position + (root.Velocity * 0.12) - Vector3.new(0, 3.5, 0)
        local gridPosition = Vector3.new(
            math.floor(rawPos.X + 0.5),
            math.floor(rawPos.Y + 0.5),
            math.floor(rawPos.Z + 0.5)
        )
        
        pcall(function()
            PlaceRemote:InvokeServer({ position = gridPosition })
        end)
    end
end

local function toggleScaffold(state)
    _G.ScaffoldEnabled = state
    if state then
        if not ScaffoldConnection then
            ScaffoldConnection = RunService.Heartbeat:Connect(updateScaffold)
        end
    else
        if ScaffoldConnection then
            ScaffoldConnection:Disconnect()
            ScaffoldConnection = nil
        end
    end
end

local function startPhysicalBreak()
    task.spawn(function()
        while _G.AutoBreakEnabled do
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                local playerPos = LocalPlayer.Character.HumanoidRootPart.Position
                local teamsFolder = workspace:FindFirstChild("ActiveMap") and workspace.ActiveMap:FindFirstChild("Teams")
                if teamsFolder then
                    for _, team in ipairs(teamsFolder:GetChildren()) do
                        for _, block in ipairs(team:GetChildren()) do
                            if block:IsA("BasePart") and (TeamBlockNames[block.Name] or TeamBlockNames[team.Name]) then
                                if (playerPos - block.Position).Magnitude <= 28 then
                                    if not _G.AutoBreakEnabled then break end
                                    MineEvent:FireServer(block)
                                    task.wait(_G.ActionDelay)
                                end
                            end
                        end
                    end
                end
            end
            task.wait(0.1)
        end
    end)
end

local function startOreMining()
    task.spawn(function()
        while _G.AutoMineEnabled do
            local currentOres = getNilOrWorkspaceTargets(OreNames)
            for _, ore in ipairs(currentOres) do
                if not _G.AutoMineEnabled then break end
                if ore:IsA("BasePart") and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                    if (LocalPlayer.Character.HumanoidRootPart.Position - ore.Position).Magnitude <= 35 then
                        MineEvent:FireServer(ore)
                        task.wait(_G.ActionDelay)
                    end
                else
                    MineEvent:FireServer(ore)
                    task.wait(_G.ActionDelay)
                end
            end
            task.wait(0.2)
        end
    end)
end

local function startGeneratorMining()
    task.spawn(function()
        while _G.AutoGeneratorEnabled do
            local currentGenerators = getNilOrWorkspaceTargets({["Generator"] = true})
            for _, gen in ipairs(currentGenerators) do
                if not _G.AutoGeneratorEnabled then break end
                if gen:IsA("BasePart") and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                    if (LocalPlayer.Character.HumanoidRootPart.Position - gen.Position).Magnitude <= 35 then
                        MineEvent:FireServer(gen)
                        task.wait(_G.ActionDelay)
                    end
                else
                    MineEvent:FireServer(gen)
                    task.wait(_G.ActionDelay)
                end
            end
            task.wait(0.2)
        end
    end)
end

-- CONEXÕES DOS TOGGLES
local T_Aura, L_Aura, I_Aura = CreateToggle("Kill Aura", 1)
T_Aura.MouseButton1Click:Connect(function()
    _G.KillAuraEnabled = not _G.KillAuraEnabled
    L_Aura.Text = "Kill Aura: " .. (_G.KillAuraEnabled and "ON" or "OFF")
    L_Aura.TextColor3 = _G.KillAuraEnabled and Color3.fromRGB(255,255,255) or Color3.fromRGB(180,180,200)
    I_Aura.BackgroundColor3 = _G.KillAuraEnabled and Color3.fromRGB(0,200,100) or Color3.fromRGB(40,40,50)
    if _G.KillAuraEnabled then startKillAura() end
end)

local T_Scaf, L_Scaf, I_Scaf = CreateToggle("Scaffold (Auto Bridge)", 2)
T_Scaf.MouseButton1Click:Connect(function()
    local newState = not _G.ScaffoldEnabled
    L_Scaf.Text = "Scaffold (Auto Bridge): " .. (newState and "ON" or "OFF")
    L_Scaf.TextColor3 = newState and Color3.fromRGB(255,255,255) or Color3.fromRGB(180,180,200)
    I_Scaf.BackgroundColor3 = newState and Color3.fromRGB(0,200,100) or Color3.fromRGB(40,40,50)
    toggleScaffold(newState)
end)

local T_Break, L_Break, I_Break = CreateToggle("Auto Break", 3)
T_Break.MouseButton1Click:Connect(function()
    _G.AutoBreakEnabled = not _G.AutoBreakEnabled
    L_Break.Text = "Auto Break: " .. (_G.AutoBreakEnabled and "ON" or "OFF")
    L_Break.TextColor3 = _G.AutoBreakEnabled and Color3.fromRGB(255,255,255) or Color3.fromRGB(180,180,200)
    I_Break.BackgroundColor3 = _G.AutoBreakEnabled and Color3.fromRGB(0,200,100) or Color3.fromRGB(40,40,50)
    if _G.AutoBreakEnabled then startPhysicalBreak() end
end)

local T_Mine, L_Mine, I_Mine = CreateToggle("Auto Mine Ores", 4)
T_Mine.MouseButton1Click:Connect(function()
    _G.AutoMineEnabled = not _G.AutoMineEnabled
    L_Mine.Text = "Auto Mine Ores: " .. (_G.AutoMineEnabled and "ON" or "OFF")
    L_Mine.TextColor3 = _G.AutoMineEnabled and Color3.fromRGB(255,255,255) or Color3.fromRGB(180,180,200)
    I_Mine.BackgroundColor3 = _G.AutoMineEnabled and Color3.fromRGB(0,200,100) or Color3.fromRGB(40,40,50)
    if _G.AutoMineEnabled then startOreMining() end
end)

local T_Gen, L_Gen, I_Gen = CreateToggle("Auto Generator", 5)
T_Gen.MouseButton1Click:Connect(function()
    _G.AutoGeneratorEnabled = not _G.AutoGeneratorEnabled
    L_Gen.Text = "Auto Generator: " .. (_G.AutoGeneratorEnabled and "ON" or "OFF")
    L_Gen.TextColor3 = _G.AutoGeneratorEnabled and Color3.fromRGB(255,255,255) or Color3.fromRGB(180,180,200)
    I_Gen.BackgroundColor3 = _G.AutoGeneratorEnabled and Color3.fromRGB(0,200,100) or Color3.fromRGB(40,40,50)
    if _G.AutoGeneratorEnabled then startGeneratorMining() end
end)
