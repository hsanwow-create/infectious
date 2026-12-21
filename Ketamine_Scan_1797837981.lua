game:GetService("Players")
local v_u_1 = game.Players.LocalPlayer
local v2 = game:GetService("RunService")
local v_u_3 = game:GetService("CollectionService")
local v_u_4 = game:GetService("ReplicatedStorage"):WaitForChild("Configuration"):WaitForChild("MovingParts")
local v_u_5 = nil
local v_u_6 = nil
local v_u_7 = nil
local v_u_8 = RaycastParams.new()
v_u_8.FilterType = Enum.RaycastFilterType.Exclude
v_u_8.FilterDescendantsInstances = { v_u_1.Character, workspace.Particles }
local v_u_9 = { "MovingParts" }
local v_u_14 = v2.Heartbeat:Connect(function()
    -- upvalues: (copy) v_u_4, (copy) v_u_3, (copy) v_u_9, (copy) v_u_1, (copy) v_u_8, (ref) v_u_7, (ref) v_u_5
    if v_u_4.Value == false then
        return
    elseif #v_u_3:GetTagged(v_u_9[1]) == 0 then
        return
    else
        local v10 = v_u_1.Character.HumanoidRootPart
        local _ = v_u_1.Character
        local v11 = workspace:Raycast(v10.CFrame.p, Vector3.new(0, -6, 0), v_u_8)
        if v11 then
            if v_u_1.Character.Humanoid.Sit == true then
                v_u_7 = nil
                v_u_5 = nil
                return
            else
                local v12 = v11.Instance
                local _ = v11.Position
                if v12 then
                    if v_u_3:HasTag(v12, v_u_9[1]) then
                        if v_u_7 ~= v12 then
                            v_u_5 = nil
                        end
                        v_u_7 = v12
                        if v_u_5 == nil then
                            v_u_5 = v12.CFrame
                        end
                        local v13 = v12.CFrame * v_u_5:inverse()
                        v_u_5 = v12.CFrame
                        v10.CFrame = v13 * v10.CFrame
                    else
                        v_u_5 = nil
                    end
                else
                    v_u_5 = nil
                    return
                end
            end
        else
            return
        end
    end
end)
v_u_6 = v_u_1.Character.Humanoid.Died:Connect(function()
    -- upvalues: (ref) v_u_14, (ref) v_u_6
    v_u_14:Disconnect()
    v_u_6:Disconnect()
end)
