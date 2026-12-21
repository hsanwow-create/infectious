local v_u_1 = require(game.ReplicatedStorage.Modules.GameInfo)
local v_u_75 = {
    ["InfectedSpeed"] = 18,
    ["ChristmasDate"] = {
        ["year"] = 2026,
        ["month"] = 12,
        ["day"] = 25,
        ["hour"] = 0
    },
    ["timeUntilDate"] = function(_, p2) -- name: timeUntilDate
        -- upvalues: (copy) v_u_75
        local v3 = os.date("!*t")
        local v4 = os.time(v3)
        local v5 = os.time(p2)
        v_u_75:secondsToDateTable(v5 - v4)
        return v5 - v4
    end,
    ["timeSinceDate"] = function(_, p6) -- name: timeSinceDate
        return os.time(os.date("!*t")) - os.time(p6)
    end,
    ["roundBy"] = function(_, p7, p8) -- name: roundBy
        local v9 = p7 / p8 + 0.5
        return math.floor(v9) * p8
    end,
    ["getJSONStringValue"] = function(_, _, p10) -- name: getJSONStringValue
        if p10.Value then
            return game.HttpService:JSONDecode(p10.Value)
        end
    end,
    ["setJSONStringValue"] = function(_, _, p11, p12, p13) -- name: setJSONStringValue
        if p11.Value then
            local v14 = game.HttpService:JSONDecode(p11.Value)
            v14[p12] = p13
            p11.Value = game.HttpService:JSONEncode(v14)
            return v14
        end
    end,
    ["trim"] = function(_, p15) -- name: trim
        return p15:gsub("^%s*(.-)%s*$", "%1")
    end,
    ["toolHandOut"] = function(_, p16, p17, p18) -- name: toolHandOut
        if p16 and p17 then
            if p18 then
                local v19 = p16.Parent:FindFirstChild("Animate")
                if v19 then
                    v19 = v19:FindFirstChild("toolnone")
                end
                local v20
                if v19 then
                    v20 = v19:FindFirstChild("ToolNoneAnim")
                else
                    v20 = v19
                end
                if v20 then
                    v20.Parent = p16
                    p16:FindFirstChild("Animation"):Clone().Parent = v19
                    return
                end
            else
                local v21 = p17:FindFirstChild("Animate")
                if v21 then
                    v21 = v21:FindFirstChild("toolnone")
                end
                local v22
                if v21 then
                    v22 = v21:FindFirstChild("ToolNoneAnim")
                else
                    v22 = v21
                end
                if v22 then
                    v22.Parent = v21
                    v21:FindFirstChild("Animation"):Destroy()
                end
            end
        end
    end,
    ["placeMarker"] = function(_, p23, p24) -- name: placeMarker
        local v25 = Instance.new("Part")
        v25.Anchored = true
        v25.CanCollide = false
        v25.Transparency = 0.65
        v25.Size = Vector3.new(1, 1, 1)
        v25.Shape = "Ball"
        v25.CanQuery = false
        v25.CanTouch = false
        v25.CastShadow = false
        v25.Position = p23
        v25.Material = "Neon"
        v25.Parent = workspace:FindFirstChild("Particles") or workspace
        v25.Color = p24 or Color3.new(1, 1, 1)
        return v25
    end,
    ["showRay"] = function(_, p26, p27, p28, p29) -- name: showRay
        local v30 = script:FindFirstChild("Ray"):Clone()
        if v30 then
            v30.Transparency = 0.5
            v30.Material = Enum.Material.Neon
            v30.Size = Vector3.new(0.5, p28, 0.5)
            v30.CFrame = CFrame.new(p26 + p27 * p28 / 2, p26 + p27 * p28) * CFrame.Angles(-1.5707963267948966, 0, 0)
            v30.Color = p29 or Color3.new(1, 1, 1)
            v30.CanQuery = false
            local v31 = Instance.new("SpecialMesh")
            v31.MeshId = "rbxassetid://16231432533"
            v31.Scale = Vector3.new(1, p28, 1)
            v31.Offset = Vector3.new(0, p28, 0)
            v31.Parent = v30
            v30.Parent = workspace:FindFirstChild("Particles") or workspace
            return v30
        end
    end,
    ["showBlockcast"] = function(_, p32, p33, p34, p35) -- name: showBlockcast
        -- upvalues: (copy) v_u_75
        local v36 = p34.Magnitude
        if v36 > 0 then
            local v37 = Instance.new("Model")
            v37.Name = "BlockcastDebug"
            local v38 = v_u_75:placeMarker(Vector3.new(0, 0, 0), p35)
            v38.Shape = "Block"
            v38.Name = "SweptBlockVolume"
            local v39 = p33.X
            local v40 = p33.Y
            local v41 = p33.Z + v36
            v38.Size = Vector3.new(v39, v40, v41)
            v38.CFrame = CFrame.new(p32.Position + p34 / 2) * p32.Rotation
            v38.Parent = v37
            local v42 = v_u_75:placeMarker(Vector3.new(0, 0, 0), p35)
            v38.Shape = "Block"
            v42.Name = "StartBlock"
            v42.Transparency = 0.8
            v42.Size = p33
            v42.CFrame = p32
            v42.Parent = v37
            local v43 = v_u_75:placeMarker(Vector3.new(0, 0, 0), p35)
            v38.Shape = "Block"
            v43.Name = "EndBlock"
            v43.Transparency = 0.8
            v43.Size = p33
            v43.CFrame = CFrame.new(p32.Position + p34) * p32.Rotation
            v43.Parent = v37
            v37.Parent = workspace:FindFirstChild("Particles") or workspace
            return v37
        end
    end,
    ["_cframeWithYAxis"] = function(_, p44, p45) -- name: _cframeWithYAxis
        local v46 = p45.Unit
        local v47 = Vector3.new(0, 1, 0)
        local v48 = v46:Dot(v47)
        local v49 = (math.abs(v48) > 0.99 and Vector3.new(1, 0, 0) or v47):Cross(v46).Unit
        local v50 = v49:Cross(v46).Unit
        return CFrame.fromMatrix(p44, v49, v46, v50)
    end,
    ["showSpherecast"] = function(_, p51, p52, p53, p54) -- name: showSpherecast
        -- upvalues: (copy) v_u_75
        local v55 = p53.Magnitude
        if v55 > 0 then
            local v56 = p53.Unit
            local v57 = p52 * 2
            local v58 = Instance.new("Model")
            v58.Name = "SpherecastDebug"
            local v59 = v_u_75:placeMarker(Vector3.new(0, 0, 0), p54)
            v59.Name = "SpherecastBody"
            v59.Shape = Enum.PartType.Cylinder
            v59.Size = Vector3.new(v57, v55, v57)
            v59.CFrame = v_u_75:_cframeWithYAxis(p51 + p53 / 2, v56)
            v59.Parent = v58
            local v60 = v_u_75:placeMarker(Vector3.new(0, 0, 0), p54)
            v60.Name = "StartSphere"
            v60.Shape = Enum.PartType.Ball
            v60.Size = Vector3.new(v57, v57, v57)
            v60.CFrame = CFrame.new(p51)
            v60.Transparency = 0.55
            v60.Parent = v58
            local v61 = v_u_75:placeMarker(Vector3.new(0, 0, 0), p54)
            v61.Name = "EndSphere"
            v61.Shape = Enum.PartType.Ball
            v61.Size = Vector3.new(v57, v57, v57)
            v61.CFrame = CFrame.new(p51 + p53)
            v61.Transparency = 0.55
            v61.Parent = v58
            v58.Parent = workspace:FindFirstChild("Particles") or workspace
            return v58
        end
    end,
    ["placeBoundingBox"] = function(_, p62, p63, p64) -- name: placeBoundingBox
        local v65 = Instance.new("Part")
        v65.Anchored = true
        v65.CanCollide = false
        v65.Material = Enum.Material.Neon
        v65.Transparency = 0.5
        v65.CanQuery = false
        v65.Size = p63 or Vector3.new(1, 1, 1)
        v65.CFrame = p62
        v65.Parent = workspace:FindFirstChild("Particles") or workspace
        v65.Color = p64 or Color3.new(1, 1, 1)
        return v65
    end,
    ["raycastThrough"] = function(_, p66, p67, p68, p69) -- name: raycastThrough
        local v70 = p69 or RaycastParams.new()
        v70.FilterType = Enum.RaycastFilterType.Exclude
        local v71 = table.clone(v70.FilterDescendantsInstances)
        local v72 = {}
        while true do
            v70.FilterDescendantsInstances = v71
            local v73 = workspace:Raycast(p66, p67, v70)
            if not v73 then
                break
            end
            table.insert(v72, v73)
            if p68(v73) then
                break
            end
            local v74 = v73.Instance
            table.insert(v71, v74)
        end
        return v72
    end
}
local v_u_76 = {}
function v_u_75.setupAdjustibleScrollingFrame(_, p_u_77, p_u_78) -- name: setupAdjustibleScrollingFrame
    -- upvalues: (copy) v_u_76
    local v_u_79 = p_u_77:FindFirstChildWhichIsA("UIGridStyleLayout") or p_u_77:FindFirstChildWhichIsA("UIListLayout")
    local v80 = v_u_79.AbsoluteContentSize
    p_u_77.CanvasSize = UDim2.new(0, 0, 0, v80.Y + p_u_78 or 0)
    if v_u_76[p_u_77] then
        if v_u_76[p_u_77] then
            v_u_76[p_u_77].OnDestroying:Disconnect()
            v_u_76[p_u_77].OnDestroying = nil
        end
        if v_u_76[p_u_77] then
            v_u_76[p_u_77].OnLayoutDestroying:Disconnect()
            v_u_76[p_u_77].OnLayoutDestroying = nil
        end
        if v_u_76[p_u_77] then
            v_u_76[p_u_77].OnChanged:Disconnect()
            v_u_76[p_u_77].OnChanged = nil
        end
        v_u_76[p_u_77] = nil
    end
    v_u_76[p_u_77] = {
        ["OnDestroying"] = p_u_77.Destroying:Connect(function()
            -- upvalues: (ref) v_u_76, (copy) p_u_77
            if v_u_76[p_u_77] then
                v_u_76[p_u_77].OnDestroying:Disconnect()
                v_u_76[p_u_77].OnDestroying = nil
            end
            if v_u_76[p_u_77] then
                v_u_76[p_u_77].OnLayoutDestroying:Disconnect()
                v_u_76[p_u_77].OnLayoutDestroying = nil
            end
            if v_u_76[p_u_77] then
                v_u_76[p_u_77].OnChanged:Disconnect()
                v_u_76[p_u_77].OnChanged = nil
            end
            v_u_76[p_u_77] = nil
        end),
        ["OnLayoutDestroying"] = p_u_77.Destroying:Connect(function()
            -- upvalues: (ref) v_u_76, (copy) p_u_77
            if v_u_76[p_u_77] then
                v_u_76[p_u_77].OnDestroying:Disconnect()
                v_u_76[p_u_77].OnDestroying = nil
            end
            if v_u_76[p_u_77] then
                v_u_76[p_u_77].OnLayoutDestroying:Disconnect()
                v_u_76[p_u_77].OnLayoutDestroying = nil
            end
            if v_u_76[p_u_77] then
                v_u_76[p_u_77].OnChanged:Disconnect()
                v_u_76[p_u_77].OnChanged = nil
            end
            v_u_76[p_u_77] = nil
        end),
        ["OnChanged"] = v_u_79:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            -- upvalues: (copy) v_u_79, (copy) p_u_77, (copy) p_u_78
            local v81 = v_u_79.AbsoluteContentSize
            p_u_77.CanvasSize = UDim2.new(0, 0, 0, v81.Y + p_u_78 or 0)
        end)
    }
    return v_u_76[p_u_77].OnChanged
