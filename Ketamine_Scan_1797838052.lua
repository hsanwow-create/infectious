local v_u_1 = script.Parent.Parent.Frame1
local v_u_2 = script.Parent.Parent.Frame2
function FramePosChanger(p3, p4) -- name: FramePosChanger
    -- upvalues: (copy) v_u_1, (copy) v_u_2
    if p3 == "Vertical" then
        v_u_1.Position = p4 == "Up" and UDim2.fromScale(0, 0) or UDim2.fromScale(1, 0)
        v_u_2.Position = p4 == "Up" and UDim2.fromScale(1, 0) or UDim2.fromScale(0, 0)
        v_u_1.AnchorPoint = p4 == "Up" and Vector2.new(0, 0) or Vector2.new(1, 0)
        v_u_2.AnchorPoint = p4 == "Up" and Vector2.new(1, 0) or Vector2.new(0, 0)
        v_u_1.Size = UDim2.fromScale(0.5, 1)
        v_u_2.Size = UDim2.fromScale(0.5, 1)
        v_u_1.ImageLabel.Position = p4 == "Up" and UDim2.fromScale(0, 0) or UDim2.fromScale(1, 0)
        v_u_2.ImageLabel.Position = p4 == "Up" and UDim2.fromScale(1, 0) or UDim2.fromScale(0, 0)
        v_u_1.ImageLabel.AnchorPoint = p4 == "Up" and Vector2.new(0, 0) or Vector2.new(1, 0)
        v_u_2.ImageLabel.AnchorPoint = p4 == "Up" and Vector2.new(1, 0) or Vector2.new(0, 0)
        v_u_1.ImageLabel.Size = UDim2.fromScale(2, 1)
        v_u_2.ImageLabel.Size = UDim2.fromScale(2, 1)
    elseif p3 == "Horizontal" then
        v_u_1.Position = p4 == "Right" and UDim2.fromScale(0, 0) or UDim2.fromScale(0, 1)
        v_u_2.Position = p4 == "Right" and UDim2.fromScale(0, 1) or UDim2.fromScale(0, 0)
        v_u_1.AnchorPoint = p4 == "Right" and Vector2.new(0, 0) or Vector2.new(0, 1)
        v_u_2.AnchorPoint = p4 == "Right" and Vector2.new(0, 1) or Vector2.new(0, 0)
        v_u_1.Size = UDim2.fromScale(1, 0.5)
        v_u_2.Size = UDim2.fromScale(1, 0.5)
        v_u_1.ImageLabel.Position = p4 == "Right" and UDim2.fromScale(0, 0) or UDim2.fromScale(0, 1)
        v_u_2.ImageLabel.Position = p4 == "Right" and UDim2.fromScale(0, 1) or UDim2.fromScale(0, 0)
        v_u_1.ImageLabel.AnchorPoint = p4 == "Right" and Vector2.new(0, 0) or Vector2.new(0, 1)
        v_u_2.ImageLabel.AnchorPoint = p4 == "Right" and Vector2.new(0, 1) or Vector2.new(0, 0)
        v_u_1.ImageLabel.Size = UDim2.fromScale(1, 2)
        v_u_2.ImageLabel.Size = UDim2.fromScale(1, 2)
    end
