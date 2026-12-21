local v_u_1 = {
    ["InGameFriends"] = {},
    ["TopbarHeight"] = 36,
    ["BackpackHeight"] = 65,
    ["GroupId"] = 5054016,
    ["testerGroupId"] = 9719174,
    ["faces"] = {
        616380929,
        616381207,
        1428416217,
        150182501,
        209994875,
        66319941,
        86487700,
        86487766,
        280988698,
        30394484,
        133360789,
        32723404,
        22023062,
        45515121,
        20644021,
        30394438,
        398675917,
        142464206,
        8329679,
        1191136166,
        4018617474,
        19381787,
        23311761,
        19399752,
        295763789,
        6531983163,
        406000730,
        10907541,
        1191162013,
        42070576,
        10907549,
        416846300,
        25975243,
        7987180607
    },
    ["Camera"] = {
        ["CameraMinZoomDistance"] = 0.5,
        ["CameraMaxZoomDistance"] = 128
    },
    ["Universe"] = {
        ["MainPlace"] = 5985232436,
        ["EliminationPlace"] = 7072692208,
        ["MainTestPlace"] = 6179931877,
        ["EliminationTestPlace"] = 7072565064,
        ["BuildPlace"] = 9017053164,
        ["BuildTestPlace"] = 9017051439,
        ["OneHundredPlayers"] = 11160015407,
        ["OneHundredPlayersTestPlace"] = 11159957866,
        ["VCPlace"] = 15419220458,
        ["VCTestPlace"] = 15419203473,
        ["Survival"] = 17432303854,
        ["SurvivalTestPlace"] = 17432296903,
        ["Pros"] = 108381349234168,
        ["ProsTestPlace"] = 93898638451272,
        ["NewPlayers"] = 92074315855165,
        ["NewPlayersTesting"] = 120143681170417
    }
}
local v2 = {
    ["Main"] = {
        ["Image"] = "rbxassetid://8563643196",
        ["Description"] = "Play the Main Game.",
        ["IntroCameraPos"] = nil,
        ["TestPlaceId"] = nil,
        ["PlaceId"] = nil,
        ["LayoutOrder"] = 0,
        ["TeleportMessage"] = "Teleporting to Main Game...",
        ["TeleportIcon"] = "rbxassetid://8563643196",
        ["Level"] = 0,
        ["Enabled"] = true,
        ["IntroCameraPos"] = CFrame.new(-19.3244934, 4.54139137, -20.5967941, -0.767475545, 0.0109650809, 0.640984476, -0, 0.99985373, -0.0171041228, -0.641078234, -0.0131269963, -0.76736331),
        ["TestPlaceId"] = v_u_1.Universe.MainTestPlace,
        ["PlaceId"] = v_u_1.Universe.MainPlace
    },
    ["Elimination"] = {
        ["Image"] = "rbxassetid://8563643483",
        ["Description"] = "Survive against the smilers until time runs out.",
        ["IntroCameraPos"] = nil,
        ["TestPlaceId"] = nil,
        ["PlaceId"] = nil,
        ["LayoutOrder"] = 2,
        ["TeleportMessage"] = "Teleporting to Elimination...",
        ["TeleportIcon"] = "rbxassetid://8563643483",
        ["Level"] = 1,
        ["Enabled"] = true,
        ["IntroCameraPos"] = CFrame.new(-19.3244934, 4.54139137, -20.5967941, -0.767475545, 0.0109650809, 0.640984476, -0, 0.99985373, -0.0171041228, -0.641078234, -0.0131269963, -0.76736331),
        ["TestPlaceId"] = v_u_1.Universe.EliminationTestPlace,
        ["PlaceId"] = v_u_1.Universe.EliminationPlace
    },
    ["Build And Survive"] = {
        ["Image"] = "rbxassetid://9109919039",
        ["Description"] = "Build to survive the smilers as you journey to the mountain.",
        ["IntroCameraPos"] = nil,
        ["TestPlaceId"] = nil,
        ["PlaceId"] = nil,
        ["LayoutOrder"] = 3,
        ["TeleportMessage"] = "Teleporting to Build and Survive...",
        ["TeleportIcon"] = "rbxassetid://9109919039",
        ["Level"] = 1,
        ["Enabled"] = true,
        ["IntroCameraPos"] = CFrame.new(259.561066, 144.623291, 33.437767, 0.512886405, -0.657504499, 0.551937819, 0, 0.642942131, 0.765914738, -0.858456492, -0.392827243, 0.32975626),
        ["TestPlaceId"] = v_u_1.Universe.BuildTestPlace,
        ["PlaceId"] = v_u_1.Universe.BuildPlace
    },
    ["100 Players"] = {
        ["Image"] = "rbxassetid://11160116400",
        ["Description"] = "Classic Infectious Smile with 100 Player Servers. Lag/Connection issues expected.",
        ["IntroCameraPos"] = nil,
        ["TestPlaceId"] = nil,
        ["PlaceId"] = nil,
        ["LayoutOrder"] = 5,
        ["TeleportMessage"] = "Teleporting to 100 Players...",
        ["TeleportIcon"] = "rbxassetid://9109919039",
        ["Level"] = 1,
        ["Enabled"] = false,
        ["IntroCameraPos"] = CFrame.new(-19.3244934, 4.54139137, -20.5967941, -0.767475545, 0.0109650809, 0.640984476, -0, 0.99985373, -0.0171041228, -0.641078234, -0.0131269963, -0.76736331),
        ["TestPlaceId"] = v_u_1.Universe.OneHundredPlayersTestPlace,
        ["PlaceId"] = v_u_1.Universe.OneHundredPlayers
    }
}
v_u_1.GamemodeInfo = v2
v_u_1.WinningSmile = "rbxassetid://616395480"
v_u_1.GamePassIDs = {
    ["nameTagID"] = 13270905,
    ["vipID"] = 13056851,
    ["facesID"] = 18803081,
    ["chooseNextMap"] = 945169277,
    ["newVipID"] = 945552624,
    ["infbuildID"] = 1007262363,
    ["teamAvatar"] = 2121701172,
    ["robhomieID"] = 2081420353,
    ["doubleEmotesID"] = 2082896395
}
v_u_1.ProductIds = {
    ["Knife"] = 1121684190,
    ["Mountain_Collapse"] = 1121683460,
    ["Handgun"] = 1125180883,
    ["Buy100SC"] = 1152470897,
    ["Buy500SC"] = 1152470953,
    ["Buy1000SC"] = 1152471011,
    ["Buy5000SC"] = 1152471054,
    ["Buy10000SC"] = 1152471108,
    ["CustomInfectionFace"] = 1184040451,
    ["Choose_Map"] = 2155580974,
    ["Rake"] = 1208893764,
    ["StarterPack"] = 3709223709,
    ["SeasonalBundle1"] = 3710666767,
    ["PeachRingBundle1"] = 3744657017,
    ["KeyPassPremium"] = 3741847510,
    ["FestivePassPremium"] = 3744783887,
    ["Gift100SC"] = 3309834465,
    ["Gift500SC"] = 3309843323,
    ["Gift1000SC"] = 3309843462,
    ["Gift5000SC"] = 3309843555,
    ["Gift10000SC"] = 3309843627,
    ["GiftStarterPack"] = 3709696626,
    ["GiftVIP"] = 3709696788,
    ["GiftCustomChat"] = 3709696893,
    ["GiftChooseNextMap"] = 3709697002,
    ["GiftSeasonalBundle1"] = 3710667041,
    ["GiftPeachRingBundle1"] = 3744657494
}
v_u_1.PassGiftMap = {
    [v_u_1.ProductIds.GiftStarterPack] = v_u_1.ProductIds.StarterPack,
    [v_u_1.ProductIds.GiftSeasonalBundle1] = v_u_1.ProductIds.SeasonalBundle1,
    [v_u_1.ProductIds.GiftPeachRingBundle1] = v_u_1.ProductIds.PeachRingBundle1,
    [v_u_1.ProductIds.GiftVIP] = v_u_1.GamePassIDs.newVipID,
    [v_u_1.ProductIds.GiftCustomChat] = v_u_1.GamePassIDs.nameTagID,
    [v_u_1.ProductIds.GiftChooseNextMap] = v_u_1.GamePassIDs.chooseNextMap
}
v_u_1.disasterInfo = {
    { "Lava", 5 },
    { "Rocks", 30 },
    { "Water", 3 },
    { "Avalanche", 1 }
}
v_u_1.disasterWeights = {}
v_u_1.DoubleEmoteSlots = 8
v_u_1.gameModeLevelGate = 0
v_u_1.CapturedEndBatCollectionCF = CFrame.new(-303.609985, 0.700012207, -34.1000366, -0.707106769, 0.707106769, 0, 0, 0, 1, 0.707106769, 0.707106769, 0)
v_u_1.ProductInfoLoaded = false
v_u_1.GamePassInfoLoaded = false
v_u_1.ServerRegion = "N/A"
v_u_1.EventsTemplate = {
    ["Stinky Present"] = false,
    ["Opened Stinky Present"] = false,
    ["Candy Cane Present"] = false,
    ["Opened Candy Cane Present"] = false,
    ["Gleeful Present"] = false,
    ["Opened Gleeful Present"] = false,
    ["Tragic Present"] = false,
    ["Opened Tragic Present"] = false,
    ["Paper Present"] = false,
    ["Opened Paper Present"] = false,
    ["Clay Present"] = false,
    ["Opened Clay Present"] = false,
    ["Unstable Gift"] = false,
    ["Opened Unstable Gift"] = false,
    ["Gift of Sparkling Smiles"] = false,
    ["Opened Gift of Sparkling Smiles"] = false,
    ["Magma Gift"] = false,
    ["Opened Magma Gift"] = false,
    ["Gift of Mixed Emotions"] = false,
    ["Opened Gift of Mixed Emotions"] = false
}
local v_u_3 = nil
local v_u_4 = nil
local v_u_5 = nil
for _, v6 in ipairs(v_u_1.disasterInfo) do
    if v6[2] <= 0 then
        continue
    end
    for _ = 1, v6[2] do
        local v7 = v_u_1.disasterWeights
        local v8 = v6[1]
        table.insert(v7, v8)
    end
