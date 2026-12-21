require(game.ReplicatedStorage.Modules.Marketplace)
local v1 = require(game.ReplicatedStorage.Modules.GameInfo)
require(game.ReplicatedStorage.Modules.Utilities)
local v2 = workspace.Map
local _ = v2.ConstantTerrain
local v3 = v2.HumanBase
local v4 = game.MarketplaceService:GetProductInfo(v1.ProductIds.Handgun, Enum.InfoType.Product).PriceInRobux
if v3:FindFirstChild("BuyGun") then
    v3.BuyGun:FindFirstChildWhichIsA("BillboardGui", true).TextLabel.Text = ("Gun (150 bullets, lasts one life) %*"):format(v4)
end
if v3:FindFirstChild("BuyKnife") then
    local v5 = game.MarketplaceService:GetProductInfo(v1.ProductIds.Knife, Enum.InfoType.Product).PriceInRobux
    v3.BuyKnife:FindFirstChildWhichIsA("BillboardGui", true).TextLabel.Text = ("Buy Knife(use it to escape grab. youll lose it if you die) %*"):format(v5)
end
if v3:FindFirstChild("BuyRake") then
    local v6 = game.MarketplaceService:GetProductInfo(v1.ProductIds.Rake, Enum.InfoType.Product).PriceInRobux
    v3.BuyRake:FindFirstChildWhichIsA("BillboardGui", true).TextLabel.Text = ("(one life) Rake %*"):format(v6)
end
if v3:FindFirstChild("CollapseMountain") then
    local v7 = game.MarketplaceService:GetProductInfo(v1.ProductIds.Mountain_Collapse, Enum.InfoType.Product).PriceInRobux
    v3.CollapseMountain:FindFirstChildWhichIsA("BillboardGui", true).TextLabel.Text = ("Start Disaster %*"):format(v7)
end
if v3:FindFirstChild("Infection Face") then
    local v8 = game.MarketplaceService:GetProductInfo(v1.ProductIds.CustomInfectionFace, Enum.InfoType.Product).PriceInRobux
    v3["Infection Face"]:FindFirstChildWhichIsA("BillboardGui", true).TextLabel.Text = ("(1 Life Only) Infection Face %*"):format(v8)
end
if v3:FindFirstChild("BuyChooseNextMap") then
    local v9 = game.MarketplaceService:GetProductInfo(v1.ProductIds.Choose_Map, Enum.InfoType.Product).PriceInRobux
    v3:WaitForChild("BuyChooseNextMap"):WaitForChild("Billboard"):WaitForChild("SurfaceGui").TextLabel.Text = ("Choose Next Map %*"):format(v9)
end
