local v_u_1 = game.Players.LocalPlayer
local v2 = v_u_1:WaitForChild("Stats")
local v3 = v2:WaitForChild("Exp")
local v_u_4 = v2:WaitForChild("Playtime")
local v_u_5 = v2:WaitForChild("IsNew")
v2:WaitForChild("Level")
local v_u_6 = require(game.ReplicatedStorage.Modules.GameInfo)
local v_u_7 = require(game.ReplicatedStorage.Modules.Utilities)
require(game.ReplicatedStorage.Modules.MathAddons)
local v_u_8 = 0
repeat
    wait()
until v_u_1:WaitForChild("DataLoaded").Value and (workspace.CurrentCamera.CameraType ~= Enum.CameraType.Scriptable and v_u_6.Universe:hasOriginalMap())
local v_u_9 = {
    ["Connections"] = {
        ["CollectConn"] = nil,
        ["SteppedConn"] = nil
    },
    ["Objects"] = {
        ["Beam"] = nil,
        ["Gui"] = nil
    }
}
repeat
    wait()
until v_u_1.Character
local v_u_10 = workspace.Map.HumanBase.Vendor
local function v_u_32(p11) -- name: updateUIPosition
    -- upvalues: (copy) v_u_10
    local v12 = v_u_10.BatCollection:GetPivot().Position + Vector3.new(0, 3, 0)
    local v13, _ = workspace.CurrentCamera:WorldToScreenPoint(v12)
    local v14 = workspace.CurrentCamera.ViewportSize
    local v15 = p11.AbsoluteSize
    local _ = v13.X
    local _ = v13.Y
    local v16 = v13.X - v15.X / 2
    local v17 = v13.Y - v15.Y / 2
    if v13.Z < 0 then
        v16, v17 = (function(p18, p19, p20) -- name: clampMarkerToBorder
            local v21 = workspace.CurrentCamera.ViewportSize
            local v22 = v21.X - p18
            local v23 = v21.Y - p19
            local v24 = v21.X - v22
            local v25 = math.min(v22, v24)
            local v26 = v21.Y - v23
            if math.min(v23, v26) < v25 then
                if v23 < v21.Y - v23 then
                    local v27 = v21.X - p20.X
                    return math.clamp(v22, 0, v27), 0
                else
                    local v28 = v21.X - p20.X
                    return math.clamp(v22, 0, v28), v21.Y - p20.Y
                end
            else
                if v22 < v21.X - v22 then
                    local v29 = v21.Y - p20.Y
                    return 0, math.clamp(v23, 0, v29)
                end
                local v30 = v21.X - p20.X
                local v31 = v21.Y - p20.Y
                return v30, math.clamp(v23, 0, v31)
            end
        end)(v16, v17, v15)
    else
        if v16 < 0 then
            v16 = 0
        elseif v14.X - v15.X < v16 then
            v16 = v14.X - v15.X
        end
        if v16 < 0 then
            v17 = 0
        elseif v14.Y - v15.Y < v17 then
            v17 = v14.Y - v15.Y
        end
    end
    p11.Position = p11.Position:Lerp(UDim2.new(0, v16, 0, v17), 0.1)
end
local function v_u_35() -- name: remove
    -- upvalues: (copy) v_u_9
    for v33, _ in v_u_9.Objects do
        v_u_9.Objects[v33]:Destroy()
        v_u_9.Objects[v33] = nil
    end
    for v34, _ in v_u_9.Connections do
        v_u_9.Connections[v34]:Disconnect()
        v_u_9.Connections[v34] = nil
    end
