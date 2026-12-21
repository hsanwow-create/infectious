local v1 = script.Parent
local v2 = v1.Parent.Parent.UpdateLogButton.Circle
local v3 = require(game.ReplicatedStorage.Modules.UpdateLogModule)
require(game.ReplicatedStorage.Modules.Utilities)
local v4 = v1.ScrollingFrame.LogText
local v5 = game.Players.LocalPlayer
local v6 = v5:WaitForChild("Stats"):WaitForChild("StartedPlaying")
local v7 = v5:WaitForChild("Stats"):WaitForChild("Playtime")
v4.Text = v3.Content
repeat
    task.wait()
until v5:WaitForChild("DataLoaded").Value
if v6.Value + v7.Value < os.time(v3.UpdateStamp) then
    v2.Visible = true
else
    v2.Visible = false
end