end
function Progress(p5) -- name: Progress
    if script:FindFirstChild("ImageColor") and (script:FindFirstChild("ImageTrans") and script:FindFirstChild("Direction")) then
        local v6 = script.Parent.Parent.AbsoluteSize.X + 0.5
        local _ = math.floor(v6) % 2
        local v7 = script.Parent.Parent.AbsoluteSize.Y + 0.5
        local _ = math.floor(v7) % 2
        local v8 = p5 * 3.6
        local v9 = math.clamp(v8, 0, 360)
        local v10 = script.Parent.Parent.Frame1.ImageLabel
        local v11 = script.Parent.Parent.Frame2.ImageLabel
        local v12 = v10.UIGradient
        local v13 = v11.UIGradient
        if script:FindFirstChild("ImageColor") then
            v10.ImageColor3 = script.ImageColor.Value
            v11.ImageColor3 = script.ImageColor.Value
        end
        v10.ImageTransparency = script.ImageTrans.Value
        v11.ImageTransparency = script.ImageTrans.Value
        v10.Image = "rbxassetid://" .. script.ImageId.Value
        v11.Image = "rbxassetid://" .. script.ImageId.Value
        if script:FindFirstChild("StarterPoint") and script.StarterPoint.Value == "Up" or script.StarterPoint.Value == "Down" then
            FramePosChanger("Vertical", script.StarterPoint.Value)
            if script.StarterPoint.Value == "Up" then
                if script.Direction.Value == "Left" then
                    v12.Rotation = math.clamp(v9, 180, 360)
                    v13.Rotation = math.clamp(v9, 0, 180)
                elseif script.Direction.Value == "Right" then
                    v12.Rotation = 180 - math.clamp(v9, 0, 180)
                    v13.Rotation = -math.clamp(v9, 180, 360) + 180
                elseif script.Direction.Value == "Middle" then
                    v12.Rotation = 180 - math.clamp(v9, 0, 360) / 2
                    v13.Rotation = math.clamp(v9, 0, 360) / 2
                end
            elseif script.StarterPoint.Value == "Down" then
                if script.Direction.Value == "Left" then
                    v12.Rotation = math.clamp(v9, 180, 360) + 180
                    v13.Rotation = math.clamp(v9, 0, 180) + 180
                elseif script.Direction.Value == "Right" then
                    v12.Rotation = -math.clamp(v9, 0, 180)
                    v13.Rotation = -math.clamp(v9, 180, 360)
                elseif script.Direction.Value == "Middle" then
                    v12.Rotation = -math.clamp(v9, 0, 360) / 2
                    v13.Rotation = math.clamp(v9, 0, 360) / 2 + 180
                end
            end
        elseif script.StarterPoint.Value == "Left" or script.StarterPoint.Value == "Right" then
            FramePosChanger("Horizontal", script.StarterPoint.Value)
            if script.StarterPoint.Value == "Left" then
                if script.Direction.Value == "Left" then
                    v12.Rotation = math.clamp(v9, 180, 360) - 90
                    v13.Rotation = math.clamp(v9, 0, 180) - 90
                elseif script.Direction.Value == "Right" then
                    v12.Rotation = 90 - math.clamp(v9, 0, 180)
                    v13.Rotation = -math.clamp(v9, 180, 360) + 90
                elseif script.Direction.Value == "Middle" then
                    v12.Rotation = 90 - math.clamp(v9, 0, 360) / 2
                    v13.Rotation = math.clamp(v9, 0, 360) / 2 - 90
                end
            elseif script.StarterPoint.Value == "Right" then
                if script.Direction.Value == "Left" then
                    v12.Rotation = math.clamp(v9, 180, 360) + 90
                    v13.Rotation = math.clamp(v9, 0, 180) + 90
                elseif script.Direction.Value == "Right" then
                    v12.Rotation = 270 - math.clamp(v9, 0, 180)
                    v13.Rotation = -math.clamp(v9, 180, 360) + 270
                elseif script.Direction.Value == "Middle" then
                    v12.Rotation = 270 - math.clamp(v9, 0, 360) / 2
                    v13.Rotation = math.clamp(v9, 0, 360) / 2 + 90
                end
            end
        else
            script.StarterPoint.Value = "Up"
            warn("Unknown Type. Only 4 available: \226\128\156Up\226\128\157, \226\128\156Down\226\128\157, \226\128\156Left\226\128\157 and \226\128\156Right\226\128\157, changing to \226\128\156Up\226\128\157.")
        end
        if script.MissingPartType.Value == "Color" then
            v10.UIGradient.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, script.ColorOfPercentPart.Value),
                ColorSequenceKeypoint.new(0.5, script.ColorOfPercentPart.Value),
                ColorSequenceKeypoint.new(0.502, script.ColorOfMissingPart.Value),
                ColorSequenceKeypoint.new(1, script.ColorOfMissingPart.Value)
            })
            v11.UIGradient.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, script.ColorOfPercentPart.Value),
                ColorSequenceKeypoint.new(0.5, script.ColorOfPercentPart.Value),
                ColorSequenceKeypoint.new(0.502, script.ColorOfMissingPart.Value),
                ColorSequenceKeypoint.new(1, script.ColorOfMissingPart.Value)
            })
            v10.UIGradient.Transparency = NumberSequence.new(0)
            v11.UIGradient.Transparency = NumberSequence.new(0)
            return
        elseif script.MissingPartType.Value == "Trans" then
            v10.UIGradient.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, script.TransOfPercentPart.Value),
                NumberSequenceKeypoint.new(0.5, script.TransOfPercentPart.Value),
                NumberSequenceKeypoint.new(0.502, script.TransOfMissingPart.Value),
                NumberSequenceKeypoint.new(1, script.TransOfMissingPart.Value)
            })
            v11.UIGradient.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, script.TransOfPercentPart.Value),
                NumberSequenceKeypoint.new(0.5, script.TransOfPercentPart.Value),
                NumberSequenceKeypoint.new(0.502, script.TransOfMissingPart.Value),
                NumberSequenceKeypoint.new(1, script.TransOfMissingPart.Value)
            })
            v10.UIGradient.Color = ColorSequence.new(Color3.new(1, 1, 1))
            v11.UIGradient.Color = ColorSequence.new(Color3.new(1, 1, 1))
            return
        elseif script.MissingPartType.Value == "TransAndColor" then
            v10.UIGradient.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, script.TransOfPercentPart.Value),
                NumberSequenceKeypoint.new(0.5, script.TransOfPercentPart.Value),
                NumberSequenceKeypoint.new(0.502, script.TransOfMissingPart.Value),
                NumberSequenceKeypoint.new(1, script.TransOfMissingPart.Value)
            })
            v11.UIGradient.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, script.TransOfPercentPart.Value),
                NumberSequenceKeypoint.new(0.5, script.TransOfPercentPart.Value),
                NumberSequenceKeypoint.new(0.502, script.TransOfMissingPart.Value),
                NumberSequenceKeypoint.new(1, script.TransOfMissingPart.Value)
            })
            v10.UIGradient.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, script.ColorOfPercentPart.Value),
                ColorSequenceKeypoint.new(0.5, script.ColorOfPercentPart.Value),
                ColorSequenceKeypoint.new(0.502, script.ColorOfMissingPart.Value),
                ColorSequenceKeypoint.new(1, script.ColorOfMissingPart.Value)
            })
            v11.UIGradient.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, script.ColorOfPercentPart.Value),
                ColorSequenceKeypoint.new(0.5, script.ColorOfPercentPart.Value),
                ColorSequenceKeypoint.new(0.502, script.ColorOfMissingPart.Value),
                ColorSequenceKeypoint.new(1, script.ColorOfMissingPart.Value)
            })
        else
            script.MissingPartType.Value = "Trans"
            warn("Unknown Type. Only 3 available: \226\128\156Trans\226\128\157, \226\128\156Color\226\128\157 and \226\128\156TransAndColor\226\128\157, changing to \226\128\156Trans\226\128\157.")
        end
    else
        return
    end
end
script.Parent:GetPropertyChangedSignal("Value"):Connect(function()
    Progress(script.Parent.Value)
end)
for _, v14 in pairs(script:GetChildren()) do
    v14:GetPropertyChangedSignal("Value"):Connect(function()
        Progress(script.Parent.Value)
    end)
end
