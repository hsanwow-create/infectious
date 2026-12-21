local v_u_1 = {}
local v_u_2 = require(game.ReplicatedStorage.Modules.FastCastRedux)
local v3 = {
    ["DEBUG"] = false,
    ["BULLET_SPEED"] = 200,
    ["BULLET_MAXDIST"] = 1000,
    ["BULLET_GRAVITY"] = nil,
    ["MIN_BULLET_SPREAD_ANGLE"] = 1,
    ["MAX_BULLET_SPREAD_ANGLE"] = 4,
    ["FIRE_DELAY"] = 0,
    ["BULLETS_PER_SHOT"] = 1,
    ["PIERCE_DEMO"] = true
}
local v4 = -workspace.Gravity
v3.BULLET_GRAVITY = Vector3.new(0, v4, 0)
v_u_1.Constants = v3
v_u_1.CastParams = RaycastParams.new()
v_u_1.CastParams.IgnoreWater = true
v_u_1.CastParams.FilterType = Enum.RaycastFilterType.Blacklist
v_u_1.CastParams.FilterDescendantsInstances = {}
v_u_1.CastBehavior = v_u_2.newBehavior()
v_u_1.CastBehavior.RaycastParams = v_u_1.CastParams
v_u_1.CastBehavior.MaxDistance = v_u_1.Constants.BULLET_MAXDIST
v_u_1.CastBehavior.HighFidelityBehavior = v_u_2.HighFidelityBehavior.Default
v_u_1.CastBehavior.CosmeticBulletContainer = workspace:FindFirstChild("CosmeticBulletsFolder") or Instance.new("Folder", workspace)
workspace.CosmeticBulletsFolder.Name = "CosmeticBulletsFolder"
v_u_1.CastBehavior.Acceleration = v_u_1.Constants.BULLET_GRAVITY
v_u_1.CastBehavior.AutoIgnoreContainer = false
v_u_1.MouseHit = {
    ["X"] = 0,
    ["Y"] = 0,
    ["Z"] = 0
}
function v_u_1.new(p5) -- name: new
    -- upvalues: (copy) v_u_1, (copy) v_u_2
    local v6 = v_u_1
    for v7, v8 in pairs(p5) do
        if typeof(v8) == "table" then
            for v9, v10 in pairs(v8) do
                v6[v7][v9] = v10
            end
        else
            v6[v7] = v8
        end
    end
    local v11 = v_u_2.new()
    v11.LengthChanged:Connect(OnRayUpdated)
    v11.CastTerminating:Connect(OnRayTerminated)
    return v11, v6
end
function OnRayUpdated(_, p12, p13, p14, _, p15) -- name: OnRayUpdated
    if p15 ~= nil then
        local v16 = p15.Size.Z / 2
        p15.CFrame = CFrame.new(p12, p12 + p13) * CFrame.new(0, 0, -(p14 - v16))
    end
end
function OnRayTerminated(p17) -- name: OnRayTerminated
    local v18 = p17.RayInfo.CosmeticBulletObject
    if v18 ~= nil then
        v18:Destroy()
    end
end
return v_u_1