end
function v_u_75.hasAdjustibleApplied(_, p82) -- name: hasAdjustibleApplied
    -- upvalues: (copy) v_u_76
    return v_u_76[p82]
end
function v_u_75.fetchIcon(_, p83, p84) -- name: fetchIcon
    return game:GetService("Players"):GetUserThumbnailAsync(p83, Enum.ThumbnailType.HeadShot, p84 or Enum.ThumbnailSize.Size352x352)
end
function v_u_75.characterHasHRP(_, p85) -- name: characterHasHRP
    return p85 and (p85:FindFirstChild("Humanoid") and p85.Humanoid.Torso) and true or false
end
function v_u_75.playerHasHRP(_, p86) -- name: playerHasHRP
    return p86 and (p86.Character and (p86.Character:FindFirstChild("Humanoid") and (p86.Character.Humanoid.Torso and p86.Character:FindFirstChild("HumanoidRootPart")))) and true or false
end
function v_u_75.partIsACharacter(_, p87, p88) -- name: partIsACharacter
    -- upvalues: (copy) v_u_75
    return v_u_75:getCharacterFromPart(p87, p88) and true or false
end
function v_u_75.getCharacterFromPart(_, p89, p90) -- name: getCharacterFromPart
    if p89 and (p89.Parent and p89.Parent:FindFirstChildWhichIsA("Humanoid")) then
        return p89.Parent
    elseif p90 and (p89 and (p89.Parent and (p89.Parent.Parent and p89.Parent.Parent:FindFirstChild("Humanoid")))) then
        return p89.Parent.Parent
    else
        return nil
    end
