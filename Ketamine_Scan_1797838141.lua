local v_u_1 = game.ReplicatedStorage.RemoteEvent.ColorsGPEvent
local v_u_2 = script.Parent:WaitForChild("ChatColorPickerFrame")
local v3 = game.Players.LocalPlayer
repeat
    wait()
until v3:WaitForChild("DataLoaded").Value == true
v_u_2.ColorShower.BackgroundColor3 = v3.Settings.ChatSettings.ChatColor.Value
v_u_2:WaitForChild("ColorShower"):GetPropertyChangedSignal("BackgroundColor3"):Connect(function()
    -- upvalues: (copy) v_u_2, (copy) v_u_1
    local v4 = v_u_2:WaitForChild("ColorShower").BackgroundColor3
    v_u_1:FireServer("ChatColor", { v4.R, v4.G, v4.B })
end)