end
function v_u_1.Universe.GetGamemode(_) -- name: GetGamemode
    -- upvalues: (copy) v_u_1
    if game["Run Service"]:IsStudio() and (game.PlaceId == 0 or game.PlaceId == v_u_1.Universe.MainTestPlace) and game.ReplicatedStorage.Configuration.GamemodeConfiguration.UseStudioGamemode.Value then
        return game.ReplicatedStorage.Configuration.GamemodeConfiguration.StudioGamemode.Value
    end
    for v9, v10 in v_u_1.GamemodeInfo do
        if game.PlaceId ~= v10.PlaceId and game.PlaceId ~= v10.TestPlaceId then
            continue
        end
        return v9
    end
    return "Main"
end
function v_u_1.Universe.hasOriginalMap(_) -- name: hasOriginalMap
    -- upvalues: (copy) v_u_1
    return (v_u_1.Universe:GetGamemode() == "Main" or (v_u_1.Universe:GetGamemode() == "100 Players" or v_u_1.Universe:GetGamemode() == "VC Only")) and true or v_u_1.Universe:GetGamemode() == "Pros"
end
function v_u_1.Universe.IsTesting(_) -- name: IsTesting
    -- upvalues: (copy) v_u_1
    return game.PlaceId == v_u_1.Universe.MainTestPlace or (game.PlaceId == v_u_1.Universe.EliminationTestPlace or (game.PlaceId == v_u_1.Universe.BuildTestPlace or game.PlaceId == v_u_1.Universe.SurvivalTestPlace))
