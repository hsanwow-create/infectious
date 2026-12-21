local v_u_1 = {}
local v_u_2 = {}
local v_u_3 = require(game.ReplicatedStorage.Modules.BuildService.BlockExplosions)
require(game.ReplicatedStorage.Modules.CombatSystem)
local v_u_4 = require(script.Parent)
local _ = game.ReplicatedStorage.RemoteEvent.CameraUtil
local v_u_5 = require(game.ReplicatedStorage.Modules.Utilities)
function v_u_2.stairs(p6, p7)
    -- upvalues: (copy) v_u_4
    local v8 = v_u_4:getPrimaryPart(p6)
    local v9 = v8.Position
    local v10 = p7 - v8.Position
    local v11 = v10.X
    local v12 = v10.Z
    local v13 = Vector3.new(v11, 0, v12)
    local v14 = v13.X
    local v15 = math.abs(v14)
    local v16 = v13.Z
    if math.abs(v16) < v15 then
        local v17 = v13.X > 0 and 1 or (v13.X < 0 and -1 or false)
        v13 = Vector3.new(v17, 0, 0)
    else
        local v18 = v13.X
        local v19 = math.abs(v18)
        local v20 = v13.Z
        if v19 < math.abs(v20) then
            local v21 = v13.Z > 0 and 1 or (v13.Z < 0 and -1 or false)
            v13 = Vector3.new(0, 0, v21)
        end
    end
    local v22 = CFrame.new(v9, v9 + v13)
    if p7.Y > v9.Y + 1 then
        v22 = v22 * CFrame.Angles(0, 0, 3.141592653589793)
    end
    p6.CFrame = v22
end
function v_u_2.ramp(p23, p24)
    -- upvalues: (copy) v_u_4
    local v25 = v_u_4:getPrimaryPart(p23)
    local v26 = v25.Position
    local v27 = p24 - v25.Position
    local v28 = v27.X
    local v29 = v27.Z
    local v30 = Vector3.new(v28, 0, v29)
    local v31 = v30.X
    local v32 = math.abs(v31)
    local v33 = v30.Z
    if math.abs(v33) < v32 then
        local v34 = v30.X > 0 and -1 or (v30.X < 0 and 1 or false)
        v30 = Vector3.new(v34, 0, 0)
    else
        local v35 = v30.X
        local v36 = math.abs(v35)
        local v37 = v30.Z
        if v36 < math.abs(v37) then
            local v38 = v30.Z > 0 and -1 or (v30.Z < 0 and 1 or false)
            v30 = Vector3.new(0, 0, v38)
        end
    end
    local v39 = CFrame.new(v26, v26 + v30)
    if p24.Y > v26.Y + 1 then
        v39 = v39 * CFrame.Angles(0, 0, 3.141592653589793)
    end
    p23.CFrame = v39
end
function v_u_2.tree_trunk(p40, p41)
    -- upvalues: (copy) v_u_4
    local v42 = v_u_4:getPrimaryPart(p40)
    local v43 = v42.Position
    local v44 = p41 - v42.Position
    local v45 = v44.Y
    local v46 = math.abs(v45)
    local v47 = v44.X
    if v46 < math.abs(v47) then
        local v48 = v44.Z
        local v49 = math.abs(v48)
        local v50 = v44.X
        if v49 < math.abs(v50) and (v44.X > 0.5 or v44.X < -0.5) then
            p40.CFrame = CFrame.new(v43, v43 + Vector3.new(0, -1, 0))
            return
        end
    end
    local v51 = v44.Y
    local v52 = math.abs(v51)
    local v53 = v44.Z
    if v52 < math.abs(v53) then
        local v54 = v44.Z
        if math.abs(v54) > 0 then
            p40.CFrame = CFrame.new(v43) * CFrame.Angles(1.5707963267948966, 0, 0)
        end
    end
end
function v_u_2.wheel(p55, p56)
    -- upvalues: (copy) v_u_4
    local v57 = v_u_4:getPrimaryPart(p55)
    local v58 = v57.Position
    local v59 = p56 - v57.Position
    local v60 = v59.X
    local v61 = v59.Z
    local v62 = Vector3.new(v60, 0, v61)
    local v63 = v62.X
    local v64 = math.abs(v63)
    local v65 = v62.Z
    if math.abs(v65) < v64 then
        local v66 = v62.X > 0 and 1 or (v62.X < 0 and -1 or false)
        v62 = Vector3.new(v66, 0, 0)
    else
        local v67 = v62.X
        local v68 = math.abs(v67)
        local v69 = v62.Z
        if v68 < math.abs(v69) then
            local v70 = v62.Z > 0 and 1 or (v62.Z < 0 and -1 or false)
            v62 = Vector3.new(0, 0, v70)
        end
    end
    local v71 = CFrame.new(v58, v58 + v62)
    if p56.Y > v58.Y + 1 then
        v71 = v71 * CFrame.Angles(1.5707963267948966, 0, 0)
    elseif p56.Y < v58.Y - 1 then
        v71 = v71 * CFrame.Angles(-1.5707963267948966, 0, 0)
    end
    p55.CFrame = v71 * CFrame.Angles(0, 1.5707963267948966, 0)
end
function v_u_2.wire(p72, p73)
    -- upvalues: (copy) v_u_4
    local v74 = v_u_4:getPrimaryPart(p72)
    local v75 = v74.Position
    local v76 = p73 - v74.Position
    local v77 = v76.X
    local v78 = v76.Z
    local v79 = Vector3.new(v77, 0, v78)
    local v80 = v79.X
    local v81 = math.abs(v80)
    local v82 = v79.Z
    if math.abs(v82) < v81 then
        local v83 = v79.X > 0 and 1 or (v79.X < 0 and -1 or false)
        v79 = Vector3.new(v83, 0, 0)
    else
        local v84 = v79.X
        local v85 = math.abs(v84)
        local v86 = v79.Z
        if v85 < math.abs(v86) then
            local v87 = v79.Z > 0 and 1 or (v79.Z < 0 and -1 or false)
            v79 = Vector3.new(0, 0, v87)
        end
    end
    p72:SetPrimaryPartCFrame((CFrame.new(v75, v75 + v79)))
end
v_u_2.chair = v_u_2.wire
v_u_2.door = v_u_2.wire
v_u_2.trapdoor = v_u_2.wire
v_u_2.delayer = v_u_2.wire
v_u_2.fire_extinguisher = v_u_2.wire
function v_u_2.fencing(p88, p89)
    -- upvalues: (copy) v_u_4, (copy) v_u_1
    local v90 = v_u_4:getPrimaryPart(p88)
    local v91 = v90.Position
    local v92 = p89 - v90.Position
    local v93 = v92.X
    local v94 = v92.Z
    local v95 = Vector3.new(v93, 0, v94)
    v_u_1:removeCharacterWelding(p88.Hitbox)
    v_u_1:removeCharacterWelding(p88.FencePart1)
    v_u_1:removeCharacterWelding(p88.FencePart2)
    local v96 = RaycastParams.new()
    v96.FilterDescendantsInstances = { p88 }
    local v97 = workspace:Raycast(v91, Vector3.new(0, -5, 0), v96)
    local v98
    if v97 and v97.Instance.Parent.Name == "Fencing" then
        v98 = v97.Instance.Parent
    else
        v98 = nil
    end
    local v99 = v95.X
    local v100 = math.abs(v99)
    local v101 = v95.Z
    if math.abs(v101) < v100 then
        local v102 = v95.X > 0 and 1 or (v95.X < 0 and -1 or false)
        v95 = Vector3.new(v102, 0, 0)
    else
        local v103 = v95.X
        local v104 = math.abs(v103)
        local v105 = v95.Z
        if v104 < math.abs(v105) then
            local v106 = v95.Z > 0 and 1 or (v95.Z < 0 and -1 or false)
            v95 = Vector3.new(0, 0, v106)
        end
    end
    if v98 then
        v95 = v98:GetPivot().LookVector
    end
    p88:SetPrimaryPartCFrame((CFrame.new(v91, v91 + v95)))
end
function v_u_2.conveyor(p107, p108, p109)
    local v110 = p107.Position
    local v111 = p108 - p107.Position
    local v112 = v111.X
    local v113 = v111.Z
    local v114 = Vector3.new(v112, 0, v113)
    local v115 = v114.X
    local v116 = math.abs(v115)
    local v117 = v114.Z
    if math.abs(v117) < v116 then
        local v118 = v114.X > 0 and 1 or (v114.X < 0 and -1 or false)
        v114 = Vector3.new(v118, 0, 0)
    else
        local v119 = v114.X
        local v120 = math.abs(v119)
        local v121 = v114.Z
        if v120 < math.abs(v121) then
            local v122 = v114.Z > 0 and 1 or (v114.Z < 0 and -1 or false)
            v114 = Vector3.new(0, 0, v122)
        end
    end
    local v123 = CFrame.new(v110, v110 + v114)
    local v124 = p109.X
    local v125 = math.abs(v124)
    local v126 = p109.Y
    if math.abs(v126) < v125 then
        v123 = CFrame.new(v110, v110 + p109)
        p107.CFrame = v123
        return
    else
        local v127 = p109.Z
        local v128 = math.abs(v127)
        local v129 = p109.Y
        if math.abs(v129) < v128 then
            v123 = CFrame.new(v110, v110 + p109)
            p107.CFrame = v123
        else
            p107.CFrame = v123
        end
    end
end
function v_u_2.boombox(p130, p131)
    -- upvalues: (copy) v_u_4
    local v132 = v_u_4:getPrimaryPart(p130)
    local v133 = v132.Position
    local v134 = p131 - v132.Position
    local v135 = v134.X
    local v136 = v134.Z
    local v137 = Vector3.new(v135, 0, v136)
    local v138 = v137.X
    local v139 = math.abs(v138)
    local v140 = v137.Z
    if math.abs(v140) < v139 then
        local v141 = v137.X > 0 and 1 or (v137.X < 0 and -1 or false)
        v137 = Vector3.new(v141, 0, 0)
    else
        local v142 = v137.X
        local v143 = math.abs(v142)
        local v144 = v137.Z
        if v143 < math.abs(v144) then
            local v145 = v137.Z > 0 and 1 or (v137.Z < 0 and -1 or false)
            v137 = Vector3.new(0, 0, v145)
        end
    end
    local v146 = CFrame.new(v133, v133 + v137)
    if p131.Y > v133.Y + 1 then
        v146 = v146 * CFrame.Angles(1.5707963267948966, 0, 0)
    elseif p131.Y < v133.Y - 1 then
        v146 = v146 * CFrame.Angles(-1.5707963267948966, 0, 0)
    end
    p130:SetPrimaryPartCFrame(v146 * CFrame.Angles(1.5707963267948966, 0, 0))
