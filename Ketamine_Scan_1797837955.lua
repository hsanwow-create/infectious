require(game.ReplicatedStorage.Modules.Utilities)
local v_u_1 = script.Parent
local _ = v_u_1.Parent
local v_u_2 = v_u_1:WaitForChild("YouTubeFrame")
v_u_1:WaitForChild("TwitterFrame")
v_u_1:WaitForChild("DiscordFrame")
local v_u_3 = game.ReplicatedStorage.RemoteEvent:WaitForChild("VerifyEvent")
v_u_1.Visible = false
local v_u_4 = game.Players.LocalPlayer
repeat
    wait()
until v_u_4:WaitForChild("DataLoaded").Value == true
v_u_1:WaitForChild("ExitButton").MouseButton1Click:Connect(function()
    -- upvalues: (copy) v_u_1
    v_u_1.Visible = false
end)
function getMediaCaches(p5) -- name: getMediaCaches
    if p5.Stats.SocialMediaCache.Value then
        return game.HttpService:JSONDecode(p5.Stats.SocialMediaCache.Value)
    end
end
if getMediaCaches(v_u_4).YouTube == -2 then
    v_u_2.CheckButton.Visible = false
end
v_u_4.Stats.SocialMediaCache.Changed:Connect(function()
    -- upvalues: (copy) v_u_4, (copy) v_u_2
    if getMediaCaches(v_u_4).YouTube == -2 then
        v_u_2.CheckButton.ImageTransparency = 1
        v_u_2.CheckButton.TextLabel.Text = "Thanks for subscribing! Reward given!"
        script.Purchase:Play()
    end
end)
v_u_3.OnClientEvent:Connect(function(p6, p7)
    -- upvalues: (copy) v_u_2
    if p6 == "YTSuccess" then
        return
    elseif p6 == "YTFail" then
        v_u_2.CheckButton.TextLabel.Text = "You are not subscribed"
        wait(10)
        v_u_2.CheckButton.TextLabel.Text = "Check"
        return
    elseif p6 == "YTCooldowns" then
        v_u_2.CheckButton.TextLabel.Text = p7
    elseif p6 == "Already" then
        v_u_2.CheckButton.TextLabel.Text = "You are already subscribed"
    end
end)
v_u_2:WaitForChild("CheckButton").MouseButton1Click:Connect(function()
    -- upvalues: (copy) v_u_3, (copy) v_u_2
    v_u_3:FireServer({
        ["Platform"] = "YT",
        ["Info"] = nil,
        ["Info"] = v_u_2.TextBox.Text
    })
end)
