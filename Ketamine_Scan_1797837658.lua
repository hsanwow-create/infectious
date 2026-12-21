game:GetService("TweenService")
local v_u_1 = require(game.ReplicatedStorage.Modules.Utilities)
local v_u_2 = require(game.ReplicatedStorage.Modules.CombatSystem)
local v_u_3 = require(game.ReplicatedStorage.Modules.MeshSplitter)
local v88 = {
    ["Bat"] = {
        ["Break"] = function(_, p4) -- name: Break
            -- upvalues: (copy) v_u_1
            for v5 = 1, math.random(3, 5) do
                local v6 = v_u_1:makeStat("Part", {
                    ["Material"] = "Wood",
                    ["Color"] = nil,
                    ["Shape"] = "Cylinder",
                    ["Size"] = Vector3.new(1, 0.3, 0.3),
                    ["CFrame"] = nil,
                    ["Parent"] = nil,
                    ["Color"] = Color3.fromRGB(225, 201, 170),
                    ["CFrame"] = p4.BodyAttach.CFrame * CFrame.Angles(1.5707963267948966, 0, 0) * CFrame.new(-0.5, 0, 0) * CFrame.new(v5 / 2, 0, 0),
                    ["Parent"] = workspace.Particles
                })
                game.Debris:AddItem(v6, 5)
            end
        end
    },
    ["Bottle"] = {
        ["BreakOld"] = function(_, p7) -- name: BreakOld
            -- upvalues: (copy) v_u_1
            for v8 = 1, math.random(3, 5) do
                local v9 = v_u_1:makeStat("WedgePart", {
                    ["Material"] = "ForceField",
                    ["Color"] = nil,
                    ["Transparency"] = 0,
                    ["Size"] = Vector3.new(0.05, 0.7, 0.7),
                    ["CFrame"] = nil,
                    ["Parent"] = nil,
                    ["Color"] = Color3.fromRGB(77, 200, 165),
                    ["CFrame"] = p7.Handle.CFrame * CFrame.Angles(1.5707963267948966, 0, 0) * CFrame.new(-0.5, 0, 0) * CFrame.new(v8 / 2, 0, 0),
                    ["Parent"] = workspace.Particles
                })
                game.Debris:AddItem(v9, 5)
            end
        end,
        ["Break"] = function(_, p10) -- name: Break
            -- upvalues: (copy) v_u_1
            local v11 = p10.Handle
            for v12 = 1, math.random(3, 5) do
                local v13 = v_u_1:makeStat("WedgePart", {
                    ["Material"] = "ForceField",
                    ["Color"] = nil,
                    ["Transparency"] = 0,
                    ["Size"] = Vector3.new(0.05, 0.7, 0.7),
                    ["CFrame"] = nil,
                    ["Parent"] = nil,
                    ["Color"] = Color3.fromRGB(77, 200, 165),
                    ["CFrame"] = p10.Handle.CFrame * CFrame.Angles(1.5707963267948966, 0, 0) * CFrame.new(-0.5, 0, 0) * CFrame.new(v12 / 2, 0, 0),
                    ["Parent"] = workspace.Particles
                })
                local v14 = Random.new()
                local v15 = v13.Size.Y + v14:NextNumber(-0.1, 0.1)
                local v16 = v13.Size.Y + v14:NextNumber(-0.1, 0.1)
                v13.Size = Vector3.new(0.05, v15, v16)
                local v17 = v11.AssemblyLinearVelocity + v11.CFrame.LookVector * math.random(3, 8)
                local v18 = math.random(-6, 6)
                local v19 = math.random(2, 8)
                local v20 = math.random
                v13.AssemblyLinearVelocity = v17 + Vector3.new(v18, v19, v20(-6, 6))
                local v21 = math.random(-15, 15)
                local v22 = math.random(-15, 15)
                local v23 = math.random
                v13.AssemblyAngularVelocity = Vector3.new(v21, v22, v23(-15, 15))
                game.Debris:AddItem(v13, 5)
            end
        end
    },
    ["Branch"] = {
        ["Break"] = function(_, p24) -- name: Break
            for v25 = 1, 2 do
                local v26 = p24.Handle:Clone()
                v26.Size = Vector3.new(0.695, 2.1485, 0.695)
                v26.CanCollide = true
                v26.CFrame = p24.Handle.CFrame * CFrame.Angles(1.5707963267948966, 0, 0) * CFrame.new(-0.5, 0, 0) * CFrame.new(v25, 0, 0)
                v26.Transparency = 0
                v26.Parent = workspace.Particles
                game.Debris:AddItem(v26, 5)
            end
        end
    },
    ["Chain"] = {
        ["Break"] = function(_, p27) -- name: Break
            -- upvalues: (copy) v_u_1
            for _, v28 in p27:GetChildren() do
                if not v28:IsA("BasePart") then
                    continue
                end
                v28.Transparency = 1
            end
            for v29 = 1, math.random(5, 10) do
                local v30 = v_u_1:makeStat("Part", {
                    ["Material"] = "DiamondPlate",
                    ["Color"] = nil,
                    ["Shape"] = "Block",
                    ["Size"] = Vector3.new(1, 0.3, 0.3),
                    ["CFrame"] = nil,
                    ["Parent"] = nil,
                    ["Color"] = Color3.fromRGB(255, 255, 255),
                    ["CFrame"] = p27.BodyAttach.CFrame * CFrame.Angles(1.5707963267948966, 0, 0) * CFrame.new(-0.5, 0, 0) * CFrame.new(v29 / 2, 0, 0),
                    ["Parent"] = workspace.Particles
                })
                game.Debris:AddItem(v30, 5)
            end
        end
    },
    ["Handgun"] = {
        ["FirePlay"] = function(_, p31) -- name: FirePlay
            if p31:FindFirstChild("Handle") and (p31.Handle:FindFirstChild("Fire") and p31.Handle.Fire.IsPlaying == false) then
                p31.Handle.Fire:Play()
            end
        end,
        ["FireStop"] = function(_, p32) -- name: FireStop
            if p32:FindFirstChild("Handle") and p32.Handle:FindFirstChild("Fire") then
                p32.Handle.Fire:Stop()
            end
        end,
        ["BulletTrail"] = function(_, p33, p34) -- name: BulletTrail
            -- upvalues: (copy) v_u_2
            if p33:FindFirstChild("Hole") then
                v_u_2:createBulletTrail(p33.Hole, p34)
            end
        end,
        ["RackSlide"] = function(_, p35) -- name: RackSlide
            if p35:FindFirstChild("Handle") and p35.Handle:FindFirstChild("RackSlide") then
                p35.Handle.RackSlide:Play()
            end
        end
    },
    ["Katana"] = {
        ["Break"] = function(_, p36) -- name: Break
            -- upvalues: (copy) v_u_1
            for v37 = 1, math.random(2, 2) do
                local v38 = v_u_1:makeStat("Part", {
                    ["Material"] = "SmoothPlastic",
                    ["Color"] = nil,
                    ["Shape"] = "Block",
                    ["Size"] = Vector3.new(2.5, 0.3, 0),
                    ["CFrame"] = nil,
                    ["Parent"] = nil,
                    ["Color"] = Color3.fromRGB(225, 201, 170),
                    ["CFrame"] = p36.BodyAttach.CFrame * CFrame.Angles(1.5707963267948966, 0, 0) * CFrame.new(-0.5, 0, 0) * CFrame.new(v37, 0, 0),
                    ["Parent"] = workspace.Particles
                })
                game.Debris:AddItem(v38, 5)
            end
        end
    },
    ["Packed Ice"] = {
        ["Break"] = function(_, p39) -- name: Break
            -- upvalues: (copy) v_u_1
            for v40 = 1, math.random(2, 5) do
                local v41
                if p39 then
                    v41 = p39:FindFirstChild("Handle")
                else
                    v41 = p39
                end
                local v42 = v_u_1:makeStat("Part", {
                    ["Material"] = "Slate",
                    ["Color"] = nil,
                    ["Shape"] = "Block",
                    ["Size"] = Vector3.new(0.5, 0.5, 0.5),
                    ["Transparency"] = 0.5,
                    ["CFrame"] = nil,
                    ["Parent"] = nil,
                    ["Color"] = v41 and v41.Color or Color3.fromRGB(95, 173, 225),
                    ["CFrame"] = p39.Handle.CFrame * CFrame.Angles(1.5707963267948966, 0, 0) * CFrame.new(-0.5, 0, 0) * CFrame.new(v40, 0, 0),
                    ["Parent"] = workspace.Particles
                })
                v42.CustomPhysicalProperties = PhysicalProperties.new(0.4, 0, 0.5, 10, 1)
                game.Debris:AddItem(v42, 5)
            end
        end
    },
    ["Shotgun"] = {
        ["FirePlay"] = function(_, p43) -- name: FirePlay
            if p43:FindFirstChild("Handle") and p43.Handle:FindFirstChild("Fire") then
                p43.Handle.Fire:Play()
            end
        end,
        ["BulletTrail"] = function(_, p44, p45) -- name: BulletTrail
            -- upvalues: (copy) v_u_2
            if p44:FindFirstChild("Hole") then
                v_u_2:createBulletTrail(p44.Hole, p45)
            end
        end
    },
    ["Skateboard"] = {
        ["Break"] = function(_, p46) -- name: Break
            -- upvalues: (copy) v_u_1
            for v47 = 1, math.random(3, 5) do
                local v48 = v_u_1:makeStat("Part", {
                    ["Material"] = "Wood",
                    ["Color"] = nil,
                    ["Size"] = Vector3.new(3.5, 2, 0.1),
                    ["CFrame"] = nil,
                    ["Parent"] = nil,
                    ["Color"] = Color3.fromRGB(225, 192, 135),
                    ["CFrame"] = p46.BodyAttach.CFrame * CFrame.Angles(1.5707963267948966, 0, 0) * CFrame.new(-0.5, 0, 0) * CFrame.new(v47 / 2, 0, 0),
                    ["Parent"] = workspace.Particles
                })
                game.Debris:AddItem(v48, 5)
            end
        end
    },
    ["Shovel"] = {
        ["Break"] = function(_, p49) -- name: Break
            -- upvalues: (copy) v_u_1
            for v50 = 1, 2 do
                local v51 = v_u_1:makeStat("Part", {
                    ["Material"] = "Wood",
                    ["Color"] = nil,
                    ["Shape"] = "Cylinder",
                    ["Size"] = Vector3.new(3, 0.186, 0.186),
                    ["CFrame"] = nil,
                    ["Parent"] = nil,
                    ["Color"] = Color3.fromRGB(234, 184, 146),
                    ["CFrame"] = p49.BodyAttach.CFrame * CFrame.new(0, 2, 0) * CFrame.new(0, 2 - v50 * 2, 0) * CFrame.Angles(0, 0, 1.5707963267948966),
                    ["Parent"] = workspace.Particles
                })
                game.Debris:AddItem(v51, 5)
            end
        end
    },
    ["Rusty Shovel"] = {
        ["Break"] = function(_, p52) -- name: Break
            -- upvalues: (copy) v_u_1
            for v53 = 1, 2 do
                local v54 = v_u_1:makeStat("Part", {
                    ["Material"] = nil,
                    ["Color"] = nil,
                    ["Shape"] = "Cylinder",
                    ["Size"] = nil,
                    ["CFrame"] = nil,
                    ["Parent"] = nil,
                    ["Material"] = Enum.Material.CorrodedMetal,
                    ["Color"] = Color3.fromRGB(234, 184, 146),
                    ["Size"] = v53 == 1 and Vector3.new(2, 0.3, 0.3) or Vector3.new(0.3, 1.4, 1.5),
                    ["CFrame"] = p52.BodyAttach.CFrame * CFrame.new(0, 2, 0) * CFrame.new(0, 2 - v53 * 2, 0) * CFrame.Angles(0, 0, 1.5707963267948966),
                    ["Parent"] = workspace.Particles
                })
                game.Debris:AddItem(v54, 5)
            end
        end
    },
    ["Spear"] = {
        ["Break"] = function(_, p55) -- name: Break
            -- upvalues: (copy) v_u_1
            for v56 = 1, 2 do
                local v57 = v_u_1:makeStat("Part", {
                    ["Material"] = "Wood",
                    ["Color"] = nil,
                    ["Shape"] = "Cylinder",
                    ["Size"] = Vector3.new(3, 0.186, 0.186),
                    ["CFrame"] = nil,
                    ["Parent"] = nil,
                    ["Color"] = Color3.fromRGB(234, 184, 146),
                    ["CFrame"] = p55.BodyAttach.CFrame * CFrame.new(0, 2, 0) * CFrame.new(0, 2 - v56 * 2, 0) * CFrame.Angles(0, 0, 1.5707963267948966),
                    ["Parent"] = workspace.Particles
                })
                game.Debris:AddItem(v57, 5)
            end
        end
    },
    ["Tommy Gun"] = {
        ["FirePlay"] = function(_, p58) -- name: FirePlay
            if p58:FindFirstChild("Handle") and (p58.Handle:FindFirstChild("Fire") and p58.Handle.Fire.IsPlaying == false) then
                p58.Handle.Fire:Play()
            end
        end,
        ["FireStop"] = function(_, p59) -- name: FireStop
            if p59:FindFirstChild("Handle") and p59.Handle:FindFirstChild("Fire") then
                p59.Handle.Fire:Stop()
            end
        end,
        ["BulletTrail"] = function(_, p60, p61) -- name: BulletTrail
            -- upvalues: (copy) v_u_2
            if p60:FindFirstChild("Hole") then
                v_u_2:createBulletTrail(p60.Hole, p61)
            end
        end,
        ["RackSlide"] = function(_, p62) -- name: RackSlide
            if p62:FindFirstChild("Handle") and p62.Handle:FindFirstChild("Bolt") then
                p62.Handle.Bolt:Play()
            end
        end,
        ["PlaceMag"] = function(_, p63) -- name: PlaceMag
            if p63:FindFirstChild("Handle") and p63.Handle:FindFirstChild("PlaceMag") then
                p63.Handle.PlaceMag:Play()
            end
        end
    },
    ["Water Jug"] = {
        ["Break"] = function(_, p64) -- name: Break
            -- upvalues: (copy) v_u_1
            local v65 = RaycastParams.new()
            v65.FilterType = Enum.RaycastFilterType.Whitelist
            v65.FilterDescendantsInstances = { workspace.Map }
            local v66 = workspace:Raycast(p64:FindFirstChildWhichIsA("BasePart").Position, Vector3.new(0, -100, 0), v65)
            if v66 then
                local v67 = v66.Normal
                local v68 = (Vector3.new(0, 1, 0)):Cross(v67)
                local v69 = (Vector3.new(0, 1, 0)):Dot(v67)
                local v70 = math.acos(v69)
                local v71 = v68.magnitude <= 0 and Vector3.new(1, 0, 0) or v68.unit
                local v72 = CFrame.new(v66.Position + v67 * 0.05) * CFrame.fromAxisAngle(v71, v70)
                local v73 = v_u_1:makeStat("Part", {
                    ["Material"] = "SmoothPlastic",
                    ["Color"] = nil,
                    ["Shape"] = "Cylinder",
                    ["Anchored"] = true,
                    ["CanCollide"] = false,
                    ["Size"] = Vector3.new(0.1, 5, 5),
                    ["Transparency"] = 0.5,
                    ["CFrame"] = nil,
                    ["Parent"] = nil,
                    ["Color"] = Color3.fromRGB(0, 170, 255),
                    ["CFrame"] = v72 * CFrame.Angles(0, 0, 1.5707963267948966),
                    ["Parent"] = workspace.Particles
                })
                game.Debris:AddItem(v73, 5)
            end
        end
    },
    ["Knife"] = {
        ["Break"] = function(p_u_74, p75, p76) -- name: Break
            -- upvalues: (copy) v_u_3
            local v77 = p75 or p76
            for _, v78 in v77:GetChildren() do
                if not v78:IsA("BasePart") then
                    continue
                end
                v78.Transparency = v78.Transparency - 1
            end
            local v_u_79 = v77:FindFirstChild("Handle") or v77:FindFirstChild("Main")
            local v_u_80
            if v_u_79:FindFirstChildWhichIsA("SpecialMesh") and not v_u_79:IsA("MeshPart") then
                v_u_80 = v_u_79:FindFirstChildWhichIsA("SpecialMesh")
            else
                v_u_80 = v_u_79
            end
            if v77:FindFirstChild("SkinPart") and v77.SkinPart:IsA("MeshPart") then
                v_u_80 = v77.SkinPart
            end
            local function v85()
                -- upvalues: (ref) v_u_3, (ref) v_u_80, (copy) p_u_74, (copy) v_u_79
                local v81 = Instance.new("Model")
                local v_u_82 = v_u_3.split(v_u_80, {
                    ["PlanePoint"] = Vector3.new(0, 0, 0),
                    ["PlaneNormal"] = nil,
                    ["Cap"] = true,
                    ["CapUVScale"] = 1,
                    ["CanCollide"] = true,
                    ["CanTouch"] = false,
                    ["CanQuery"] = false,
                    ["Parent"] = nil,
                    ["HideOriginal"] = true,
                    ["YieldEveryFaces"] = 0,
                    ["PlaneNormal"] = (Vector3.new(0, 1, 1)).Unit,
                    ["Parent"] = v81
                })
                local v83 = v_u_82.PositivePart
                local v84 = v_u_82.NegativePart
                v83.Anchored = false
                v84.Anchored = false
                v83.CanCollide = true
                v84.CanCollide = true
                v83.CollisionGroup = "Players"
                v84.CollisionGroup = "Players"
                v83.Size = v83.Size / 2
                v84.Size = v84.Size / 2
                v81.Parent = workspace.Particles
                v81:PivotTo(p_u_74.Character["Right Arm"].CFrame * CFrame.new(0, -1, 0))
                v83.AssemblyLinearVelocity = v_u_79.CFrame.RightVector * 8 + Vector3.new(0, 4, 0)
                v84.AssemblyLinearVelocity = -v_u_79.CFrame.RightVector * 8 + Vector3.new(0, 4, 0)
                v83.AssemblyAngularVelocity = Vector3.new(3, 5, 2)
                v84.AssemblyAngularVelocity = Vector3.new(-3, -5, -2)
                task.delay(5, function()
                    -- upvalues: (copy) v_u_82
                    v_u_82:Destroy()
                end)
            end
            local v86, v87 = pcall(v85)
            if not v86 then
                warn(v87)
            end
        end
    }
}
return v88