end
function v_u_2.button(p147, p148)
    -- upvalues: (copy) v_u_4
    local v149 = v_u_4:getPrimaryPart(p147)
    local v150 = v149.Position
    local v151 = p148 - v149.Position
    local v152 = v151.X
    local v153 = v151.Z
    local v154 = Vector3.new(v152, 0, v153)
    local v155 = v154.X
    local v156 = math.abs(v155)
    local v157 = v154.Z
    if math.abs(v157) < v156 then
        local v158 = v154.X > 0 and 1 or (v154.X < 0 and -1 or false)
        v154 = Vector3.new(v158, 0, 0)
    else
        local v159 = v154.X
        local v160 = math.abs(v159)
        local v161 = v154.Z
        if v160 < math.abs(v161) then
            local v162 = v154.Z > 0 and 1 or (v154.Z < 0 and -1 or false)
            v154 = Vector3.new(0, 0, v162)
        end
    end
    local v163 = CFrame.new(v150, v150 + v154)
    if p148.Y > v150.Y + 1 then
        v163 = v163 * CFrame.Angles(1.5707963267948966, 0, 0)
    elseif p148.Y < v150.Y - 1 then
        v163 = v163 * CFrame.Angles(-1.5707963267948966, 0, 0)
    end
    p147:SetPrimaryPartCFrame(v163 * CFrame.Angles(1.5707963267948966, 0, 0))
end
v_u_2.lever = v_u_2.button
v_u_2.spotlight = v_u_2.button
v_u_2.piston = v_u_2.button
v_u_2["spike trap"] = v_u_2.button
function v_u_2.wood_slab(p164, p165)
    local v166 = p164.Position
    local v167 = p165 - p164.Position
    local v168 = v167.X
    local v169 = v167.Z
    local v170 = Vector3.new(v168, 0, v169)
    local v171 = v170.X
    local v172 = math.abs(v171)
    local v173 = v170.Z
    if math.abs(v173) < v172 then
        local v174 = v170.X > 0 and 1 or (v170.X < 0 and -1 or false)
        v170 = Vector3.new(v174, 0, 0)
    else
        local v175 = v170.X
        local v176 = math.abs(v175)
        local v177 = v170.Z
        if v176 < math.abs(v177) then
            local v178 = v170.Z > 0 and 1 or (v170.Z < 0 and -1 or false)
            v170 = Vector3.new(0, 0, v178)
        end
    end
    local v179 = CFrame.new(v166, v166 + v170)
    if p165.Y > v166.Y + 1 then
        v179 = v179 * CFrame.Angles(3.141592653589793, 0, 0)
    elseif p165.Y < v166.Y - 1 then
        v179 = v179 * CFrame.Angles(0, 0, 0)
    end
    p164.CFrame = v179
end
function v_u_2.rocket(p180, p181)
    -- upvalues: (copy) v_u_4
    local v182 = v_u_4:getPrimaryPart(p180)
    local v183 = v182.Position
    local v184 = p181 - v182.Position
    local v185 = v184.X
    local v186 = v184.Z
    local v187 = Vector3.new(v185, 0, v186)
    local v188 = v187.X
    local v189 = math.abs(v188)
    local v190 = v187.Z
    if math.abs(v190) < v189 then
        local v191 = v187.X > 0 and 1 or (v187.X < 0 and -1 or false)
        v187 = Vector3.new(v191, 0, 0)
    else
        local v192 = v187.X
        local v193 = math.abs(v192)
        local v194 = v187.Z
        if v193 < math.abs(v194) then
            local v195 = v187.Z > 0 and 1 or (v187.Z < 0 and -1 or false)
            v187 = Vector3.new(0, 0, v195)
        end
    end
    local v196 = CFrame.new(v183, v183 + v187)
    if p181.Y > v183.Y + 1 then
        v196 = v196 * CFrame.Angles(1.5707963267948966, 0, 0)
    elseif p181.Y < v183.Y - 1 then
        v196 = v196 * CFrame.Angles(-1.5707963267948966, 0, 0)
    end
    p180.CFrame = v196 * CFrame.Angles(-1.5707963267948966, 0, 0)
end
function v_u_2.turret(p197, p198, p199)
    -- upvalues: (copy) v_u_4
    -- control flow flattened: this region could not be structured without a goto (unsupported in Luau), so it was lowered to the state-machine dispatch loop below to keep the output runnable.
    local v200, v201, v202, v203, v204, v205, v206, v207, v208, v209, v210, v211, v212, v213, v214, v215, v216, v217, v218, v219, v220, v221, v222, v223, v224, v225, v226, v227, v228, v229, v230, v231, v232
    local v233 = 19
    while true do
        if v233 == 1 then
            v219 = v222.Y > 0 and 1 or -1
            v220 = Vector3.new(0, v219, 0)
            v233 = 15
        elseif v233 == 2 then
            v225 = v220.X
            v226 = math.abs(v225)
            v227 = v220.Y
            if math.abs(v227) < v226 then
                v228 = v222.X > 0 and 1 or -1
                v220 = Vector3.new(v228, 0, 0)
                p197.CFrame = CFrame.new(v221, v221 + v220)
                return
            end
            v229 = v220.Z
            v230 = math.abs(v229)
            v213 = v220.X
            if v230 < math.abs(v213) then
                v233 = 5
            else
                v233 = 6
            end
        elseif v233 == 3 then
            v229 = v220.Z
            v230 = math.abs(v229)
            v213 = v220.X
            if v230 < math.abs(v213) then
                v233 = 5
            else
                v233 = 18
            end
        elseif v233 == 4 then
            v214 = v220.Y
            v215 = math.abs(v214)
            v216 = v220.Z
            if math.abs(v216) < v215 then
                v233 = 1
            else
                v233 = 16
            end
        elseif v233 == 5 then
            v217 = v220.Z
            v218 = math.abs(v217)
            v231 = v220.Y
            if math.abs(v231) < v218 then
                v232 = v222.Z > 0 and 1 or -1
                v220 = Vector3.new(0, 0, v232)
                p197.CFrame = CFrame.new(v221, v221 + v220)
                return
            end
            if v220.X == 0 then
                v233 = 9
            else
                v233 = 10
            end
        elseif v233 == 6 then
            if v220.X == 0 then
                v233 = 9
            else
                v233 = 11
            end
        elseif v233 == 7 then
            v214 = v220.Y
            v215 = math.abs(v214)
            v216 = v220.Z
            if math.abs(v216) < v215 then
                v233 = 20
            else
                v233 = 16
            end
        elseif v233 == 8 then
            v214 = v220.Y
            v215 = math.abs(v214)
            v216 = v220.Z
            if math.abs(v216) < v215 then
                v233 = 21
            else
                v233 = 16
            end
        elseif v233 == 9 then
            v204 = v220.Z
            v205 = math.abs(v204)
            v206 = v220.Y
            if v205 < math.abs(v206) then
                v207 = v222.Z > 0 and 1 or -1
                v220 = Vector3.new(0, 0, v207)
                p197.CFrame = CFrame.new(v221, v221 + v220)
                return
            end
            if v220.Z == 0 then
                v233 = 12
            else
                v233 = 13
            end
        elseif v233 == 10 then
            if v220.Z == 0 then
                v233 = 12
            else
                v233 = 4
            end
        elseif v233 == 11 then
            if v220.Z == 0 then
                v233 = 12
            else
                v233 = 8
            end
        elseif v233 == 12 then
            v209 = v220.X
            v210 = math.abs(v209)
            v211 = v220.Y
            if v210 < math.abs(v211) then
                v212 = v222.X > 0 and 1 or -1
                v220 = Vector3.new(v212, 0, 0)
                p197.CFrame = CFrame.new(v221, v221 + v220)
                return
            end
            v214 = v220.Y
            v215 = math.abs(v214)
            v216 = v220.Z
            if math.abs(v216) < v215 then
                v233 = 17
            else
                v233 = 16
            end
        elseif v233 == 13 then
            v214 = v220.Y
            v215 = math.abs(v214)
            v216 = v220.Z
            if math.abs(v216) < v215 then
                v233 = 22
            else
                v233 = 16
            end
        elseif v233 == 14 then
            if v220.Z == 0 then
                v233 = 12
            else
                v233 = 7
            end
        elseif v233 == 15 then
            p197.CFrame = CFrame.new(v221, v221 + v220)
            return
        elseif v233 == 16 then
            v200 = v220.Y
            v201 = math.abs(v200)
            v202 = v220.X
            if math.abs(v202) >= v201 then
                p197.CFrame = CFrame.new(v221, v221 + v220)
                return
            end
            v219 = v222.Y > 0 and 1 or -1
            v220 = Vector3.new(0, v219, 0)
            v233 = 15
        elseif v233 == 17 then
            v219 = v222.Y > 0 and 1 or -1
            v220 = Vector3.new(0, v219, 0)
            v233 = 15
        elseif v233 == 18 then
            if v220.X == 0 then
                v233 = 9
            else
                v233 = 14
            end
        elseif v233 == 19 then
            v203 = v_u_4:getPrimaryPart(p197)
            v221 = v203.Position
            v222 = p198 - v203.Position
            v220 = p199:Cross(v222)
            v223 = v220.X
            v224 = math.abs(v223)
            v208 = v220.Z
            if v224 < math.abs(v208) then
                v233 = 2
            else
                v233 = 3
            end
        elseif v233 == 20 then
            v219 = v222.Y > 0 and 1 or -1
            v220 = Vector3.new(0, v219, 0)
            v233 = 15
        elseif v233 == 21 then
            v219 = v222.Y > 0 and 1 or -1
            v220 = Vector3.new(0, v219, 0)
            v233 = 15
        else
            v219 = v222.Y > 0 and 1 or -1
            v220 = Vector3.new(0, v219, 0)
            v233 = 15
        end
    end
end
function v_u_2.fan(p234, p235)
    -- upvalues: (copy) v_u_4
    local v236 = v_u_4:getPrimaryPart(p234)
    local v237 = v236.Position
    local v238 = p235 - v236.Position
    local v239 = v238.X
    local v240 = v238.Z
    local v241 = Vector3.new(v239, 0, v240)
    local v242 = v241.X
    local v243 = math.abs(v242)
    local v244 = v241.Z
    if math.abs(v244) < v243 then
        local v245 = v241.X > 0 and 1 or (v241.X < 0 and -1 or false)
        v241 = Vector3.new(v245, 0, 0)
    else
        local v246 = v241.X
        local v247 = math.abs(v246)
        local v248 = v241.Z
        if v247 < math.abs(v248) then
            local v249 = v241.Z > 0 and 1 or (v241.Z < 0 and -1 or false)
            v241 = Vector3.new(0, 0, v249)
        end
    end
    local v250 = CFrame.new(v237, v237 + v241)
    if p235.Y > v237.Y + 1 then
        v250 = v250 * CFrame.Angles(1.5707963267948966, 0, 0)
    elseif p235.Y < v237.Y - 1 then
        v250 = v250 * CFrame.Angles(-1.5707963267948966, 0, 0)
    end
    p234.CFrame = v250 * CFrame.Angles(1.5707963267948966, 0, 0)
