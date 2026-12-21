local v_u_1 = game.Players.LocalPlayer
repeat
    wait()
until v_u_1.Character
local v_u_2 = script.Parent
local v_u_3 = v_u_2:WaitForChild("UIScale")
game:GetService("RunService")
game:GetService("TweenService")
local v4 = v_u_1:WaitForChild("Stats"):WaitForChild("SmileCoins").Value
v_u_2.Text = tostring(v4)
local v_u_5 = (1 / 0)
v_u_1:WaitForChild("Stats"):WaitForChild("SmileCoins").Changed:Connect(function()
    -- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_3, (ref) v_u_5
    local v6 = v_u_2
    local v7 = v_u_1.Stats.SmileCoins.Value
    v6.Text = tostring(v7)
    v_u_3.Scale = 1.3
    coroutine.wrap(function()
        -- upvalues: (ref) v_u_3
        wait(0.1)
        v_u_3.Scale = 1
    end)()
    v_u_5 = v_u_1.Stats.SmileCoins.Value
end)