end
function v_u_75.getPlayerFromPart(_, p91, _) -- name: getPlayerFromPart
    -- upvalues: (copy) v_u_75
    return game.Players:GetPlayerFromCharacter(v_u_75:getCharacterFromPart(p91))
end
function v_u_75.partIsAPlayer(_, p92, p93) -- name: partIsAPlayer
    -- upvalues: (copy) v_u_75
    return v_u_75:partIsACharacter(p92, p93) and game.Players:GetPlayerFromCharacter(v_u_75:getCharacterFromPart(p92, p93)) and true or false
end
function v_u_75.playerCanSetInfected(_, p94) -- name: playerCanSetInfected
    -- upvalues: (copy) v_u_75
    return v_u_75:playerHasHRP(p94) and (p94.Character:FindFirstChild("Stats") and p94.Character.Stats:FindFirstChild("Infected")) and true or false
end
function v_u_75.playerHasCharacterStats(_, p95) -- name: playerHasCharacterStats
    -- upvalues: (copy) v_u_75
    if v_u_75:playerHasHRP(p95) and p95.Character:FindFirstChild("Stats") then
        local v96 = p95.Character.Stats
        if v96:FindFirstChild("Infected") and (v96:FindFirstChild("Ragdoll") and v96:FindFirstChild("Downed")) then
            return true
        end
    end
    return false
