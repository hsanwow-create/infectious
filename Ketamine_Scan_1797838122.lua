local v_u_1 = game.Players.LocalPlayer
require(game.ReplicatedStorage.Modules.Utilities)
local v_u_2 = require(game.ReplicatedStorage.Modules.ShiftLock)
game:GetService("UserInputService").InputBegan:Connect(function(p3, p4)
    -- upvalues: (copy) v_u_2, (copy) v_u_1
    if p4 then
        return
    elseif v_u_2.can_toggle then
        if (p3.KeyCode == Enum.KeyCode.LeftShift or p3.KeyCode == Enum.KeyCode.RightShift) and (not v_u_1.Character or (not v_u_1.Character:FindFirstChildWhichIsA("Tool") or v_u_1.Character:FindFirstChildWhichIsA("Tool"))) then
            if not v_u_2.enabled then
                v_u_2:lock()
                return
            end
            if v_u_2.enabled then
                v_u_2:unlock()
            end
        end
    end
end)
