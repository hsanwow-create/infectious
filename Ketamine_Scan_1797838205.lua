local v_u_1 = script.Parent
local v2 = v_u_1:WaitForChild("MainFrame")
local v_u_3 = v2:WaitForChild("ScrollingFrame")
local v_u_4 = script:WaitForChild("BlockItem")
local v_u_5 = v2:WaitForChild("TitleLabel")
v_u_1:WaitForChild("DataReceiver").Event:Connect(function(p6)
    -- upvalues: (copy) v_u_5, (copy) v_u_4, (copy) v_u_3
    local v7 = p6.Trimmed
    local _ = p6.TimeMissing
    local v8 = p6.TimeMissing / 60 / 60 / 24
    local v9 = math.floor(v8)
    v_u_5.Text = ("You Left For %* Day%*!"):format(v9, v9 == 1 and "" or "s")
    for _, v10 in v7 do
        local v11 = v_u_4:Clone()
        v11.Image = v10.Image
        v11.LostLabel.Text = ("-%*"):format(v10.AmountRemoved)
        v11.Parent = v_u_3
    end
end)
v2:WaitForChild("OK").MouseButton1Click:Connect(function()
    -- upvalues: (copy) v_u_1
    v_u_1:Destroy()
end)