end
function v_u_75.characterHasCharacterStats(_, p97) -- name: characterHasCharacterStats
    -- upvalues: (copy) v_u_75
    if v_u_75:characterHasHRP(p97) and p97:FindFirstChild("Stats") then
        local v98 = p97.Stats
        if v98:FindFirstChild("Infected") and (v98:FindFirstChild("Ragdoll") and v98:FindFirstChild("Downed")) then
            return true
        end
    end
    return false
end
function v_u_75.stringtocf(_, p99) -- name: stringtocf
    local v100 = CFrame.new
    local v101 = p99:gsub(" ", "")
    return v100(table.unpack(v101:split(",")))
end
function v_u_75.stringtovec3(_, p102) -- name: stringtovec3
    local v103 = p102:gsub(" ", "")
    local v104 = table.unpack
    return Vector3.new(v104(v103:split(",")))
end
function v_u_75.hasTool(_, p105, p106) -- name: hasTool
    local v107 = p105.Backpack:FindFirstChild(p106) and true or false
    return p105.Character and p105.Character:FindFirstChild(p106) and true or v107
end
function v_u_75.isEquipped(_, p108, p109) -- name: isEquipped
    return p108.Character and (p108.Character:FindFirstChildWhichIsA("Tool") and p108.Character:FindFirstChildWhichIsA("Tool").Name == p109) and true or false
end
function v_u_75.getTool(_, p110, p111) -- name: getTool
    local v112
    if p110.Backpack:FindFirstChild(p111) then
        v112 = p110.Backpack[p111]
    else
        v112 = false
    end
    if p110.Character and p110.Character:FindFirstChild(p111) then
        v112 = p110.Character[p111]
    end
    return v112
end
function v_u_75.scaleModelWithJoints(_, p113, p114) -- name: scaleModelWithJoints
    local v115 = ((not p113:IsA("Model") or p113.PrimaryPart == nil or not p113.PrimaryPart.Position) and true or false) and (not (p113:IsA("Model") and p113:GetPivot().Position) and p113:FindFirstChildWhichIsA("BasePart"))
    if v115 then
        v115 = p113:FindFirstChildWhichIsA("BasePart").Position
    end
    for _, v116 in ipairs(p113:GetDescendants()) do
        if v116:IsA("BasePart") then
            v116.Size = v116.Size * p114
            local v117 = v116.Position - v115
            local v118 = v116.CFrame - v116.Position
            v116.CFrame = CFrame.new(v115 + v117 * p114) * v118
        else
            if not v116:IsA("JointInstance") then
                continue
            end
            local v119 = v116.C0.p * p114
            local v120, v121, v122 = v116.C0:ToEulerAnglesXYZ()
            local v123 = v116.C1.p * p114
            local v124, v125, v126 = v116.C1:ToEulerAnglesXYZ()
            v116.C0 = CFrame.new(v119) * CFrame.Angles(v120, v121, v122)
            v116.C1 = CFrame.new(v123) * CFrame.Angles(v124, v125, v126)
        end
    end