end
local function v_u_40(p36) -- name: setup
    -- upvalues: (copy) v_u_35, (copy) v_u_9, (copy) v_u_1, (copy) v_u_10, (ref) v_u_8, (copy) v_u_7, (copy) v_u_32
    v_u_35()
    v_u_9.Objects.Gui = game.ReplicatedStorage.GUIs.TutorialGui:Clone()
    v_u_9.Objects.Gui.Parent = v_u_1.PlayerGui
    if v_u_10 and p36:FindFirstChild("HumanoidRootPart") then
        if v_u_9.Objects.Beam then
            v_u_9.Objects.Beam:Destroy()
        end
        v_u_9.Objects.Beam = script:WaitForChild("TutorialBeam"):Clone()
        v_u_9.Objects.Beam.Attachment0 = v_u_10.BatCollection.HitBox.Attachment
        v_u_9.Objects.Beam.Attachment1 = p36.HumanoidRootPart.RootAttachment
        v_u_9.Objects.Beam.Parent = v_u_1.Character.HumanoidRootPart
        v_u_9.Connections.CollectConn = v_u_1.Backpack.ChildAdded:Connect(function(p37)
            -- upvalues: (ref) v_u_1, (ref) v_u_8, (ref) v_u_35
            if p37.Name == v_u_1.Marketplace["Main Weapon"].Equipped.Value or p37.Name == "Bat" then
                v_u_8 = v_u_8 + 1
                v_u_35()
            end
        end)
        if v_u_7:hasTool(v_u_1, "Bat") or v_u_7:hasTool(v_u_1, v_u_1.Marketplace["Main Weapon"].Equipped.Value) then
            v_u_35()
        end
        if v_u_9.Objects.Gui then
            local v38 = v_u_1.Marketplace["Main Weapon"].Equipped.Value
            local v39 = v38 == "Default" and "Bat" or v38
            v_u_9.Objects.Gui.MF.TitleLabel.Text = string.format("Grab a %s", v39)
            v_u_9.Objects.Gui.MF.Size = UDim2.new(0, 0, 0, 0)
            v_u_9.Objects.Gui.MF.Position = UDim2.new(0.5, 0, 1.5, 0)
            game.TweenService:Create(v_u_9.Objects.Gui.MF, TweenInfo.new(1), {
                ["Size"] = UDim2.new(0.1, 0, 0.1, 0)
            }):Play()
            v_u_9.Connections.SteppedConn = game["Run Service"].RenderStepped:Connect(function()
                -- upvalues: (ref) v_u_32, (ref) v_u_9
                v_u_32(v_u_9.Objects.Gui.MF)
            end)
        end
    end
end
local v_u_41 = {}
if (v_u_4.Value <= 60 or v_u_5.Value == true) and true or nil then
    v_u_40(v_u_1.Character)
    local v42 = v_u_1.CharacterAdded
    table.insert(v_u_41, v42:Connect(function(p43)
        -- upvalues: (ref) v_u_8, (copy) v_u_40
        repeat
            wait()
        until p43:FindFirstChild("HumanoidRootPart")
        if v_u_8 < 2 then
            v_u_40(p43)
        end
    end))
    local v44 = v_u_1.CharacterRemoving
    table.insert(v_u_41, v44:Connect(function(_)
        -- upvalues: (copy) v_u_35
        v_u_35()
    end))
    local v45 = v_u_1:GetPropertyChangedSignal("Team")
    table.insert(v_u_41, v45:Connect(function()
        -- upvalues: (copy) v_u_1, (copy) v_u_35
        if v_u_1.Team == game.Teams.Smiling and v_u_1.Character then
            v_u_35()
        end
    end))
end
v3.Changed:Connect(function()
    -- upvalues: (copy) v_u_41, (copy) v_u_1, (copy) v_u_35
    for _, v46 in v_u_41 do
        if not v46 then
            continue
        end
        v46:Disconnect()
    end
    repeat
        wait()
    until v_u_1.Character
    v_u_35(v_u_1.Character)
end)
game.ReplicatedStorage.Bindable.NoobEvent.Event:Connect(function(p47)
    -- upvalues: (copy) v_u_40, (copy) v_u_1, (copy) v_u_41, (copy) v_u_35
    if p47 == "SendBatReminder" then
        v_u_40(v_u_1.Character)
        local v48 = v_u_41
        local v49 = v_u_1:GetPropertyChangedSignal("Team")
        local function v50()
            -- upvalues: (ref) v_u_1, (ref) v_u_35
            if v_u_1.Team == game.Teams.Smiling and v_u_1.Character then
                v_u_35()
            end
        end
        table.insert(v48, v49:Connect(v50))
        local v51 = v_u_41
        local v52 = v_u_1.CharacterRemoving
        local function v53(_)
            -- upvalues: (ref) v_u_35
            v_u_35()
        end
        table.insert(v51, v52:Connect(v53))
    end
end)
local v_u_54 = 0
v_u_1.CharacterAdded:Connect(function()
    -- upvalues: (ref) v_u_54, (copy) v_u_4, (copy) v_u_5, (copy) v_u_1, (copy) v_u_6
    v_u_54 = v_u_54 + 1
    if ((v_u_4.Value <= 60 or v_u_5.Value == true) and true or nil) and (v_u_54 == 2 and not v_u_1:IsInGroupAsync(v_u_6.GroupId)) then
        game.GroupService:PromptJoinAsync(v_u_6.GroupId)
    end
end)
