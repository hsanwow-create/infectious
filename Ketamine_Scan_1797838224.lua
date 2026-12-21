local v_u_1 = script.Parent
local v_u_2 = v_u_1.Parent.Parent:WaitForChild("CurrentButton")
local v_u_3 = game.Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("IntroGui")
v_u_1:GetPropertyChangedSignal("Visible"):Connect(function()
    -- upvalues: (copy) v_u_1, (copy) v_u_3
    if v_u_1.Visible then
        v_u_3.Enabled = true
    end
end)
v_u_3:GetPropertyChangedSignal("Enabled"):Connect(function()
    -- upvalues: (copy) v_u_3, (copy) v_u_1, (copy) v_u_2
    if v_u_3.Enabled == false then
        v_u_1.Visible = false
        v_u_2.Value = ""
    end
end)
