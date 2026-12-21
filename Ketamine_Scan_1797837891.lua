local v1 = {}
local v_u_2 = require(game.ReplicatedStorage.Modules.Maid)
local v_u_3 = game.Players.LocalPlayer
function v1.SlimeShockwave(_, p_u_4) -- name: SlimeShockwave
    -- upvalues: (copy) v_u_2, (copy) v_u_3
    local v_u_5 = p_u_4.DamageEvent;
    (function() -- name: createShockwave
        -- upvalues: (copy) p_u_4, (ref) v_u_2, (ref) v_u_3, (copy) v_u_5
        local v6 = p_u_4.HumanoidRootPart
        local v_u_7 = v_u_2.new()
        local v8 = RaycastParams.new()
        v8.FilterDescendantsInstances = { p_u_4, workspace.Particles, p_u_4.Parent.Parent:FindFirstChild("Bombs") }
        local v9 = workspace:Raycast(v6.Position, Vector3.new(0, -100, 0), v8)
        if v9 then
            local v10 = game.ReplicatedStorage.Effects.Ring:Clone()
            v10.Name = "Shockwave"
            v10.Material = Enum.Material.Neon
            v10.Color = Color3.new(1, 1, 1)
            if v_u_3.Settings.EpsilepsyMode.Value == true then
                v10.Color = Color3.new(1, 1, 1)
                v10.Material = Enum.Material.Plastic
            end
            v10.Transparency = 0.25
            v10.Anchored = true
            v10.CanCollide = false
            v10.CanQuery = false
            v10.Size = Vector3.new(1, 1, 0.5)
            v10.CFrame = CFrame.new(v9.Position + Vector3.new(0, 0.25, 0)) * CFrame.Angles(1.5707963267948966, 0, 0)
            v10.Parent = workspace.Particles
            v_u_7:GiveTask(v10)
            local v_u_11 = false
            v_u_7:GiveTask(v10.Touched:Connect(function(p12)
                -- upvalues: (ref) v_u_11, (ref) v_u_3, (ref) v_u_5
                if v_u_11 then
                    return
                elseif game.Players:GetPlayerFromCharacter(p12.Parent) == v_u_3 then
                    local v13 = p12.Parent:FindFirstChildOfClass("Humanoid")
                    if v13 and v13.Health > 0 then
                        v_u_11 = true
                        v_u_5:FireServer()
                    end
                else
                    return
                end
            end))
            local v14 = game.TweenService:Create(v10, TweenInfo.new(1.25, Enum.EasingStyle.Linear), {
                ["Size"] = Vector3.new(160, 160, 0.5)
            })
            p_u_4.Head.Smash:Play()
            v14:Play()
            v14.Completed:Once(function()
                -- upvalues: (copy) v_u_7
                v_u_7:Destroy()
            end)
        end
    end)()
end
return v1