end
function v_u_75.canCollideModel(_, p127, p128) -- name: canCollideModel
    for _, v129 in ipairs(p127:GetDescendants()) do
        if not v129:IsA("BasePart") then
            continue
        end
        v129.CanCollide = p128
    end
end
function v_u_75.setMasslessModel(_, p130, p131) -- name: setMasslessModel
    for _, v132 in ipairs(p130:GetDescendants()) do
        if not v132:IsA("BasePart") then
            continue
        end
        v132.Massless = p131
    end
end
function v_u_75.canEscapeGrab(_, p133) -- name: canEscapeGrab
    -- upvalues: (copy) v_u_75
    if p133 then
        return (v_u_75:hasTool(p133, "Knife") or v_u_75:hasTool(p133, "Handgun")) and true or false
    else
        return false
    end
end
function v_u_75.isBeingGrabbed(_, p134) -- name: isBeingGrabbed
    if p134 and (not p134 or p134.Character ~= nil) then
        return p134.Character:FindFirstChild("HumanoidRootPart") and p134.Character.HumanoidRootPart:FindFirstChild("") and true or false
    else
        return false
    end
end
function v_u_75.playAnimation(_, p135, p136, p137) -- name: playAnimation
    local v138 = p137 or p136:LoadAnimation(p135)
    v138:Play()
    return v138
end
function v_u_75.stopAnimation(_, p139, p140, p141) -- name: stopAnimation
    local v142 = p141 or p140:LoadAnimation(p139)
    v142:Stop()
    return v142
end
function v_u_75.applyToLeaderboard(_, p143, p_u_144) -- name: applyToLeaderboard
    local v_u_145 = p_u_144:Clone()
    v_u_145.Parent = p143
    p_u_144.Changed:Connect(function()
        -- upvalues: (copy) v_u_145, (copy) p_u_144
        v_u_145.Value = p_u_144.Value
    end)
end
function v_u_75.getTableType(_, p146) -- name: getTableType
    if next(p146) == nil then
        return "Empty"
    end
    local v147 = true
    local v148 = true
    for v149, _ in next, p146 do
        if typeof(v149) == "number" and (v149 % 1 == 0 and v149 > 0) then
            v148 = false
        else
            v147 = false
        end
    end
    return v147 and "Array" or (v148 and "Dictionary" or "Mixed")
end
function v_u_75.RBGtoTable(_, p150) -- name: RBGtoTable
    return { p150.R, p150.G, p150.B }
end
function v_u_75.TableToRGB(_, p151) -- name: TableToRGB
    return Color3.new(p151[1], p151[2], p151[3])
end
function v_u_75.lerp(_, p152, p153, p154) -- name: lerp
    return p152 + (p153 - p152) * p154
end
local v_u_155 = {}
local v_u_156 = {
    [56412626] = true,
    [43672482] = true
}
local v_u_157 = {}
local v_u_158 = {}
function v_u_75.IsValidAdmin(_, p159) -- name: IsValidAdmin
    -- upvalues: (copy) v_u_155, (copy) v_u_1, (copy) v_u_75
    if not p159:IsDescendantOf(game) then
        return false
    end
    if not v_u_155[p159.UserId] and (p159:GetRankInGroup(v_u_1.GroupId) ~= 50 and (p159:GetRankInGroup(v_u_1.GroupId) ~= 100 and (p159:GetRankInGroup(v_u_1.GroupId) ~= 150 and (not v_u_75:isDeveloper(p159) and (not p159:FindFirstChild("Stats") or (not p159.Stats:FindFirstChild("AdminTag") or p159.Stats.AdminTag.Value ~= "Admin")))))) then
        return false
    end
    v_u_155[p159.UserId] = true
    return true
