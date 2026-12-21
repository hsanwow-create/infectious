local v_u_1 = game.Players.LocalPlayer
local v_u_2 = script.Parent
v_u_2.CharactersLeft.Text = 500 - #v_u_2.InputBox.Input.Text
v_u_2.InputBox.Input.Changed:Connect(function()
    -- upvalues: (copy) v_u_2
    v_u_2.CharactersLeft.Text = 500 - #v_u_2.InputBox.Input.Text
    if 500 - #v_u_2.InputBox.Input.Text < 0 then
        v_u_2.CharactersLeft.TextColor3 = Color3.fromRGB(255, 50, 50)
        v_u_2.SendButton.Style = Enum.ButtonStyle.RobloxRoundButton
    else
        v_u_2.CharactersLeft.TextColor3 = Color3.fromRGB(255, 255, 255)
        v_u_2.SendButton.Style = Enum.ButtonStyle.RobloxRoundDefaultButton
    end
end)
local v_u_3 = {}
local v_u_4 = false
v_u_2.SendButton.MouseButton1Click:Connect(function()
    -- upvalues: (ref) v_u_4, (copy) v_u_2, (copy) v_u_3, (copy) v_u_1
    if not v_u_4 and (500 - #v_u_2.InputBox.Input.Text >= 0 and v_u_2.InputBox.Input.Text ~= "Type feedback/bug report here\n\nLagging? Please enter the name of your device (eg. iPhone 12)") then
        v_u_4 = true
        local v5 = v_u_2.InputBox.Input.Text
        v_u_2.InputBox.Input.Text = "Sending Message..."
        local v6 = "\n\n**----**\n**ERRORS**\n"
        for v7, _ in v_u_3 do
            v6 = v6 .. "\n" .. v7 .. "\n"
        end
        local v8 = v6 .. "**----**"
        local v9 = {
            ["platform"] = v_u_1.Stats.LastInput.Value
        }
        local v10 = game.ReplicatedStorage.RemoteFunctions.FilteringFunction:InvokeServer(v5, v8, v9)
        v_u_2.InputBox.Input.Text = v10
        if v10:lower():match("error") then
            if v10:lower():match("error") then
                wait(5)
            end
        else
            wait(5)
            if v_u_2.InputBox.Input.Text == v10 then
                v_u_2.InputBox.Input.Text = "Cooldown..."
            end
            wait(120)
        end
        v_u_2.InputBox.Input.Text = "Type feedback/bug report here"
        v_u_4 = false
    end
end)
local v_u_11 = 0
game["Script Context"].Error:Connect(function(p12, p13, p14)
    -- upvalues: (ref) v_u_11, (copy) v_u_3
    local v15 = p12 .. "\n" .. p13 .. (p14 and p14:GetFullName() or "nil script")
    v_u_11 = v_u_11 + v15:len()
    if not v_u_3[v15] and v_u_11 < 1500 then
        v_u_3[v15] = true
    end
end)
