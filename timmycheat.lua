local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Window = Rayfield:CreateWindow({
   Name = "Timmy Cheat!",
   Icon = 0, -- Icon in Topbar. Can use Lucide Icons (string) or Roblox Image (number). 0 to use no icon (default).
   LoadingTitle = "xware cheat made by | zaso |",
   LoadingSubtitle = "by zaso",
   Theme = "Default", -- Check https://docs.sirius.menu/rayfield/configuration/themes

   DisableRayfieldPrompts = false,
   DisableBuildWarnings = false, -- Prevents Rayfield from warning when the script has a version mismatch with the interface

   ConfigurationSaving = {
      Enabled = true,
      FolderName = nil, -- Create a custom folder for your hub/game
      FileName = "timmy cheat"
   },

   Discord = {
      Enabled = false, -- Prompt the user to join your Discord server if their executor supports it
      Invite = "noinvitelink", -- The Discord invite code, do not include discord.gg/. E.g. discord.gg/ ABCD would be ABCD
      RememberJoins = true -- Set this to false to make them join the discord every time they load it up
   },

   KeySystem = true, -- Set this to true to use our key system
   KeySettings = {
      Title = "Timmy's Cheat Key System",
      Subtitle = "Key System",
      Note = "key is timmylikesballs" -- Use this to tell the user how to get a key
      FileName = "TIMKEY", -- It is recommended to use something unique as other scripts using Rayfield may overwrite your key file
      SaveKey = false, -- The user's key will be saved, but if you change the key, they will be unable to use your script
      GrabKeyFromSite = false, -- If this is true, set Key below to the RAW site you would like Rayfield to get the key from
      Key = {"timmylikesballs","beta"} -- List of keys that will be accepted by the system, can be RAW file links (pastebin, github etc) or simple strings ("hello","key22")
   }
})

local MainTab = Window:CreateTab("Main", nil) -- Title, Image
local Section = MainTab:CreateSection("Main")


local Button = MainTab:CreateButton({
    Name = "Enable ESP",
    Callback = function()
        local player = game:GetService("Players").LocalPlayer
        local camera = game:GetService("Workspace").CurrentCamera
        local espBoxes = {} -- Store ESP boxes for each player
        local connections = {} -- Store connections to disable later
        local ESPEnabled = false -- Flag to track if ESP is enabled or disabled

        -- Function to create a new box for ESP
        local function NewQuad(thickness, color)
            local quad = Drawing.new("Quad")
            quad.Visible = false
            quad.PointA = Vector2.new(0, 0)
            quad.PointB = Vector2.new(0, 0)
            quad.PointC = Vector2.new(0, 0)
            quad.PointD = Vector2.new(0, 0)
            quad.Color = color
            quad.Filled = false
            quad.Thickness = thickness
            quad.Transparency = 1
            return quad
        end

        -- Function to update ESP box for a specific player
        local function UpdateESP(plr)
            local box = NewQuad(2, Color3.fromRGB(255, 0, 0)) -- Change color as needed
            espBoxes[plr.Name] = box

            local connection
            connection = game:GetService("RunService").RenderStepped:Connect(function()
                if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                    local HumPos, OnScreen = camera:WorldToViewportPoint(plr.Character.HumanoidRootPart.Position)
                    if OnScreen then
                        local head = camera:WorldToViewportPoint(plr.Character.Head.Position)
                        local DistanceY = math.clamp((Vector2.new(head.X, head.Y) - Vector2.new(HumPos.X, HumPos.Y)).magnitude, 2, math.huge)

                        -- Update box coordinates
                        box.PointA = Vector2.new(HumPos.X + DistanceY, HumPos.Y - DistanceY * 2)
                        box.PointB = Vector2.new(HumPos.X - DistanceY, HumPos.Y - DistanceY * 2)
                        box.PointC = Vector2.new(HumPos.X - DistanceY, HumPos.Y + DistanceY * 2)
                        box.PointD = Vector2.new(HumPos.X + DistanceY, HumPos.Y + DistanceY * 2)

                        box.Visible = true -- Make the box visible
                    else
                        box.Visible = false -- Hide the box if the player is not on screen
                    end
                else
                    box.Visible = false -- Hide the box if the player is dead or has no humanoid
                end
            end)

            -- Store the connection so it can be disconnected later
            table.insert(connections, connection)
        end

        -- Toggle ESP on and off
        ESPEnabled = not ESPEnabled

        if ESPEnabled then
            -- Enable ESP: Create new boxes for each player
            for _, plr in pairs(game:GetService("Players"):GetPlayers()) do
                if plr.Name ~= player.Name then
                    coroutine.wrap(UpdateESP)(plr)
                end
            end

            -- Listen for new players joining and create ESP for them
            game.Players.PlayerAdded:Connect(function(newPlr)
                if newPlr.Name ~= player.Name then
                    coroutine.wrap(UpdateESP)(newPlr)
                end
            end)

        else
            -- Disable ESP: Disconnect all connections and hide all ESP boxes
            for _, conn in pairs(connections) do
                conn:Disconnect()
            end
            connections = {} -- Clear the connections table

            -- Hide all ESP boxes
            for _, box in pairs(espBoxes) do
                box.Visible = false
            end
            espBoxes = {} -- Clear the boxes
        end
    end,
})