end
function v_u_2.wood_sign(p251, p252, p253, p254)
    -- upvalues: (copy) v_u_4
    local v255 = v_u_4:getPrimaryPart(p251)
    local v256 = v255.Position
    local v257 = p252 - v255.Position
    local v258 = v257.X
    local v259 = v257.Z
    local v260 = Vector3.new(v258, 0, v259)
    local v261 = v260.X
    local v262 = math.abs(v261)
    local v263 = v260.Z
    if math.abs(v263) < v262 then
        local v264 = v260.X > 0 and 1 or (v260.X < 0 and -1 or false)
        v260 = Vector3.new(v264, 0, 0)
    else
        local v265 = v260.X
        local v266 = math.abs(v265)
        local v267 = v260.Z
        if v266 < math.abs(v267) then
            local v268 = v260.Z > 0 and 1 or (v260.Z < 0 and -1 or false)
            v260 = Vector3.new(0, 0, v268)
        end
    end
    local v269 = CFrame.new(v256, v256 + v260)
    if p251:FindFirstChild("SignPart") then
        p251.SignPart.Transparency = 0
        p251.Hitbox.SignWeld.C0 = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)
        local v270 = p253.X
        local v271 = math.abs(v270)
        local v272 = p253.Y
        if math.abs(v272) < v271 then
            v269 = CFrame.new(v256, v256 + p253)
            p251.SignPart.Transparency = 1
            p251.SignFace.Anchored = false
            p251.Hitbox.SignWeld.C0 = CFrame.new(0, -1, 1.857, 1, 0, 0, 0, 1, 0, 0, 0, 1)
        else
            local v273 = p253.Z
            local v274 = math.abs(v273)
            local v275 = p253.Y
            if math.abs(v275) >= v274 then
                local v276 = v269.Position
                local v277 = p254.X
                local v278 = v276.Y
                local v279 = p254.Z
                local v280 = Vector3.new(v277, v278, v279)
                if (v280 - v276).Magnitude > 0.001 then
                    local v281 = v269:ToObjectSpace((CFrame.lookAt(v276, v280, Vector3.new(0, 1, 0))))
                    if game["Run Service"]:IsClient() then
                        p251.SignFace.Anchored = false
                        p251.SignPart.Anchored = false
                    end
                    p251.Hitbox.SignWeld.C0 = v281
                    p251.Hitbox.Weld.C0 = v281
                end
                p251:SetPrimaryPartCFrame(v269)
                return
            end
            v269 = CFrame.new(v256, v256 + p253)
            p251.SignPart.Transparency = 1
            p251.SignFace.Anchored = false
            p251.Hitbox.SignWeld.C0 = CFrame.new(0, -1, 1.857, 1, 0, 0, 0, 1, 0, 0, 0, 1)
        end
        p251:SetPrimaryPartCFrame(v269)
    else
        p251:SetPrimaryPartCFrame(v269)
    end
end
v_u_2.meter = v_u_2.wood_sign
function v_u_2.expedition_flag(p282, p283)
    -- upvalues: (copy) v_u_4
    local v284 = v_u_4:getPrimaryPart(p282)
    local v285 = v284.Position
    local v286 = p283 - v284.Position
    local v287 = v286.X
    local v288 = v286.Z
    local v289 = Vector3.new(v287, 0, v288)
    local v290 = v289.X
    local v291 = math.abs(v290)
    local v292 = v289.Z
    if math.abs(v292) < v291 then
        local v293 = v289.X > 0 and 1 or (v289.X < 0 and -1 or false)
        v289 = Vector3.new(v293, 0, 0)
    else
        local v294 = v289.X
        local v295 = math.abs(v294)
        local v296 = v289.Z
        if v295 < math.abs(v296) then
            local v297 = v289.Z > 0 and 1 or (v289.Z < 0 and -1 or false)
            v289 = Vector3.new(0, 0, v297)
        end
    end
    local v298 = CFrame.new(v285, v285 + v289)
    if p283.Y > v285.Y + 1 then
        v298 = v298 * CFrame.Angles(1.5707963267948966, 0, 0)
    elseif p283.Y < v285.Y - 1 then
        v298 = v298 * CFrame.Angles(-1.5707963267948966, 0, 0)
    end
    p282:SetPrimaryPartCFrame(v298 * CFrame.Angles(1.5707963267948966, 0, 0))
end
function v_u_2.laserpad(p299, p300)
    -- upvalues: (copy) v_u_4
    local v301 = v_u_4:getPrimaryPart(p299)
    local v302 = v301:GetPivot().Position
    local v303 = p300 - v301:GetPivot().Position
    local v304 = v303.X
    local v305 = v303.Z
    local v306 = Vector3.new(v304, 0, v305)
    local v307 = v306.X
    local v308 = math.abs(v307)
    local v309 = v306.Z
    if math.abs(v309) < v308 then
        local v310 = v306.X > 0 and 1 or (v306.X < 0 and -1 or false)
        v306 = Vector3.new(v310, 0, 0)
    else
        local v311 = v306.X
        local v312 = math.abs(v311)
        local v313 = v306.Z
        if v312 < math.abs(v313) then
            local v314 = v306.Z > 0 and 1 or (v306.Z < 0 and -1 or false)
            v306 = Vector3.new(0, 0, v314)
        end
    end
    local v315 = CFrame.new(v302, v302 + v306)
    if p300.Y > v302.Y + 1 then
        v315 = v315 * CFrame.Angles(1.5707963267948966, 0, 0)
    elseif p300.Y < v302.Y - 1 then
        v315 = v315 * CFrame.Angles(-1.5707963267948966, 0, 0)
    end
    p299:PivotTo(v315 * CFrame.Angles(1.5707963267948966, 0, 0))
end
function v_u_1.setBlockPositioning(_, ...) -- name: setBlockPositioning
    -- upvalues: (copy) v_u_2
    local v316, v317, v318, v319 = ...
    for v320, v321 in pairs(v_u_2) do
        if not v316.Name:lower():match(v320) then
            continue
        end
        v321(v316, v317, v318, v319)
    end
end
local v_u_322 = {}
function nearestHitboxes(p323) -- name: nearestHitboxes
    local v324 = {}
    if p323:IsA("Model") and p323:FindFirstChild("Hitbox") then
        for _, v325 in ipairs(p323.Hitbox:GetChildren()) do
            if not v325:IsA("Weld") or (v325.Part0 ~= p323.Hitbox or (not v325.Part1 or v325.Part1:IsDescendantOf(p323))) then
                continue
            end
            if v325.Part1.Parent:FindFirstChild("Hitbox") then
                local v326 = v325.Part1.Parent.Hitbox
                table.insert(v324, v326)
            else
                if not game.ServerStorage.Blocks:FindFirstChild(v325.Part1.Name) then
                    continue
                end
                local v327 = v325.Part1
                table.insert(v324, v327)
            end
        end
        return v324
    else
        if p323:IsA("BasePart") then
            for _, v328 in ipairs(p323:GetChildren()) do
                if not v328:IsA("Weld") or (v328.Part0 ~= p323 or not v328.Part1) then
                    continue
                end
                if v328.Part1.Parent:FindFirstChild("Hitbox") then
                    local v329 = v328.Part1.Parent.Hitbox
                    table.insert(v324, v329)
                else
                    if not game.ServerStorage.Blocks:FindFirstChild(v328.Part1.Name) then
                        continue
                    end
                    local v330 = v328.Part1
                    table.insert(v324, v330)
                end
            end
        end
        return v324
    end
end
function nearestHitboxesInBox(p331, p332) -- name: nearestHitboxesInBox
    -- upvalues: (copy) v_u_4
    local v333 = v_u_4:getPrimaryPart(p331)
    local v334 = workspace:GetPartBoundsInBox(v333.CFrame, p332 or Vector3.new(4.01, 4.01, 4.01))
    local v335 = {}
    for _, v336 in ipairs(v334) do
        local _ = (v336.Position - v333.Position).Magnitude < (p332 == nil and 4 or (p332.X or 4)) * 1.1
        if v336.Parent:FindFirstChild("Hitbox") then
            local v337 = v336.Parent.Hitbox
            table.insert(v335, v337)
        else
            if not game.ServerStorage.Blocks:FindFirstChild(v336.Name) then
                continue
            end
            table.insert(v335, v336)
        end
    end
    return v335
end
function v_u_322.alarm(p_u_338, _)
    p_u_338.On.Changed:Connect(function()
        -- upvalues: (copy) p_u_338
        p_u_338.Alarm.AlarmSound:Play()
        if p_u_338.On.Value == true then
            p_u_338.Emitter.Transparency = 0
            while p_u_338 and (p_u_338.Parent and (p_u_338:FindFirstChild("On") and p_u_338.On.Value)) do
                p_u_338.Alarm.SpotLight.Enabled = not p_u_338.Alarm.SpotLight.Enabled
                p_u_338.Alarm.SpotLight2.Enabled = not p_u_338.Alarm.SpotLight.Enabled
                task.wait(1)
            end
        elseif p_u_338.On.Value == false then
            p_u_338.Alarm.AlarmSound:Stop()
            p_u_338.Emitter.Transparency = 1
            p_u_338.Alarm.SpotLight.Enabled = false
            p_u_338.Alarm.SpotLight2.Enabled = false
        end
    end)
end
function v_u_322.fan(p_u_339, _)
    -- upvalues: (copy) v_u_5
    p_u_339.On.Changed:Connect(function()
        -- upvalues: (copy) p_u_339, (ref) v_u_5
        if p_u_339.On.Value == true then
            p_u_339.FanSound:Play()
            p_u_339.ParticleEmitter.Enabled = true
            local v340 = RaycastParams.new()
            v340.RespectCanCollide = true
            while p_u_339 and (p_u_339.Parent and (p_u_339:FindFirstChild("On") and p_u_339.On.Value)) do
                p_u_339.SurfaceGui.ImageLabel.Rotation = (p_u_339.SurfaceGui.ImageLabel.Rotation + 8) % 360
                local v341 = p_u_339.CFrame.UpVector
                local v342 = workspace:Blockcast(p_u_339.CFrame, Vector3.new(3, 3, 3), v341 * 4 * 5, v340)
                if v342 and v_u_5:partIsACharacter(v342.Instance, true) then
                    local v343 = v_u_5:getCharacterFromPart(v342.Instance, true)
                    if not v343:FindFirstChildWhichIsA("ForceField") and (v343:FindFirstChild("HumanoidRootPart") and v343.HumanoidRootPart.AssemblyMass < (1 / 0)) then
                        local v344 = v_u_5:makeStat("BodyVelocity", {
                            ["Velocity"] = v341 * 1000 + Vector3.new(0, 10, 0),
                            ["Parent"] = v343.HumanoidRootPart
                        })
                        game.Debris:AddItem(v344, 0.5)
                    end
                end
                task.wait(0.1)
            end
        elseif p_u_339.On.Value == false then
            p_u_339.FanSound:Stop()
            p_u_339.ParticleEmitter.Enabled = false
        end
    end)
