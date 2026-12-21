local v1 = script.Parent
game:GetService("PolicyService")
local v2 = false
local v3 = false
local v4 = false
for _, v5 in game.PolicyService:GetPolicyInfoForPlayerAsync(game.Players.LocalPlayer).AllowedExternalLinkReferences do
    if v5 == "Discord" then
        v4 = true
    elseif v5 == "YouTube" then
        v3 = true
    else
        if v5 ~= "Twitter" then
            continue
        end
        v2 = true
    end
end
local v6 = v1.Parent.Parent:WaitForChild("MenuGui"):WaitForChild("ContainerList"):WaitForChild("VerifyFrame")
if not v2 then
    v6:WaitForChild("TwitterFrame").Visible = false
end
if not v3 then
    v6:WaitForChild("YouTubeFrame").Visible = false
end
if not v4 then
    v6:WaitForChild("DiscordFrame").Visible = false
end
local v_u_7 = game.Players.LocalPlayer:WaitForChild("PlayerGui")
v1:WaitForChild("MediaFrame"):WaitForChild("TextButton").MouseButton1Click:Connect(function()
    -- upvalues: (copy) v_u_7
    v_u_7.MenuGui.ContainerList.VerifyFrame.Visible = not v_u_7.MenuGui.ContainerList.VerifyFrame.Visible
end)
