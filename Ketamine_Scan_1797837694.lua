local v1 = {}
local v_u_2 = require(game.ReplicatedStorage.Modules.CombatSystem)
local v_u_3 = require(script.Parent)
local v_u_4 = game.ReplicatedStorage.RemoteEvent.CameraUtil
local v_u_5 = require(game.ReplicatedStorage.Modules.Utilities)
function v1.blockExplosion(_, p_u_6, p_u_7, p8, p_u_9, p10, p_u_11, p_u_12) -- name: blockExplosion
    -- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_4, (copy) v_u_5
    local v_u_13 = require(game.ServerScriptService.Modules.PlayerRoundTracker)
    local v_u_14
    if p10 == nil then
        v_u_14 = false
    else
        v_u_14 = p10.Player
    end
    local v15
    if p10 == nil then
        v15 = false
    else
        v15 = p10.Enabled
    end
    local v_u_16 = v15 == nil and true or v15
    local v_u_17
    if p10 == nil then
        v_u_17 = nil
    else
        v_u_17 = p10.Team or nil
    end
    local v_u_18 = Instance.new("Explosion")
    v_u_18.BlastPressure = 0
    v_u_18.BlastRadius = p8 + 100
    v_u_18.Parent = workspace
    v_u_18.Position = p_u_6.Position
    local v_u_19 = p8 or 15
    v_u_18.DestroyJointRadiusPercent = 0
    local v_u_20 = {}
    local v_u_21 = {}
    local v_u_22 = v_u_3:getMainObject(p_u_6):GetAttribute("Owner")
    p_u_6.Anchored = true
    p_u_6.Transparency = 1
    p_u_6.CanCollide = false
    p_u_6.Size = Vector3.new(0, 0, 0)
    local function v42(p23) -- name: onExplosiveHit
        -- upvalues: (copy) p_u_7, (ref) v_u_3, (copy) v_u_22, (copy) p_u_6, (copy) p_u_11, (copy) v_u_14, (copy) v_u_13, (ref) v_u_2, (copy) v_u_20, (copy) v_u_21, (ref) v_u_4, (copy) v_u_18, (copy) v_u_19, (ref) v_u_16, (copy) v_u_17, (copy) p_u_9, (ref) v_u_5, (copy) p_u_12
        local v24 = p_u_7 or 200
        if v_u_3:getMainObject(p23):GetAttribute("HP") then
            if p23.Name:lower():match("tnt") and p23:FindFirstChild("On") then
                local v25 = Instance.new("NumberValue")
                v25.Name = "DelayTag"
                v25.Value = 0.4 + math.random(1, 10) * 0.1
                v25.Parent = p23
                p23:BreakJoints()
                p23.On.Value = true
                v24 = v24 / 2
            elseif (v_u_22 == "" or (v_u_22 == nil or (v_u_3:getMainObject(p23):GetAttribute("Owner") == "" or v_u_22 ~= nil and not game.Players:FindFirstChild(v_u_22))) or (v_u_22 ~= "" and v_u_22 == v_u_3:getMainObject(p23):GetAttribute("Owner") or v_u_22 ~= "" and (game.Players:FindFirstChild(v_u_3:getMainObject(p23):GetAttribute("Owner")) and v_u_3:hasSharePermission("EditPerms", v_u_22, v_u_3:getMainObject(p23):GetAttribute("Owner"))))) and (p23.Name ~= p_u_6.Name and not p_u_6.Name:lower():match("tnt")) then
                local v26 = v_u_3:getMainObject(p23)
                if v26:GetAttribute("HP") - 50 <= 0 and p23:FindFirstChild("BreakSound") then
                    local v27 = p23.BreakSound:Clone()
                    v27.Parent = p_u_6
                    v27:Play()
                end
                if v26:IsA("Model") and (v26:FindFirstChild("Hitbox") and p23.Name == "Hitbox") or (v26:IsA("Model") and not v26:FindFirstChild("Hitbox") or not v26:IsA("Model")) then
                    local v28 = v26:GetAttribute("HP") - (p_u_11 or 50)
                    if v_u_14 and v28 <= 0 then
                        local v29 = {
                            "Firearms Giver",
                            "Laser Pad Giver",
                            "Weapon Giver",
                            "Shotgun_Giver",
                            "Food_Crate"
                        }
                        if not v26.Name:match("Wood") and (not v26.Name:match("Ice") and (v26:GetAttribute("OldOwner") ~= v_u_14.Name and (({
                            ["Bomb"] = true,
                            ["Timebomb"] = true,
                            ["Mega Timebomb"] = true,
                            ["Firework"] = true,
                            ["C4"] = true
                        })[p_u_6.Name] and (v_u_13:getStats() and v_u_13:getStats()[v_u_14.Name])))) then
                            local v30 = v_u_13:getStats()[v_u_14.Name].CoinRewards["Destroyed Supplies"]
                            local v31 = v_u_13:getStats()[v_u_14.Name].CoinRewards.Destruction
                            if v30 or not table.find(v29, v26.Name) then
                                if not v31 or v31 and v31 < 20 then
                                    v_u_13:logReward(v_u_14.Name, "Destruction", 1)
                                    game.ReplicatedStorage.RemoteEvent.MessageEvent:FireClient(v_u_14, "Destruction " .. " [+" .. 1 .. "SC]", nil, {
                                        ["Size"] = {
                                            ["Y"] = 0.1
                                        }
                                    })
                                    v_u_2:RewardHandler({
                                        ["Player"] = nil,
                                        ["TargetCharacter"] = nil,
                                        ["ToolName"] = nil,
                                        ["Player"] = v_u_14,
                                        ["ToolName"] = p_u_6.Name
                                    }, {
                                        ["Exp"] = 0,
                                        ["SmileCoins"] = 1,
                                        ["Record"] = true
                                    })
                                end
                            else
                                v_u_13:logReward(v_u_14.Name, "Destroyed Supplies", 5)
                                game.ReplicatedStorage.RemoteEvent.MessageEvent:FireClient(v_u_14, "Destroyed Supplies " .. " [+" .. 5 .. "SC]", nil, {
                                    ["Size"] = {
                                        ["Y"] = 0.1
                                    }
                                })
                                v_u_2:RewardHandler({
                                    ["Player"] = nil,
                                    ["TargetCharacter"] = nil,
                                    ["ToolName"] = nil,
                                    ["Player"] = v_u_14,
                                    ["ToolName"] = p_u_6.Name
                                }, {
                                    ["Exp"] = 0,
                                    ["SmileCoins"] = 5,
                                    ["Record"] = true
                                })
                            end
                        end
                    end
                    v26:SetAttribute("HP", v28)
                end
            end
            local v32 = p23 and p23.Parent
            if v32 then
                if v_u_3:getMainObject(p23):GetAttribute("HP") > 0 and p23.Parent ~= workspace.Terrain then
                    v32 = p23.Anchored == false
                else
                    v32 = false
                end
            end
            if v32 and p23:CanSetNetworkOwnership() then
                local v33
                if game.ReplicatedStorage.Configuration.CurrentTerrain.Value == "Ice" then
                    v33 = 2000 / p23.AssemblyMass or v24
                else
                    v33 = v24
                end
                p23:ApplyImpulse((p23.Position - p_u_6.Position).Unit * v33 * 10)
                if p23.Parent.Name == "Wood_Chair" then
                    p23.AssemblyLinearVelocity = Vector3.new(inf, inf, inf)
                end
            end
        end
        if p23 and (p23.Parent and (p23.Parent:FindFirstChild("Humanoid") and (game.Players:GetPlayerFromCharacter(p23.Parent) and not v_u_20[p23.Parent.Name]))) then
            local v34 = game.Players:GetPlayerFromCharacter(p23.Parent)
            local v35 = (p23.Position - p_u_6.Position).Magnitude
            if not v_u_21[p23.Parent.Name] then
                v_u_21[p23.Parent.Name] = true
                local v36 = game.Players:GetPlayerFromCharacter(p23.Parent)
                if v36 then
                    v_u_4:FireClient(v36, "Explosion", {
                        ["Magnitude"] = nil,
                        ["Length"] = 1,
                        ["Intensity"] = 2,
                        ["Magnitude"] = v35
                    })
                end
                if v36 and (v35 < v_u_18.BlastRadius / 2 and v36.Team == game.Teams.Human) then
                    game.ReplicatedStorage.RemoteEvent.ClubRadio:FireClient(v36, "Vignette", {
                        ["Color"] = nil,
                        ["Length"] = 0.5,
                        ["MaxTransparency"] = 0.7,
                        ["FadeOut"] = nil,
                        ["Color"] = { 255, 255, 255 },
                        ["FadeOut"] = {
                            ["FadeSpeed"] = 0.2
                        }
                    })
                end
            end
            if (p23.Position - p_u_6.Position).Magnitude < v_u_19 and (p23.Name:lower():match("root") and not p23.Parent:FindFirstChildWhichIsA("ForceField")) and (v_u_16 or v_u_16 == false and (v_u_17 and v_u_17 ~= v34.Team) or v_u_22 == "" and p_u_6.Name ~= "TNT") then
                if p_u_9 and p23.Parent.Humanoid.Health > 0 then
                    if v_u_14 and v_u_14.Character then
                        v_u_5:tagHumanoid(p23.Parent.Humanoid, v_u_14.Character)
                    end
                    if p_u_12 and p_u_12.DealDamage ~= false then
                        local v37 = p23.Parent.Humanoid
                        local v38 = p_u_12 and p_u_12.Damage
                        if not v38 then
                            local v39 = v_u_19 - (p23.Position - p_u_6.Position).Magnitude
                            local v40 = math.abs(v39) * 10
                            local v41 = p23.Parent.Humanoid.MaxHealth
                            v38 = math.clamp(v40, 0, v41)
                        end
                        v37:TakeDamage(v38)
                    end
                    if p23.Parent.Humanoid.Health <= 0 and v34 then
                        game.ReplicatedStorage.RemoteEvent.FX:FireClient(v34, "Blur", 5)
                        game.ReplicatedStorage.RemoteEvent.FX:FireClient(v34, workspace.Sounds.DeathKnell, "Play")
                        game.ReplicatedStorage.RemoteEvent.ClubRadio:FireClient(v34, "Vignette", {
                            ["Color"] = nil,
                            ["Length"] = 5,
                            ["MaxTransparency"] = 0.5,
                            ["FadeOut"] = nil,
                            ["Color"] = { 255, 0, 0 },
                            ["FadeOut"] = {
                                ["FadeSpeed"] = 0
                            }
                        })
                        if v_u_14 then
                            game.ReplicatedStorage.RemoteEvent.MessageEvent:FireClient(v_u_14, "Blew up " .. v34.Name .. " [+" .. 10 .. "SC]", nil, {
                                ["Size"] = {
                                    ["Y"] = 0.1
                                }
                            })
                            if p_u_12 and p_u_12.Callback then
                                p_u_12.Callback()
                            end
                            v_u_13:logReward(v_u_14.Name, "Explosion", 10)
                            v_u_2:RewardHandler({
                                ["Player"] = nil,
                                ["TargetCharacter"] = nil,
                                ["ToolName"] = "TNT",
                                ["Player"] = v_u_14,
                                ["TargetCharacter"] = p23.Parent
                            }, {
                                ["Exp"] = 5,
                                ["SmileCoins"] = 10,
                                ["Record"] = true
                            })
                        end
                    end
                end
                v_u_2:StunCycle(nil, p23.Parent, "Ragdoll", 7)
                v_u_20[p23.Parent.Name] = true
                v_u_2:Push(p23.Parent, (p23.Position - p_u_6.Position).Unit * (v24 * 2), 0.2)
            end
        end
    end
    for _, v43 in workspace:GetPartBoundsInRadius(v_u_18.Position, v_u_19) do
        v42(v43)
    end
    game.Debris:AddItem(p_u_6, 10)
    return v_u_18
end
return v1