end
function v_u_322.smile_magnet(p345, _)
    -- upvalues: (copy) v_u_5
    while p345.Parent and wait(1) do
        local v346 = (1 / 0)
        local v347 = nil
        for _, v348 in game.Teams.Smiling:GetPlayers() do
            if not v348.Character or (not v_u_5:playerHasHRP(v348) or v348:DistanceFromCharacter(p345.Position) >= v346) then
                continue
            end
            v346 = v348:DistanceFromCharacter(p345.Position)
            v347 = v348
        end
        if v347 then
            local v349 = p345:FindFirstChild("VectorForce")
            if not v349 then
                v349 = Instance.new("VectorForce")
                v349.RelativeTo = Enum.ActuatorRelativeTo.World
                v349.Attachment0 = p345.Attachment
                v349.Parent = p345
            end
            v349.Force = (v347.Character.PrimaryPart.Position - p345.Position).Unit * 4000
        else
            if not p345:FindFirstChild("VectorForce") then
                break
            end
            p345.VectorForce:Destroy()
        end
    end
end
function v_u_322.smile_sensor(p350, _)
    -- upvalues: (copy) v_u_1, (copy) v_u_5
    while p350.Parent and wait(1) do
        local v351 = (1 / 0)
        for _, v352 in game.Teams.Smiling:GetPlayers() do
            if not v352.Character or (v352:DistanceFromCharacter(p350.Position) >= v351 or (not v352.Character:FindFirstChild("Humanoid") or v352.Character.Humanoid.Health <= 0)) then
                continue
            end
            v351 = v352:DistanceFromCharacter(p350.Position)
        end
        if not p350:FindFirstChild("Sparkles") then
            break
        end
        if v351 < 30 then
            if p350:FindFirstChild("OffTag") then
                p350.OffTag:Destroy()
            end
            p350.Sparkles.Enabled = true
            v_u_1:updateNeighbors(p350, {
                ["Signal"] = true
            })
        else
            p350.Sparkles.Enabled = false
            v_u_1:updateNeighbors(p350, {
                ["Signal"] = false
            })
            if p350:FindFirstChild("OffTag") then
                break
            end
            v_u_5:makeStat("IntValue", {
                ["Name"] = "OffTag",
                ["Parent"] = nil,
                ["Parent"] = p350
            })
        end
    end
end
function v_u_322.stairs(p353, _)
    -- upvalues: (copy) v_u_4, (copy) v_u_1
    local v354 = nearestHitboxes(p353)
    local v355 = {}
    for _, v356 in ipairs(v354) do
        if not (v356.Parent.Name:lower():match("stairs") or v356.Name:lower():match("stairs")) then
            continue
        end
        local v357 = v356.Position.Y
        local v358 = math.abs(v357)
        local v359 = v_u_4:getMainObject(p353).Position.Y
        if v358 - math.abs(v359) >= 0.1 then
            continue
        end
        table.insert(v355, v356)
    end
    local v360 = v_u_4:getMainObject(p353)
    if #v355 == 2 and not p353.Name:lower():match("corner") then
        local v361 = v360.CFrame
        local v362 = v_u_4:getMainObject(v355[1])
        local v363 = v_u_4:getMainObject(v355[2])
        local v364 = (v362.Position - v361.Position).Unit
        local v365 = (v363.Position - v361.Position).Unit
        local v366 = v364:Dot(v365)
        if math.abs(v366) >= 0.8 then
            return nil
        end
        local v367 = game.ServerStorage.Blocks.Wood_CornerStairs:Clone()
        v367.Name = p353.Name
        v367.Parent = workspace.Particles
        if v364:Cross(Vector3.new(0, -1, 0)) == v365 then
            v361 = CFrame.new(v360.Position, v360.Position + v364)
        end
        if v365:Cross(Vector3.new(0, -1, 0)) == v364 then
            v361 = CFrame.new(v360.Position, v360.Position + v365)
        end
        p353:Destroy()
        v367.CFrame = v361
        v367:MakeJoints()
        v367:SetAttribute("Owner", p353:GetAttribute("Owner"))
        v367:SetAttribute("HP", p353:GetAttribute("HP"))
        v_u_1:implementBreakable(v367)
        v_u_4:breakCharacterWelds(v367)
        return v367
    end
end
function v_u_322.wire(p_u_368, _)
    -- upvalues: (copy) v_u_1, (copy) v_u_4
    v_u_1:removeCharacterWelding(p_u_368.Wire)
    local v369 = v_u_4:getPrimaryPart(p_u_368)
    local v370 = nearestHitboxes(p_u_368)
    local v371 = {}
    for _, v372 in ipairs(v370) do
        if not (v372.Parent.Name:lower():match("wire") or v372.Name:lower():match("wire")) then
            continue
        end
        local v373 = v372.Position.Y
        local v374 = math.abs(v373)
        local v375 = v_u_4:getPrimaryPart(p_u_368).Position.Y
        if v374 - math.abs(v375) >= 0.1 then
            continue
        end
        table.insert(v371, v372)
    end
    local v376 = v369.CFrame.LookVector
    for _, v377 in ipairs(v371) do
        local v378 = v376:Dot(v377.CFrame.LookVector)
        if math.abs(v378) > 0.9 then
            local v379 = p_u_368.Wire.Position.Y - v377.Position.Y
            if math.abs(v379) <= 0.2 then
                continue
            end
        end
        local v380 = v377.Position - v369.Position
        local v381 = v380.Unit
        local v382 = p_u_368.Wire:Clone()
        v382.CFrame = CFrame.new(p_u_368.Wire.Position + v381 * 2, p_u_368.Wire.Position + v381)
        local v383 = p_u_368.Wire.Size.X
        local v384 = p_u_368.Wire.Size.Y
        local v385 = v380.Magnitude - p_u_368.Wire.Size.Y
        v382.Size = Vector3.new(v383, v384, v385)
        v382:ClearAllChildren()
        v382.Name = "NewWire"
        v382.Parent = p_u_368
        local v386 = Instance.new("Weld")
        v386.Part0 = p_u_368.Wire
        v386.Part1 = v382
        v386.C0 = v386.Part0.CFrame:inverse() * v386.Part1.CFrame
        v386.Parent = v382
        v_u_1:removeCharacterWelding(v382)
    end
    if p_u_368:FindFirstChild("On") then
        local v_u_387 = false
        p_u_368.On.Changed:Connect(function(_)
            -- upvalues: (copy) p_u_368, (ref) v_u_387, (ref) v_u_1
            if p_u_368.On.Value == true then
                for _, v388 in ipairs(p_u_368:GetChildren()) do
                    if not (v388:IsA("BasePart") and v388.Name:lower():match("wire")) then
                        continue
                    end
                    v388.Color = Color3.new(1, 0, 0)
                end
            elseif p_u_368.On.Value == false then
                for _, v389 in ipairs(p_u_368:GetChildren()) do
                    if not (v389:IsA("BasePart") and v389.Name:lower():match("wire")) then
                        continue
                    end
                    v389.Color = Color3.fromRGB(91, 93, 105)
                end
            end
            if not v_u_387 then
                v_u_387 = true
                v_u_1:updateNeighbors(p_u_368, {
                    ["Signal"] = p_u_368.On.Value
                })
                v_u_387 = false
            end
        end)
    end
    for _, v390 in ipairs(workspace:GetPartBoundsInBox(p_u_368.Hitbox.CFrame, p_u_368.Hitbox.Size * 1.1)) do
        if not (v390:FindFirstChild("On") and v390.On.Value or v390.Parent and (v390.Parent:FindFirstChild("On") and v390.Parent.On.Value)) then
            continue
        end
        p_u_368.On.Value = true
        v_u_1:updateNeighbors(v390, {
            ["Signal"] = true
        })
    end
    if p_u_368:FindFirstChild("NewWire") then
        for _, v391 in ipairs(p_u_368.NewWire:GetTouchingParts()) do
            if not (v391:FindFirstChild("On") and v391.On.Value or v391.Parent and (v391.Parent:FindFirstChild("On") and v391.Parent.On.Value)) then
                continue
            end
            p_u_368.On.Value = true
            v_u_1:updateNeighbors(v391, {
                ["Signal"] = true
            })
        end
    end
    p_u_368.Wire.Touched:Connect(function(p392)
        -- upvalues: (copy) p_u_368, (ref) v_u_1
        if p_u_368.On.Value == true and p392:FindFirstChild("On") then
            v_u_1:updateNeighbors(p392, {
                ["Signal"] = true
            })
        end
    end)
    if p_u_368:FindFirstChild("NewWire") then
        p_u_368.NewWire.Touched:Connect(function(p393)
            -- upvalues: (copy) p_u_368, (ref) v_u_1
            if p_u_368.On.Value == true and p393:FindFirstChild("On") then
                v_u_1:updateNeighbors(p393, {
                    ["Signal"] = true
                })
            end
        end)
    end
    p_u_368.Destroying:Connect(function()
        -- upvalues: (copy) p_u_368, (ref) v_u_1
        if p_u_368.On.Value then
            v_u_1:updateNeighbors(p_u_368, {
                ["Signal"] = false
            })
        end
    end)
end
v_u_322["laser gate"] = function(p_u_394, _)
    -- upvalues: (copy) v_u_4, (copy) v_u_1
    v_u_4:getPrimaryPart(p_u_394)
    nearestHitboxes(p_u_394)
    p_u_394.Transparency = 1
    if p_u_394:FindFirstChild("On") then
        local v_u_395 = false
        p_u_394.On.Changed:Connect(function(_)
            -- upvalues: (copy) p_u_394, (ref) v_u_395, (ref) v_u_1
            p_u_394.button2:Play()
            if p_u_394.On.Value == true then
                p_u_394.Transparency = 0.7
            elseif p_u_394.On.Value == false then
                p_u_394.Transparency = 1
            end
            if not v_u_395 then
                v_u_395 = true
                v_u_1:updateNeighbors(p_u_394, {
                    ["Signal"] = p_u_394.On.Value
                })
                v_u_395 = false
            end
        end)
    end
    for _, v396 in ipairs(workspace:GetPartBoundsInBox(p_u_394.CFrame, p_u_394.Size * 1.1)) do
        if not (v396:FindFirstChild("On") and v396.On.Value or v396.Parent and (v396.Parent:FindFirstChild("On") and v396.Parent.On.Value)) then
            continue
        end
        p_u_394.On.Value = true
        v_u_1:updateNeighbors(v396, {
            ["Signal"] = true
        })
    end
    p_u_394.Touched:Connect(function(p397)
        -- upvalues: (copy) p_u_394, (ref) v_u_1
        if p_u_394.On.Value == true and p397:FindFirstChild("On") then
            v_u_1:updateNeighbors(p397, {
                ["Signal"] = true
            })
        end
    end)
    p_u_394.Destroying:Connect(function()
        -- upvalues: (copy) p_u_394, (ref) v_u_1
        if p_u_394.On.Value then
            v_u_1:updateNeighbors(p_u_394, {
                ["Signal"] = false
            })
        end
    end)
