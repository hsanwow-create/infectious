local v1 = game:GetService("CollectionService")
local v_u_2 = game:GetService("Debris")
local v_u_3 = game:GetService("RunService")
local v_u_4 = require(script:WaitForChild("WovenNet"))
local v5 = {}
local v_u_6 = CFrame.new(0, 0.4175, -0.9485)
local v_u_7 = {}
local v_u_8 = {}
local v_u_9 = {}
local v_u_10 = false
local function v_u_20(p_u_11) -- name: display
    -- upvalues: (copy) v_u_7, (copy) v_u_6, (copy) v_u_3
    if v_u_7.Handle and (p_u_11:IsDescendantOf(workspace) and not p_u_11:FindFirstChild("Net Gun Body")) then
        local v_u_12 = p_u_11.Parent
        local v_u_13 = v_u_7.Handle:Clone()
        v_u_13.Anchored = true
        v_u_13.CanCollide = false
        v_u_13.CanTouch = false
        v_u_13.CanQuery = false
        v_u_13.CastShadow = false
        local function v15(p14) -- name: hideDetail
            if p14.Name == "CatcherDetail" and p14:IsA("BasePart") then
                p14.LocalTransparencyModifier = 1
            end
        end
        for _, v16 in v_u_12:GetChildren() do
            if v16.Name ~= "CatcherDetail" or not v16:IsA("BasePart") then
                continue
            end
            v16.LocalTransparencyModifier = 1
        end
        local v_u_17 = v_u_12.ChildAdded:Connect(v15)
        v_u_13.CFrame = p_u_11.CFrame * v_u_6
        v_u_13.Parent = p_u_11
        local v_u_18 = nil
        v_u_18 = v_u_3.RenderStepped:Connect(function()
            -- upvalues: (copy) p_u_11, (copy) v_u_12, (ref) v_u_18, (copy) v_u_17, (copy) v_u_13, (ref) v_u_6
            if p_u_11:IsDescendantOf(workspace) and p_u_11.Parent == v_u_12 then
                v_u_13.CFrame = p_u_11.CFrame * v_u_6
            else
                v_u_18:Disconnect()
                v_u_17:Disconnect()
                v_u_13:Destroy()
                for _, v19 in v_u_12:GetChildren() do
                    if v19.Name ~= "CatcherDetail" or not v19:IsA("BasePart") then
                        continue
                    end
                    v19.LocalTransparencyModifier = 0
                end
            end
        end)
    end
end
local function v_u_29(p21) -- name: prepare
    -- upvalues: (copy) v_u_9, (copy) v_u_20, (ref) v_u_10, (copy) v_u_7, (copy) v_u_8
    if v_u_9[p21] and p21.Parent then
        v_u_20(p21)
        if v_u_10 or v_u_7.Net and v_u_7.Handle then
            return
        else
            local v22 = p21.Parent:WaitForChild("NetCatcherAssets", 5)
            if v22 then
                local v_u_23 = v22:WaitForChild("MeshBuilder", 5)
                if v_u_23 and (v22:WaitForChild("Net", 5) and v22:WaitForChild("Handle", 5)) then
                    if not (v_u_10 or v_u_7.Net and v_u_7.Handle) then
                        v_u_10 = true
                        for _, v_u_24 in { "Net" } do
                            if v_u_7[v_u_24] then
                                continue
                            end
                            local v25, v26, v27 = pcall(function()
                                -- upvalues: (copy) v_u_23, (copy) v_u_24
                                return require(v_u_23)(v_u_24)
                            end)
                            if v25 then
                                v_u_7[v_u_24] = v26
                                v_u_8[v_u_24] = v27
                            else
                                warn("Net Gun using fallback", v26)
                            end
                        end
                        v_u_10 = false
                        for v28 in v_u_9 do
                            v_u_20(v28)
                        end
                    end
                else
                    return
                end
            else
                return
            end
        end
    else
        return
    end
