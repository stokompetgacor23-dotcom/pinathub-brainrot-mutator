repeat task.wait() until game:IsLoaded()

-- =======================================================
-- PINATHUB - BRAINROT MUTATOR
-- =======================================================

-- ============================================
-- SERVICES
-- ============================================
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local UIS = UserInputService

local player = LocalPlayer

-- ============================================
-- DATABASE MUTATION & BRAINROT
-- ============================================
local MutationList = {
    "Admin", "Ascended", "Blossom", "Corrupted", "Diamond", "Electric",
    "Flaming", "Frozen", "Glitched", "Golden", "Hacked", "Wormhole", "Jackpot"
}

local BrainrotList = {
    "Brr Brr Patapim", "Capuchino Assassino", "Chimpanzini Bananini", "Easter Bunny",
    "Fruli Frula", "Job Job Job Sahur", "Liliri Larila", "Mobito Moby", "Odin Din Dun",
    "Strawberry Elephant", "Well Well Whale", "Epic", "Rare",
    "1x1x1x1", "Banana Dancana", "Dragon Cannelloni", "Illuminato Triangolo",
    "King Carrot", "Meowl", "Nyannini Cattalini", "Saturno Saturnita",
    "Tirilikalika Tirilikalako", "Love Love Love Sahur", "Noo My Heart",
    "Pepe", "Skibidi Toilet", "Teddino Rosino", "Trollface"
}

local SelectedMutation = MutationList[1]
local SelectedBrainrot = BrainrotList[1]

-- ============================================
-- LOGO LAUNCHER
-- ============================================
local logoGui = Instance.new("ScreenGui")
logoGui.Name = "PinatHubLogo"
logoGui.ResetOnSpawn = false
logoGui.Parent = player:WaitForChild("PlayerGui", 5)

local logoButton = Instance.new("ImageButton")
logoButton.Name = "LogoButton"
logoButton.Size = UDim2.new(0, 60, 0, 60)
logoButton.Position = UDim2.new(0.5, -30, 0.5, -30)
logoButton.BackgroundTransparency = 1
logoButton.Image = "rbxassetid://118264723961739"
logoButton.ImageColor3 = Color3.fromRGB(180, 0, 255)
logoButton.ScaleType = Enum.ScaleType.Fit
logoButton.Parent = logoGui

local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(1, 0)
uiCorner.Parent = logoButton

-- Animasi hover
local hoverTween = TweenService:Create(logoButton, TweenInfo.new(0.2), {Size = UDim2.new(0, 70, 0, 70)})
local unhoverTween = TweenService:Create(logoButton, TweenInfo.new(0.2), {Size = UDim2.new(0, 60, 0, 60)})

logoButton.MouseEnter:Connect(function()
    hoverTween:Play()
end)

logoButton.MouseLeave:Connect(function()
    unhoverTween:Play()
end)

-- Drag system
local dragging = false
local dragInput, dragStart, startPos

logoButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = logoButton.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

logoButton.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UIS.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        local newPos = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        logoButton.Position = newPos
    end
end)

-- ============================================
-- WIND UI SETUP
-- ============================================
local WindUI = (function()
    local success, result = pcall(function()
        return loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua", true))()
    end)
    return success and result or nil
end)()

if not WindUI then 
    print("Failed to load WindUI Library")
    return 
end

local Window = WindUI:CreateWindow({
    Title = "PinatHub - Mutator",
    Author = "PinatHub",
    Folder = "pinathub",
    NewElements = true,
    OpenButton = {
        Enabled = false,
    },
    Topbar = { Height = 44, ButtonsType = "Default" }
})

Window:Tag({ Title = "Brainrot Mutator", Icon = "wand-sparkles", Color = Color3.fromHex("#BA00FF"), Border = true })

-- UI LANGSUNG SEMBUNYIN SAAT CREATE
pcall(function()
    Window:Minimize()
end)