end
function v_u_322.button(p_u_398)
    -- upvalues: (copy) v_u_4, (copy) v_u_1
    local v399 = os.time()
    repeat
        wait()
    until p_u_398:FindFirstChild("Button") or os.time() - v399 > 30
    if p_u_398:FindFirstChild("Button") then
        local v_u_400 = false
        local v_u_401 = false
        local v_u_402 = p_u_398:GetAttribute("Owner")
        p_u_398.Button.Touched:Connect(function(p403)
            -- upvalues: (ref) v_u_400, (copy) v_u_402, (ref) v_u_4, (copy) p_u_398, (ref) v_u_401, (ref) v_u_1
            local v404 = game.Players:GetPlayerFromCharacter(p403.Parent)
            if p403.Parent:FindFirstChild("Humanoid") and not v_u_400 then
                if not v404 or v404 and v_u_402 == v404.Name or v404 and v_u_4:hasSharePermission("ShareElectricityPerms", v404.Name, v_u_402) then
                    v_u_400 = true
                    p_u_398.Button.Mesh.Offset = Vector3.new(0, -0.3, 0)
                    p_u_398.Button.Color = Color3.new(1, 0, 0)
                    v_u_401 = true
                    v_u_1:updateNeighbors(p_u_398, {
                        ["Signal"] = v_u_401
                    })
                    local v405 = OverlapParams.new()
                    v405.FilterType = Enum.RaycastFilterType.Include
                    v405.FilterDescendantsInstances = { p_u_398 }
                    repeat
                        task.wait(0.2)
                    until not p_u_398.Parent or #workspace:GetPartsInPart(p403, v405) == 0
                    if p_u_398.Parent then
                        p_u_398.Button.Mesh.Offset = Vector3.new(0, 0, 0)
                        v_u_401 = false
                        v_u_1:updateNeighbors(p_u_398, {
                            ["Signal"] = v_u_401
                        })
                        p_u_398.Button.Color = Color3.new(0, 1, 0)
                    end
                    v_u_400 = false
                    return
                end
                if v404 then
                    game.ReplicatedStorage.RemoteEvent.MessageEvent:FireClient(v404, "Must have " .. v_u_402 .. "\'s permission")
                end
            end
        end)
        p_u_398.Destroying:Connect(function()
            -- upvalues: (ref) v_u_401, (ref) v_u_1, (copy) p_u_398
            if v_u_401 then
                v_u_1:updateNeighbors(p_u_398, {
                    ["Signal"] = false
                })
            end
        end)
    end
end
function v_u_322.battery(p_u_406)
    -- upvalues: (copy) v_u_1, (copy) v_u_4
    v_u_1:updateNeighbors(p_u_406, {
        ["Signal"] = true
    })
    v_u_4:getPrimaryPart(p_u_406).Touched:Connect(function(p407)
        -- upvalues: (ref) v_u_1
        if p407.Parent and p407.Parent:FindFirstChild("On") then
            v_u_1:updateNeighbors(p407.Parent, {
                ["Signal"] = true
            })
        elseif p407:FindFirstChild("On") then
            v_u_1:updateNeighbors(p407, {
                ["Signal"] = true
            })
        end
    end)
    p_u_406:WaitForChild("On").Changed:Connect(function(p408)
        -- upvalues: (copy) p_u_406, (ref) v_u_1
        if not p408 then
            task.wait()
            if p_u_406:FindFirstChild("On") then
                p_u_406.On.Value = true
            end
            v_u_1:updateNeighbors(p_u_406, {
                ["Signal"] = true
            })
        end
    end)
    p_u_406.Destroying:Connect(function()
        -- upvalues: (ref) v_u_1, (copy) p_u_406
        v_u_1:updateNeighbors(p_u_406, {
            ["Signal"] = false
        })
    end)
end
local v_u_409 = 0
function v_u_322.delayer(p_u_410)
    -- upvalues: (copy) v_u_4, (ref) v_u_409, (copy) v_u_1
    local v_u_411 = 1
    local v_u_412 = {
        { -1.5, 0 },
        { -1, 0.1 },
        { -0.3, 0.2 },
        { 0.4, 0.4 },
        { 1.1, 0.8 },
        { 1.7, 1.6 }
    }
    local v_u_413 = #v_u_412
    p_u_410.ClickDetector.MouseClick:Connect(function(p414)
        -- upvalues: (copy) p_u_410, (ref) v_u_4, (ref) v_u_411, (copy) v_u_413, (copy) v_u_412
        local v415 = p_u_410:GetAttribute("Owner")
        if v_u_4:hasSharePermission("ShareElectricityPerms", p414.Name, v415) or p414.Name == v415 then
            v_u_411 = v_u_411 + 1
            if v_u_413 < v_u_411 then
                v_u_411 = 1
            end
            p_u_410.Body.Lever.C0 = CFrame.new(0, 0.5, v_u_412[v_u_411][1]) * CFrame.Angles(0, 3.141592653589793, 0)
            p_u_410.Delay.Value = v_u_412[v_u_411][2]
        else
            game.ReplicatedStorage.RemoteEvent.MessageEvent:FireClient(p414, "Must have " .. tostring(v415) .. "\'s permission")
        end
    end)
    local v_u_416 = false
    local v_u_417 = false
    local v_u_418 = tick()
    local v_u_419 = false
    p_u_410.On.Changed:Connect(function()
        -- upvalues: (ref) v_u_419, (copy) p_u_410, (ref) v_u_416, (ref) v_u_409, (ref) v_u_418, (ref) v_u_1, (ref) v_u_417
        if not v_u_419 then
            if p_u_410.On.Value == true then
                if p_u_410.Delay.Value > 0 and not v_u_416 then
                    v_u_416 = true
                    v_u_409 = v_u_409 + 1
                    local v420 = tick()
                    repeat
                        task.wait()
                    until not p_u_410.Parent or (tick() - v420 >= p_u_410.Delay.Value or not p_u_410.On.Value)
                    v_u_416 = false
                    v_u_409 = v_u_409 - 1
                end
                if tick() - v_u_418 < 0.03333333333333333 then
                    v_u_419 = true
                    task.wait(10)
                    v_u_419 = false
                    return
                end
                if p_u_410.Parent then
                    v_u_418 = tick()
                    p_u_410.Lever.Material = "Neon"
                    v_u_1:updateNeighbors(p_u_410, {
                        ["Signal"] = false,
                        ["Directions"] = nil,
                        ["Directions"] = { "Back" }
                    })
                    v_u_1:updateNeighbors(p_u_410, {
                        ["Signal"] = true,
                        ["Directions"] = nil,
                        ["Directions"] = { "Front" }
                    })
                    return
                end
            elseif p_u_410.On.Value == false and not v_u_417 then
                v_u_417 = true
                if p_u_410.Delay.Value > 0 then
                    task.wait(p_u_410.Delay.Value)
                end
                v_u_417 = false
                p_u_410.Lever.Material = "Plastic"
                v_u_1:updateNeighbors(p_u_410, {
                    ["Signal"] = false,
                    ["Directions"] = nil,
                    ["Directions"] = { "Back", "Front" }
                })
            end
        end
    end)
end
function v_u_322.lever(_) end
function v_u_322.expedition_flag(p_u_421)
    -- upvalues: (copy) v_u_5
    game.ReplicatedStorage.RemoteEvent.MessageEvent:FireAllClients("The flag rustles in the wind. You feel hope.")
    p_u_421.Pole.Wind:Play()
    local v422 = p_u_421.Flag.Right.TextLabel
    local v423 = game.ReplicatedStorage.Configuration.ExpeditionNumber.Value
    v422.Text = "Expedition " .. tostring(v423)
    local v424 = p_u_421.Flag.Left.TextLabel
    local v425 = game.ReplicatedStorage.Configuration.ExpeditionNumber.Value
    v424.Text = "Expedition " .. tostring(v425)
    task.spawn(function()
        -- upvalues: (copy) p_u_421, (ref) v_u_5
        while p_u_421.Parent do
            for _, v426 in game.Teams.Human:GetPlayers() do
                if not v_u_5:playerHasHRP(v426) or (not v_u_5:playerHasCharacterStats(v426) or v426:DistanceFromCharacter(p_u_421:GetPivot().Position) >= 20) then
                    continue
                end
                local v427 = v426.Character
                local _ = v427.Humanoid
                if v427.Stats.Ragdoll.Value ~= true then
                    continue
                end
                v427.Stats.Ragdoll.Value = false
            end
            task.wait(0.2)
        end
    end)
end
function v_u_322.door(p_u_428)
    -- upvalues: (copy) v_u_1
    local v429 = os.time()
    repeat
        wait()
    until p_u_428:FindFirstChild("Door") or os.time() - v429 > 30
    if p_u_428:FindFirstChild("Door") then
        v_u_1:removeCharacterWelding(p_u_428.Door)
        v_u_1:removeCharacterWelding(p_u_428.Hitbox)
        local v_u_430 = false
        local v_u_431 = true
        p_u_428:GetAttribute("Owner")
        local v_u_432 = p_u_428.Hitbox.DoorWeld:Clone()
        Instance.new("ClickDetector", p_u_428).MouseClick:Connect(function(_)
            -- upvalues: (ref) v_u_430, (copy) p_u_428, (copy) v_u_432, (ref) v_u_431
            if not v_u_430 then
                for _, v433 in ipairs(p_u_428.Door:GetChildren()) do
                    if not v433:IsA("Weld") then
                        continue
                    end
                    v433:Destroy()
                end
                p_u_428.Door:BreakJoints()
                for _, v434 in ipairs(p_u_428.Hitbox:GetChildren()) do
                    if not v434:IsA("Weld") or v434.Part0 ~= p_u_428.Door and v434.Part1 ~= p_u_428.Door then
                        continue
                    end
                    v434:Destroy()
                end
                v_u_432:Clone().Parent = p_u_428.Hitbox
                v_u_430 = true
                p_u_428.Door.DoorFX:Play()
                if v_u_431 then
                    v_u_431 = false
                    p_u_428.Hitbox.DoorWeld.C0 = CFrame.new(0, 0, 0) * CFrame.Angles(0, 1.5707963267948966, 0)
                elseif v_u_431 == false then
                    v_u_431 = true
                    p_u_428.Hitbox.DoorWeld.C0 = CFrame.new(0, 0, 0)
                end
                wait(0.1)
                v_u_430 = false
            end
        end)
    end
