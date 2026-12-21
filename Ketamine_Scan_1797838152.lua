local v_u_1 = script.Parent
local v2 = v_u_1.Parent.Parent
local v_u_3 = v2:WaitForChild(v_u_1.Name)
local v_u_4 = v_u_1.Parent:WaitForChild("Hint")
local v_u_5 = require(v2:WaitForChild("ShopUtil"))
v_u_1.MouseEnter:Connect(function()
    -- upvalues: (copy) v_u_4
    v_u_4.Visible = true
    v_u_4.Text = "Shop"
end)
v_u_1.MouseLeave:Connect(function()
    -- upvalues: (copy) v_u_4
    v_u_4.Visible = false
end)
v_u_3:GetPropertyChangedSignal("Visible"):Connect(function()
    -- upvalues: (copy) v_u_3, (copy) v_u_1
    if v_u_3.Visible then
        v_u_1.ImageColor3 = Color3.fromRGB(200, 200, 200)
    else
        v_u_1.ImageColor3 = Color3.fromRGB(26, 26, 26)
    end
end)
v_u_1.MouseButton1Click:Connect(function()
    -- upvalues: (copy) v_u_5, (copy) v_u_3
    v_u_5:SwitchHybrid(v_u_3)
end)