-- BUKA/TUTUP PAKAI LOGO (LANGSUNG KEBUKA 1X KLIK)
local guiVisible = false
logoButton.MouseButton1Click:Connect(function()
    guiVisible = not guiVisible
    if guiVisible then
        Window:Open()
        logoButton.ImageColor3 = Color3.fromRGB(255, 100, 255)
        task.wait(0.1)
        logoButton.ImageColor3 = Color3.fromRGB(180, 0, 255)
    else
        Window:Minimize()
        logoButton.ImageColor3 = Color3.fromRGB(100, 0, 150)
        task.wait(0.1)
        logoButton.ImageColor3 = Color3.fromRGB(180, 0, 255)
    end
end)

-- ============================================
-- CREATE TABS
-- ============================================
local mutatorTab = Window:Tab({ Title = "Mutator", Icon = "wand-sparkles", IconColor = Color3.fromHex("#FF6B9D"), Border = true })
local communityTab = Window:Tab({ Title = "Community", Icon = "users", IconColor = Color3.fromHex("#9B59B6"), Border = true })
local infoTab = Window:Tab({ Title = "Info", Icon = "info", IconColor = Color3.fromHex("#30FF6A"), Border = true })

-- ============================================
-- MUTATOR TAB
-- ============================================
local mutationSection = mutatorTab:Section({ Title = "Mutation System" })

mutationSection:Dropdown({
    Title = "Select Brainrot",
    Values = BrainrotList,
    Value = SelectedBrainrot,
    Callback = function(val)
        SelectedBrainrot = val
    end
})

mutationSection:Dropdown({
    Title = "Select Mutation",
    Values = MutationList,
    Value = SelectedMutation,
    Callback = function(val)
        SelectedMutation = val
    end
})

mutationSection:Button({
    Title = "APPLY MUTATION",
    Callback = function()
        local remote = game:GetService("ReplicatedStorage"):FindFirstChild("ApplyMutationEvent")
        if not remote then
            remote = game:GetService("ReplicatedStorage"):FindFirstChild("MutationEvent")
        end
        if not remote then
            remote = game:GetService("ReplicatedStorage"):FindFirstChild("ApplyMutation")
        end
        
        if remote and player.Character then
            local target = player.Character:FindFirstChild(SelectedBrainrot)
            if not target then
                target = player.Backpack:FindFirstChild(SelectedBrainrot)
            end
            
            if target then
                pcall(function()
                    remote:FireServer(target, SelectedMutation)
                    Window:Notify("Success", string.format('%s → %s', SelectedBrainrot, SelectedMutation), 2)
                end)
            else
                Window:Notify("Error", "Brainrot not found!", 2)
            end
        else
            Window:Notify("Error", "Remote not found!", 2)
        end
    end
})

-- ============================================
-- COMMUNITY TAB
-- ============================================
local communitySection = communityTab:Section({ Title = "Join Us" })

communitySection:Button({
    Title = "Join WhatsApp Group",
    Callback = function()
        if setclipboard then
            setclipboard("https://chat.whatsapp.com/I8hG44FLgrRAwQcS3lvEft")
            Window:Notify("Success", "WhatsApp link copied!", 2)
        end
    end
})

communitySection:Button({
    Title = "Join Discord Server",
    Callback = function()
        if setclipboard then
            setclipboard("https://discord.gg/XcCN9VnzTA")
            Window:Notify("Success", "Discord link copied!", 2)
        end
    end
})

-- ============================================
-- INFO TAB
-- ============================================
local infoSection = infoTab:Section({ Title = "About" })

infoSection:Paragraph({
    Title = "PinatHub - Brainrot Mutator",
    Desc = "Version -"
})

infoSection:Paragraph({
    Title = "How to Use",
    Desc = "1. Select Brainrot\n2. Select Mutation\n3. Click APPLY MUTATION"
})

infoSection:Paragraph({
    Title = "Mutations Available",
    Desc = table.concat(MutationList, " • ")
})

infoSection:Paragraph({
    Title = "Brainrots Available",
    Desc = "Total: " .. #BrainrotList .. " brainrots"
})

-- ============================================
-- INITIALIZATION
-- ============================================
print("PinatHub Loaded")
