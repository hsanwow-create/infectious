local v_u_1 = script.Parent
local v_u_2 = v_u_1:WaitForChild("ScrollingFrame")
local v3 = v_u_1.Parent
local v_u_4 = v3.Parent
local _ = v3.Parent
local v_u_5 = game.ReplicatedStorage.RemoteFunctions.RequestNewMap
local v_u_6 = require(game.ReplicatedStorage.Modules.UIGraphics)
local v_u_7 = v_u_1:WaitForChild("ActiveLabel")
v_u_7.Text = "Selected: None"
local v_u_8 = v_u_1:WaitForChild("RequestResponse")
local v_u_9 = v_u_1:WaitForChild("MapQueue")
local v_u_10 = v_u_1:WaitForChild("ActiveSelection")
require(game.ReplicatedStorage.Modules.UIGraphics)
local v11 = require(game.ReplicatedStorage.Modules.DraggableObject)
local v_u_12 = {}
v_u_4:WaitForChild("DataReceiver").Event:Connect(function(p13)
    -- upvalues: (ref) v_u_5, (copy) v_u_8, (copy) v_u_6, (copy) v_u_2, (copy) v_u_9
    local v14 = p13[1]
    local v15 = p13[2] or 0
    local v16 = p13[3] or {}
    local v17 = p13[4] or {}
    v_u_5 = game.ReplicatedStorage.RemoteFunctions:WaitForChild(v14)
    v_u_8.Text = ""
    v_u_6:loadVisualizer(v_u_8, true)
    local v18 = v_u_5:InvokeServer("GetMaps")
    v_u_8.Text = v18 == nil and "No Response From the Server" or "Maps Loaded"
    v_u_2.MapList.UpdateList:Fire(v18, v15, v16)
    v_u_6:loadVisualizer(v_u_8, false)
    v_u_6:setupAdjustibleScrollingFrame(v_u_2, 100)
    for v19, v20 in v17 do
        local v21 = script.MapQueueLabel:Clone()
        v21.TextLabel.Text = v20[1]
        v21.ImageLabel.Image = v20[2]
        v21.LayoutOrder = v19
        v21.Parent = v_u_9
    end
end)
local function v27() -- name: updateSelection
    -- upvalues: (ref) v_u_12, (copy) v_u_10, (copy) v_u_7
    v_u_12 = {}
    for _, v22 in ipairs(v_u_10:GetChildren()) do
        local v23 = v_u_12
        local v24 = v22.Name
        table.insert(v23, v24)
    end
    v_u_7.Text = "Selected Maps: " .. table.concat(v_u_12, ", ")
    local v25 = v_u_10
    local v26 = #v_u_10:GetChildren()
    v25.Value = tostring(v26)
end
v_u_10.ChildAdded:Connect(v27)
v_u_10.ChildRemoved:Connect(v27)
v_u_1:WaitForChild("ChooseButton").MouseButton1Click:Connect(function()
    -- upvalues: (ref) v_u_5, (ref) v_u_12, (copy) v_u_8, (copy) v_u_4
    local v28 = v_u_5:InvokeServer("Choose", v_u_12)
    v_u_8.Text = v28 or "No Response From the Server"
    if v28:match("Success") then
        v_u_4:Destroy()
    end
end)
local v_u_29 = v11.new(v_u_1.Parent)
v_u_1.Parent:GetPropertyChangedSignal("Visible"):Connect(function()
    -- upvalues: (copy) v_u_1, (copy) v_u_29
    if v_u_1.Parent.Visible then
        v_u_29:Enable()
    else
        v_u_29:Disable()
    end
end)
if v_u_1.Parent.Visible then
    v_u_29:Enable()
else
    v_u_29:Disable()
end
