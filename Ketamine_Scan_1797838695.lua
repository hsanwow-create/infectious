local v_u_1 = {
    ["can_toggle"] = true,
    ["enabled"] = false
}
local v_u_2 = game.Players.LocalPlayer
local v_u_3 = require(game.ReplicatedStorage.Modules.Utilities)
local v_u_4 = UserSettings():GetService("UserGameSettings")
local v_u_5 = workspace.CurrentCamera
local v_u_6 = CFrame.new(1.75, 0, 0)
function v_u_1.lock(_) -- name: lock
    -- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_3, (copy) v_u_4, (copy) v_u_5, (copy) v_u_6
    if v_u_1.can_toggle then
        local v_u_7 = v_u_2.Character
        if v_u_7 then
            v_u_7:FindFirstChild("Humanoid")
        end
        if v_u_7 then
            v_u_7 = v_u_7:FindFirstChild("HumanoidRootPart")
        end
        game:GetService("RunService"):BindToRenderStep("ShiftLock", Enum.RenderPriority.Camera.Value, function()
            -- upvalues: (ref) v_u_1, (ref) v_u_3, (ref) v_u_2, (ref) v_u_4, (copy) v_u_7, (ref) v_u_5, (ref) v_u_6
            game:GetService("UserInputService").MouseBehavior = Enum.MouseBehavior.LockCenter
            v_u_1:setMouseIconOverride("rbxasset://textures/MouseLockedCursor.png")
            if v_u_3:playerHasCharacterStats(v_u_2) and v_u_2.Character.Stats.Grabbed.Value == true then
                v_u_4.RotationType = Enum.RotationType.MovementRelative
            elseif v_u_7:FindFirstChild("BodyGyro") then
                v_u_4.RotationType = Enum.RotationType.MovementRelative
                local v8 = workspace.CurrentCamera.CFrame.LookVector.Unit
                local v9 = v_u_7.BodyGyro
                local v10 = CFrame.new
                local v11 = v_u_7.Position
                local v12 = v_u_7.CFrame
                local v13 = v8.X
                local v14 = v8.Z
                v9.CFrame = v10(v11, (v12 + Vector3.new(v13, 0, v14).Unit * 4).Position)
            else
                v_u_4.RotationType = Enum.RotationType.CameraRelative
            end
            local v15 = game.Players.LocalPlayer
            local v16
            if v15.Character and v15.Character:FindFirstChild("Head") then
                v16 = (workspace.CurrentCamera.CFrame.Position - v15.Character.Head.Position).Magnitude
            else
                v16 = game.StarterPlayer.CameraMaxZoomDistance
            end
            if v16 >= 1.9 then
                if (v_u_5.Focus.Position - v_u_5.CFrame.Position).Magnitude >= 0.99 and workspace.CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                    v_u_5.CFrame = v_u_5.CFrame * v_u_6
                    v_u_5.Focus = CFrame.fromMatrix(v_u_5.Focus.Position, v_u_5.CFrame.RightVector, v_u_5.CFrame.UpVector) * v_u_6
                end
            end
        end)
        v_u_1.enabled = true
    end
end
function v_u_1.unlock(_) -- name: unlock
    -- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_4
    if v_u_1.can_toggle then
        v_u_1:setMouseIconOverride("")
        local v17 = v_u_2.Character
        if v17 then
            v17:FindFirstChild("Humanoid")
        end
        if v17 then
            v17:FindFirstChild("HumanoidRootPart")
        end
        game:GetService("RunService"):UnbindFromRenderStep("ShiftLock")
        game:GetService("UserInputService").MouseBehavior = Enum.MouseBehavior.Default
        v_u_4.RotationType = Enum.RotationType.MovementRelative
        v_u_1.enabled = false
    end
end
local v_u_18 = ""
local v_u_19 = nil
function v_u_1.setMouseIconOverride(_, p20) -- name: setMouseIconOverride
    -- upvalues: (ref) v_u_19, (ref) v_u_18
    local v21 = game.Players.LocalPlayer
    if not v21 then
        game.Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
        v21 = game.Players.LocalPlayer
    end
    assert(v21)
    local v22 = v21:GetMouse()
    if v22.Icon ~= v_u_19 then
        v_u_18 = v22.Icon
    end
    v22.Icon = p20
    v_u_19 = p20
end
function v_u_1.restoreMouseIcon(_) -- name: restoreMouseIcon
    -- upvalues: (ref) v_u_19, (ref) v_u_18
    local v23 = game.Players.LocalPlayer
    if not v23 then
        game.Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
        v23 = game.Players.LocalPlayer
    end
    assert(v23)
    local v24 = v23:GetMouse()
    if v24.Icon == v_u_19 then
        v24.Icon = v_u_18
    end
    v_u_19 = nil
end
return v_u_1
