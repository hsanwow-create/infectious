local v_u_1 = {}
game:GetService("RunService")
local v_u_2 = require(game.ReplicatedStorage.Modules.Utilities)
local v3 = require(game.ReplicatedStorage.Modules.RBLXSerialize)
require(script.BlockAmounts)
local v_u_4 = require(game.ReplicatedStorage.Modules.GameInfo)
local v_u_5 = require(game.ReplicatedStorage.Modules.RotatedRegion3)
local v_u_6 = require(game.ReplicatedStorage.Modules.CloneTable)
local v_u_7 = v_u_4.GamePassIDs
local v_u_8
if game["Run Service"]:IsServer() then
    v_u_8 = require(game.ServerScriptService.Modules.GiveMoney)
else
    v_u_8 = nil
end
v3.SaveCFrames = true
v_u_1.HOLD_SCALE_FACTOR = 0.2
v_u_1.MAX_RANGE = 30
v_u_1.WinStreaks = {}
local v_u_9 = {}
local v10 = v_u_9
setmetatable(v10, {
    ["__mode"] = "kv"
})
local v_u_11 = (-1 / 0)
local v_u_12 = (1 / 0)
local v_u_13 = (-1 / 0)
local v_u_14 = (1 / 0)
local v_u_15 = -1000
local v_u_16 = 40
local v_u_17 = {
    ["Basic"] = 1,
    ["Special"] = 2,
    ["Giver"] = 3
}
local v18 = {
    ["Wood"] = {
        ["ClassName"] = "BasePart",
        ["HP"] = 100,
        ["Image"] = "rbxassetid://3465143634",
        ["DefaultQT"] = 55,
        ["SmileCoins"] = 1,
        ["Unlock_SmileCoins"] = 0,
        ["MAX_QT"] = 75,
        ["Default"] = true,
        ["DecayType"] = 1
    },
    ["Concrete"] = {
        ["ClassName"] = "BasePart",
        ["HP"] = 200,
        ["Image"] = "rbxassetid://288525813",
        ["DefaultQT"] = 25,
        ["SmileCoins"] = 10,
        ["Unlock_SmileCoins"] = 0,
        ["MAX_QT"] = 30,
        ["Default"] = true,
        ["DecayType"] = 1
    },
    ["Metal"] = {
        ["ClassName"] = "BasePart",
        ["HP"] = 300,
        ["Image"] = "rbxassetid://90209351",
        ["DefaultQT"] = 7,
        ["SmileCoins"] = 18,
        ["Unlock_SmileCoins"] = 0,
        ["MAX_QT"] = 15,
        ["Default"] = true,
        ["DecayType"] = 1
    },
    ["Glass"] = {
        ["ClassName"] = "BasePart",
        ["HP"] = 5,
        ["Image"] = "rbxassetid://3193109671",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 2,
        ["Unlock_SmileCoins"] = 25,
        ["MAX_QT"] = 40,
        ["Default"] = false,
        ["DecayType"] = 1
    },
    ["Ice"] = {
        ["ClassName"] = "BasePart",
        ["HP"] = 50,
        ["Image"] = "rbxassetid://171424974",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 5,
        ["Unlock_SmileCoins"] = 250,
        ["MAX_QT"] = 30,
        ["Default"] = false,
        ["DecayType"] = 1
    },
    ["Ice_Ramp"] = {
        ["ClassName"] = "BasePart",
        ["HP"] = 50,
        ["Image"] = "rbxassetid://125538630628925",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 5,
        ["Unlock_SmileCoins"] = 100,
        ["MAX_QT"] = 25,
        ["Default"] = false,
        ["DecayType"] = 1
    },
    ["Tree_Trunk"] = {
        ["ClassName"] = "BasePart",
        ["HP"] = 150,
        ["Image"] = "rbxassetid://12772039874",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 8,
        ["Unlock_SmileCoins"] = 50,
        ["MAX_QT"] = 25,
        ["Default"] = false,
        ["DecayType"] = 1
    },
    ["Wood_Slab"] = {
        ["ClassName"] = "BasePart",
        ["HP"] = 100,
        ["Image"] = "rbxassetid://10112270904",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 2,
        ["Unlock_SmileCoins"] = 80,
        ["MAX_QT"] = 15,
        ["Default"] = false,
        ["DecayType"] = 1
    },
    ["Wood_Chair"] = {
        ["ClassName"] = "Model",
        ["HP"] = 1,
        ["Image"] = "rbxassetid://13388357511",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 5,
        ["Unlock_SmileCoins"] = 100,
        ["MAX_QT"] = 5,
        ["Default"] = false,
        ["DecayType"] = 1
    },
    ["Wood_Door"] = {
        ["ClassName"] = "Model",
        ["HP"] = 125,
        ["Image"] = "rbxassetid://13388357399",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 5,
        ["Unlock_SmileCoins"] = 100,
        ["MAX_QT"] = 4,
        ["Default"] = false,
        ["DecayType"] = 1
    },
    ["Wood_Sign"] = {
        ["ClassName"] = "Model",
        ["HP"] = 50,
        ["Image"] = "rbxassetid://14666381553",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 5,
        ["Unlock_SmileCoins"] = 40,
        ["MAX_QT"] = 4,
        ["Default"] = false,
        ["DecayType"] = 1
    },
    ["Wood_Stairs"] = {
        ["ClassName"] = "BasePart",
        ["HP"] = 80,
        ["Image"] = "rbxassetid://13388357290",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 2,
        ["Unlock_SmileCoins"] = 40,
        ["MAX_QT"] = 50,
        ["Default"] = false,
        ["DecayType"] = 1
    },
    ["Wood_Ramp"] = {
        ["ClassName"] = "BasePart",
        ["HP"] = 75,
        ["Image"] = "rbxassetid://82558995057864",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 2,
        ["Unlock_SmileCoins"] = 100,
        ["MAX_QT"] = 25,
        ["Default"] = false,
        ["DecayType"] = 1
    },
    ["Metal_Truss"] = {
        ["ClassName"] = "Model",
        ["HP"] = 150,
        ["Image"] = "rbxassetid://125608085",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 20,
        ["Unlock_SmileCoins"] = 100,
        ["MAX_QT"] = 15,
        ["Default"] = false,
        ["DecayType"] = 1
    },
    ["Battery"] = {
        ["ClassName"] = "BasePart",
        ["HP"] = 20,
        ["Image"] = "rbxassetid://2699868788",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 15,
        ["Unlock_SmileCoins"] = 150,
        ["MAX_QT"] = 2,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["Boombox"] = {
        ["ClassName"] = "Model",
        ["HP"] = 50,
        ["Image"] = "rbxassetid://1469026135",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 100,
        ["Unlock_SmileCoins"] = 300,
        ["MAX_QT"] = 1,
        ["Default"] = false,
        ["DecayType"] = 2,
        ["Grip"] = nil,
        ["Grip"] = CFrame.new(0, -1.5, 0) * CFrame.Angles(0, 1.5707963267948966, 0)
    },
    ["Meter"] = {
        ["ClassName"] = "Model",
        ["HP"] = 100,
        ["Image"] = "rbxassetid://11196256278",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 15,
        ["Unlock_SmileCoins"] = 150,
        ["MAX_QT"] = 1,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["Laser Gate"] = {
        ["ClassName"] = "BasePart",
        ["HP"] = 50,
        ["Image"] = "rbxassetid://4164410977",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 75,
        ["Unlock_SmileCoins"] = 300,
        ["MAX_QT"] = 8,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["Button"] = {
        ["ClassName"] = "Model",
        ["HP"] = 10,
        ["Image"] = "rbxassetid://3120615330",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 10,
        ["Unlock_SmileCoins"] = 250,
        ["MAX_QT"] = 4,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["Cobweb"] = {
        ["ClassName"] = "BasePart",
        ["HP"] = 5,
        ["Image"] = "rbxassetid://13397434050",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 6,
        ["Unlock_SmileCoins"] = 110,
        ["MAX_QT"] = 16,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["Delayer"] = {
        ["ClassName"] = "Model",
        ["HP"] = 10,
        ["Image"] = "rbxassetid://16965005169",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 10,
        ["Unlock_SmileCoins"] = 200,
        ["MAX_QT"] = 2,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["Disco"] = {
        ["ClassName"] = "BasePart",
        ["HP"] = 1,
        ["Image"] = "rbxassetid://9883955024",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 15,
        ["Unlock_SmileCoins"] = 290,
        ["MAX_QT"] = 9,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["Fencing"] = {
        ["ClassName"] = "Model",
        ["HP"] = 75,
        ["Image"] = "rbxassetid://742790010",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 10,
        ["Unlock_SmileCoins"] = 200,
        ["MAX_QT"] = 20,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["Glue Piston"] = {
        ["ClassName"] = "Model",
        ["HP"] = 10,
        ["Image"] = "rbxassetid://11196256403",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 10,
        ["Unlock_SmileCoins"] = 250,
        ["MAX_QT"] = 5,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["Light"] = {
        ["ClassName"] = "BasePart",
        ["HP"] = 1,
        ["Image"] = "rbxassetid://64941856",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 9,
        ["Unlock_SmileCoins"] = 20,
        ["MAX_QT"] = 10,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["Piston"] = {
        ["ClassName"] = "Model",
        ["HP"] = 10,
        ["Image"] = "rbxassetid://11196256065",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 15,
        ["Unlock_SmileCoins"] = 150,
        ["MAX_QT"] = 5,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["Rocket"] = {
        ["ClassName"] = "Model",
        ["HP"] = 50,
        ["Image"] = "rbxassetid://6414697177",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 50,
        ["Unlock_SmileCoins"] = 250,
        ["MAX_QT"] = 8,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["Lever"] = {
        ["ClassName"] = "Model",
        ["HP"] = 10,
        ["Image"] = "rbxassetid://9873575450",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 10,
        ["Unlock_SmileCoins"] = 200,
        ["MAX_QT"] = 5,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["Spike Trap"] = {
        ["ClassName"] = "BasePart",
        ["HP"] = 90,
        ["Image"] = "rbxassetid://11196257365",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 20,
        ["Unlock_SmileCoins"] = 250,
        ["MAX_QT"] = 6,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["Spotlight"] = {
        ["ClassName"] = "Model",
        ["HP"] = 1,
        ["Image"] = "rbxassetid://9883954775",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 10,
        ["Unlock_SmileCoins"] = 200,
        ["MAX_QT"] = 6,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["TNT"] = {
        ["ClassName"] = "BasePart",
        ["HP"] = 100,
        ["Image"] = "rbxassetid://8920119711",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 50,
        ["Unlock_SmileCoins"] = 800,
        ["MAX_QT"] = 15,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["Trapdoor"] = {
        ["ClassName"] = "Model",
        ["HP"] = 125,
        ["Image"] = "rbxassetid://9883954598",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 5,
        ["Unlock_SmileCoins"] = 100,
        ["MAX_QT"] = 6,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["Turret"] = {
        ["ClassName"] = "BasePart",
        ["HP"] = 100,
        ["Image"] = "rbxassetid://9883954325",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 80,
        ["Unlock_SmileCoins"] = 800,
        ["MAX_QT"] = 6,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["Wire"] = {
        ["ClassName"] = "Model",
        ["HP"] = 10,
        ["Image"] = "rbxassetid://15329383",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 5,
        ["Unlock_SmileCoins"] = 100,
        ["MAX_QT"] = 32,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["Wood_Wheel"] = {
        ["ClassName"] = "BasePart",
        ["HP"] = 50,
        ["Image"] = "rbxassetid://113163516",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 10,
        ["Unlock_SmileCoins"] = 100,
        ["MAX_QT"] = 10,
        ["Default"] = false,
        ["DecayType"] = 2,
        ["Glitchable"] = true
    },
    ["Expedition_Flag"] = {
        ["ClassName"] = "Model",
        ["HP"] = 150,
        ["Image"] = "rbxassetid://13388357787",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 0,
        ["Unlock_SmileCoins"] = 0,
        ["MAX_QT"] = 1,
        ["Default"] = false,
        ["DecayType"] = 2,
        ["canBuy"] = false
    },
    ["Shotgun_Turret"] = {
        ["ClassName"] = "Model",
        ["HP"] = 100,
        ["Image"] = "rbxassetid://13399347523",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 6,
        ["Unlock_SmileCoins"] = 110,
        ["MAX_QT"] = 12,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["Fuse"] = {
        ["ClassName"] = "BasePart",
        ["HP"] = 5,
        ["Image"] = "rbxassetid://6310748349",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 10,
        ["Unlock_SmileCoins"] = 200,
        ["MAX_QT"] = 32,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["Smile_Sensor"] = {
        ["ClassName"] = "BasePart",
        ["HP"] = 100,
        ["Image"] = "rbxassetid://13399347346",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 20,
        ["Unlock_SmileCoins"] = 150,
        ["MAX_QT"] = 16,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["Alarm"] = {
        ["ClassName"] = "Model",
        ["HP"] = 5,
        ["Image"] = "rbxassetid://13399347713",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 15,
        ["Unlock_SmileCoins"] = 150,
        ["MAX_QT"] = 1,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["Smile_Magnet"] = {
        ["ClassName"] = "BasePart",
        ["HP"] = 60,
        ["Image"] = "rbxassetid://13399347412",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 20,
        ["Unlock_SmileCoins"] = 150,
        ["MAX_QT"] = 4,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["Fan"] = {
        ["ClassName"] = "BasePart",
        ["HP"] = 50,
        ["Image"] = "rbxassetid://18226236623",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 20,
        ["Unlock_SmileCoins"] = 500,
        ["MAX_QT"] = 6,
        ["Default"] = false,
        ["DecayType"] = 2
    },
    ["Firearms Giver"] = {
        ["ClassName"] = "Model",
        ["HP"] = 50,
        ["Image"] = "rbxassetid://9883954927",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 48,
        ["Unlock_SmileCoins"] = 1500,
        ["MAX_QT"] = 1,
        ["Default"] = false,
        ["DecayType"] = 3
    },
    ["Fire_Extinguisher"] = {
        ["ClassName"] = "Model",
        ["HP"] = 50,
        ["Image"] = "rbxassetid://27787298",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 45,
        ["Unlock_SmileCoins"] = 750,
        ["MAX_QT"] = 1,
        ["Default"] = false,
        ["DecayType"] = 3
    },
    ["Food_Crate"] = {
        ["ClassName"] = "Model",
        ["HP"] = 50,
        ["Image"] = "rbxassetid://82721338207118",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 30,
        ["Unlock_SmileCoins"] = 1500,
        ["MAX_QT"] = 1,
        ["Default"] = false,
        ["DecayType"] = 3
    },
    ["Laser Pad Giver"] = {
        ["ClassName"] = "Model",
        ["HP"] = 50,
        ["Image"] = "rbxassetid://18226236440",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 54,
        ["Unlock_SmileCoins"] = 1000,
        ["MAX_QT"] = 1,
        ["Default"] = false,
        ["DecayType"] = 3
    },
    ["Weapon Giver"] = {
        ["ClassName"] = "Model",
        ["HP"] = 5,
        ["Image"] = "rbxassetid://13388357626",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 18,
        ["Unlock_SmileCoins"] = 500,
        ["MAX_QT"] = 1,
        ["Default"] = false,
        ["DecayType"] = 3
    },
    ["Shotgun_Giver"] = {
        ["ClassName"] = "Model",
        ["HP"] = 50,
        ["Image"] = "rbxassetid://13399347650",
        ["DefaultQT"] = 0,
        ["SmileCoins"] = 60,
        ["Unlock_SmileCoins"] = 1900,
        ["MAX_QT"] = 1,
        ["Default"] = false,
        ["DecayType"] = 3
    }
}
v_u_1.blockInfo = v18
function v_u_1.getNearestVoxel(_, p19, p20) -- name: getNearestVoxel
    local v21 = p20 or 4
    local v22 = (p19.X + v21 / 2) / v21
    local v23 = math.floor(v22) * v21
    local v24 = (p19.Y + v21 / 2) / v21
    local v25 = math.floor(v24) * v21
    local v26 = (p19.Z + v21 / 2) / v21
    local v27 = math.floor(v26) * v21
    return Vector3.new(v23, v25, v27)
end
function v_u_1.breakCharacterWelds(_, p28) -- name: breakCharacterWelds
    for _, v29 in ipairs(p28:GetJoints()) do
        if v29.Part0 and (v29.Part0.Parent and v29.Part0.Parent:FindFirstChild("Humanoid")) or v29.Part1 and (v29.Part1.Parent and v29.Part1.Parent:FindFirstChild("Humanoid")) then
            v29:Destroy()
        end
        if not (v29.Part0 and (v29.Part0.Parent and (v29.Part0.Parent.Parent and v29.Part0.Parent.Parent:FindFirstChild("Humanoid"))) or v29.Part1 and (v29.Part1.Parent and (v29.Part1.Parent.Parent and v29.Part1.Parent.Parent:FindFirstChild("Humanoid")))) then
            continue
        end
        v29:Destroy()
    end
end
function v_u_1.canDelete(_, p30, p31) -- name: canDelete
    -- upvalues: (copy) v_u_1
    if p31 == nil then
        return false
    end
    if p31:IsDescendantOf(workspace.Blocks) and (p31.Parent and (p31.Name ~= "Handle" and (not p31.Parent:FindFirstChild("Humanoid") and (not p31.Parent:FindFirstChild("PermanentTag") and v_u_1.blockInfo[p31.Name])))) then
        if p31:GetAttribute("Owner") and p31:GetAttribute("Owner") == p30.Name or (p31.Parent:GetAttribute("Owner") and p31.Parent:GetAttribute("Owner") == p30.Name or (p31:GetAttribute("Owner") and p31:GetAttribute("Owner") == "" or (p31.Parent:GetAttribute("Owner") and p31.Parent:GetAttribute("Owner") == "" or (workspace.Map.Spawns.HumanSpawnBuildAndSurvive.Position - p31.Position).Magnitude < 8))) then
            return true
        end
    else
        if not v_u_1:getMainObject(p31) then
            return false
        end
        if v_u_1:getMainObject(p31):FindFirstChild("PermanentTag") then
            return false, "Cannot Delete. Permanent Object."
        end
    end
end
function v_u_1.isInBounds(_, p32) -- name: isInBounds
    -- upvalues: (ref) v_u_13, (ref) v_u_14, (ref) v_u_11, (ref) v_u_12
    return p32.Z >= v_u_13 + 10 and (p32.Z <= v_u_14 + 2 and (p32.X >= v_u_11 + 10 and p32.X <= v_u_12 + 2))
end
local v_u_33 = RaycastParams.new()
v_u_33.FilterDescendantsInstances = { workspace.Blocks }
v_u_33.FilterType = Enum.RaycastFilterType.Whitelist
local v_u_34 = OverlapParams.new()
v_u_34.FilterDescendantsInstances = { workspace.Blocks }
v_u_34.FilterType = Enum.RaycastFilterType.Whitelist
function v_u_1.canPlaceHere(_, p35, p36, p37) -- name: canPlaceHere
    -- upvalues: (copy) v_u_1, (copy) v_u_33, (ref) v_u_13, (ref) v_u_14, (ref) v_u_11, (ref) v_u_12
    local v38 = v_u_1:getNearestVoxel(p35)
    local v39 = workspace:GetPartBoundsInBox(CFrame.new(v38), Vector3.new(3, 3, 3))
    local v40 = false
    for _, v41 in ipairs(v39) do
        if v41.Name ~= "Head" or not v41.Parent:FindFirstChild("Humanoid") then
            if v41:IsDescendantOf(workspace.CurrentCamera) or (v41.Position - v38).Magnitude >= 0.1 then
                continue
            end
            return false, "???"
        end
        v40 = true
    end
    if p36 then
        local _, v42 = v_u_1:getSpecialBlocksInRange(v38, p36)
        if not v42 then
            return false, "Cannot Obstruct Special Blocks"
        end
    end
    if v40 then
        return false, "Touching Person"
    elseif v38.Y > game.ReplicatedStorage.Configuration.BuildConfiguration.MaxBuildHeight.Value then
        return false, "Max Build Height"
    elseif v38.Y < v_u_1:getMinBuildHeight() then
        return false, "Min Build Height"
    elseif p36 and (p36.Character and p36:DistanceFromCharacter(v38) > v_u_1.MAX_RANGE) then
        return false, "Out of Range"
    elseif p36 and (p37 and (p36.Character and (p36.Character:FindFirstChild("Build") and (p36.Character.Build.Blocks:FindFirstChild(p37) and p36.Character.Build.Blocks[p37].Value == 0)))) then
        return false, "Out of " .. p37 .. "(s)"
    else
        if workspace.Map:FindFirstChild("Spawns") then
            if workspace.Map.Spawns:FindFirstChild("InfectedSpawnBuildAndSurvive") then
                local v43 = workspace:Blockcast(CFrame.new(v_u_1:getNearestVoxel(v38) + Vector3.new(0, 4, 0)), Vector3.new(8, 8, 8), Vector3.new(0, -40, 0), v_u_33)
                if v43 and (v43.Instance.Name == "InfectedSpawnBuildAndSurvive" or (v43.Instance.Name == "InfectorPlate" or v43.Instance.Parent.Name == "InfectorPlate")) then
                    return false, "Cannot Build Above Smile Spawn"
                end
            end
            if workspace.Map.Spawns:FindFirstChild("HumanSpawnBuildAndSurvive") then
                local v44 = workspace.Map.Spawns:FindFirstChild("HumanSpawnBuildAndSurvive")
                local v45 = v44.Position
                local v46 = v38.X
                local v47 = v44.Position.Y
                local v48 = v38.Z
                if (v45 - Vector3.new(v46, v47, v48)).Magnitude < 16 then
                    return false, "Too Close to Human Spawn"
                end
            end
        end
        if v38.Z < v_u_13 + 10 or (v38.Z > v_u_14 + 2 or (v38.X < v_u_11 + 10 or v38.X > v_u_12 + 2)) then
            return false, "Out of Bounds"
        else
            return true
        end
    end
end
function v_u_1.getSpecialBlocksInRange(_, p49, p50) -- name: getSpecialBlocksInRange
    -- upvalues: (copy) v_u_34, (copy) v_u_1, (copy) v_u_5
    local v51 = {}
    local v52 = {
        ["Rocket"] = true,
        ["Lever"] = true,
        ["Button"] = true,
        ["Wood_Sign"] = true,
        ["Firearms Giver"] = true,
        ["Weapon Giver"] = true,
        ["Shotgun Giver"] = true,
        ["Boombox"] = true,
        ["Trapdoor"] = true,
        ["Wood_Door"] = true
    }
    local v53 = true
    for _, v54 in workspace:GetPartBoundsInBox(CFrame.new(p49), Vector3.new(8.8, 8.8, 8.8), v_u_34) do
        local v55 = v_u_1:getMainObject(v54)
        if not v55:GetAttribute("Owner") or p50 and (not p50 or v55:GetAttribute("Owner") == p50.Name) then
            continue
        end
        local v56 = (v54.Position - p49).Magnitude
        if v54.Name:lower():match("wheel") and (v56 <= 7.9 and v54.AssemblyAngularVelocity.Magnitude < 0.01 or v54.AssemblyAngularVelocity.Magnitude >= 0.01) then
            local v57 = v_u_1
            table.insert(v51, v57:getMainObject(v54))
            v53 = false
        else
            if not v52[v55.Name] then
                continue
            end
            local v58 = false
            local v59
            if v55.Name == "Wood_Door" then
                v59 = v_u_5.new(v55:GetPivot() + Vector3.new(0, 2, 0), v55.Hitbox.Size + Vector3.new(0, 4, 0) + Vector3.new(-0.1, -0.1, 8)):CastPoint(p49) and true or v58
            else
                v59 = v55.Name ~= "Trapdoor" and true or (v_u_5.new(v55:GetPivot(), v55.Hitbox.Size + Vector3.new(0, 16, 0)):CastPoint(p49) and true or v58)
            end
            if not v59 then
                continue
            end
            local v60 = v_u_1
            table.insert(v51, v60:getMainObject(v54))
            v53 = false
        end
    end
    return v51, v53
end
function v_u_1.setMinBuildHeight(_, p61) -- name: setMinBuildHeight
    -- upvalues: (ref) v_u_15
    v_u_15 = p61
end
function v_u_1.getMinBuildHeight(_) -- name: getMinBuildHeight
    -- upvalues: (ref) v_u_15
    return v_u_15
end
function v_u_1.getNeighborVoxels(_, p62, p63) -- name: getNeighborVoxels
    -- upvalues: (copy) v_u_1
    local v64 = v_u_1:getNearestVoxel(p62)
    local v65 = p63 == nil and 3.9 or (p63 - 0.1 or 3.9)
    local v66 = {}
    for v67 = -1, 1, 2 do
        local v68 = v65 * v67
        local v69 = v64 + Vector3.new(v68, 0, 0)
        table.insert(v66, v69)
        local v70 = v65 * v67
        local v71 = v65 * v67
        local v72 = v64 + Vector3.new(v70, v71, 0)
        table.insert(v66, v72)
        local v73 = v65 * v67
        local v74 = -v65 * v67
        local v75 = v64 + Vector3.new(v73, v74, 0)
        table.insert(v66, v75)
        local v76 = v65 * v67
        local v77 = v65 * v67
        local v78 = v65 * v67
        local v79 = v64 + Vector3.new(v76, v77, v78)
        table.insert(v66, v79)
        local v80 = v65 * v67
        local v81 = v65 * v67
        local v82 = -v65 * v67
        local v83 = v64 + Vector3.new(v80, v81, v82)
        table.insert(v66, v83)
        local v84 = -v65 * v67
        local v85 = v65 * v67
        local v86 = v65 * v67
        local v87 = v64 + Vector3.new(v84, v85, v86)
        table.insert(v66, v87)
        local v88 = v65 * v67
        local v89 = -v65 * v67
        local v90 = v65 * v67
        local v91 = v64 + Vector3.new(v88, v89, v90)
        table.insert(v66, v91)
        local v92 = v65 * v67
        local v93 = v64 + Vector3.new(0, v92, 0)
        table.insert(v66, v93)
        local v94 = v65 * v67
        local v95 = v65 * v67
        local v96 = v64 + Vector3.new(0, v94, v95)
        table.insert(v66, v96)
        local v97 = v65 * v67
        local v98 = -v65 * v67
        local v99 = v64 + Vector3.new(0, v97, v98)
        table.insert(v66, v99)
        local v100 = v65 * v67
        local v101 = v64 + Vector3.new(0, 0, v100)
        table.insert(v66, v101)
        local v102 = v65 * v67
        local v103 = v65 * v67
        local v104 = v64 + Vector3.new(v102, 0, v103)
        table.insert(v66, v104)
        local v105 = v65 * v67
        local v106 = -v65 * v67
        local v107 = v64 + Vector3.new(v105, 0, v106)
        table.insert(v66, v107)
    end
    for v108, v109 in ipairs(v66) do
        v66[v108] = v_u_1:getNearestVoxel(v109)
    end
    return v66
end
function v_u_1.getBounds(_) -- name: getBounds
    -- upvalues: (ref) v_u_11, (ref) v_u_12, (ref) v_u_13, (ref) v_u_14, (ref) v_u_16
    return {
        ["X"] = { v_u_11, v_u_12 },
        ["Z"] = { v_u_13, v_u_14 },
        ["Margin"] = v_u_16
    }
end
function v_u_1.setBounds(_, p110) -- name: setBounds
    -- upvalues: (ref) v_u_11, (ref) v_u_12, (ref) v_u_13, (ref) v_u_14, (ref) v_u_16
    if p110.xMinBound then
        v_u_11 = p110.xMinBound
    end
    if p110.xMaxBound then
        v_u_12 = p110.xMaxBound
    end
    if p110.zMinBound then
        v_u_13 = p110.zMinBound
    end
    if p110.zMaxBound then
        v_u_14 = p110.zMaxBound
    end
    if p110.Margin then
        v_u_16 = p110.Margin
    end
end
function v_u_1.setModelTransparency(_, p111, p112) -- name: setModelTransparency
    for _, v113 in ipairs(p111:GetDescendants()) do
        if not v113:IsA("BasePart") then
            continue
        end
        v113.Transparency = p112
    end
end
function v_u_1.setModelCanCollide(_, p114, p115) -- name: setModelCanCollide
    for _, v116 in ipairs(p114:GetDescendants()) do
        if not v116:IsA("BasePart") then
            continue
        end
        v116.CanCollide = p115
    end
end
function v_u_1.setModelAnchor(_, p117, p118) -- name: setModelAnchor
    for _, v119 in ipairs(p117:GetDescendants()) do
        if not v119:IsA("BasePart") then
            continue
        end
        v119.Anchored = p118
    end
end
function v_u_1.getMainObject(_, p120) -- name: getMainObject
    if p120 then
        if p120:IsA("Model") then
            if not p120.PrimaryPart then
                p120.PrimaryPart = p120.Hitbox
            end
            return p120
        end
        if p120:IsA("BasePart") and (p120.Parent ~= nil and p120.Parent:IsA("Model")) then
            return p120.Parent
        end
        if p120:IsA("BasePart") then
            return p120
        end
    end
end
function v_u_1.getPrimaryPart(_, p121) -- name: getPrimaryPart
    if p121 then
        if p121:IsA("Model") then
            if not p121.PrimaryPart then
                p121.PrimaryPart = p121.Hitbox
            end
            return p121.PrimaryPart
        end
        if p121:IsA("BasePart") and (p121.Parent ~= nil and (p121.Parent:IsA("Model") and p121.Parent:FindFirstChild("Hitbox"))) then
            return p121.Parent.Hitbox
        end
        if p121:IsA("BasePart") then
            return p121
        end
    end
end
function v_u_1.getHitbox(_, p122) -- name: getHitbox
    if p122 then
        if p122:IsA("BasePart") and (p122.Parent and p122.Parent:IsA("Model")) then
            return p122.Parent.PrimaryPart
        end
        if p122:IsA("Model") then
            return p122.PrimaryPart
        end
        if p122:IsA("BasePart") then
            return p122
        end
    end
end
function v_u_1.setTemplateBlockCFrame(_, p123, p124) -- name: setTemplateBlockCFrame
    -- upvalues: (copy) v_u_1
    if p123:IsA("Model") then
        p123.PrimaryPart = p123.Hitbox
        p123:SetPrimaryPartCFrame(p124)
    else
        v_u_1:getHitbox(p123).CFrame = p124
    end
end
local v_u_125 = {}
local v_u_126 = {}
local v_u_127 = {}
local v_u_128 = {}
local v_u_129 = {}
function v_u_1.hasSharePermission(_, p130, p131, p132) -- name: hasSharePermission
    -- upvalues: (copy) v_u_128, (copy) v_u_129
    if p130 == "EditPerms" then
        if v_u_128[p132] or p132 == "" then
            if p132 == "" or v_u_128[p132] == "All" then
                return true
            end
            if v_u_128[p132][p131] == true then
                return true
            end
            if p132 == p131 then
                return true
            end
        end
    elseif p130 == "ShareElectricityPerms" and (v_u_129[p132] or (p132 == "" or game.Players:FindFirstChild(p131) and game.Players[p131].Team == game.Teams.Smiling)) then
        if p132 == "" or v_u_129[p132] == "All" then
            return true
        end
        if v_u_129[p132][p131] == true then
            return true
        end
        if p132 == p131 then
            return true
        end
    end
    return nil
end
local v_u_133 = false
function v_u_1.initializePartnerService() -- name: initializePartnerService
    -- upvalues: (ref) v_u_133, (copy) v_u_128, (copy) v_u_129
    if not v_u_133 then
        v_u_133 = true
        game.Players.PlayerRemoving:Connect(function(p134)
            -- upvalues: (ref) v_u_128, (ref) v_u_129
            if v_u_128[p134.Name] then
                v_u_128[p134.Name] = nil
            end
            if v_u_129[p134.Name] then
                v_u_129[p134.Name] = nil
            end
        end)
    end
end
function v_u_1.createNewPartnership(p135, p136) -- name: createNewPartnership
    -- upvalues: (copy) v_u_126
    local v137 = nil
    for _, v138 in pairs(v_u_126) do
        if v138.Owner ~= p135.Name then
            continue
        end
        v137 = v138
    end
    for _, v139 in pairs(v_u_126) do
        if v137 == nil or v139.Owner == v137.Owner then
            if v137 ~= nil then
                continue
            end
            for v140, v141 in pairs(v139.Members) do
                if v141 ~= p136.Name then
                    continue
                end
                table.remove(v139.Members, v140)
            end
        else
            for v142, v143 in pairs(v139.Members) do
                if v143 ~= p136.Name then
                    continue
                end
                table.remove(v139.Members, v142)
            end
        end
    end
    if v137 == nil then
        v137 = {
            ["Owner"] = p135.Name,
            ["Members"] = { p135.Name, p136.Name }
        }
        local v144 = v_u_126
        table.insert(v144, v137)
    elseif v137 ~= nil then
        local v145 = v137.Members
        local v146 = p136.Name
        table.insert(v145, v146)
    end
    script.PartnershipEvent:Fire(p135.UserId, p136.UserId)
    game.ReplicatedStorage.RemoteEvent.MessageEvent:FireClient(p135, "You are now grouped with " .. p136.Name .. "\n\n")
    game.ReplicatedStorage.RemoteEvent.MessageEvent:FireClient(p136, "You are now grouped with " .. p135.Name .. "\n\n")
    for _, v147 in pairs(v137.Members) do
        if not game.Players:FindFirstChild(v147) then
            continue
        end
        script.PartnerShipRemoteEvent:FireClient(game.Players[v147], p136, "Accept")
        script.PartnerShipRemoteEvent:FireClient(game.Players[v147], v137.Members)
    end
    script.PartnerShipRemoteEvent:FireClient(p135, p136, "Accept")
    script.PartnerShipRemoteEvent:FireClient(p136, p135, "Accept")
end
function v_u_1.requestPartnership(p148, p149) -- name: requestPartnership
    -- upvalues: (copy) v_u_127
    script.PartnerShipRemoteEvent:FireClient(p149, p148, "Request")
    v_u_127[p148.UserId] = p149.UserId
end
function v_u_1.ownerIsPartner(_, p150, p151) -- name: ownerIsPartner
    -- upvalues: (copy) v_u_126, (ref) v_u_125
    if game["Run Service"]:IsServer() then
        for _, v152 in pairs(v_u_126) do
            local v153 = false
            local v154 = false
            for _, v155 in pairs(v152.Members) do
                v153 = v155 == p150 and true or v153
                if v155 ~= p151 then
                    continue
                end
                v154 = true
            end
            if not (v153 and v154) then
                break
            end
            return true
        end
    elseif game["Run Service"]:IsClient() then
        local v156 = false
        local v157 = false
        for _, v158 in pairs(v_u_125) do
            v156 = v158 == p150 and true or v156
            v157 = v158 == p151 and true or v157
            if not (v156 and v157) then
                continue
            end
            return true
        end
    end
    return false
end
function v_u_1.initializeBuildInventories(_) -- name: initializeBuildInventories
    -- upvalues: (copy) v_u_1
    for _, v159 in ipairs(game.Players:GetPlayers()) do
        v_u_1:initializeBuildInventory(v159)
    end
end
function v_u_1.initializeBuildInventory(_, p160) -- name: initializeBuildInventory
    -- upvalues: (copy) v_u_1, (ref) v_u_9
    local v161 = v_u_1:getBuildData(p160)
    if not v_u_9[p160.UserId] then
        if v161 then
            v_u_9[p160.UserId] = {}
            for v162, v163 in v161 do
                if typeof(v163) ~= "table" then
                    continue
                end
                v_u_9[p160.UserId][v162] = {
                    ["Owned"] = v163.Owned,
                    ["Amount"] = v163.Amount
                }
            end
        end
    end
end
function v_u_1.modifyBuildInventory(_, p164, p165, p166) -- name: modifyBuildInventory
    -- upvalues: (ref) v_u_9, (copy) v_u_2
    if v_u_9[p164.UserId] then
        v_u_9[p164.UserId][p165].Amount = p166
        local v167 = v_u_2:getTool(p164, "Build")
        if v167 then
            v167.Blocks[p165].Value = v_u_9[p164.UserId][p165].Amount
        end
    end
end
function v_u_1.getBuildInventory(_, p168) -- name: getBuildInventory
    -- upvalues: (ref) v_u_9
    if v_u_9[p168.UserId] then
        return v_u_9[p168.UserId]
    end
end
function v_u_1.inventoryHasBlockStocked(_, p169, p170) -- name: inventoryHasBlockStocked
    -- upvalues: (ref) v_u_9
    if v_u_9[p169.UserId] then
        local v171 = v_u_9[p169.UserId][p170]
        if v171 then
            v171 = v_u_9[p169.UserId][p170].Amount > 0
        end
        return v171
    end
end
function v_u_1.clearBuildInventories(_) -- name: clearBuildInventories
    -- upvalues: (ref) v_u_9
    local v172 = v_u_9
    table.clear(v172)
    v_u_9 = {}
end
function v_u_1.clearBuildInventory(_, p173) -- name: clearBuildInventory
    -- upvalues: (ref) v_u_9
    if v_u_9[p173.UserId] then
        v_u_9[p173.UserId] = nil
    end
end
function v_u_1.printBuildData(_, p174, p175) -- name: printBuildData
    if p175 then
        print(p174.Name, "\'s Build Data\n------------")
        for v176, v177 in p175 do
            if typeof(v177) == "table" then
                print(v176, v177.Owned, v177.Amount)
            else
                warn(v176, v177)
            end
        end
    else
        warn(p174.Name, "\'s Build Data Doesn\'t Exist!")
    end
end
function v_u_1.initializeBuildData(_, p178) -- name: initializeBuildData
    -- upvalues: (copy) v_u_1
    local v179 = v_u_1:getBuildModule(p178)
    local v180 = {}
    for v181, v182 in pairs(v_u_1.blockInfo) do
        v180[v181] = {
            ["Owned"] = v182.Default or false,
            ["Amount"] = v182.DefaultQT or 0
        }
    end
    v179.Data = v180
    v_u_1:replicateBuildData(p178)
end
function v_u_1.saveBuildData(_, p183) -- name: saveBuildData
    -- upvalues: (copy) v_u_1, (copy) v_u_4
    local v184 = v_u_1:getBuildModule(p183)
    if v184.Data and v_u_4.Universe:GetGamemode() == "Build And Survive" then
        v184.Data.SaveStamp = os.time()
    end
    return v184.Data
end
function v_u_1.loadBuildData(_, p185, p186) -- name: loadBuildData
    -- upvalues: (copy) v_u_1, (copy) v_u_4, (copy) v_u_17, (copy) v_u_7
    local v187 = v_u_1:getBuildModule(p185)
    if p186 then
        if p186.SaveStamp and (os.time() - p186.SaveStamp > 86400 and v_u_4.Universe:GetGamemode() == "Build And Survive") then
            local v188 = os.time() - p186.SaveStamp
            local v189 = {}
            for v190, v191 in p186 do
                if not (v_u_1.blockInfo[v190] and v191.Amount) then
                    continue
                end
                local v192 = v191.Amount
                local v193 = v191.Amount
                local v194 = v_u_1.blockInfo[v190]
                if v194 then
                    local v195 = v194.DecayType
                    if v195 == v_u_17.Basic then
                        local v196 = v194.DefaultQT
                        local v197 = v194.MAX_QT * 0.1
                        local v198 = v196 + math.ceil(v197)
                        v193 = math.min(v193, v198)
                    elseif v195 == v_u_17.Giver then
                        v193 = 0
                    elseif v195 == v_u_17.Special then
                        local v199 = v188 / 86400
                        local v200 = math.log(v199) * 0.2 + 0.2
                        local v201 = v193 * (1 - math.clamp(v200, 0, 1))
                        v193 = math.round(v201)
                    else
                        v193 = nil
                    end
                end
                v191.Amount = v193
                local v202 = v192 - v191.Amount
                local v203 = math.max(0, v202)
                if v203 <= 0 then
                    continue
                end
                local v204 = {
                    ["BlockName"] = v190,
                    ["Image"] = v_u_1.blockInfo[v190].Image,
                    ["AmountRemoved"] = v203
                }
                table.insert(v189, v204)
            end
            p186.SaveStamp = nil
            if #v189 > 0 then
                game.ReplicatedStorage.RemoteEvent.ClubRadio:FireClient(p185, "BlocksLostGui", {
                    ["Trimmed"] = v189,
                    ["TimeMissing"] = v188
                })
            end
        end
        for v205, v206 in v_u_1.blockInfo do
            if p186[v205] == nil then
                p186[v205] = {
                    ["Owned"] = v206.Default or false,
                    ["Amount"] = v206.DefaultQT or 0
                }
            else
                if not v206.Default then
                    continue
                end
                p186[v205] = {
                    ["Owned"] = true,
                    ["Amount"] = nil,
                    ["Amount"] = p186[v205].Amount or v206.DefaultQT
                }
            end
        end
        if v_u_4.Universe:GetGamemode() == "Build And Survive" then
            p186.SaveStamp = nil
        end
        v187.Data = p186
    end
    if p185:FindFirstChild("Stats") then
        local v207 = p185.Stats
        local v208 = v_u_7.vipID
        if v207:FindFirstChild((tostring(v208))) then
            local v209 = p185.Stats
            local v210 = v_u_7.vipID
            if v209[tostring(v210)].Value then
                v187.Data.TNT.Owned = true
            else
                local v211 = p185.Stats
                local v212 = v_u_4.GamePassIDs.newVipID
                if not v211[tostring(v212)].Value then
                    v_u_1:replicateBuildData(p185)
                    if game["Run Service"]:IsStudio() then
                        p185.Stats.SmileCoins.Value = 500000
                    end
                    return
                end
                v187.Data.TNT.Owned = true
            end
            v_u_1:replicateBuildData(p185)
            if game["Run Service"]:IsStudio() then
                p185.Stats.SmileCoins.Value = 500000
            end
        else
            v_u_1:replicateBuildData(p185)
            if game["Run Service"]:IsStudio() then
                p185.Stats.SmileCoins.Value = 500000
            end
        end
    else
        v_u_1:replicateBuildData(p185)
        if game["Run Service"]:IsStudio() then
            p185.Stats.SmileCoins.Value = 500000
        end
        return
    end
end
function v_u_1.clearBuildData(_, p213) -- name: clearBuildData
    -- upvalues: (copy) v_u_1
    local v214 = v_u_1:getBuildModule(p213)
    if v214.Data then
        v214.Data = nil
    end
end
function v_u_1.getBuildModule(_, p215) -- name: getBuildModule
    return require(p215.Stats.BuildData)
end
function v_u_1.getBuildData(_, p216) -- name: getBuildData
    -- upvalues: (copy) v_u_1
    return v_u_1:getBuildModule(p216).Data
end
function v_u_1.replicateBuildData(_, p217) -- name: replicateBuildData
    -- upvalues: (copy) v_u_6, (copy) v_u_1
    local v218 = v_u_6(v_u_1:getBuildData(p217))
    if v218 then
        script.BuildDataEvent:FireClient(p217, v218)
    else
        warn("Tried to replicated build data, but does not exist.", p217)
    end
end
function v_u_1.buyBlock(_, p219, p220) -- name: buyBlock
    -- upvalues: (copy) v_u_1, (ref) v_u_8, (ref) v_u_9, (copy) v_u_2
    if game["Run Service"]:IsServer() then
        local v221 = v_u_1:getBuildModule(p219)
        if v_u_1.blockInfo[p220] then
            if v221.Data[p220].Owned == true then
                if p219.Stats.SmileCoins.Value >= v_u_1.blockInfo[p220].SmileCoins then
                    if v221.Data[p220].Amount < v_u_1.blockInfo[p220].MAX_QT then
                        v_u_8:Transaction(p219, -1 * v_u_1.blockInfo[p220].SmileCoins, "SmileCoins", "Block", p220, true)
                        if v221.Data[p220].Amount ~= nil then
                            local v222 = v221.Data[p220]
                            v222.Amount = v222.Amount + 1
                            if v_u_9[p219.UserId][p220] == nil then
                                v_u_9[p219.UserId][p220] = {
                                    ["Owned"] = true,
                                    ["Amount"] = 1
                                }
                            else
                                local v223 = v_u_9[p219.UserId][p220]
                                v223.Amount = v223.Amount + 1
                                local v224 = v_u_2:getTool(p219, "Build")
                                if v224 then
                                    v224.Blocks[p220].Value = v_u_9[p219.UserId][p220].Amount
                                end
                            end
                        end
                    end
                    v_u_1:replicateBuildData(p219)
                    return
                end
            elseif p219.Stats.SmileCoins.Value >= v_u_1.blockInfo[p220].Unlock_SmileCoins then
                v_u_8:Transaction(p219, -1 * v_u_1.blockInfo[p220].Unlock_SmileCoins, "SmileCoins", "Block", p220, true)
                v221.Data[p220].Owned = true
                v_u_1:replicateBuildData(p219)
                return
            end
        end
    elseif game["Run Service"]:IsClient() then
        script.BuyBlockEvent:FireServer(p220)
    end
end
function v_u_1.getSmileChance(_, p225) -- name: getSmileChance
    -- upvalues: (copy) v_u_2
    local v226 = 1
    local v227 = {}
    if v_u_2:playerHasHRP(p225) then
        for _, v228 in workspace.Blocks:GetChildren() do
            if not v228:IsA("SpawnLocation") or v228.Name ~= "InfectedSpawnBuildAndSurvive" then
                continue
            end
            table.insert(v227, v228)
        end
        for _, v229 in workspace.Map.Spawns:GetChildren() do
            if not v229:IsA("SpawnLocation") or v229.Name ~= "InfectedSpawnBuildAndSurvive" then
                continue
            end
            table.insert(v227, v229)
        end
        local v230 = p225.Character
        if v230 then
            v230 = p225.Character:FindFirstChild("HumanoidRootPart")
        end
        if v230 then
            for _, v231 in v227 do
                local v232 = v231.Position
                local v233 = v230.Position.X
                local v234 = v231.Position.Y
                local v235 = v230.Position.Z
                local v236 = (v232 - Vector3.new(v233, v234, v235)).Magnitude
                local v237 = 59 - v236
                if v236 >= 59 then
                    continue
                end
                local v238 = v226 + v237 / 2
                v226 = math.clamp(v238, 1, 59)
            end
            local v239 = RaycastParams.new()
            v239.FilterDescendantsInstances = { p225.Character, workspace.CurrentCamera, workspace.Particles }
            if not workspace:Raycast(v230.Position, Vector3.new(0, 100, 0), v239) then
                v226 = v226 + 10
            end
        end
    end
    return math.round(v226)
end
function v_u_1.resetWinStreak(_, p240) -- name: resetWinStreak
    -- upvalues: (copy) v_u_1
    v_u_1.WinStreaks[p240] = 0
end
function v_u_1.incrementWinStreak(_, p241) -- name: incrementWinStreak
    -- upvalues: (copy) v_u_1
    if not v_u_1.WinStreaks[p241] then
        v_u_1.WinStreaks[p241] = 0
    end
    local v242 = v_u_1.WinStreaks
    v242[p241] = v242[p241] + 1
end
function v_u_1.getWinStreak(_, p243) -- name: getWinStreak
    -- upvalues: (copy) v_u_1
    if not v_u_1.WinStreaks[p243] then
        v_u_1.WinStreaks[p243] = 0
    end
    return v_u_1.WinStreaks[p243]
end
if game["Run Service"]:IsServer() then
    for _, v244 in game.Players:GetPlayers() do
        v_u_128[v244.Name] = "None"
        v_u_129[v244.Name] = "All"
    end
    game.Players.PlayerAdded:Connect(function(p245)
        -- upvalues: (copy) v_u_128, (copy) v_u_129, (copy) v_u_1
        v_u_128[p245.Name] = "None"
        v_u_129[p245.Name] = "All"
        v_u_1.WinStreaks[p245] = 0
    end)
    game.Players.PlayerRemoving:Connect(function(p246)
        -- upvalues: (copy) v_u_128, (copy) v_u_129, (copy) v_u_1
        v_u_128[p246.Name] = nil
        v_u_129[p246.Name] = nil
        if v_u_1.WinStreaks[p246] then
            v_u_1.WinStreaks[p246] = nil
        end
    end)
    script.BuyBlockEvent.OnServerEvent:Connect(function(p247, p248)
        -- upvalues: (copy) v_u_1
        v_u_1:buyBlock(p247, p248)
    end)
    script.PartnerShipRemoteEvent.OnServerEvent:Connect(function(p249, p250)
        -- upvalues: (copy) v_u_129, (copy) v_u_128
        if typeof(p250) == "table" then
            local v251 = p250.Permission
            if typeof(v251) == "string" and p250.Player then
                if p250.Permission == "ShareElectricityPerms" then
                    local v252 = p250.Player
                    if p250.Player == "All" and (p250.Value == "All" or p250.Value == "None") then
                        local v253 = v_u_129[p249.Name]
                        if typeof(v253) == "table" then
                            v_u_129[p249.Name] = p250.Value
                            return
                        end
                        if v_u_129[p249.Name] == "All" then
                            v_u_129[p249.Name] = "None"
                            return
                        end
                        if v_u_129[p249.Name] == "None" then
                            v_u_129[p249.Name] = "All"
                            return
                        end
                    elseif game.Players:FindFirstChild(v252) then
                        if v_u_129[p249.Name] == "All" then
                            local v254 = v_u_129[p249.Name]
                            if typeof(v254) == "string" then
                                v_u_129[p249.Name] = {}
                            end
                            for _, v255 in game.Players:GetPlayers() do
                                v_u_129[p249.Name][v255.Name] = true
                            end
                        elseif v_u_129[p249.Name] == "None" then
                            local v256 = v_u_129[p249.Name]
                            if typeof(v256) == "string" then
                                v_u_129[p249.Name] = {}
                            end
                            for _, v257 in game.Players:GetPlayers() do
                                v_u_129[p249.Name][v257.Name] = false
                            end
                        end
                        v_u_129[p249.Name][v252] = p250.Value or false
                        return
                    end
                elseif p250.Permission == "EditPerms" then
                    local v258 = p250.Player
                    if v258 == "All" and (p250.Value == "All" or p250.Value == "None") then
                        local v259 = v_u_128[p249.Name]
                        if typeof(v259) == "table" then
                            v_u_128[p249.Name] = p250.Value
                            return
                        end
                        if v_u_128[p249.Name] == "All" then
                            v_u_128[p249.Name] = "None"
                            return
                        end
                        if v_u_128[p249.Name] == "None" then
                            v_u_128[p249.Name] = "All"
                            return
                        end
                    elseif game.Players:FindFirstChild(v258) then
                        if v_u_128[p249.Name] == "All" then
                            local v260 = v_u_128[p249.Name]
                            if typeof(v260) == "string" then
                                v_u_128[p249.Name] = {}
                            end
                            for _, v261 in game.Players:GetPlayers() do
                                v_u_128[p249.Name][v261.Name] = true
                            end
                        elseif v_u_128[p249.Name] == "None" then
                            local v262 = v_u_128[p249.Name]
                            if typeof(v262) == "string" then
                                v_u_128[p249.Name] = {}
                            end
                            for _, v263 in game.Players:GetPlayers() do
                                v_u_128[p249.Name][v263.Name] = false
                            end
                        end
                        v_u_128[p249.Name][v258] = p250.Value or false
                        return
                    end
                elseif p250.Permission == "GetPerms" then
                    script.PartnerShipRemoteEvent:FireClient(p249, v_u_128[p249.Name], v_u_129[p249.Name])
                end
            end
        end
    end)
elseif game["Run Service"]:IsClient() then
    script.PartnerShipRemoteEvent.OnClientEvent:Connect(function(p264)
        -- upvalues: (ref) v_u_125
        if typeof(p264) == "table" and #p264 > 0 then
            local v265 = p264[1]
            if typeof(v265) == "string" then
                v_u_125 = p264
            end
        end
    end)
    script.BuildService.OnClientEvent:Connect(function(p266, p267)
        -- upvalues: (ref) v_u_11, (ref) v_u_12, (ref) v_u_13, (ref) v_u_14
        if p266 == "UpdateBounds" and typeof(p267) == "table" then
            local v268 = p267.xMinBound
            local v269 = p267.xMaxBound
            local v270 = p267.zMinBound
            local v271 = p267.zMaxBound
            v_u_11 = v268
            v_u_12 = v269
            v_u_13 = v270
            v_u_14 = v271
        end
    end)
    script.BuildDataEvent.OnClientEvent:Connect(function(p272)
        -- upvalues: (copy) v_u_1
        v_u_1:getBuildModule(game.Players.LocalPlayer).Data = p272
    end)
end
return v_u_1
