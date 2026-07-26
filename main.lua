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
MainFrame.Size = UDim2.new(0, 260, 0, 340)
MainFrame.Position = UDim2.new(0.5, -130, 0.5, -170)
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
Scroll.Size = UDim2.new(1,-20,0,255)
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
Status.Text = "Beyond Hub • OP Prediction Active"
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
_G.KillAuraEnabled = false
_G.ScaffoldEnabled = false
_G.ActionDelay = 0.02
_G.AuraRange = 22

local LocalPlayer = Players.LocalPlayer
local MineEvent = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("BedWarsRemotes"):WaitForChild("Mine_AttemptHit")
local AttackEvent = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("CombatRemotes"):WaitForChild("Combat_RequestAttack")
local PlaceRemote = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("BedWarsRemotes"):WaitForChild("Build_Place")

local TeamBlockNames = { ["Block"] = true, ["Blue"] = true, ["Yellow"] = true, ["Red"] = true, ["Green"] = true }
local UnifiedOreNames = { ["GoldOreBrick"] = true, ["DiamondOreBrick"] = true, ["Generator"] = true }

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
    local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    local enemyRoot = enemyCharacter:FindFirstChild("HumanoidRootPart")
    
    if myRoot and enemyRoot then
        local oldCFrame = myRoot.CFrame
        myRoot.CFrame = CFrame.lookAt(myRoot.Position, Vector3.new(enemyRoot.Position.X, myRoot.Position.Y, enemyRoot.Position.Z))
        
        -- Multi-disparo triplo síncrono para garantir o registro total dos hits
        pcall(function()
            AttackEvent:FireServer(sword, enemyCharacter)
            AttackEvent:FireServer(sword, enemyCharacter)
            AttackEvent:FireServer(sword, enemyCharacter)
        end)
        
        myRoot.CFrame = oldCFrame
    end
end

local function getAllEnemiesInArea()
    local targets = {}
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local myPos = LocalPlayer.Character.HumanoidRootPart.Position
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Team ~= LocalPlayer.Team and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character:FindFirstChildOfClass("Humanoid") then
                if p.Character:FindFirstChildOfClass("Humanoid").Health > 0 then
                    local distance = (myPos - p.Character.HumanoidRootPart.Position).Magnitude
                    if distance <= _G.AuraRange then
                        table.insert(targets, p.Character)
                    end
                end
            end
        end
    end
    return targets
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
local KillAuraConnection = nil

local function updateKillAura()
    if not _G.KillAuraEnabled then
        if KillAuraConnection then KillAuraConnection:Disconnect() KillAuraConnection = nil end
        return
    end
    local enemies = getAllEnemiesInArea()
    for _, enemy in ipairs(enemies) do
        attackTarget(enemy)
    end
end

local function toggleKillAura(state)
    _G.KillAuraEnabled = state
    if state then
        if not KillAuraConnection then
            KillAuraConnection = RunService.Heartbeat:Connect(updateKillAura)
        end
    else
        if KillAuraConnection then KillAuraConnection:Disconnect() KillAuraConnection = nil end
    end
end

-- SCAFFOLD COM DUPLA PROJEÇÃO: Constrói 2 blocos à frente para evitar quedas
local function updateScaffold()
    if not _G.ScaffoldEnabled then 
        if ScaffoldConnection then ScaffoldConnection:Disconnect() ScaffoldConnection = nil end
        return 
    end
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
        local root = LocalPlayer.Character.HumanoidRootPart
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        local moveDir = hum.MoveDirection
        
        -- Loop de projeção: 1 e 2 blocos à frente sequencialmente no mesmo frame
        for i = 1, 2 do
            local forwardMultiplier = moveDir.Magnitude > 0 and (i * 3.0) or 0
            local targetPos = root.Position + (moveDir * forwardMultiplier) - Vector3.new(0, 3.8, 0)
            
            -- Ajuste especial para pular correndo
            if root.Velocity.Y > 1 then
                targetPos = root.Position + (moveDir * (i * 1.5)) - Vector3.new(0, 3.8, 0)
            end

            local gridPosition = Vector3.new(
                math.floor(targetPos.X + 0.5),
                math.floor(targetPos.Y + 0.5),
                math.floor(targetPos.Z + 0.5)
            )
            
            pcall(function()
                PlaceRemote:InvokeServer({ position = gridPosition })
            end)
        end
    end
end

local function toggleScaffold(state)
    _G.ScaffoldEnabled = state
    if state then
        if not ScaffoldConnection then
            ScaffoldConnection = RunService.Heartbeat:Connect(updateScaffold)
        end
    else
        if ScaffoldConnection then ScaffoldConnection:Disconnect() ScaffoldConnection = nil end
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

local function startUnifiedMining()
    task.spawn(function()
        while _G.AutoMineEnabled do
            local currentTargets = getNilOrWorkspaceTargets(UnifiedOreNames)
            for _, target in ipairs(currentTargets) do
                if not _G.AutoMineEnabled then break end
                if target:IsA("BasePart") and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                    if (LocalPlayer.Character.HumanoidRootPart.Position - target.Position).Magnitude <= 35 then
                        MineEvent:FireServer(target)
                        task.wait(_G.ActionDelay)
                    end
                else
                    MineEvent:FireServer(target)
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
    local newState = not _G.KillAuraEnabled
    L_Aura.Text = "Kill Aura: " .. (newState and "ON" or "OFF")
    L_Aura.TextColor3 = newState and Color3.fromRGB(255,255,255) or Color3.fromRGB(180,180,200)
    I_Aura.BackgroundColor3 = newState and Color3.fromRGB(0,200,100) or Color3.fromRGB(40,40,50)
    toggleKillAura(newState)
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

local T_Mine, L_Mine, I_Mine = CreateToggle("Auto Mine / Generator", 4)
T_Mine.MouseButton1Click:Connect(function()
    _G.AutoMineEnabled = not _G.AutoMineEnabled
    L_Mine.Text = "Auto Mine / Generator: " .. (_G.AutoMineEnabled and "ON" or "OFF")
    L_Mine.TextColor3 = _G.AutoMineEnabled and Color3.fromRGB(255,255,255) or Color3.fromRGB(180,180,200)
    I_Mine.BackgroundColor3 = _G.AutoMineEnabled and Color3.fromRGB(0,200,100) or Color3.fromRGB(40,40,50)
    if _G.AutoMineEnabled then startUnifiedMining() end
end)
