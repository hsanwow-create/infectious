local v_u_1 = {}
local v_u_2 = {}
local v_u_3 = game:GetService("RunService")
local v_u_4 = script.GetServerFunction
local v_u_5 = require(game.ReplicatedStorage.Modules.GameInfo)
function v_u_1.getServerMap(_, p6) -- name: getServerMap
    return "Servers_" .. p6
end
function v_u_1.getServerList(_, p7) -- name: getServerList
    -- upvalues: (copy) v_u_3, (copy) v_u_5, (copy) v_u_2, (copy) v_u_4
    if v_u_3:IsServer() then
        if v_u_5.GamemodeInfo[p7] and not v_u_2[p7] then
            v_u_2[p7] = {}
        end
        return v_u_2[p7]
    end
    if v_u_3:IsClient() then
        return v_u_4:InvokeServer("getServerList", p7)
    end
end
function v_u_1.setServerList(_, p8, p9) -- name: setServerList
    -- upvalues: (copy) v_u_2
    v_u_2[p8] = p9
end
local v_u_10 = {
    ["getServerList"] = true
}
if v_u_3:IsServer() then
    function v_u_4.OnServerInvoke(_, p11, p12)
        -- upvalues: (copy) v_u_10, (copy) v_u_1
        if v_u_10[p11] then
            return v_u_1[p11](v_u_1, p12)
        end
    end
end
return v_u_1
