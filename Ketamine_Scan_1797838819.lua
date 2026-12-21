local v1 = {}
local v_u_2 = require(game.ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Utilities"))
function v1.dropOnDeath(_, p3, _) -- name: dropOnDeath
    local _ = p3.Character
end
function v1.init(p4, p_u_5) -- name: init
    -- upvalues: (copy) v_u_2
    local v_u_6 = game.Players.LocalPlayer
    local v_u_7 = p_u_5:WaitForChild("KeyEvent")
    p_u_5.Activated:Connect(function()
        -- upvalues: (copy) v_u_6, (copy) p_u_5, (ref) v_u_2, (copy) v_u_7
        local v8 = v_u_6:GetMouse()
        local v9 = workspace.CurrentCamera:ScreenPointToRay(v8.X, v8.Y)
        local v10 = RaycastParams.new()
        v10.FilterDescendantsInstances = { p_u_5.Parent }
        local v11 = workspace:Raycast(v9.Origin, v9.Direction * 100, v10)
        if v11 and v_u_2:partIsACharacter(v11.Instance, true) then
            v_u_2:partIsACharacter(v11.Instance, true)
            local v12 = game.Players:GetPlayerFromCharacter(v11.Instance.Parent) or game.Players:GetPlayerFromCharacter(v11.Instance.Parent.Parent)
            if v12 then
                local v_u_13 = {
                    ["Mode"] = "Give",
                    ["PlayerFrom"] = nil,
                    ["PlayerTo"] = nil,
                    ["RemoteEvent"] = nil,
                    ["Message"] = nil,
                    ["PlayerFrom"] = v_u_6,
                    ["PlayerTo"] = v12,
                    ["RemoteEvent"] = v_u_7,
                    ["Message"] = "Give " .. p_u_5.Name .. " to " .. v12.DisplayName .. "?"
                }
                local v_u_14 = Instance.new("StringValue")
                v_u_14.Name = "DoRequest"
                v_u_13.Output = v_u_14
                v_u_6.PlayerScripts.GuiRequests.Request:Fire("PermissionGui", v_u_13)
                local v_u_15 = nil
                v_u_15 = v_u_14.Changed:Connect(function()
                    -- upvalues: (ref) v_u_15, (copy) v_u_14, (ref) v_u_7, (copy) v_u_13
                    if v_u_15 then
                        v_u_15:Disconnect()
                        v_u_15 = nil
                    end
                    if v_u_14.Value == "Accept" then
                        v_u_7:FireServer(v_u_13)
                    end
                end)
            end
        end
    end)
    p4:dropOnDeath(v_u_6, p_u_5)
end
function v1.initKeyring(_, p_u_16) -- name: initKeyring
    -- upvalues: (copy) v_u_2
    print(":initKeyRing")
    local v_u_17 = game.Players.LocalPlayer
    local v_u_18 = p_u_16:WaitForChild("KeyEvent")
    local v_u_19 = nil
    p_u_16.Activated:Connect(function()
        -- upvalues: (copy) v_u_17, (copy) p_u_16, (ref) v_u_2, (copy) v_u_18
        local v20 = v_u_17:GetMouse()
        local v21 = workspace.CurrentCamera:ScreenPointToRay(v20.X, v20.Y)
        local v22 = RaycastParams.new()
        v22.FilterDescendantsInstances = { p_u_16.Parent }
        local v23 = workspace:Raycast(v21.Origin, v21.Direction * 100, v22)
        local v24 = false
        if v23 and (v_u_2:partIsACharacter(v23.Instance, true) and p_u_16.Stats.NumKeys.Value > 0) then
            v_u_2:partIsACharacter(v23.Instance, true)
            local v25 = game.Players:GetPlayerFromCharacter(v23.Instance.Parent) or game.Players:GetPlayerFromCharacter(v23.Instance.Parent.Parent)
            if v25 then
                v24 = true
                local v_u_26 = {
                    ["Mode"] = "Give",
                    ["PlayerFrom"] = nil,
                    ["PlayerTo"] = nil,
                    ["RemoteEvent"] = nil,
                    ["Message"] = nil,
                    ["PlayerFrom"] = v_u_17,
                    ["PlayerTo"] = v25,
                    ["RemoteEvent"] = v_u_18,
                    ["Message"] = "Give " .. p_u_16.Key1.KeyName.Value .. " to " .. v25.DisplayName .. "?"
                }
                local v_u_27 = Instance.new("StringValue")
                v_u_27.Name = "DoRequest"
                v_u_26.Output = v_u_27
                v_u_17.PlayerScripts.GuiRequests.Request:Fire("PermissionGui", v_u_26)
                local v_u_28 = nil
                v_u_28 = v_u_27.Changed:Connect(function()
                    -- upvalues: (ref) v_u_28, (copy) v_u_27, (ref) v_u_18, (copy) v_u_26
                    if v_u_28 then
                        v_u_28:Disconnect()
                        v_u_28 = nil
                    end
                    if v_u_27.Value == "Accept" then
                        v_u_18:FireServer(v_u_26)
                    end
                end)
            end
        end
        if not v24 then
            p_u_16.ActivateEvent:FireServer()
        end
    end)
    p_u_16.Equipped:Connect(function()
        -- upvalues: (copy) p_u_16, (ref) v_u_2, (ref) v_u_19
        local v29 = p_u_16.Parent
        if v_u_2:characterHasHRP(v29) and v29.Humanoid:FindFirstChild("Animator") then
            if not v_u_19 then
                v_u_19 = v29.Humanoid.Animator:LoadAnimation(v_u_2:makeStat("Animation", {
                    ["AnimationId"] = "rbxassetid://135127339894905"
                }))
            end
            v_u_19:Play()
        end
        game.ReplicatedStorage.RemoteEvent.ConnectM6D:FireServer(p_u_16:WaitForChild("BodyAttach"))
        v29:WaitForChild("Right Arm"):WaitForChild("HandleMotor6D").Part0 = v29:WaitForChild("Right Arm")
        v29:WaitForChild("Right Arm").HandleMotor6D.Part1 = p_u_16:WaitForChild("BodyAttach")
    end)
    p_u_16.Unequipped:Connect(function()
        -- upvalues: (ref) v_u_19
        if v_u_19 then
            v_u_19:Stop()
        end
        game.ReplicatedStorage.RemoteEvent.DisconnectM6D:FireServer()
    end)
end
return v1