end
function v_u_1.Universe.hasTestGamePermissions(_, p11) -- name: hasTestGamePermissions
    -- upvalues: (copy) v_u_1
    if p11:IsInGroup(v_u_1.GroupId) and p11:GetRankInGroup(v_u_1.GroupId) == 6 or (game.ReplicatedStorage.Configuration.TestersAllowed.Value == true and (p11:IsInGroup(v_u_1.testerGroupId) and p11:GetRankInGroup(v_u_1.testerGroupId) >= 23) or game.ReplicatedStorage.Configuration.PlaytestersAllowed.Value == true and (p11:IsInGroup(v_u_1.testerGroupId) and p11:GetRankInGroup(v_u_1.testerGroupId) >= 2)) then
        return true
    end
end
function v_u_1.Universe.hasPlayfab(_) -- name: hasPlayfab
    return game.GameId == 2157872230
end
function v_u_1.initGameInfo(_, p12) -- name: initGameInfo
    -- upvalues: (ref) v_u_3, (copy) v_u_1, (ref) v_u_4, (ref) v_u_5
    if not v_u_3 then
        v_u_3 = {}
        for _, v13 in pairs(v_u_1.faces) do
            v_u_3[v13] = game.MarketplaceService:GetProductInfoAsync(v13, Enum.InfoType.Asset)
            v_u_3[v13].Id = v13
        end
    end
    if not v_u_4 then
        local v14 = {}
        for _, v15 in pairs(v_u_1.GamePassIDs) do
            v14[v15] = game.MarketplaceService:GetProductInfoAsync(v15, Enum.InfoType.GamePass)
            v14[v15].Id = v15
        end
        v_u_4 = v14
        v_u_1.GamePassInfoLoaded = true
    end
    if not v_u_5 then
        local v16 = {}
        for _, v17 in pairs(v_u_1.ProductIds) do
            v16[v17] = game.MarketplaceService:GetProductInfoAsync(v17, Enum.InfoType.Product)
            v16[v17].Id = v17
        end
        v_u_5 = v16
        v_u_1.ProductInfoLoaded = true
    end
    if p12 and (v_u_4 and v_u_5) then
        for _, v18 in p12.ShopLayout["Buy Currency"] do
            if not v_u_4[v18.ProductId] then
                continue
            end
            v18.Robux = v_u_4[v18.ProductId].PriceInRobux
        end
    end