local TeleportTab = Window:CreateTab("Teleport", nil) -- Title, Image
local Section = TeleportTab:CreateSection("Teleport")


local teleportEnabled = false
local player = game.Players.LocalPlayer
local mouse = player:GetMouse()

local Button = TeleportTab:CreateButton({
    Name = "Toggle Tap Teleport",
    Callback = function()
        teleportEnabled = not teleportEnabled
    end,
})

mouse.Button1Down:Connect(function()
    if teleportEnabled then
        if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            player.Character.HumanoidRootPart.CFrame = CFrame.new(mouse.Hit.p + Vector3.new(0, 3, 0))
        end
    end
end)


local Slider = MainTab:CreateSlider({
   Name = "Walkspeed",
   Range = {0, 300},
   Increment = 1,
   Suffix = "speed",
   CurrentValue = 16,
   Flag = "Slider1", -- A flag is the identifier for the configuration file, make sure every element has a different flag if you're using configuration saving to ensure no overlaps
   Callback = function(Value)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = (Value)
   end,
})

local lowGravity = false
local normalGravity = 196.2
local modifiedGravity = 50

local Button = MainTab:CreateButton({
    Name = "Toggle Low Gravity",
    Callback = function()
        lowGravity = not lowGravity
        game.Workspace.Gravity = lowGravity and modifiedGravity or normalGravity
    end,
})
local invisible = false

local Button = MainTab:CreateButton({
    Name = "Toggle Invisibility",
    Callback = function()
        local player = game.Players.LocalPlayer
        local char = player.Character
        if not char then return end

        invisible = not invisible
        for _, part in pairs(char:GetChildren()) do
            if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                part.Transparency = invisible and 1 or 0
            end
        end
    end,
})







local Button = TeleportTab:CreateButton({
    Name = "Teleport Everyone to Me",
    Callback = function()
        local localPlayer = game.Players.LocalPlayer
        for _, player in pairs(game.Players:GetPlayers()) do
            if player ~= localPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                player.Character.HumanoidRootPart.CFrame = localPlayer.Character.HumanoidRootPart.CFrame
            end
        end
    end,
})



-- Fly Script with Button Toggle
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local flying = false

-- Configurable Variables
local flySpeed = 50 -- Speed at which the player flies

-- Create body movers
local bodyVelocity = Instance.new("BodyVelocity")
bodyVelocity.Velocity = Vector3.new(0, 0, 0)
bodyVelocity.MaxForce = Vector3.new(100000, 100000, 100000)

local bodyGyro = Instance.new("BodyGyro")
bodyGyro.CFrame = character.HumanoidRootPart.CFrame
bodyGyro.MaxTorque = Vector3.new(100000, 100000, 100000)

-- Function to start flying
local function startFlying()
    flying = true
    bodyVelocity.Parent = character.HumanoidRootPart
    bodyGyro.Parent = character.HumanoidRootPart
    humanoid.PlatformStand = true
end

-- Function to stop flying
local function stopFlying()
    flying = false
    bodyVelocity.Parent = nil
    bodyGyro.Parent = nil
    humanoid.PlatformStand = false
end

-- Button to toggle fly
local Button = MainTab:CreateButton({
    Name = "Toggle Fly",  -- Button name
    Callback = function()
        if flying then
            stopFlying()  -- Stop flying
            print("Flying Disabled")
        else
            startFlying()  -- Start flying
            print("Flying Enabled")
        end
    end,
})

