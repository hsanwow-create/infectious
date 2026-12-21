local script = game:GetService("Players")["1_jek2"]
local v_u_1 = game.ReplicatedStorage.RemoteEvent.ColorsGPEvent
local v_u_2 = script.Parent
local v_u_3 = v_u_2:WaitForChild("ChatColorPickerFrame")
local v_u_4 = v_u_2:WaitForChild("EnabledButton")
local v_u_5 = game.Players.LocalPlayer
repeat
    wait()
until v_u_5:WaitForChild("DataLoaded").Value == true
v_u_3.Preview.BackgroundColor3 = v_u_5.Settings.ChatSettings.ChatColor.Value
v_u_2.ExampleLabel.TextColor3 = v_u_3.Preview.BackgroundColor3
v_u_2.ExampleLabel.Text = string.format("[%s]: Hello!", v_u_5.DisplayName)
v_u_3:WaitForChild("Preview"):GetPropertyChangedSignal("BackgroundColor3"):Connect(function()
    -- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_5
    v_u_2.ExampleLabel.TextColor3 = v_u_3.Preview.BackgroundColor3
    v_u_2.ExampleLabel.Text = string.format("[%s]: Hello!", v_u_5.DisplayName)
end)
v_u_2.UpdateToServer.Event:Connect(function()
    -- upvalues: (copy) v_u_3, (copy) v_u_1
    local v6 = v_u_3:WaitForChild("Preview").BackgroundColor3
    v_u_1:FireServer("ChatColor", { v6.R, v6.G, v6.B })
end)
local v_u_7 = v_u_5:WaitForChild("Settings"):WaitForChild("ChatColorsEnabled")
v_u_4.MouseButton1Click:Connect(function()
    -- upvalues: (copy) v_u_7
    game.ReplicatedStorage.RemoteEvent.SettingsEvent:FireServer("ChatColorsEnabled", not v_u_7.Value)
end)
if v_u_7.Value then
    v_u_4.Text = "\226\156\147"
    v_u_2.BG.ImageTransparency = 0
    v_u_2.Shadow.ImageTransparency = 0
else
    v_u_4.Text = ""
    v_u_2.BG.ImageTransparency = 0.7
    v_u_2.Shadow.ImageTransparency = 0.7
end
v_u_7.Changed:Connect(function()
    -- upvalues: (copy) v_u_7, (copy) v_u_4, (copy) v_u_2
    if v_u_7.Value then
        v_u_4.Text = "\226\156\147"
        v_u_2.BG.ImageTransparency = 0
        v_u_2.Shadow.ImageTransparency = 0
    else
        v_u_4.Text = ""
        v_u_2.BG.ImageTransparency = 0.7
        v_u_2.Shadow.ImageTransparency = 0.7
    end
end)