end
function v_u_322.trapdoor(p_u_435)
    -- upvalues: (copy) v_u_1
    local v436 = os.time()
    repeat
        wait()
    until p_u_435:FindFirstChild("Door") or os.time() - v436 > 30
    v_u_1:removeCharacterWelding(p_u_435.Door)
    if p_u_435:FindFirstChild("Door") then
        local v_u_437 = false
        local v_u_438 = true
        p_u_435:GetAttribute("Owner")
        local v_u_439 = p_u_435.Hitbox.DoorWeld:Clone()
        Instance.new("ClickDetector", p_u_435).MouseClick:Connect(function(p440)
            -- upvalues: (ref) v_u_437, (copy) p_u_435, (copy) v_u_439, (ref) v_u_438
            if p440.Team == game.Teams.Human and not v_u_437 then
                for _, v441 in ipairs(p_u_435.Door:GetChildren()) do
                    if not v441:IsA("Weld") then
                        continue
                    end
                    v441:Destroy()
                end
                p_u_435.Door:BreakJoints()
                for _, v442 in ipairs(p_u_435.Hitbox:GetChildren()) do
                    if not v442:IsA("Weld") or v442.Part0 ~= p_u_435.Door and v442.Part1 ~= p_u_435.Door then
                        continue
                    end
                    v442:Destroy()
                end
                v_u_439:Clone().Parent = p_u_435.Hitbox
                v_u_437 = true
                p_u_435.Door.DoorFX:Play()
                if v_u_438 then
                    v_u_438 = false
                    p_u_435.Hitbox.DoorWeld.C0 = CFrame.new(0, 0, 3.5) * CFrame.Angles(1.5707963267948966, 0, 0)
                elseif v_u_438 == false then
                    v_u_438 = true
                    p_u_435.Hitbox.DoorWeld.C0 = CFrame.new(0, 0, 0)
                end
                wait(0.1)
                v_u_437 = false
            end
        end)
    end
end
function v_u_322.chair(p443, _)
    local v444 = p443:WaitForChild("Seat", 2)
    if v444 and v444:IsA("Seat") then
        v444.Disabled = false
    end
end
function v_u_322.light(p_u_445)
    p_u_445.On.Changed:Connect(function()
        -- upvalues: (copy) p_u_445
        p_u_445.LightSound:Play()
        if p_u_445.On.Value == true then
            p_u_445.PointLight.Enabled = true
            p_u_445.Material = "Neon"
        elseif p_u_445.On.Value == false then
            p_u_445.PointLight.Enabled = false
            p_u_445.Material = "Marble"
        end
    end)
end
v_u_322["spike trap"] = function(p_u_446)
    -- upvalues: (copy) v_u_1
    local v447 = os.time()
    repeat
        wait()
    until p_u_446:FindFirstChild("Spearhead") or os.time() - v447 > 30
    if p_u_446:FindFirstChild("Spearhead") then
        p_u_446.On.Changed:Connect(function()
            -- upvalues: (copy) p_u_446
            p_u_446.PrimaryPart.SpikeSound:Play()
            if p_u_446.On.Value == true then
                game.TweenService:Create(p_u_446.PrimaryPart.SpikeWeld, TweenInfo.new(0.2), {
                    ["C1"] = CFrame.new(9, 0, 0)
                }):Play()
            elseif p_u_446.On.Value == false then
                game.TweenService:Create(p_u_446.PrimaryPart.SpikeWeld, TweenInfo.new(0.2), {
                    ["C1"] = CFrame.new(0, 0, 0)
                }):Play()
            end
        end)
        p_u_446.Destroying:Connect(function()
            -- upvalues: (copy) p_u_446, (ref) v_u_1
            if p_u_446.On.Value then
                v_u_1:updateNeighbors(p_u_446, {
                    ["Signal"] = false
                })
            end
        end)
    end
end
local v_u_448 = {
    Color3.new(1, 1, 1),
    Color3.new(1, 0, 0),
    Color3.new(0, 1, 0),
    Color3.new(0, 0, 1),
    Color3.new(1, 1, 0),
    Color3.new(0, 1, 1),
    Color3.new(1, 0, 1),
    Color3.new(0.666667, 0, 1)
}
function v_u_322.spotlight(p_u_449)
    -- upvalues: (copy) v_u_4, (copy) v_u_448
    p_u_449.On.Changed:Connect(function()
        -- upvalues: (copy) p_u_449
        p_u_449.Light.LightSound:Play()
        if p_u_449.On.Value == true then
            p_u_449.Light.SpotLight.Enabled = true
            p_u_449.Light.Material = "Neon"
        elseif p_u_449.On.Value == false then
            p_u_449.Light.SpotLight.Enabled = false
            p_u_449.Light.Material = "SmoothPlastic"
        end
    end)
    p_u_449.ClickDetector.MouseClick:Connect(function(p450)
        -- upvalues: (copy) p_u_449, (ref) v_u_4, (ref) v_u_448
        local v451 = p_u_449:GetAttribute("Owner")
        if v_u_4:hasSharePermission("ShareElectricityPerms", p450.Name, v451) or p450.Name == v451 then
            for v452, v453 in v_u_448 do
                if v453 ~= p_u_449.Light.SpotLight.Color then
                    continue
                end
                local v454 = v452 + 1
                local v455 = v_u_448[v452 + 1] == nil and 1 or v454
                p_u_449.Light.SpotLight.Color = v_u_448[v455]
                p_u_449.Light.Color = p_u_449.Light.SpotLight.Color
                return
            end
        elseif p450 then
            game.ReplicatedStorage.RemoteEvent.MessageEvent:FireClient(p450, "Must have " .. tostring(v451) .. "\'s permission")
        end
    end)
end
function v_u_322.fencing(p_u_456)
    -- upvalues: (copy) v_u_5
    p_u_456.On.Changed:Connect(function()
        -- upvalues: (copy) p_u_456
        if p_u_456.On.Value == true then
            p_u_456.FencePart1.Sparks.Enabled = true
            p_u_456.FencePart2.Sparks.Enabled = true
        elseif p_u_456.On.Value == false then
            p_u_456.FencePart1.Sparks.Enabled = false
            p_u_456.FencePart2.Sparks.Enabled = false
        end
    end)
    local v_u_457 = false
    local function v_u_462(p458) -- name: onTouch
        -- upvalues: (ref) v_u_457, (copy) p_u_456, (ref) v_u_5
        if not v_u_457 then
            v_u_457 = true
            local v459 = p_u_456.On.Value and (v_u_5:partIsACharacter(p458) and game.Players:GetPlayerFromCharacter(p458.Parent))
            if v459 then
                p_u_456.Hitbox.Sound:Play()
                p_u_456.Hitbox.Sound.PlaybackSpeed = 10 + math.random(-20, 20) * 0.01
                if v459.Team == game.Teams.Smiling then
                    local v460 = v459.Character
                    if v_u_5:playerHasHRP(v459) and not (v460:FindFirstChildWhichIsA("ForceField") or v460:FindFirstChild("GetTasedBro")) then
                        p458.Parent.Humanoid:TakeDamage(15)
                        p458.Parent.Humanoid:UnequipTools()
                        local v461 = game.ServerStorage.Tools.SmilerTools.Taser.TaserScript.GetTasedBro:Clone()
                        v461.Parent = p458.Parent
                        v461.Disabled = false
                    end
                elseif v459.Team == game.Teams.Human then
                    p458.Parent.Humanoid:TakeDamage(2)
                end
            end
            task.wait(1.5)
            v_u_457 = false
        end
    end
    p_u_456.FencePart1.Touched:Connect(function(p463)
        -- upvalues: (copy) v_u_462
        v_u_462(p463)
    end)
    p_u_456.FencePart2.Touched:Connect(function(p464)
        -- upvalues: (copy) v_u_462
        v_u_462(p464)
    end)
end
function v_u_322.rocket(p_u_465)
    p_u_465.On.Changed:Connect(function()
        -- upvalues: (copy) p_u_465
        if p_u_465.On.Value == true then
            p_u_465["Rocket Loop"]:Play()
            p_u_465.BodyThrust.Force = Vector3.new(0, 200000, 0)
            p_u_465.PointLight.Enabled = true
            p_u_465.ParticleEmitter.Enabled = true
            p_u_465.Hole.Color3 = Color3.new(1, 1, 1)
        elseif p_u_465.On.Value == false then
            p_u_465["Rocket Loop"]:Stop()
            p_u_465.BodyThrust.Force = Vector3.new(0, 0, 0)
            p_u_465.PointLight.Enabled = false
            p_u_465.ParticleEmitter.Enabled = false
            p_u_465.Hole.Color3 = Color3.new(0, 0, 0)
        end
    end)
    task.spawn(function()
        -- upvalues: (copy) p_u_465
        repeat
            wait(1)
        until p_u_465 == nil or p_u_465 and p_u_465.Parent == nil or p_u_465 and (p_u_465.Parent and p_u_465.Position.Y > 10000)
        if p_u_465 then
            p_u_465:Destroy()
        end
    end)
end
function v_u_322.metal_truss(p466)
    -- upvalues: (copy) v_u_1
    for _, v467 in p466:GetChildren() do
        v_u_1:removeCharacterWelding(v467)
    end
end
function v_u_322.meter(p468)
    -- upvalues: (copy) v_u_1
    v_u_1:removeCharacterWelding(p468.Hitbox)
    v_u_1:removeCharacterWelding(p468.BrickPart)
    v_u_1:removeCharacterWelding(p468.MeterPart)
