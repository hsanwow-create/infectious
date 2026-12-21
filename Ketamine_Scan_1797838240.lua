local v1 = script.Parent
local v_u_2 = v1:WaitForChild("Progress")
local v_u_3 = v1:WaitForChild("ButtonFrame"):WaitForChild("ModeButton")
local v4 = UDim2.new
local v5 = v_u_2.Value / 100
v_u_3.Size = v4(math.clamp(v5, 0, 100), 0, 1, 0)
v_u_2.Changed:Connect(function()
    -- upvalues: (copy) v_u_3, (copy) v_u_2
    local v6 = v_u_3
    local v7 = UDim2.new
    local v8 = v_u_2.Value / 100
    v6.Size = v7(math.clamp(v8, 0, 100), 0, 1, 0)
end)
