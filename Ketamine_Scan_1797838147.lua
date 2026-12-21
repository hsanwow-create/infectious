local v1 = game.Players.LocalPlayer
local v2 = v1:WaitForChild("Stats"):WaitForChild("LastInput")
v1:WaitForChild("PlayerGui")
game:GetService("ContextActionService")
local v3 = game:GetService("UserInputService")
game:GetService("CollectionService")
v2.Value = v3.TouchEnabled and "Mobile" or (v3.GamepadEnabled and "Gamepad" or "Computer")
while true do
    local v4 = v3:GetLastInputType()
    if v4 ~= Enum.UserInputType.Focus then
        if v4 == Enum.UserInputType.Gamepad1 then
            v2.Value = "Gamepad"
        elseif v4 == Enum.UserInputType.Keyboard or v4 == Enum.UserInputType.MouseButton1 then
            v2.Value = "Computer"
        elseif v4 == Enum.UserInputType.Touch then
            v2.Value = "Mobile"
        else
            v2.Value = "Computer"
        end
    end
    wait(1)
end
