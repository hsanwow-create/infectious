local v1 = script.Parent
local v_u_2 = v1:WaitForChild("ButtonFrame")
local v_u_3 = v_u_2:WaitForChild("ButtonList")
local v_u_4 = v_u_2:WaitForChild("MenuButton")
local v_u_5 = v1:WaitForChild("ContainerList")
local v_u_6 = game.Players.LocalPlayer
local v_u_7 = require(v_u_5:WaitForChild("Hybrid"):WaitForChild("ShopUtil"))
local v_u_8 = require(game.ReplicatedStorage.Modules.Utilities)
local v_u_9 = require(game.ReplicatedStorage.Modules.GameInfo)
local v_u_10 = require(game.ReplicatedStorage.Modules.UIGraphics)
local v_u_11 = require(game.ReplicatedStorage.Modules.GameAnalyticsClient)
local v_u_12 = game:GetService("TweenService")
repeat
    task.wait()
until v_u_6:WaitForChild("DataLoaded").Value
local v_u_13 = v1:WaitForChild("CurrentButton")
local v_u_14 = v1:WaitForChild("ButtonDisplayOpen")
local v_u_15 = v_u_6:WaitForChild("Stats"):WaitForChild("LastInput")
for _, v_u_16 in pairs(v_u_3:GetChildren()) do
    if v_u_16 == v_u_4 or not (v_u_16:IsA("ImageButton") and v_u_16:FindFirstChild("Using")) then
        continue
    end
    v_u_16.MouseButton1Click:Connect(function()
        -- upvalues: (copy) v_u_13, (copy) v_u_16
        if v_u_13.Value == v_u_16.Name then
            v_u_13.Value = ""
        else
            v_u_13.Value = v_u_16.Name
        end
    end)
    v_u_16.Using.Changed:Connect(function()
        -- upvalues: (copy) v_u_16, (copy) v_u_8, (copy) v_u_6
        if v_u_16.Using.Value == true then
            v_u_16.ImageColor3 = Color3.fromRGB(200, 200, 200)
            v_u_16.TextLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
            if v_u_16.Name == "Shop" or v_u_16.Name == "Inventory" then
                v_u_8:toggleBackpack(false)
                return
            end
        else
            v_u_16.ImageColor3 = Color3.fromRGB(40, 40, 40)
            v_u_16.TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            if (v_u_16.Name == "Shop" or v_u_16.Name == "Inventory") and (v_u_6.Character and (v_u_6.Character:FindFirstChild("Stats") and (v_u_6.Character.Stats:FindFirstChild("Downed") and v_u_6.Character.Stats.Downed.Value == false)) or not v_u_6.Character) then
                v_u_8:toggleBackpack(true)
            end
        end
    end)
end
local v_u_17 = nil
v_u_13.Changed:Connect(function()
    -- upvalues: (copy) v_u_13, (ref) v_u_17, (copy) v_u_5, (copy) v_u_3, (copy) v_u_11, (copy) v_u_6, (copy) v_u_7, (copy) v_u_10
    if v_u_13.Value == "" then
        if v_u_17 and (v_u_17.Name == "Shop" or v_u_17.Name == "Inventory") then
            v_u_17.Using.Value = false
            v_u_5.Hybrid.Visible = false
            v_u_17 = nil
            return
        end
        if v_u_17 and v_u_5:FindFirstChild(v_u_17.Name) then
            v_u_17.Using.Value = false
            v_u_5[v_u_17.Name].Visible = false
            v_u_17 = nil
            return
        end
    elseif v_u_3:FindFirstChild(v_u_13.Value) then
        if v_u_17 and v_u_5:FindFirstChild(v_u_17.Name) then
            v_u_17.Using.Value = false
            v_u_5[v_u_17.Name].Visible = false
            v_u_17 = nil
        end
        local v18 = v_u_3[v_u_13.Value]
        v18.Using.Value = true
        if v_u_13.Value == "Shop" or v_u_13.Value == "Inventory" then
            if v_u_13.Value == "Shop" then
                v_u_11:addDesignEvent(v_u_6.UserId, {
                    ["eventId"] = "UI:Weapons1stAccess:Shop"
                })
            end
            v_u_5.Hybrid.Visible = true
            if v_u_17 then
                v_u_17.Using.Value = false
                v_u_17 = nil
            end
            v_u_7:SwitchHybrid(v_u_5.Hybrid[v18.Name], true)
            v_u_10:Open(v_u_5.Hybrid[v18.Name], "PopUp")
        elseif v_u_13.Value == "Settings" then
            if v_u_17 and (v_u_17.Name == "Shop" or v_u_17.Name == "Inventory") then
                v_u_17.Using.Value = false
                v_u_5.Hybrid.Visible = false
                v_u_17 = nil
            end
            v_u_10:Open(v_u_5[v18.Name], "PopUp")
        else
            v_u_10:Open(v_u_5[v18.Name], "PopUp")
        end
        v_u_17 = v18
    end
end)
function adjustDisplay() -- name: adjustDisplay
    -- upvalues: (copy) v_u_14, (copy) v_u_12, (copy) v_u_2, (copy) v_u_4, (copy) v_u_3
    if v_u_14.Value == true then
        v_u_12:Create(v_u_2, TweenInfo.new(0.3), {
            ["Position"] = UDim2.new(1, 0, 0.5, 0)
        }):Play()
        v_u_4.TextLabel.Text = ">"
        v_u_3.Visible = true
    else
        local v19 = v_u_12:Create(v_u_2, TweenInfo.new(0.3), {
            ["Position"] = UDim2.new(1 + v_u_2.Size.X.Scale, 0, 0.5, 0)
        })
        v19:Play()
        v_u_4.TextLabel.Text = "<"
        v19.Completed:Connect(function()
            -- upvalues: (ref) v_u_14
            local _ = v_u_14.Value == false
        end)
    end
