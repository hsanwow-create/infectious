local v_u_1 = {}
local v_u_2 = {
    ["Metadata"] = {},
    ["Infected"] = {
        ["WalkSpeed"] = 18,
        ["GrabSpeed"] = 5,
        ["JumpPower"] = 50
    },
    ["Human"] = {
        ["WalkSpeed"] = 16
    },
    ["Indexes"] = {
        ["Normal"] = 1,
        ["Seeker"] = 2,
        ["Jumper"] = 3,
        ["Runner"] = 4,
        ["Taser"] = 5,
        ["Bomber"] = 6,
        ["Iron"] = 7
    }
}
local v_u_3 = {
    [v_u_2.Indexes.Normal] = { "Normal", 30 },
    [v_u_2.Indexes.Seeker] = { "Seeker", 1 },
    [v_u_2.Indexes.Jumper] = { "Jumper", 3 },
    [v_u_2.Indexes.Runner] = { "Runner", 3 },
    [v_u_2.Indexes.Taser] = { "Taser", 1 },
    [v_u_2.Indexes.Bomber] = { "Bomber", 0 },
    [v_u_2.Indexes.Iron] = { "Iron", 1 }
}
local v_u_4 = require(game.ReplicatedStorage.Modules.GameInfo)
function v_u_2.InitPlayer(_, p5) -- name: InitPlayer
    -- upvalues: (copy) v_u_1, (copy) v_u_2
    v_u_1[p5] = {}
    for v6, v7 in pairs(v_u_2.Infected) do
        v_u_1[p5][v6] = v7
    end
end
function v_u_2.SetInfectSpeed(_, p8, p9, p10) -- name: SetInfectSpeed
    -- upvalues: (copy) v_u_1
    v_u_1[p8][p9] = p10
end
function v_u_2.SetJumpPower(_, p11, p12, p13) -- name: SetJumpPower
    -- upvalues: (copy) v_u_1
    v_u_1[p11][p12] = p13
end
function v_u_2.GetJumpPower(_, p14) -- name: GetJumpPower
    -- upvalues: (copy) v_u_1, (copy) v_u_4
    return v_u_1[p14].JumpPower + (v_u_4.Universe:GetGamemode() == "Build And Survive" and 4 or 0)
end
function v_u_2.GetInfectSpeed(_, p15) -- name: GetInfectSpeed
    -- upvalues: (copy) v_u_1
    return v_u_1[p15].WalkSpeed
end
function v_u_2.GetGrabSpeed(_, p16) -- name: GetGrabSpeed
    -- upvalues: (copy) v_u_1
    return v_u_1[p16].GrabSpeed
end
function v_u_2.UnsetWalkspeed(_, p17) -- name: UnsetWalkspeed
    -- upvalues: (copy) v_u_1
    if v_u_1[p17] then
        v_u_1[p17] = nil
    end
end
function v_u_2.GetMutationsRarities(_) -- name: GetMutationsRarities
    -- upvalues: (ref) v_u_3
    return v_u_3
end
function v_u_2.SetMutationsRarities(_, p18) -- name: SetMutationsRarities
    -- upvalues: (ref) v_u_3
    v_u_3 = p18
end
function v_u_2.setMutationRarity(_, p19, p20) -- name: setMutationRarity
    -- upvalues: (ref) v_u_3
    v_u_3[p19] = p20
end
function v_u_2.SetSpecificMutation(_, p21, p22) -- name: SetSpecificMutation
    -- upvalues: (ref) v_u_3
    for _, v23 in ipairs(v_u_3) do
        if v23[1] ~= p21 then
            continue
        end
        v23[2] = p22
        return
    end
end
return v_u_2