end
function v_u_75.isDeveloper(_, p160) -- name: isDeveloper
    -- upvalues: (copy) v_u_156, (copy) v_u_1
    if not p160:IsDescendantOf(game) then
        return false
    end
    if not v_u_156[p160.UserId] and (not game["Run Service"]:IsStudio() and p160:GetRankInGroup(v_u_1.GroupId) < 254) then
        return false
    end
    v_u_156[p160.UserId] = true
    return true
end
function v_u_75.isServerOwner(_, p161) -- name: isServerOwner
    -- upvalues: (copy) v_u_75
    if p161:IsDescendantOf(game) then
        return (game.PrivateServerOwnerId == p161.UserId or v_u_75:getServerType() == "ReservedServer" and p161.UserId == game.ReplicatedStorage.Configuration.ServerOwnerId.Value or p161:FindFirstChild("Stats") and (p161.Stats:FindFirstChild("AdminTag") and p161.Stats.AdminTag.Value == "ServerOwner")) and true or false
    else
        return false
    end
end
function v_u_75.isHeadTester(_, p162) -- name: isHeadTester
    -- upvalues: (copy) v_u_157, (copy) v_u_1
    if not p162:IsDescendantOf(game) then
        return false
    end
    if not v_u_157[p162.UserId] and (p162:GetRoleInGroup(v_u_1.testerGroupId) ~= "Lead Tester" and p162:GetRoleInGroup(v_u_1.GroupId) ~= "Head Tester") then
        return false
    end
    v_u_157[p162.UserId] = true
    return true
end
function v_u_75.isTester(_, p163) -- name: isTester
    -- upvalues: (copy) v_u_158, (copy) v_u_1
    if not p163:IsDescendantOf(game) then
        return false
    end
    if not v_u_158[p163.UserId] and (p163:GetRankInGroup(v_u_1.GroupId) ~= 6 and (p163:GetRankInGroup(v_u_1.testerGroupId) ~= 23 and (p163:GetRankInGroup(v_u_1.testerGroupId) ~= 25 and game.PlaceId ~= v_u_1.Universe:IsTesting()))) then
        return false
    end
    v_u_158[p163.UserId] = true
    return true
end
function v_u_75.isPriorityTester(_, p164) -- name: isPriorityTester
    -- upvalues: (copy) v_u_158, (copy) v_u_1
    if not p164:IsDescendantOf(game) then
        return false
    end
    if not v_u_158[p164.UserId] and (p164:GetRankInGroup(v_u_1.GroupId) ~= 6 and (p164:GetRankInGroup(v_u_1.testerGroupId) ~= 23 and (p164:GetRankInGroup(v_u_1.testerGroupId) ~= 25 and game.PlaceId ~= v_u_1.Universe:IsTesting()))) then
        return false
    end
    v_u_158[p164.UserId] = true
    return true
end
game.Players.PlayerRemoving:Connect(function(p165)
    -- upvalues: (copy) v_u_156, (copy) v_u_157, (copy) v_u_155
    if v_u_156[p165.UserId] and p165.UserId ~= 56412626 then
        v_u_156[p165.UserId] = nil
    end
    if v_u_157[p165.UserId] then
        v_u_157[p165.UserId] = nil
    end
    if v_u_155[p165.UserId] then
        v_u_155[p165.UserId] = nil
    end
end)
function v_u_75.SendServerChat(_, p166, p167, p168) -- name: SendServerChat
    -- upvalues: (copy) v_u_75
    game.ReplicatedStorage.RemoteEvent.ServerAnnouncement:FireAllClients(p166, p167, v_u_75:RBGtoTable(p168 or Color3.new(1, 1, 1)))
end
function v_u_75.removeTool(_, p169, p170, p171) -- name: removeTool
    local v172 = nil
    local v173
    if p171 and (p169:FindFirstChild("Stats") and (p169.Stats:FindFirstChild("HiddenBackpack") and p169.Stats.HiddenBackpack:FindFirstChild(p170))) then
        v173 = p169.Stats.HiddenBackpack[p170]
    else
        v173 = nil
    end
    if p169:FindFirstChild("Backpack") and p169.Backpack:FindFirstChild(p170) then
        v173 = p169.Backpack[p170]
    end
    if p169.Character and p169.Character:FindFirstChild(p170) then
        v173 = p169.Character[p170]
        v172 = p169.Character:FindFirstChildWhichIsA("Humanoid")
    end
    if v172 then
        v172:UnequipTools()
        task.wait(0.05)
    end
    if v173 then
        v173:Destroy()
    end