end
v_u_322["glue piston"] = function(p_u_469)
    -- upvalues: (copy) v_u_5, (copy) v_u_1
    p_u_469.Base.PadWeld:Destroy()
    p_u_469.Base.PrismaticConstraint.Enabled = true
    p_u_469.Base.PrismaticConstraint.ActuatorType = Enum.ActuatorType.None
    local v_u_470 = v_u_5:makeStat("Weld", {
        ["Part0"] = nil,
        ["Part1"] = nil,
        ["Name"] = "SaveWeld",
        ["C0"] = nil,
        ["C1"] = nil,
        ["Part0"] = p_u_469.Hitbox,
        ["Part1"] = p_u_469.Base,
        ["C0"] = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
        ["C1"] = CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)
    })
    local v_u_471 = v_u_5:makeStat("Weld", {
        ["Part0"] = nil,
        ["Part1"] = nil,
        ["Name"] = "RodWeld",
        ["C0"] = nil,
        ["C1"] = nil,
        ["Part0"] = p_u_469.Pad,
        ["Part1"] = p_u_469.Rod,
        ["C0"] = CFrame.new(0, -2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
        ["C1"] = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)
    })
    v_u_1:removeCharacterWelding(p_u_469.Base)
    v_u_1:removeCharacterWelding(p_u_469.Pad)
    v_u_1:removeCharacterWelding(p_u_469.Rod)
    task.delay(1, function()
        -- upvalues: (copy) p_u_469
        if p_u_469.Parent then
            for _, v472 in p_u_469.Hitbox:GetJoints() do
                if not v472:IsA("Weld") or (v472.Name ~= "Weld" or (not v472.Part1.Parent or (v472.Part0.CFrame:inverse() * v472.Part1.CFrame).Position.Y <= 3)) then
                    continue
                end
                v472:Destroy()
            end
            for _, v473 in p_u_469.Hitbox:GetChildren() do
                if not v473:IsA("Weld") or (v473.Name ~= "Weld" or (not v473.Part1.Parent or (v473.Part0.CFrame:inverse() * v473.Part1.CFrame).Position.Y <= 3)) then
                    continue
                end
                v473:Destroy()
            end
        end
    end)
    p_u_469.Hitbox.ChildAdded:Connect(function(p474)
        if p474:IsA("Weld") and (p474.Name == "Weld" and (p474.Part1.Parent and (p474.Part0.CFrame:inverse() * p474.Part1.CFrame).Position.Y > 3)) then
            p474:Destroy()
        end
    end)
    p_u_469.On.Changed:Connect(function()
        -- upvalues: (copy) p_u_469, (copy) v_u_470, (copy) v_u_471
        if p_u_469.On.Value == true then
            p_u_469.Hitbox:BreakJoints()
            p_u_469.Rod:BreakJoints()
            for _, v475 in ipairs(p_u_469.Base:GetChildren()) do
                if (not v475:IsA("Weld") or v475.Part1 ~= p_u_469.Pad) and ((not v475:IsA("Weld") or v475.Part1.Name ~= "Handle") and not (v475:IsA("Weld") and (v475.Part1.Parent and v475.Part1.Parent:FindFirstChild("Humanoid")))) then
                    continue
                end
                v475:Destroy()
            end
            for _, v476 in ipairs(p_u_469.Base:GetChildren()) do
                if not (v476:IsA("Weld") and v476.Part1:IsDescendantOf(p_u_469)) and ((not v476:IsA("Weld") or v476.Part1.Name ~= "Handle") and not (v476:IsA("Weld") and (v476.Part1.Parent and v476.Part1.Parent:FindFirstChild("Humanoid")))) then
                    continue
                end
                v476:Destroy()
            end
            v_u_470.Parent = p_u_469.Hitbox
            v_u_471.Parent = p_u_469.Pad
            p_u_469.Base.PrismaticConstraint.ActuatorType = Enum.ActuatorType.Servo
            p_u_469.Base.PrismaticConstraint.TargetPosition = 4
            p_u_469.Rod.Transparency = 0
        elseif p_u_469.On.Value == false then
            p_u_469.Base.PrismaticConstraint.ActuatorType = Enum.ActuatorType.Servo
            p_u_469.Base.PrismaticConstraint.TargetPosition = 0
            p_u_469.Rod.Transparency = 1
        end
    end)
    p_u_469.Destroying:Connect(function()
        -- upvalues: (copy) v_u_471, (copy) v_u_470
        if v_u_471 then
            v_u_471:Destroy()
        end
        if v_u_470 then
            v_u_470:Destroy()
        end
    end)
end
function v_u_322.piston(p_u_477)
    -- upvalues: (copy) v_u_5, (copy) v_u_1
    p_u_477.Base.PadWeld:Destroy()
    p_u_477.Base.PrismaticConstraint.Enabled = true
    local v_u_478 = v_u_5:makeStat("Weld", {
        ["Part0"] = nil,
        ["Part1"] = nil,
        ["Name"] = "SaveWeld",
        ["C0"] = nil,
        ["C1"] = nil,
        ["Part0"] = p_u_477.Hitbox,
        ["Part1"] = p_u_477.Base,
        ["C0"] = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
        ["C1"] = CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)
    })
    local v_u_479 = v_u_5:makeStat("Weld", {
        ["Part0"] = nil,
        ["Part1"] = nil,
        ["Name"] = "RodWeld",
        ["C0"] = nil,
        ["C1"] = nil,
        ["Part0"] = p_u_477.Pad,
        ["Part1"] = p_u_477.Rod,
        ["C0"] = CFrame.new(0, -2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
        ["C1"] = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)
    })
    v_u_1:removeCharacterWelding(p_u_477.Base)
    v_u_1:removeCharacterWelding(p_u_477.Rod)
    v_u_1:removeCharacterWelding(p_u_477.Hitbox)
    if p_u_477.Name:lower():match("glue") then
        v_u_1:removeCharacterWelding(p_u_477.Pad)
    end
    p_u_477.On.Changed:Connect(function()
        -- upvalues: (copy) p_u_477, (copy) v_u_478, (copy) v_u_479
        if p_u_477:FindFirstChild("Hitbox") and (p_u_477:FindFirstChild("Rod") and (p_u_477:FindFirstChild("Pad") and p_u_477:FindFirstChild("Base"))) then
            if p_u_477.On.Value == true then
                p_u_477.Hitbox:BreakJoints()
                p_u_477.Rod:BreakJoints()
                if not p_u_477.Name:lower():match("glue") then
                    p_u_477.Pad:BreakJoints()
                end
                for _, v480 in ipairs(p_u_477.Base:GetChildren()) do
                    if (not v480:IsA("Weld") or v480.Part1 ~= p_u_477.Pad) and ((not v480:IsA("Weld") or v480.Part1.Name ~= "Handle") and not (v480:IsA("Weld") and v480.Part1.Parent:FindFirstChild("Humanoid"))) then
                        continue
                    end
                    v480:Destroy()
                end
                for _, v481 in ipairs(p_u_477.Base:GetChildren()) do
                    if not (v481:IsA("Weld") and v481.Part1:IsDescendantOf(p_u_477)) and ((not v481:IsA("Weld") or v481.Part1.Name ~= "Handle") and not (v481:IsA("Weld") and v481.Part1.Parent:FindFirstChild("Humanoid"))) then
                        continue
                    end
                    v481:Destroy()
                end
                v_u_478.Parent = p_u_477.Hitbox
                v_u_479.Parent = p_u_477.Pad
                p_u_477.Base.PrismaticConstraint.TargetPosition = 4
                p_u_477.Rod.Transparency = 0
                return
            end
            if p_u_477.On.Value == false then
                p_u_477.Base.PrismaticConstraint.TargetPosition = 0
                p_u_477.Rod.Transparency = 1
            end
        end
    end)
    p_u_477.Destroying:Connect(function()
        -- upvalues: (copy) v_u_478, (copy) v_u_479
        if v_u_478 then
            v_u_478:Destroy()
        end
        if v_u_479 then
            v_u_479:Destroy()
        end
    end)
end
function v_u_322.tnt(p_u_482, _)
    -- upvalues: (copy) v_u_3
    local v_u_483 = nil
    v_u_483 = p_u_482.On.Changed:Connect(function()
        -- upvalues: (copy) p_u_482, (ref) v_u_483, (ref) v_u_3
        if p_u_482.On.Value == true then
            v_u_483:Disconnect()
            p_u_482:BreakJoints()
            if p_u_482:FindFirstChild("DelayTag") then
                for _, v484 in ipairs(p_u_482:GetChildren()) do
                    if not v484:IsA("Decal") then
                        continue
                    end
                    v484:Destroy()
                end
                p_u_482.Material = "Neon"
                p_u_482.Color = Color3.new(1, 1, 1)
                p_u_482.Transparency = 0
                wait(p_u_482.DelayTag.Value)
            else
                p_u_482.Fuse:Play()
                p_u_482.Material = "Neon"
                p_u_482.Color = Color3.new(1, 1, 1)
                for _, v485 in ipairs(p_u_482:GetChildren()) do
                    if not v485:IsA("Decal") then
                        continue
                    end
                    v485.Transparency = 0.5
                end
                wait(2)
                for _, v486 in ipairs(p_u_482:GetChildren()) do
                    if not v486:IsA("Decal") then
                        continue
                    end
                    v486.Transparency = 0.8
                end
                wait(2)
                for _, v487 in ipairs(p_u_482:GetChildren()) do
                    if not v487:IsA("Decal") then
                        continue
                    end
                    v487.Transparency = 1
                end
            end
            p_u_482.Fuse:Stop()
            if p_u_482 then
                local v488 = p_u_482:GetAttribute("Owner")
                v_u_3:blockExplosion(p_u_482, 200, 25, true, {
                    ["Enabled"] = false,
                    ["Team"] = nil,
                    ["Player"] = nil,
                    ["Team"] = game.Teams.Human,
                    ["Player"] = game.Players:FindFirstChild(v488)
                }, 0, {
                    ["DealDamage"] = true
                })
                p_u_482.Explosion.PlaybackSpeed = 1 + math.random(-25, 25) * 0.01
                p_u_482.Explosion:Play()
                p_u_482.Transparency = 1
                p_u_482.CanCollide = false
                p_u_482.Anchored = true
                p_u_482.Size = Vector3.new(0, 0, 0)
                task.delay(10, function()
                    -- upvalues: (ref) p_u_482
                    p_u_482:Destroy()
                end)
            end
        end
    end)
end
function v_u_322.fuse(p_u_489, _)
    -- upvalues: (copy) v_u_1
    local v_u_490 = nil
    v_u_490 = p_u_489.On.Changed:Connect(function()
        -- upvalues: (copy) p_u_489, (ref) v_u_490, (ref) v_u_1
        if p_u_489.On.Value == true then
            v_u_490:Disconnect()
            p_u_489:BreakJoints()
            if p_u_489:FindFirstChild("DelayTag") then
                for _, v491 in ipairs(p_u_489:GetChildren()) do
                    if not v491:IsA("Decal") then
                        continue
                    end
                    v491:Destroy()
                end
                p_u_489.Attachment.ParticleEmitter.Enabled = true
                p_u_489.Attachment.ParticleEmitter2.Enabled = true
                wait(p_u_489.DelayTag.Value)
            else
                p_u_489.Fuse:Play()
                p_u_489.Attachment.ParticleEmitter.Enabled = true
                p_u_489.Attachment.ParticleEmitter2.Enabled = true
                wait(1)
            end
            p_u_489.Fuse:Stop()
            if p_u_489 then
                v_u_1:updateNeighbors(p_u_489, {
                    ["Signal"] = true
                })
                p_u_489:Destroy()
            end
        end
    end)
end
v_u_322["firearms giver"] = function(p492)
    -- upvalues: (copy) v_u_1
    v_u_1:removeCharacterWelding(p492.Hitbox)
    p492.Script.Disabled = false
end
function v_u_322.fire_extinguisher(p493)
    -- upvalues: (copy) v_u_1
    v_u_1:removeCharacterWelding(p493.Hitbox)
    p493.Script.Disabled = false
