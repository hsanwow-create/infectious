local v_u_1 = game.Players.LocalPlayer
local v_u_2 = require(game.ReplicatedStorage.Modules.Utilities)
local v3 = require(game.ReplicatedStorage.Modules.GameInfo)
if v3.Universe:hasOriginalMap() then
    repeat
        task.wait()
    until v_u_1:WaitForChild("DataLoaded").Value
    local v_u_4 = false
    local v_u_5 = workspace.Map.HumanBase.Vendor.Rob
    local v_u_6 = v_u_5:WaitForChild("HumanoidRootPart")
    v_u_5:WaitForChild("Humanoid"):WaitForChild("Animator")
    local v_u_7 = require(game.ReplicatedStorage.Modules.Maid).new()
    local v_u_8 = game.ReplicatedStorage.Bindable:FindFirstChild("Interact") or game.ReplicatedStorage.Bindable:WaitForChild("Event")
    local v_u_9 = false
    local function v_u_199() -- name: initHomie
        -- upvalues: (ref) v_u_9, (copy) v_u_2, (copy) v_u_1, (copy) v_u_5, (copy) v_u_6, (copy) v_u_7, (copy) v_u_8, (ref) v_u_4
        if not v_u_9 then
            v_u_9 = true
            local function v_u_192() -- name: runHighfive
                -- upvalues: (ref) v_u_2, (ref) v_u_1, (ref) v_u_5
                if v_u_2:playerHasHRP(v_u_1) then
                    local v10 = game:GetService("RunService")
                    local function v19(p11) -- name: getRig
                        if p11 == nil then
                            return nil
                        end
                        local v12 = p11:FindFirstChildOfClass("Humanoid")
                        local v13 = p11:FindFirstChild("HumanoidRootPart")
                        local v14 = p11:FindFirstChild("Torso")
                        if v12 == nil or (v12.RigType ~= Enum.HumanoidRigType.R6 or (v13 == nil or v14 == nil)) then
                            return nil
                        end
                        local v15
                        if v13 then
                            v15 = v13:FindFirstChild("RootJoint")
                        else
                            v15 = nil
                        end
                        if v15 == nil or not v15:IsA("Motor6D") then
                            v15 = nil
                        end
                        if not v15 then
                            if v13 then
                                v15 = v13:FindFirstChild("Root Hip")
                            else
                                v15 = nil
                            end
                            if v15 == nil or not v15:IsA("Motor6D") then
                                v15 = nil
                            end
                        end
                        local v16
                        if v14 then
                            v16 = v14:FindFirstChild("Right Shoulder")
                        else
                            v16 = nil
                        end
                        if v16 == nil or not v16:IsA("Motor6D") then
                            v16 = nil
                        end
                        if v15 == nil or (v16 == nil or v16.Part1 == nil) then
                            return nil
                        end
                        local v17
                        if v14 then
                            v17 = v14:FindFirstChild("Left Shoulder")
                        else
                            v17 = nil
                        end
                        if v17 == nil or not v17:IsA("Motor6D") then
                            v17 = nil
                        end
                        local v18 = {
                            ["humanoid"] = v12,
                            ["root"] = v13,
                            ["torso"] = v14,
                            ["rootJoint"] = v15,
                            ["right"] = v16
                        }
                        if not (v17 and v17.Part1) then
                            v17 = nil
                        end
                        v18.left = v17
                        return v18
                    end
                    local v_u_20 = v_u_1.Character
                    local v_u_21 = v19(v_u_20)
                    local v_u_22 = v19(v_u_5)
                    if v_u_21 == nil or v_u_22 == nil then
                        return
                    end
                    local v_u_23 = v_u_22.right
                    local function v_u_25(p24) -- name: restAxis
                        return p24.C1:VectorToObjectSpace(Vector3.new(0, -1, 0))
                    end
                    local v_u_26 = v_u_21.right
                    if v_u_21.left then
                        local v27 = v_u_22.torso.Position
                        local v28 = v_u_21.right
                        local v29 = v_u_21.rootJoint
                        local v30 = ((v_u_21.root.CFrame * v29.C0 * v29.Transform * v29.C1:Inverse() * v28.C0).Position - v27).Magnitude
                        local v31 = v_u_21.left
                        local v32 = v_u_21.rootJoint
                        if ((v_u_21.root.CFrame * v32.C0 * v32.Transform * v32.C1:Inverse() * v31.C0).Position - v27).Magnitude < v30 - 0.05 then
                            v_u_26 = v_u_21.left
                        end
                    end
                    local function v_u_51(p33, p34, p35, p36, p37, p38, p39) -- name: armPose
                        local v40 = p35 * math.cos(p36) + Vector3.new(0, 1, 0) * math.sin(p36)
                        local v41 = p35 * math.sin(p36) - Vector3.new(0, 1, 0) * math.cos(p36)
                        local v42 = -v40
                        local v43 = CFrame.fromMatrix(Vector3.new(0, 0, 0), v42:Cross(v41), v42, v41)
                        local v44 = v41 * (p34.C0.Position.X > 0 and -1 or 1)
                        local v45 = CFrame.fromMatrix(Vector3.new(0, 0, 0), v44, v42, v44:Cross(v42))
                        if p39 <= 0 then
                            v45 = v43
                        elseif p39 < 1 then
                            v45 = v43:Lerp(v45, p39)
                        end
                        local v46 = p33.Rotation:Inverse() * v45 * p34.C1.Rotation
                        local v47 = p33:PointToObjectSpace(p37)
                        local v48 = p34.C1:Inverse()
                        local v49 = -p34.Part1.Size.Y / 2
                        local v50 = v47 - v46 * (v48 * Vector3.new(0, v49, 0))
                        return CFrame.new(v50 * p38) * v46, v50.Magnitude
                    end
                    local function v_u_67(p52, p53, p54, p55) -- name: contactElevation
                        -- upvalues: (copy) v_u_51
                        local v56 = p55 - p52.Position
                        local v57 = v56.Y
                        local v58 = v56.X
                        local v59 = v56.Z
                        local v60 = Vector3.new(v58, 0, v59).Magnitude
                        local v61 = math.atan2(v57, v60)
                        if v61 >= 0.9599310885968813 then
                            return v61
                        end
                        local _, v62 = v_u_51(p52, p53, p54, 0.9599310885968813, p55, 1, 1)
                        if v62 <= 2 then
                            return 0.9599310885968813
                        end
                        local _, v63 = v_u_51(p52, p53, p54, v61, p55, 1, 1)
                        if v63 > 2 then
                            return v61
                        end
                        local v64 = 0.9599310885968813
                        for _ = 1, 10 do
                            local v65 = (v61 + v64) / 2
                            local _, v66 = v_u_51(p52, p53, p54, v65, p55, 1, 1)
                            if v66 <= 2 then
                                v61 = v65
                            else
                                v64 = v65
                            end
                        end
                        return v61
                    end
                    local v_u_68 = {}
                    local v_u_69 = {}
                    local function v_u_102(p70, p71, p72) -- name: plan
                        -- upvalues: (copy) v_u_68, (copy) v_u_69, (copy) v_u_25, (copy) v_u_67
                        local v73 = p70.rootJoint
                        local v74 = p70.root.CFrame * v73.C0 * v73.Transform * v73.C1:Inverse() * p71.C0
                        local v75 = p72 - v74.Position
                        local v76 = v75.X
                        local v77 = v75.Z
                        local v78 = Vector3.new(v76, 0, v77)
                        if v78.Magnitude < 0.001 then
                            local v79 = p70.rootJoint
                            local v80 = (p70.root.CFrame * v79.C0 * v79.Transform * v79.C1:Inverse()).LookVector
                            local v81 = v80.X
                            local v82 = v80.Z
                            v78 = Vector3.new(v81, 0, v82)
                        end
                        local v83 = v78.Magnitude <= 0.001 and Vector3.new(0, 0, 1) or v78.Unit
                        local v84 = p71.Transform
                        local v85 = v_u_68[p71]
                        local v86, v87, v88, v89, v90, v91, v92, v93, v94, v95, v96, v97, v98, v99, v100
                        if v85 == nil then
                            v_u_69[p71] = v84
                            v86 = v74:VectorToWorldSpace(v84:VectorToWorldSpace(v_u_25(p71)))
                            v87 = v86.Y
                            v88 = v86:Dot(v83)
                            v89 = math.atan2(v87, v88)
                            if v89 > 1.7453292519943295 then
                                v89 = v89 - 6.283185307179586
                            end
                            v90 = v_u_67(v74, p71, v83, p72)
                            v91 = v74.Position
                            v92 = p70.rootJoint
                            v93 = v91 - (p70.root.CFrame * v92.C0 * v92.Transform * v92.C1:Inverse()).Position
                            v94 = v93.X
                            v95 = v93.Z
                            v96 = Vector3.new(v94, 0, v95)
                            if v96.Magnitude > 0.001 then
                                v97 = v83 * 0.4 + v96.Unit
                            else
                                v97 = v83
                            end
                            v98 = {
                                ["j"] = v74,
                                ["sh"] = p71,
                                ["heading"] = v83
                            }
                            if v97.Magnitude > 0.001 then
                                v83 = v97.Unit
                            end
                            v98.drop = v83
                            v98.meet = p72
                            v98.animCF = v84
                            v98.animE = v89
                            v98.contactE = v90
                            v99 = v90 + 0.3490658503988659
                            v100 = math.max(1.6580627893946132, v99)
                            v98.apexE = math.min(v100, 1.9198621771937625)
                            return v98
                        else
                            local v101
                            if (v84.Position - v85.Position).Magnitude <= 0.001 and v84.LookVector:Dot(v85.LookVector) > 0.999999 then
                                v101 = v84.UpVector:Dot(v85.UpVector) > 0.999999
                            else
                                v101 = false
                            end
                            if v101 then
                                v84 = v_u_69[p71] or CFrame.identity
                                v86 = v74:VectorToWorldSpace(v84:VectorToWorldSpace(v_u_25(p71)))
                                v87 = v86.Y
                                v88 = v86:Dot(v83)
                                v89 = math.atan2(v87, v88)
                                if v89 > 1.7453292519943295 then
                                    v89 = v89 - 6.283185307179586
                                end
                                v90 = v_u_67(v74, p71, v83, p72)
                                v91 = v74.Position
                                v92 = p70.rootJoint
                                v93 = v91 - (p70.root.CFrame * v92.C0 * v92.Transform * v92.C1:Inverse()).Position
                                v94 = v93.X
                                v95 = v93.Z
                                v96 = Vector3.new(v94, 0, v95)
                                if v96.Magnitude > 0.001 then
                                    v97 = v83 * 0.4 + v96.Unit
                                else
                                    v97 = v83
                                end
                                v98 = {
                                    ["j"] = v74,
                                    ["sh"] = p71,
                                    ["heading"] = v83
                                }
                                if v97.Magnitude > 0.001 then
                                    v83 = v97.Unit
                                end
                                v98.drop = v83
                                v98.meet = p72
                                v98.animCF = v84
                                v98.animE = v89
                                v98.contactE = v90
                                v99 = v90 + 0.3490658503988659
                                v100 = math.max(1.6580627893946132, v99)
                                v98.apexE = math.min(v100, 1.9198621771937625)
                                return v98
                            else
                                v_u_69[p71] = v84
                                v86 = v74:VectorToWorldSpace(v84:VectorToWorldSpace(v_u_25(p71)))
                                v87 = v86.Y
                                v88 = v86:Dot(v83)
                                v89 = math.atan2(v87, v88)
                                if v89 > 1.7453292519943295 then
                                    v89 = v89 - 6.283185307179586
                                end
                                v90 = v_u_67(v74, p71, v83, p72)
                                v91 = v74.Position
                                v92 = p70.rootJoint
                                v93 = v91 - (p70.root.CFrame * v92.C0 * v92.Transform * v92.C1:Inverse()).Position
                                v94 = v93.X
                                v95 = v93.Z
                                v96 = Vector3.new(v94, 0, v95)
                                if v96.Magnitude > 0.001 then
                                    v97 = v83 * 0.4 + v96.Unit
                                else
                                    v97 = v83
                                end
                                v98 = {
                                    ["j"] = v74,
                                    ["sh"] = p71,
                                    ["heading"] = v83
                                }
                                if v97.Magnitude > 0.001 then
                                    v83 = v97.Unit
                                end
                                v98.drop = v83
                                v98.meet = p72
                                v98.animCF = v84
                                v98.animE = v89
                                v98.contactE = v90
                                v99 = v90 + 0.3490658503988659
                                v100 = math.max(1.6580627893946132, v99)
                                v98.apexE = math.min(v100, 1.9198621771937625)
                                return v98
                            end
                        end
                    end
                    local function v_u_123(p103, p104) -- name: swingPose
                        -- upvalues: (copy) v_u_51
                        if p104 < 0.6 then
                            local v105 = p104 / 0.6
                            local v106 = math.clamp(v105, 0, 1)
                            local v107 = v106 * v106 * (3 - v106 * 2)
                            local v108 = p103.animE
                            local v109 = v108 + (p103.apexE - v108) * v107
                            local v110 = p104 / 0.25
                            local v111 = math.clamp(v110, 0, 1)
                            local v112 = v111 * v111 * (3 - v111 * 2)
                            local v113 = v_u_51(p103.j, p103.sh, p103.heading, v109, p103.meet, 0, v107)
                            if v112 >= 1 then
                                return v113
                            else
                                return p103.animCF:Lerp(v113, v112)
                            end
                        else
                            local v114 = (p104 - 0.6) / 0.4
                            local v115 = math.clamp(v114, 0, 1)
                            local v116 = v115 * v115
                            local v117 = p103.apexE
                            local v118 = v117 + (p103.contactE - v117) * v116
                            local v119 = p104 / 0.25
                            local v120 = math.clamp(v119, 0, 1)
                            local v121 = v120 * v120 * (3 - v120 * 2)
                            local v122 = v_u_51(p103.j, p103.sh, p103.heading, v118, p103.meet, v116, 1)
                            if v121 >= 1 then
                                return v122
                            else
                                return p103.animCF:Lerp(v122, v121)
                            end
                        end
                    end
                    local function v_u_151(p124, p125) -- name: returnPose
                        -- upvalues: (copy) v_u_51
                        local v126 = (p125 - 0.75) / 0.25
                        local v127 = math.clamp(v126, 0, 1)
                        local v128 = 1 - v127 * v127 * (3 - v127 * 2)
                        if p125 < 0.3 then
                            local v129 = p125 / 0.3
                            local v130 = math.clamp(v129, 0, 1)
                            local v131 = 1 - (1 - v130) * (1 - v130)
                            local v132 = p124.contactE
                            local v133 = v132 + (p124.apexE - v132) * v131
                            local v134 = 1 - v131
                            local v135 = v_u_51(p124.j, p124.sh, p124.heading, v133, p124.meet, v134, 1)
                            if v128 >= 1 then
                                return v135
                            else
                                return p124.animCF:Lerp(v135, v128)
                            end
                        else
                            local v136 = (p125 - 0.3) / 0.7
                            local v137 = p124.heading
                            local v138 = p124.drop
                            local v139 = v136 / 0.4
                            local v140 = math.clamp(v139, 0, 1)
                            local v141 = v137:Lerp(v138, v140 * v140 * (3 - v140 * 2))
                            local v142
                            if v141.Magnitude > 0.001 then
                                v142 = v141.Unit
                            else
                                v142 = p124.drop
                            end
                            local v143 = p124.apexE
                            local v144 = p124.animE
                            local v145 = math.clamp(v136, 0, 1)
                            local v146 = v145 * v145 * (3 - v145 * 2)
                            local v147 = v143 + (v144 - v143) * v146
                            local v148 = math.clamp(v136, 0, 1)
                            local v149 = 1 - v148 * v148 * (3 - v148 * 2)
                            local v150 = v_u_51(p124.j, p124.sh, v142 or p124.heading, v147, p124.meet, 0, v149)
                            if v128 >= 1 then
                                return v150
                            else
                                return p124.animCF:Lerp(v150, v128)
                            end
                        end
                    end
                    local v_u_152 = "swing"
                    local v_u_153 = os.clock()
                    local v_u_154 = false
                    local v189 = v10.PreSimulation:Connect(function()
                        -- upvalues: (ref) v_u_154, (ref) v_u_1, (copy) v_u_20, (copy) v_u_21, (ref) v_u_26, (copy) v_u_23, (copy) v_u_22, (copy) v_u_102, (ref) v_u_153, (ref) v_u_152, (copy) v_u_51, (copy) v_u_68, (copy) v_u_123, (copy) v_u_151
                        if v_u_154 then
                            return
                        elseif v_u_1.Character == v_u_20 and (v_u_21.humanoid.Health > 0 and (v_u_26.Parent and v_u_23.Parent)) then
                            local v155 = v_u_21
                            local v156 = v_u_26
                            local v157 = v155.rootJoint
                            local v158 = (v155.root.CFrame * v157.C0 * v157.Transform * v157.C1:Inverse() * v156.C0).Position
                            local v159 = v_u_22
                            local v160 = v_u_23
                            local v161 = v159.rootJoint
                            local v162 = (v159.root.CFrame * v161.C0 * v161.Transform * v161.C1:Inverse() * v160.C0).Position
                            local v163 = (v158 + v162) / 2
                            local v164 = v163.X
                            local v165 = v158.Y
                            local v166 = v162.Y
                            local v167 = math.max(v165, v166) + 1.7
                            local v168 = v163.Z
                            local v169 = Vector3.new(v164, v167, v168)
                            local v170 = v_u_102(v_u_21, v_u_26, v169)
                            local v171 = v_u_102(v_u_22, v_u_23, v169)
                            local v172 = os.clock() - v_u_153
                            if v_u_152 == "swing" then
                                local v173 = v172 / 0.26
                                if v173 >= 1 then
                                    local v174 = v_u_26
                                    local v175 = v170.contactE
                                    local v176 = v_u_51(v170.j, v170.sh, v170.heading, v175, v170.meet, 1, 1)
                                    v174.Transform = v176
                                    v_u_68[v174] = v176
                                    local v177 = v_u_23
                                    local v178 = v171.contactE
                                    local v179 = v_u_51(v171.j, v171.sh, v171.heading, v178, v171.meet, 1, 1)
                                    v177.Transform = v179
                                    v_u_68[v177] = v179
                                    v_u_152 = "return"
                                    v_u_153 = v_u_153 + 0.26
                                else
                                    local v180 = v_u_26
                                    local v181 = v_u_123(v170, v173)
                                    v180.Transform = v181
                                    v_u_68[v180] = v181
                                    local v182 = v_u_23
                                    local v183 = v_u_123(v171, v173)
                                    v182.Transform = v183
                                    v_u_68[v182] = v183
                                end
                            else
                                local v184 = v172 / 0.24
                                if v184 >= 1 then
                                    v_u_154 = true
                                else
                                    local v185 = v_u_26
                                    local v186 = v_u_151(v170, v184)
                                    v185.Transform = v186
                                    v_u_68[v185] = v186
                                    local v187 = v_u_23
                                    local v188 = v_u_151(v171, v184)
                                    v187.Transform = v188
                                    v_u_68[v187] = v188
                                end
                            end
                        else
                            v_u_154 = true
                            return
                        end
                    end)
                    local v190 = os.clock() + 0.26 + 0.24 + 1
                    while not v_u_154 and os.clock() < v190 do
                        v10.Heartbeat:Wait()
                    end
                    v189:Disconnect()
                    for v191 in v_u_68 do
                        if not v191.Parent then
                            continue
                        end
                        v191.Transform = v_u_69[v191] or CFrame.identity
                    end
                end
            end
            local v193 = Instance.new("BindableEvent")
            v193.Name = "Interactable"
            v193.Parent = v_u_6
            v_u_7:GiveTask(v193)
            v_u_7:GiveTask(v_u_2:makeStat("Attachment", {
                ["Position"] = Vector3.new(4, 1, 0),
                ["Name"] = "InteractAttachment",
                ["Parent"] = nil,
                ["Parent"] = v_u_6
            }))
            local v194 = v_u_2:makeStat("StringValue", {
                ["Name"] = "Hint",
                ["Value"] = "High Five"
            })
            v_u_7:GiveTask(v194)
            v194.Parent = v_u_6
            local v195 = v_u_2:makeStat("StringValue", {
                ["Name"] = "Keybind",
                ["Value"] = "F"
            })
            v_u_7:GiveTask(v195)
            v195.Parent = v_u_6
            local v196 = v_u_2:makeStat("NumberValue", {
                ["Name"] = "Cooldown",
                ["Value"] = 1
            })
            v_u_7:GiveTask(v196)
            v196.Parent = v_u_6
            local v197 = v_u_2:makeStat("NumberValue", {
                ["Name"] = "Distance",
                ["Value"] = 3
            })
            v_u_7:GiveTask(v197)
            v197.Parent = v_u_6
            v_u_6:AddTag("Interact")
            v_u_7:GiveTask(v_u_8.Event:Connect(function(p198)
                -- upvalues: (ref) v_u_6, (ref) v_u_2, (ref) v_u_1, (ref) v_u_4, (copy) v_u_192
                if p198.obj == v_u_6 and v_u_2:playerHasHRP(v_u_1) then
                    print("high fiving.")
                    if v_u_4 then
                        return
                    end
                    v_u_4 = true
                    script.Highfive.TimePosition = 0.35
                    script.Highfive:Play()
                    v_u_192()
                    task.wait(1)
                    v_u_4 = false
                end
            end))
        end
    end
    if v_u_1.Stats[v3.GamePassIDs.robhomieID].Value == true then
        print("init homie! and is robbable!")
        v_u_199()
    else
        print("not robbable!")
    end
    v_u_1.Stats[v3.GamePassIDs.robhomieID].Changed:Connect(function(p200)
        -- upvalues: (copy) v_u_199, (ref) v_u_9, (copy) v_u_7, (copy) v_u_6
        print(p200)
        if p200 == true then
            v_u_199()
            return
        elseif v_u_9 then
            v_u_7:DoCleaning()
            v_u_6:RemoveTag("Interact")
            v_u_9 = false
        end
    end)
end