-- Fly movement logic
local UIS = game:GetService("UserInputService")
game:GetService("RunService").RenderStepped:Connect(function()
    if flying then
        local moveDirection = Vector3.new(0, 0, 0)
        if UIS:IsKeyDown(Enum.KeyCode.W) then
            moveDirection = moveDirection + (workspace.CurrentCamera.CFrame.LookVector)
        end
        if UIS:IsKeyDown(Enum.KeyCode.S) then
            moveDirection = moveDirection - (workspace.CurrentCamera.CFrame.LookVector)
        end
        if UIS:IsKeyDown(Enum.KeyCode.A) then
            moveDirection = moveDirection - (workspace.CurrentCamera.CFrame.RightVector)
        end
        if UIS:IsKeyDown(Enum.KeyCode.D) then
            moveDirection = moveDirection + (workspace.CurrentCamera.CFrame.RightVector)
        end
        if UIS:IsKeyDown(Enum.KeyCode.Space) then
            moveDirection = moveDirection + Vector3.new(0, 1, 0)
        end
        if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then
            moveDirection = moveDirection - Vector3.new(0, 1, 0)
        end

        bodyVelocity.Velocity = moveDirection * flySpeed
        bodyGyro.CFrame = workspace.CurrentCamera.CFrame
    end
end)




-- Assuming you are using a UI library for buttons (like 'Tab' here)

local function setPlayerOnFire(player)
    -- Check if the player has a character
    if player.Character then
        local character = player.Character
        -- Check if the character has a humanoid
        local humanoid = character:FindFirstChild("Humanoid")
        if humanoid then
            -- Create a fire effect for each part of the character
            for _, part in pairs(character:GetChildren()) do
                if part:IsA("BasePart") then
                    -- Create a fire effect
                    local fire = Instance.new("Fire")
                    fire.Size = 10
                    fire.Heat = 10
                    fire.Parent = part
                end
            end
        end
    end
end

-- Function to set fire to all players when the button is clicked
local function setAllPlayersOnFire()
    for _, player in pairs(game.Players:GetPlayers()) do
        if player.Character then
            setPlayerOnFire(player)
        end
    end
end

-- Create the button that will trigger the fire action
local Button = MainTab:CreateButton({
    Name = "Set Everyone on Fire",
    Callback = function()
        setAllPlayersOnFire()  -- Call the function when the button is clicked
    end,
})











local Button = MainTab:CreateButton({
   Name = "Teleport All to the Moon",
   Callback = function()
      for _, player in pairs(game.Players:GetPlayers()) do
          local character = player.Character
          if character then
              character:SetPrimaryPartCFrame(CFrame.new(0, 1000, 0)) -- High above the map
          end
      end
   end,
})




local AimbotTab = Window:CreateTab("Aimbot", nil) -- Title, Image
local Section = AimbotTab:CreateSection("aimbot (can be glitchy)")

local aimbotEnabled = false  -- Toggle state
local userInput = game:GetService("UserInputService")  -- Detects mouse input
local runService = game:GetService("RunService")

-- Create the button
local aimbotEnabled = false  -- Toggle state
local userInput = game:GetService("UserInputService")  -- Detects mouse input
local runService = game:GetService("RunService")

-- Create the button
local Button = AimbotTab:CreateButton({
    Name = "Toggle Aimbot",
    Callback = function()
        aimbotEnabled = not aimbotEnabled  -- Toggle on/off
        if aimbotEnabled then
            print("Aimbot Enabled")
        else
            print("Aimbot Disabled")
        end
    end
})

-- Function to find closest enemy's head
local function getClosestTarget()
    local localPlayer = game.Players.LocalPlayer
    local mouse = localPlayer:GetMouse()
    local closestTarget = nil
    local shortestDistance = math.huge

    for _, player in pairs(game.Players:GetPlayers()) do
        if player ~= localPlayer and player.Character and player.Character:FindFirstChild("Head") then
            local targetPos = player.Character.Head.Position
            local screenPos, onScreen = workspace.CurrentCamera:WorldToScreenPoint(targetPos)

            if onScreen then
                local distance = (Vector2.new(mouse.X, mouse.Y) - Vector2.new(screenPos.X, screenPos.Y)).Magnitude
                if distance < shortestDistance then
                    shortestDistance = distance
                    closestTarget = player.Character.Head
                end
            end
        end
    end
    return closestTarget
end

-- Aimbot Function (Locks onto closest enemy)
runService.RenderStepped:Connect(function()
    if aimbotEnabled and userInput:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then  -- Right Mouse Button
        local target = getClosestTarget()
        if target then
            local screenPos = workspace.CurrentCamera:WorldToScreenPoint(target.Position)
            local mouse = game.Players.LocalPlayer:GetMouse()
            
            -- Lock onto the target smoothly
            local smoothness = 0.3  -- Adjust for faster/slower lock
            local moveX = (screenPos.X - mouse.X) * smoothness
            local moveY = (screenPos.Y - mouse.Y) * smoothness
            mousemoverel(moveX, moveY)
        end
    end
end)