end
local function v_u_39() -- name: createNet
    -- upvalues: (copy) v_u_7
    if not v_u_7.Net then
        local v30 = Instance.new("Model")
        v30.Name = "Net"
        for _, v31 in { -1, 1 } do
            local v32 = CFrame.Angles(0, 0, v31 * 3.141592653589793 / 4)
            for v33 = -3, 3 do
                local v34 = v33 * 0.25
                local v35 = Instance.new("Part")
                v35.Anchored = true
                v35.CanCollide = false
                v35.CanTouch = false
                v35.CanQuery = false
                v35.CastShadow = false
                v35.Color = Color3.fromHex("776F5F")
                local v36 = 1 - v34 ^ 2
                local v37 = math.sqrt(v36) * 2
                v35.Size = Vector3.new(0.035, v37, 0.035)
                v35.CFrame = v32 * CFrame.new(v34, 0, 0)
                v35.Parent = v30
            end
        end
        v30.WorldPivot = CFrame.identity
        return v30
    end
    local v38 = v_u_7.Net:Clone()
    v38.Anchored = true
    v38.CanCollide = false
    v38.CanTouch = false
    v38.CanQuery = false
    v38.CastShadow = false
    return v38
end
local function v_u_52(p40) -- name: cast
    -- upvalues: (copy) v_u_39, (copy) v_u_2, (copy) v_u_3
    local v41 = v_u_39()
    v_u_2:AddItem(v41, p40.duration + 1)
    local v42 = p40.startPosition or p40.origin
    local v43 = 0
    local v44 = p40.distance
    local v45 = v43 * p40.range / p40.duration
    local v46 = math.min(v44, v45)
    local v47 = p40.origin + p40.direction * v46
    local v48 = v46 / 3
    local v49 = v42:Lerp(v47, (math.min(1, v48)))
    local v50 = 0.7 + (p40.radius - 0.7) * v46 / p40.range
    local v51 = CFrame.lookAt(v49, v49 + p40.direction)
    if v41:IsA("Model") then
        v41:ScaleTo(v50)
    else
        v41.Size = Vector3.new(2.138, 2.138, 0.177) * v50
    end
    v41:PivotTo(v51)
    v41.Parent = workspace
    v43 = v43 + v_u_3.RenderStepped:Wait()
    if p40.duration * p40.distance / p40.range >= v43 then
        continue
    end
    v41:Destroy()
end
function v5.Play(p53, p54, p55) -- name: Play
    -- upvalues: (copy) v_u_52, (copy) v_u_4
    if p53 == "Cast" then
        v_u_52(p54)
    elseif p53 == "Caught" then
        v_u_4.Catch(p54, p55)
    end
end
v1:GetInstanceRemovedSignal("NetCatcherGrip"):Connect(function(p56)
    -- upvalues: (copy) v_u_9
    if v_u_9[p56] then
        v_u_9[p56]:Disconnect()
        v_u_9[p56] = nil
    end
end)
v1:GetInstanceAddedSignal("NetCatcherGrip"):Connect(function(p_u_57) -- name: watch
    -- upvalues: (copy) v_u_9, (copy) v_u_29
    if not v_u_9[p_u_57] then
        v_u_9[p_u_57] = p_u_57.AncestryChanged:Connect(function()
            -- upvalues: (copy) p_u_57, (ref) v_u_29
            if p_u_57:IsDescendantOf(workspace) then
                v_u_29(p_u_57)
            end
        end)
        task.defer(v_u_29, p_u_57)
    end
end)
for _, v_u_58 in v1:GetTagged("NetCatcherGrip") do
    if v_u_9[v_u_58] then
        continue
    end
    v_u_9[v_u_58] = v_u_58.AncestryChanged:Connect(function()
        -- upvalues: (copy) v_u_58, (copy) v_u_29
        if v_u_58:IsDescendantOf(workspace) then
            v_u_29(v_u_58)
        end
    end)
    task.defer(v_u_29, v_u_58)
end
return v5