end
function v_u_322.shotgun_giver(p494)
    -- upvalues: (copy) v_u_1
    v_u_1:removeCharacterWelding(p494.Hitbox)
    p494.Script.Disabled = false
end
v_u_322["laser pad giver"] = function(p495)
    -- upvalues: (copy) v_u_1
    v_u_1:removeCharacterWelding(p495.Hitbox)
    p495.Script.Disabled = false
end
function v_u_322.food_crate(p496)
    -- upvalues: (copy) v_u_1
    v_u_1:removeCharacterWelding(p496.Hitbox)
    p496.Script.Disabled = false
end
function v_u_1.uponPlace(_, p497, ...) -- name: uponPlace
    -- upvalues: (copy) v_u_322
    local v498 = p497.Name
    local v499 = {}
    for v500, _ in pairs(v_u_322) do
        if v498:lower() == v500:lower() then
            table.insert(v499, v500)
            script.UponPlace:Fire(v500:lower(), p497, ...)
            return
        end
        if not v498:lower():match(v500) then
            continue
        end
        table.insert(v499, v500)
    end
    local v501 = (1 / 0)
    local v502 = nil
    for _, v503 in ipairs(v499) do
        if v_u_322[v503:lower()] ~= nil then
            script.UponPlace:Fire(v503:lower(), p497, ...)
            return
        end
        if v503:len() >= v501 then
            continue
        end
        v501 = v503:len()
        v502 = v503
    end
    if v502 then
        script.UponPlace:Fire(v502, p497, ...)
    end
end
script.UponPlace.Event:Connect(function(p504, p505, ...)
    -- upvalues: (copy) v_u_322
    v_u_322[p504](p505, ...)
end)
function v_u_1.isPowered(_, p506, _) -- name: isPowered
    -- upvalues: (copy) v_u_4
    if p506.Parent then
        for _, v507 in nearestHitboxesInBox(p506) do
            if v507 == p506 then
                continue
            end
            local _ = (v_u_4:getPrimaryPart(p506).Position - v507.Position).Magnitude <= (v_u_4:getPrimaryPart(p506).Size.Magnitude ^ 3) ^ 0.3333333333333333 + 1
        end
    end
end
local function v_u_511(p508, p509) -- name: getRelativeDirection
    local v510 = p509.Position - p508.Position
    return p508.CFrame.LookVector:Dot(v510) > 0.5 and "Front" or (p508.CFrame.LookVector:Dot(v510) < -0.5 and "Back" or (p508.CFrame.RightVector:Dot(v510) > 0.5 and "Left" or (p508.CFrame.RightVector:Dot(v510) < -0.5 and "Right" or (p508.CFrame.UpVector:Dot(v510) > 0.5 and "Top" or (p508.CFrame.UpVector:Dot(v510) < -0.5 and "Bottom" or "Front")))))
end
function v_u_1.updateNeighbors(_, p_u_512, p513) -- name: updateNeighbors
    -- upvalues: (copy) v_u_4, (copy) v_u_511
    local function v517(p514) -- name: isFacingValidInputNormal
        -- upvalues: (ref) v_u_4, (copy) p_u_512, (ref) v_u_511
        if not v_u_4:getMainObject(p514):FindFirstChild("Inputs") then
            return true
        end
        if v_u_4:getMainObject(p514):FindFirstChild("Inputs") then
            local v515 = v_u_4:getMainObject(p514).Inputs.Value
            local v516 = v_u_511(p514, (v_u_4:getPrimaryPart(p_u_512)))
            return string.match(v515, v516) and true or false
        end
    end
    if p_u_512.Parent and not p_u_512:FindFirstChild("OffTag") then
        local v518 = nearestHitboxesInBox(p_u_512)
        for _, v519 in ipairs(v518) do
            if v519 == p_u_512 or v519.Parent:IsA("Model") and (not v519.Parent:IsA("Model") or v519.Name ~= "Hitbox") or p513.Signal == nil or (v_u_4:getPrimaryPart(p_u_512).Position - v519.Position).Magnitude > (v_u_4:getPrimaryPart(p_u_512).Size.Magnitude ^ 3) ^ 0.3333333333333333 + 1 then
                continue
            end
            local v520 = p513.Directions
            local v521
            if v520 then
                if v520 then
                    local v522 = v_u_511(v_u_4:getPrimaryPart(p_u_512), v519)
                    v521 = table.find(v520, v522) and true or false
                else
                    v521 = false
                end
            else
                v521 = true
            end
            if not (v521 and v517(v519)) then
                continue
            end
            if v519.Parent:FindFirstChild("On") and v_u_4:hasSharePermission("ShareElectricityPerms", p_u_512:GetAttribute("Owner"), v_u_4:getMainObject(v519.Parent):GetAttribute("Owner")) then
                local v523 = v519.Parent.On.Value
                if v523 or p513.Signal ~= true then
                    if not v523 or p513.Signal ~= false then
                        continue
                    end
                    v519.Parent.On.Value = false
                else
                    if v519.Parent:FindFirstChild("OffTag") then
                        continue
                    end
                    v519.Parent.On.Value = true
                end
            else
                if not (v519:FindFirstChild("On") and v_u_4:hasSharePermission("ShareElectricityPerms", p_u_512:GetAttribute("Owner"), v_u_4:getMainObject(v519):GetAttribute("Owner"))) then
                    continue
                end
                local v524 = v519.On.Value
                if v524 or p513.Signal ~= true then
                    if not v524 or p513.Signal ~= false then
                        continue
                    end
                    v519.On.Value = false
                else
                    if v519:FindFirstChild("OffTag") then
                        continue
                    end
                    v519.On.Value = true
                end
            end
        end
    end
end
local v_u_525 = {
    Enum.NormalId.Back,
    Enum.NormalId.Front,
    Enum.NormalId.Bottom,
    Enum.NormalId.Top,
    Enum.NormalId.Right,
    Enum.NormalId.Left
}
function v_u_1.implementBreakable(_, p526) -- name: implementBreakable
    script.Breakable:Fire(p526)
end
script.Breakable.Event:Connect(function(p_u_527)
    -- upvalues: (copy) v_u_525
    if p_u_527:GetAttribute("HP") then
        local v_u_528 = p_u_527:GetAttribute("HP")
        local v_u_536 = p_u_527:GetAttributeChangedSignal("HP"):Connect(function()
            -- upvalues: (ref) p_u_527, (ref) v_u_525, (ref) v_u_528
            if p_u_527:GetAttribute("HP") <= 0 then
                p_u_527:Destroy()
                p_u_527 = nil
                return
            elseif p_u_527:IsA("BasePart") then
                if not p_u_527:FindFirstChild("CrackingTexture") then
                    for v529 = 1, 6 do
                        local v530 = Instance.new("Decal")
                        v530.Texture = "http://www.roblox.com/asset/?id=8924749138"
                        v530.Name = "CrackingTexture"
                        v530.Face = v_u_525[v529]
                        v530.Parent = p_u_527
                    end
                end
                for _, v531 in ipairs(p_u_527:GetChildren()) do
                    if v531.Name ~= "CrackingTexture" then
                        continue
                    end
                    v531.Transparency = p_u_527:GetAttribute("HP") / v_u_528
                end
            elseif p_u_527:IsA("Model") then
                for _, v532 in ipairs(p_u_527:GetChildren()) do
                    if v532.Name == "Hitbox" and (not p_u_527.Name:match("Truss") or v532.Name ~= "Hitbox") then
                        continue
                    end
                    if not v532:FindFirstChild("CrackingTexture") then
                        for v533 = 1, 6 do
                            local v534 = Instance.new("Decal")
                            v534.Texture = "http://www.roblox.com/asset/?id=8924749138"
                            v534.Name = "CrackingTexture"
                            v534.Face = v_u_525[v533]
                            v534.Parent = v532
                        end
                    end
                    for _, v535 in ipairs(v532:GetChildren()) do
                        if v535.Name ~= "CrackingTexture" then
                            continue
                        end
                        v535.Transparency = p_u_527:GetAttribute("HP") / v_u_528
                    end
                end
            end
        end)
        p_u_527:GetPropertyChangedSignal("Parent"):Once(function()
            -- upvalues: (ref) p_u_527, (ref) v_u_536, (ref) v_u_528
            if not p_u_527.Parent then
                if v_u_536 then
                    v_u_536:Disconnect()
                    v_u_536 = nil
                end
                v_u_528 = nil
                p_u_527 = nil
            end
        end)
    end
end)
function v_u_1.removeCharacterWelding(_, p537) -- name: removeCharacterWelding
    for _, v_u_538 in ipairs(p537:GetChildren()) do
        if not (v_u_538:IsA("Weld") and (v_u_538.Part1 and (v_u_538.Part1.Parent and (v_u_538.Part1.Parent:IsA("Accessory") or v_u_538.Part1.Parent:FindFirstChild("Humanoid"))))) then
            continue
        end
        task.delay(1, function()
            -- upvalues: (copy) v_u_538
            v_u_538:Destroy()
        end)
    end
    p537.ChildAdded:Connect(function(p_u_539)
        if p_u_539:IsA("Weld") and (p_u_539.Part1 and (p_u_539.Part1.Parent and (p_u_539.Part1.Parent:IsA("Accessory") or p_u_539.Part1.Parent:FindFirstChild("Humanoid")))) then
            task.delay(1, function()
                -- upvalues: (copy) p_u_539
                if p_u_539 then
                    p_u_539:Destroy()
                end
            end)
        end
    end)
end
function v_u_1.thunderStrike(_, p540) -- name: thunderStrike
    -- upvalues: (copy) v_u_5, (copy) v_u_3
    local v541 = {
        5246103002,
        6767192500,
        4961240438,
        1079408535,
        8490879331
    }
    local v542 = Instance.new("Sound", workspace.Sounds)
    v542.SoundId = "rbxassetid://" .. v541[math.random(1, #v541)]
    v542.PlaybackSpeed = 1 + math.random(-10, 10) / 100
    v542.Parent = workspace.Sounds
    v542:Play()
    game.Debris:AddItem(v542, v542.TimeLength * v542.PlaybackSpeed)
    local v543 = game.ServerStorage.Misc.Thunderstrike:Clone()
    v543:PivotTo(p540)
    v543.Parent = workspace.Particles
    game.Debris:AddItem(v543, 0.5)
    v_u_3:blockExplosion(v_u_5:makeStat("Part", {
        ["Transparency"] = 1,
        ["CanCollide"] = false,
        ["Anchored"] = true,
        ["CFrame"] = nil,
        ["Size"] = nil,
        ["Parent"] = nil,
        ["CFrame"] = v543:GetPivot(),
        ["Size"] = Vector3.new(),
        ["Parent"] = v543
    }), 1000, 25, true, {
        ["Team"] = "Neutral"
    }, 75, {
        ["DealDamage"] = true
    })
end
game["Run Service"]:IsServer()
return v_u_1
