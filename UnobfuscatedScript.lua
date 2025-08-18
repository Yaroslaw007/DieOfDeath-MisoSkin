local Players = game:GetService("Players")
local lp = Players.LocalPlayer

local function applyDevSkin(char)
    if not char:IsDescendantOf(workspace.GameAssets.Teams.Killer) then
        return
    end

    pcall(function()
        local sourceHighlight = game.ReplicatedStorage.Characters.Killer.Pursuer.MISO:FindFirstChild("Highlight")
        if sourceHighlight then
            local clonedHighlight = sourceHighlight:Clone()
            clonedHighlight.Parent = char
        end
    end)

    local redParts = {"Left Arm", "Right Arm", "Left Leg", "Right Leg", "Torso"}
    for _, partName in ipairs(redParts) do
        pcall(function()
            local part = char:FindFirstChild(partName)
            if part and part:IsA("BasePart") then
                part.Color = Color3.fromRGB(196, 40, 28)
            end
        end)
    end

    pcall(function()
        local head = char:FindFirstChild("Head")
        if head and head:IsA("BasePart") then
            head.Color = Color3.fromRGB(0, 0, 0) -- black
            local mesh = head:FindFirstChildOfClass("SpecialMesh") or head:FindFirstChildOfClass("FileMesh")
            if mesh then
                mesh.MeshType = Enum.MeshType.FileMesh
                mesh.MeshId = "rbxasset://avatar/heads/headE.mesh"
                mesh.Scale = Vector3.new(1, 1.5, 1)
            end
        end
    end)

    pcall(function()
        local head = char:FindFirstChild("Head")
        if head and head:FindFirstChild("Face") then
            local face = head.Face:FindFirstChild("Face")
            if face and face:IsA("Decal") then
                face.Texture = "0"
            end
        end
    end)

    pcall(function()
        if char:FindFirstChild("Dagger") and char.Dagger:FindFirstChild("Mesh") then
            char.Dagger.Mesh.TextureId = "rbxassetid://7397414089"
        end
    end)

    pcall(function()
        if char:FindFirstChild("Animations") then
            local anims = char.Animations
            local animMap = {
                ChaseTheme = "rbxassetid://96674108041046",
                Howl       = "rbxassetid://70975780012023",
                Idle       = "rbxassetid://110261771932085",
                Walk       = "rbxassetid://77767207227090",
                Sprint     = "rbxassetid://84579013254629",
                Stalk      = "rbxassetid://77516161940418",
                Stunned    = "rbxassetid://121553057496251"
            }
            for name, id in pairs(animMap) do
                pcall(function()
                    if anims:FindFirstChild(name) then
                        if anims[name]:IsA("Animation") then
                            anims[name].AnimationId = id
                        elseif anims[name]:IsA("Sound") then
                            anims[name].SoundId = id
                        end
                    end
                end)
            end
        end
    end)

    pcall(function()
        if char:FindFirstChild("HumanoidRootPart") then
            local hrp = char.HumanoidRootPart
            local soundMap = {
                Hit     = "rbxassetid://7385960851",
                Howl    = "rbxassetid://9043182627",
                Stalk   = "rbxassetid://8627516764",
                Stunned = "rbxassetid://1846375367"
            }
            for name, id in pairs(soundMap) do
                pcall(function()
                    if hrp:FindFirstChild(name) and hrp[name]:IsA("Sound") then
                        hrp[name].SoundId = id
                    end
                end)
            end
        end
    end)
end

if lp.Character then
    applyDevSkin(lp.Character)
end

lp.CharacterAdded:Connect(function(char)
    char:WaitForChild("HumanoidRootPart")
    task.wait(1) 
    applyDevSkin(char)
end)