end
function v_u_75.randomizeTable(_, p174) -- name: randomizeTable
    local v175 = Random.new()
    for v176 = #p174, 2, -1 do
        local v177 = v175:NextInteger(1, v176)
        local v178 = p174[v177]
        local v179 = p174[v176]
        p174[v176] = v178
        p174[v177] = v179
    end
    return p174
end
function v_u_75.secondstominutes(_, p180) -- name: secondstominutes
    local v181 = tonumber(p180)
    local v182 = v181 / 60
    local v183 = math.floor(v182)
    local v184 = v181 - v183 * 60
    if string.len(v184) < 2 then
        v184 = "0" .. v184
    end
    if string.len(v183) < 2 then
        v183 = "0" .. v183
    end
    return tostring(v183) .. ":" .. tostring(v184)
end
function v_u_75.secondsToDate(_, p185) -- name: secondsToDate
    local v186 = math.floor(p185)
    local v187 = p185 / 60
    local v188 = math.floor(v187)
    local v189 = p185 / 60 / 60
    local v190 = math.floor(v189)
    local v191 = v190 / 24
    local v192 = math.floor(v191)
    local v193 = v186 - v188 * 60
    local v194 = v188 - v190 * 60
    local v195 = tostring(v192)
    local v196 = v190 % 24
    return v195 .. "d " .. tostring(v196) .. "h " .. tostring(v194) .. "m " .. tostring(v193) .. "s "
end
function v_u_75.secondsToDateTable(_, p197) -- name: secondsToDateTable
    local v198 = math.floor(p197)
    local v199 = p197 / 60
    local v200 = math.floor(v199)
    local v201 = p197 / 60 / 60
    local v202 = math.floor(v201)
    local v203 = v202 / 24
    local v204 = math.floor(v203)
    local v205 = v198 - v200 * 60
    local v206 = v200 - v202 * 60
    return {
        ["day"] = v204,
        ["hour"] = v202 - v204 * 24,
        ["min"] = v206,
        ["sec"] = v205
    }
end
function v_u_75.deepCopyTable(_, p207) -- name: deepCopyTable
    -- upvalues: (copy) v_u_75
    local v208 = {}
    for v209, v210 in pairs(p207) do
        if type(v210) == "table" then
            v208[v209] = v_u_75:deepCopyTable(v210)
        else
            v208[v209] = v210
        end
    end
    return v208
end
function v_u_75.reconcileTable(_, p211, p212) -- name: reconcileTable
    -- upvalues: (copy) v_u_75
    for v213, v214 in pairs(p212) do
        if type(v213) ~= "string" then
            continue
        end
        if p211[v213] == nil then
            if type(v214) == "table" then
                p211[v213] = v_u_75:deepCopyTable(v214)
            else
                p211[v213] = v214
            end
        else
            local v215 = p211[v213]
            if type(v215) ~= "table" or type(v214) ~= "table" then
                continue
            end
            v_u_75:reconcileTable(p211[v213], v214)
        end
    end
end
function v_u_75.getServerType(_) -- name: getServerType
    if game["Run Service"]:IsServer() then
        if game.PrivateServerId == "" then
            game.ReplicatedStorage.Configuration.ServerType.Value = "StandardServer"
            return "StandardServer"
        elseif game.PrivateServerOwnerId == 0 then
            game.ReplicatedStorage.Configuration.ServerType.Value = "ReservedServer"
            return "ReservedServer"
        else
            game.ReplicatedStorage.Configuration.ServerType.Value = "VIPServer"
            return "VIPServer"
        end
    else
        if game["Run Service"]:IsClient() then
            return game.ReplicatedStorage.Configuration.ServerType.Value
        end
        return
    end
end
local v_u_216 = Vector2.new(1000, 600)
function v_u_75.checkTouchDeviceType(_) -- name: checkTouchDeviceType
    -- upvalues: (copy) v_u_216
    local v217 = game.Players.LocalPlayer:GetMouse()
    return v217.ViewSizeX >= v_u_216.X and v217.ViewSizeY >= v_u_216.Y and "Tablet" or "Mobile"