end
function v_u_1.GetFaceProductInfo(_) -- name: GetFaceProductInfo
    -- upvalues: (ref) v_u_3, (copy) v_u_1
    if v_u_3 == nil then
        if game["Run Service"]:IsServer() then
            v_u_1:initGameInfo()
        elseif not game["Run Service"]:IsServer() then
            v_u_3 = game.ReplicatedStorage.RemoteFunctions.RequestMarketplaceInfo:InvokeServer("Faces")
        end
    end
    return v_u_3
end
function v_u_1.GetGamepassInfo(_, _) -- name: GetGamepassInfo
    -- upvalues: (ref) v_u_4, (copy) v_u_1
    if v_u_4 == nil then
        if game["Run Service"]:IsServer() then
            v_u_1:initGameInfo()
        elseif game["Run Service"]:IsClient() then
            v_u_1:initGameInfo()
        end
    end
    return v_u_4
end
function v_u_1.getProductInfo(_, p19) -- name: getProductInfo
    -- upvalues: (ref) v_u_5, (copy) v_u_1
    if v_u_5 == nil then
        if game["Run Service"]:IsServer() then
            v_u_1:initGameInfo()
        elseif game["Run Service"]:IsClient() then
            v_u_1:initGameInfo()
            if v_u_5 and p19 then
                for _, v20 in p19.ShopLayout["Buy Currency"] do
                    local v21 = v_u_5
                    local v22 = v20.ProductId
                    if not v21[tostring(v22)] then
                        continue
                    end
                    v20.Robux = game.MarketplaceService:GetProductInfo(v20.ProductId, Enum.InfoType.Product).PriceInRobux
                end
            end
        end
    end
    return v_u_5
end
function v_u_1.getCrateSKU(_, p23, p24) -- name: getCrateSKU
    return p23:lower() .. "-" .. p24:lower():gsub("%s", "-")
end
return v_u_1
