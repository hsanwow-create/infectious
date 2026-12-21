local v_u_1 = {}
v_u_1.__index = v_u_1
v_u_1.Code = ""
v_u_1.Name = ""
v_u_1.Emoji = ""
v_u_1.Decal = ""
function v_u_1.new() -- name: new
    -- upvalues: (copy) v_u_1
    local v2 = v_u_1
    local v3 = setmetatable({}, v2)
    v3.name = ""
    v3.emoji = ""
    v3.decal = ""
    return v3
end
return v_u_1
