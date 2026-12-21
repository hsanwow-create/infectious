local v_u_1 = {}
local v_u_2 = require(game.ReplicatedStorage.Modules.Utilities)
local v_u_3 = require(game.ReplicatedStorage.Modules.RoleInfo)
function v_u_1.refreshNormalSpeed(_, p4) -- name: refreshNormalSpeed
    -- upvalues: (copy) v_u_2, (copy) v_u_1
    if v_u_2:characterHasHRP(p4) then
        local v5 = v_u_1:getNormalSpeed(p4)
        p4.Humanoid.WalkSpeed = v5
    end
end
function v_u_1.getNormalSpeed(_, p6) -- name: getNormalSpeed
    -- upvalues: (copy) v_u_2, (copy) v_u_3
    local v7 = game.Players:GetPlayerFromCharacter(p6)
    if not (v7 and v_u_2:characterHasHRP(p6)) then
        return 16
    end
    local v8 = v7.Team == game.Teams.Human and v_u_3.Human.WalkSpeed
    if not v8 then
        if v7.Team == game.Teams.Smiling then
            v8 = v_u_3:GetInfectSpeed(v7.Name)
        else
            v8 = false
        end
    end
    for _, v9 in p6.Humanoid:GetChildren() do
        if not v9:GetAttribute("Modifier") then
            continue
        end
        v8 = v8 + v9.Value
    end
    for _, v10 in p6.Humanoid:GetChildren() do
        if not v10:GetAttribute("Multiplier") then
            continue
        end
        v8 = v8 * v10.Value
    end
    return v8
end
function v_u_1.addModifier(_, p11, p12, p13, p14) -- name: addModifier
    -- upvalues: (copy) v_u_2
    if game.Players:GetPlayerFromCharacter(p11) then
        local v15 = v_u_2:makeStat("NumberValue", {
            ["Name"] = p14 or "Modifier",
            ["Value"] = p12 or 0,
            ["Parent"] = p11.Humanoid
        })
        v15:SetAttribute("Modifier", true)
        if p13 ~= nil then
            game.Debris:AddItem(v15, p13 or 1)
        end
        return v15
    end
end
function v_u_1.addMultiplier(_, p16, p17, p18, p19) -- name: addMultiplier
    -- upvalues: (copy) v_u_2
    if game.Players:GetPlayerFromCharacter(p16) then
        local v20 = v_u_2:makeStat("NumberValue", {
            ["Name"] = p19 or "Multiplier",
            ["Value"] = p17 or 0,
            ["Parent"] = p16.Humanoid
        })
        v20:SetAttribute("Multiplier", true)
        if p18 ~= nil then
            game.Debris:AddItem(v20, p18 or 1)
        end
        return v20
    end
end
function v_u_1.hasEffect(_, p21, p22) -- name: hasEffect
    -- upvalues: (copy) v_u_2
    return v_u_2:characterHasHRP(p21) and p21.Humanoid:FindFirstChild(p22) and true or false
end
function v_u_1.autoRefresh(_, p23, p24) -- name: autoRefresh
    -- upvalues: (copy) v_u_1
    v_u_1:refreshNormalSpeed(p23)
    game.ReplicatedStorage.Bindable.SpeedSignal:Fire(p23, "AutoRefresh", p24)
end
game.ReplicatedStorage.Bindable.SpeedSignal.Event:Connect(function(p25, p26, p27)
    -- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_3
    if p26 == "AutoRefresh" then
        repeat
            task.wait()
        until not (p27 and (p27.Parent and p25.Parent))
        if p25 and (v_u_2:characterHasCharacterStats(p25) and p25.Stats.Downed.Value == false) then
            v_u_1:refreshNormalSpeed(p25)
            if p25.Stats.Grabbing.Value then
                p25.Humanoid.WalkSpeed = v_u_3:GetGrabSpeed(p25.Name)
            end
        end
    end
end)
return v_u_1
