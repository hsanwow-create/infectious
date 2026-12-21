local v_u_1 = script.Parent.Parent
local v_u_2 = v_u_1:WaitForChild("Humanoid")
local _ = game.Players.LocalPlayer
local v3 = v_u_1:WaitForChild("Stats")
local v_u_4 = v3:WaitForChild("Ragdoll")
v3:WaitForChild("Downed")
local v_u_5 = nil
local v6 = game:GetService("UserInputService")
v_u_2.Died:Connect(function()
    -- upvalues: (ref) v_u_5
    if v_u_5 then
        v_u_5:Disconnect()
    end
    script.Parent.Ragdoll:FireServer()
end)
local v_u_7 = os.time()
v_u_4.Changed:Connect(function()
    -- upvalues: (copy) v_u_4, (copy) v_u_2, (ref) v_u_7, (ref) v_u_5
    if v_u_4.Value == true and v_u_2.Health > 0 then
        v_u_7 = os.time()
        v_u_5 = game["Run Service"].Stepped:Connect(function()
            -- upvalues: (ref) v_u_2
            v_u_2.PlatformStand = true
        end)
    else
        if v_u_5 then
            v_u_5:Disconnect()
        end
        v_u_2.PlatformStand = false
    end
end)
v6.JumpRequest:Connect(function()
    -- upvalues: (copy) v_u_4, (ref) v_u_7, (copy) v_u_2, (copy) v_u_1
    if v_u_4.Value == true and (os.time() - v_u_7 > 3 and v_u_2.Health > 0) then
        local v8 = Instance.new("BodyVelocity")
        v8.Velocity = Vector3.new(0, 10, 0) + v_u_2.MoveDirection * v_u_2.WalkSpeed
        v8.Parent = v_u_1.HumanoidRootPart
        game.Debris:AddItem(v8, 0.3)
        v_u_7 = os.time()
    end
end)