end
v_u_75.backpack_enabled = true
function v_u_75.toggleBackpack(_, p218) -- name: toggleBackpack
    -- upvalues: (copy) v_u_75
    local v219 = game.Players.LocalPlayer:WaitForChild("Stats"):WaitForChild("LastInput")
    game:GetService("StarterGui")
    v_u_75.backpack_enabled = p218
    if v219.Value == "Mobile" and v_u_75:checkTouchDeviceType() ~= "Tablet" then
        game.ReplicatedStorage:WaitForChild("BackpackClientCommand"):Fire(p218)
        game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)
    else
        game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, p218)
        game.ReplicatedStorage:WaitForChild("BackpackClientCommand"):Fire(false)
    end
end
function v_u_75.tagHumanoid(_, p220, p221) -- name: tagHumanoid
    local v222 = Instance.new("ObjectValue")
    v222.Name = "creator"
    v222.Value = p221
    game:GetService("CollectionService"):AddTag(v222, "CreatorTag")
    v222.Parent = p220
    game.Debris:AddItem(v222, 5)
    return v222
end
function v_u_75.makePlayerTag(_, p223, p224) -- name: makePlayerTag
    local v225 = Instance.new("IntValue")
    v225.Name = p224
    v225.Parent = p223
    return v225
end
function v_u_75.makeStat(_, p226, p227) -- name: makeStat
    local v228 = Instance.new(p226)
    for v229, v230 in pairs(p227) do
        v228[v229] = v230
    end
    return v228
end
function v_u_75.getWeightedAverage(_, p231) -- name: getWeightedAverage
    local v232 = Random.new()
    local v233 = 0
    for _, v234 in p231 do
        v233 = v233 + v234[2]
    end
    local v235 = v232:NextNumber(0, v233)
    for _, v236 in p231 do
        v233 = v233 - v236[2]
        if v233 >= v235 then
            continue
        end
        return v236[1]
    end
end
function v_u_75.pickWeightedObject(_, p237, p238) -- name: pickWeightedObject
    local v239 = p238 or Random.new()
    local v240 = 0
    for _, v241 in ipairs(p237) do
        local v242 = v241[2]
        if v242 <= 0 then
            continue
        end
        v240 = v240 + v242
    end
    if v240 <= 0 then
        return nil
    end
    local v243 = v239:NextNumber(0, v240)
    local v244 = 0
    for _, v245 in ipairs(p237) do
        local v246 = v245[1]
        local v247 = v245[2]
        if v247 <= 0 then
            continue
        end
        v244 = v244 + v247
        if v243 > v244 then
            continue
        end
        return v246
    end
    return p237[#p237][1]
end
local v_u_248 = {}
function v_u_75.setCurrentMapCache(_, p249) -- name: setCurrentMapCache
    -- upvalues: (ref) v_u_248
    v_u_248 = p249
end
function v_u_75.getCurrentMaps(_) -- name: getCurrentMaps
    -- upvalues: (ref) v_u_248
    if v_u_248 ~= nil then
        return v_u_248
    end
    local v250 = {}
    for _, v251 in ipairs(game.ServerStorage.Maps:GetChildren()) do
        if not workspace.Map.System:FindFirstChild(v251.Name) then
            continue
        end
        local v252 = workspace.Map.System[v251.Name]
        table.insert(v250, v252)
    end
    for _, v253 in ipairs(game.ServerStorage.PreviousMaps:GetChildren()) do
        if not workspace.Map.System:FindFirstChild(v253.Name) then
            continue
        end
        local v254 = workspace.Map.System[v253.Name]
        table.insert(v250, v254)
    end
    for _, v255 in ipairs(game.ServerStorage.TempExclude:GetChildren()) do
        if not workspace.Map.System:FindFirstChild(v255.Name) then
            continue
        end
        local v256 = workspace.Map.System[v255.Name]
        table.insert(v250, v256)
    end
    v_u_248 = v250
    return v250
end
function v_u_75.csvToTable(_, p257) -- name: csvToTable
    -- upvalues: (copy) v_u_75
    local v258 = {}
    for v259 in string.gmatch(p257, "[^,]+") do
        v_u_75:insert(v258, v259)
    end
    return v258
end
function v_u_75.tableToCsv(_, p260) -- name: tableToCsv
    -- upvalues: (copy) v_u_75
    return v_u_75:concat(p260, ",")
end
return v_u_75