end
local v_u_20 = v_u_4.Size
function adjustSize() -- name: adjustSize
    -- upvalues: (copy) v_u_15, (copy) v_u_4, (copy) v_u_2, (copy) v_u_5, (copy) v_u_7, (copy) v_u_20
    if v_u_15.Value == "Mobile" then
        v_u_4.Size = UDim2.new(0.75, 0, 0.25, 0)
        v_u_2.Size = UDim2.new(0.072, 0, 0.8, 0)
        v_u_5.Hybrid.Position = UDim2.new(0, 3, 0.5, 0)
        v_u_5.Hybrid.Size = UDim2.new(0.9, 0, 1, 0)
        v_u_5.Hybrid.AnchorPoint = Vector2.new(0, 0.5)
        v_u_5.Hybrid.Shop.ConfirmPurchase.Size = v_u_7:getConfirmFrameSize()
        v_u_5.Hybrid.Inventory.ConfirmFrame.Size = v_u_5.Hybrid.Shop.ConfirmPurchase.Size
        adjustDisplay()
    else
        v_u_4.Size = v_u_20
        v_u_2.Size = UDim2.new(0.05, 0, 0.5, 0)
        v_u_5.Hybrid.Position = UDim2.new(0.5, -10, 0.5, 0)
        v_u_5.Hybrid.Size = UDim2.new(0.6, 0, 0.6, 0)
        v_u_5.Hybrid.AnchorPoint = Vector2.new(0.5, 0.5)
        v_u_5.Hybrid.Shop.ConfirmPurchase.Size = v_u_7:getConfirmFrameSize()
        v_u_5.Hybrid.Inventory.ConfirmFrame.Size = v_u_5.Hybrid.Shop.ConfirmPurchase.Size
        adjustDisplay()
    end
end
v_u_14.Changed:Connect(function()
    adjustDisplay()
end)
v_u_4.MouseButton1Click:Connect(function()
    -- upvalues: (copy) v_u_14
    v_u_14.Value = not v_u_14.Value
end)
adjustSize()
v_u_15.Changed:Connect(function()
    adjustSize()
end)
v_u_6.CharacterAdded:Connect(function()
    -- upvalues: (copy) v_u_2
    v_u_2.Visible = true
end)
if v_u_6.Stats[v_u_9.GamePassIDs.chooseNextMap].Value or v_u_6.Stats[v_u_9.GamePassIDs.vipID].Value then
    v_u_3.ChooseMap.Visible = true
    v_u_3.ChooseMap.MouseButton1Click:Connect(function()
        game.ReplicatedStorage.RemoteEvent.ChooseMap:FireServer()
    end)
    v_u_6:WaitForChild("Settings"):WaitForChild("ShowChooseMap").Changed:Connect(function(p21)
        -- upvalues: (copy) v_u_3, (copy) v_u_6, (copy) v_u_9
        local v22 = v_u_3.ChooseMap
        if not v_u_6.Stats[v_u_9.GamePassIDs.chooseNextMap].Value then
            local v23 = v_u_6.Stats[v_u_9.GamePassIDs.vipID].Value
            if not v23 then
                p21 = v23
            end
        end
        v22.Visible = p21
    end)
else
    v_u_3.ChooseMap.Visible = false
end
