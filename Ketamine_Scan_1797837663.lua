local v_u_1 = require(game.ReplicatedStorage.Modules.Utilities)
local v_u_2 = require(game.ReplicatedStorage.Modules.CombatSystem)
local v3 = require(game.ReplicatedStorage.Modules.Marketplace.CrateInfo)
local v_u_4 = {}
local v_u_5 = {
    ["Metadata"] = {
        ["Animations"] = {
            "rbxassetid://6186174545",
            "",
            ["LayoutOrder"] = 3,
            ["AutoSelect"] = "Human Animations",
            ["Compacted_ImageRectOffset"] = Vector2.new(100, 0)
        },
        ["Modifiers"] = {
            "rbxassetid://6186173599",
            "",
            ["LayoutOrder"] = 5,
            ["AutoSelect"] = nil,
            ["Compacted_ImageRectOffset"] = Vector2.new(400, 0)
        },
        ["Boosts"] = {
            "rbxassetid://13534588608",
            "Fit",
            ["LayoutOrder"] = 4,
            ["AutoSelect"] = "Buy Currency",
            ["Compacted_ImageRectOffset"] = Vector2.new(400, 0)
        },
        ["Weapons"] = {
            "rbxassetid://6506224698",
            "",
            ["LayoutOrder"] = 1,
            ["AutoSelect"] = "Main Weapon",
            ["Compacted_ImageRectOffset"] = Vector2.new(100, 0)
        },
        ["Game Passes"] = {
            "rbxassetid://8714716327",
            "",
            ["LayoutOrder"] = 5
        },
        ["Buy Currency"] = {
            "rbxassetid://6418905213",
            "Fit",
            ["LayoutOrder"] = 4
        },
        ["Powerup"] = {
            "rbxassetid://13534588608",
            "",
            ["LayoutOrder"] = 6
        },
        ["Skins"] = {
            "rbxassetid://6186175467",
            "",
            ["LayoutOrder"] = 2,
            ["Compacted_ImageRectOffset"] = Vector2.new(200, 0)
        },
        ["Effects"] = {
            "rbxassetid://13534716719",
            "",
            ["LayoutOrder"] = 2,
            ["Compacted_ImageRectOffset"] = Vector2.new(300, 0)
        },
        ["Bat"] = {
            "rbxassetid://6201962129",
            ["LayoutOrder"] = -100,
            ["Compacted_ImageRectOffset"] = Vector2.new(400, 0)
        },
        ["Sign"] = {
            "rbxassetid://8178849691",
            ["LayoutOrder"] = -99,
            ["Compacted_ImageRectOffset"] = Vector2.new(500, 0)
        },
        ["Katana"] = {
            "rbxassetid://6691207020",
            ["LayoutOrder"] = 1,
            ["Compacted_ImageRectOffset"] = Vector2.new(100, 0)
        },
        ["Branch"] = {
            "rbxassetid://6691207087",
            ["LayoutOrder"] = 2,
            ["Compacted_ImageRectOffset"] = Vector2.new(200, 0)
        },
        ["Handgun"] = {
            "rbxassetid://6201976716",
            ["LayoutOrder"] = 999999,
            ["Compacted_ImageRectOffset"] = Vector2.new(300, 0)
        },
        ["Knife"] = {
            "rbxassetid://6201979048",
            ["LayoutOrder"] = 999998,
            ["Compacted_ImageRectOffset"] = Vector2.new(300, 0)
        },
        ["Shotgun"] = {
            "rbxassetid://6202869467",
            ["LayoutOrder"] = 999999,
            ["Compacted_ImageRectOffset"] = Vector2.new(300, 0)
        },
        ["Packed Ice"] = {
            "rbxassetid://13534893059",
            ["LayoutOrder"] = 999999,
            ["Compacted_ImageRectOffset"] = Vector2.new(100, 0)
        },
        ["Spear"] = {
            "rbxassetid://13535674329",
            ["LayoutOrder"] = 999999,
            ["Compacted_ImageRectOffset"] = Vector2.new(300, 0)
        },
        ["Chain"] = {
            "rbxassetid://13535720917",
            ["LayoutOrder"] = 999999,
            ["Compacted_ImageRectOffset"] = Vector2.new(200, 0)
        },
        ["Key"] = {
            "rbxassetid://119464075893151",
            ["LayoutOrder"] = 1000000,
            ["Compacted_ImageRectOffset"] = Vector2.new(300, 0)
        },
        ["Red Key"] = {
            "rbxassetid://111936407437280",
            ["LayoutOrder"] = 1000001,
            ["Compacted_ImageRectOffset"] = Vector2.new(300, 0)
        },
        ["Green Key"] = {
            "rbxassetid://71810752686234",
            ["LayoutOrder"] = 1000002,
            ["Compacted_ImageRectOffset"] = Vector2.new(300, 0)
        },
        ["Main Weapon"] = {
            "rbxassetid://6506224698",
            "",
            1,
            ["Compacted_ImageRectOffset"] = Vector2.new(200, 0)
        },
        ["Smile Tools"] = { "rbxassetid://8178849691", "", 2 },
        ["Map Weapon"] = { "rbxassetid://13534381658", "", 3 },
        ["Smiler Animations"] = {
            "rbxassetid://6271993594",
            ["Compacted_ImageRectOffset"] = Vector2.new(300, 0)
        },
        ["Human Animations"] = {
            "rbxassetid://6271993675",
            ["Compacted_ImageRectOffset"] = Vector2.new(400, 0)
        },
        ["Emotes"] = {
            "rbxassetid://131199583317081",
            ["Compacted_ImageRectOffset"] = Vector2.new(400, 0)
        },
        ["Transform"] = {
            "rbxassetid://6276585948",
            nil,
            -100,
            ["Compacted_ImageRectOffset"] = Vector2.new(300, 0)
        },
        ["Hold"] = {
            "rbxassetid://8176541900",
            nil,
            -100,
            ["Compacted_ImageRectOffset"] = Vector2.new(200, 0)
        },
        ["Handgun Animations"] = {
            "rbxassetid://6276586001",
            ["Compacted_ImageRectOffset"] = Vector2.new(400, 0)
        },
        ["Knife Animations"] = {
            "rbxassetid://6947517666",
            ["Compacted_ImageRectOffset"] = Vector2.new(100, 0)
        },
        ["Branch Animations"] = {
            "rbxassetid://6947517740",
            ["Compacted_ImageRectOffset"] = Vector2.new(200, 0)
        },
        ["Bat Animations"] = {
            "rbxassetid://6947517791",
            ["Compacted_ImageRectOffset"] = Vector2.new(100, 0)
        },
        ["Tommy Gun Animations"] = {
            "rbxassetid://9666727165",
            ["Compacted_ImageRectOffset"] = Vector2.new(200, 0)
        },
        ["Common"] = {
            ["Color"] = nil,
            ["LayoutOrder"] = 1,
            ["Color"] = Color3.fromRGB(197, 243, 255)
        },
        ["Rare"] = {
            ["Color"] = nil,
            ["LayoutOrder"] = 2,
            ["Color"] = Color3.fromRGB(255, 133, 108)
        },
        ["Ultra"] = {
            ["Color"] = nil,
            ["LayoutOrder"] = 3,
            ["Color"] = Color3.fromRGB(175, 255, 171)
        },
        ["Legendary"] = {
            ["Color"] = nil,
            ["LayoutOrder"] = 4,
            ["Color"] = Color3.fromRGB(255, 222, 103)
        },
        ["Limited"] = {
            ["Color"] = nil,
            ["LayoutOrder"] = 5,
            ["Color"] = Color3.fromRGB(165, 62, 255)
        },
        ["SpinData"] = {
            ["TotalSpeed"] = 8,
            ["Instances"] = 50,
            ["DulicatedRefund"] = 0.4,
            ["CommonDulicatedRefund"] = 0.3,
            ["RareDulicatedRefund"] = 0.5,
            ["UltraDulicatedRefund"] = 0.7,
            ["LegendaryDulicatedRefund"] = 0.9
        },
        ["WeaponDescriptions"] = {
            ["Default"] = "A good standard improvised weapon.",
            ["Katana"] = "Always be faster than the slowest person and you\'ll live.\n\n\226\128\162 On every 3rd hit, the opponent will release any human being grabbed.\n\226\128\162 On every 9th hit, Katana will cause a critical hit, dealing 8dmg.",
            ["Branch"] = "Used by the big, the strong, and the brave. You fight till the end and hit hard.\n\n\226\128\162 For every hit, the opponent\'s stun is reduced by 50%. This effect lasts 3 seconds.\n",
            ["Spear"] = "Great defensive weapon. The more spears, the more impenetrable the defense.",
            ["Water Jug"] = "Why do you still own this?",
            ["Chain"] = "Chains hit multiple smiles which makes for a good crowd control weapon!\n\t\t\n\226\128\162 Ragdolls opponent upon breaking.",
            ["Packed Ice"] = "Packs a punch. A cold punch. If you are looking for the biggest hitbox possible, this is your go-to.\n\n\226\128\162 For every hit, the opponent\'s stun is reduced by 50%. This effect lasts 3 seconds.\n"
        },
        ["ShopBlacklist"] = { "Map Weapon", "Passes" },
        ["ItemIcons"] = {
            ["Bat"] = "rbxassetid://6330114435",
            ["Default"] = "rbxassetid://6330114435",
            ["Bottle"] = "rbxassetid://133923106507803",
            ["Katana"] = "rbxassetid://6330114335",
            ["Branch"] = "rbxassetid://6330114391",
            ["Spear"] = "rbxassetid://6712048409",
            ["Water Jug"] = "rbxassetid://9098362619",
            ["Chain"] = "rbxassetid://73042633",
            ["Packed Ice"] = "rbxassetid://8352238475",
            ["Handgun"] = "rbxassetid://1369785826",
            ["Knife"] = "rbxassetid://11159767851",
            ["Shotgun"] = "rbxassetid://11139863606",
            ["Hatchet"] = "rbxassetid://11159767906",
            ["Rusty Shovel"] = "rbxassetid://11159786119",
            ["Shovel"] = "rbxassetid://11159785987",
            ["Tommy Gun"] = "rbxthumb://type=Asset&id=116693764&w=150&h=150"
        }
    }
}
local v6 = {
    ["Main Weapon"] = {
        {
            ["Name"] = "Default",
            ["Texture"] = "rbxassetid://6330114435",
            ["Owned"] = true,
            ["Description"] = nil,
            ["Description"] = v_u_5.Metadata.WeaponDescriptions.Default
        },
        {
            ["Name"] = "Katana",
            ["Texture"] = "rbxassetid://6330114335",
            ["Description"] = nil,
            ["Description"] = v_u_5.Metadata.WeaponDescriptions.Katana
        },
        {
            ["Name"] = "Branch",
            ["Texture"] = "rbxassetid://6330114391",
            ["Description"] = nil,
            ["Description"] = v_u_5.Metadata.WeaponDescriptions.Branch
        },
        {
            ["Name"] = "Spear",
            ["Texture"] = "rbxassetid://6712048409",
            ["Description"] = nil,
            ["Description"] = v_u_5.Metadata.WeaponDescriptions.Spear
        },
        {
            ["Name"] = "Water Jug",
            ["Texture"] = "rbxassetid://9098362619",
            ["Description"] = nil,
            ["Description"] = v_u_5.Metadata.WeaponDescriptions["Water Jug"]
        },
        {
            ["Name"] = "Chain",
            ["Texture"] = "rbxassetid://73042633",
            ["Description"] = nil,
            ["Description"] = v_u_5.Metadata.WeaponDescriptions.Chain
        },
        {
            ["Name"] = "Packed Ice",
            ["Texture"] = "rbxassetid://8352238475",
            ["Description"] = nil,
            ["Description"] = v_u_5.Metadata.WeaponDescriptions["Packed Ice"]
        }
    },
    ["Animations"] = {
        ["Smiler Animations"] = {
            ["Transform"] = {
                {
                    ["Name"] = "Default",
                    ["Texture"] = "rbxassetid://13534795549",
                    ["AnimationId"] = "rbxassetid://5993299217",
                    ["Owned"] = true
                },
                {
                    ["Name"] = "Fall on the Ground",
                    ["Texture"] = "rbxassetid://6276681676",
                    ["AnimationId"] = "rbxassetid://6209126637"
                },
                {
                    ["Name"] = "Ascend",
                    ["Texture"] = "rbxassetid://6360887607",
                    ["AnimationId"] = "rbxassetid://6360839293"
                },
                {
                    ["Name"] = "Showoff",
                    ["Texture"] = "rbxassetid://7853762419",
                    ["AnimationId"] = "rbxassetid://7853734438"
                },
                {
                    ["Name"] = "Shimmy",
                    ["Texture"] = "rbxasset://0000000000",
                    ["AnimationId"] = "rbxassetid://80682661718339"
                },
                {
                    ["Name"] = "67",
                    ["Texture"] = "rbxasset://0000000000",
                    ["AnimationId"] = "rbxassetid://124749580926809"
                }
            },
            ["Hold"] = {
                {
                    ["Name"] = "Default",
                    ["Texture"] = "rbxassetid://7859568614",
                    ["AnimationId"] = "rbxassetid://5990741621",
                    ["RipFace"] = "rbxassetid://5991140552",
                    ["FaceWipe"] = "rbxassetid://5992865186",
                    ["isRigid"] = true,
                    ["Owned"] = true
                },
                {
                    ["Name"] = "Front Choke",
                    ["Texture"] = "rbxassetid://7858951786",
                    ["AnimationId"] = "rbxassetid://7853783516",
                    ["RipFace"] = "rbxassetid://9462541566",
                    ["FaceWipe"] = "rbxassetid://9462560126",
                    ["Escape"] = "rbxassetid://86071455904378",
                    ["Position"] = "0.321, 1.001, -3.658",
                    ["Orientation"] = "0.011, -165, -0.002",
                    ["isRigid"] = true
                },
                {
                    ["Name"] = "Lunch Money",
                    ["Texture"] = "rbxassetid://9110380817",
                    ["AnimationId"] = "rbxassetid://9110312459",
                    ["HumanAnimationId"] = "rbxassetid://9110295262",
                    ["RipFace"] = "rbxassetid://9130008878",
                    ["FaceWipe"] = "rbxassetid://9130040320",
                    ["Escape"] = "rbxassetid://129553864115653",
                    ["Position"] = "-0, 0.3, -0.1",
                    ["isRigid"] = true
                },
                {
                    ["Name"] = "Pet",
                    ["Texture"] = "rbxassetid://8215392578",
                    ["AnimationId"] = "rbxassetid://8215359299",
                    ["RipFace"] = "rbxassetid://5991140552",
                    ["FaceWipe"] = "rbxassetid://5992865186",
                    ["isRigid"] = true
                },
                {
                    ["Name"] = "Force Choke",
                    ["Texture"] = "rbxassetid://13406937783",
                    ["AnimationId"] = "rbxassetid://13406796122",
                    ["HumanAnimationId"] = "rbxassetid://13406848092",
                    ["RipFace"] = "rbxassetid://13406870164",
                    ["FaceWipe"] = "rbxassetid://13406886241",
                    ["Position"] = "1, 0.5, -3.75",
                    ["Orientation"] = "0, -180, 0",
                    ["isRigid"] = true
                },
                {
                    ["Name"] = "Collar Hold",
                    ["Texture"] = "rbxassetid://106608099197516",
                    ["AnimationId"] = "rbxassetid://86162233848170",
                    ["HumanAnimationId"] = "rbxassetid://103016180278739",
                    ["RipFace"] = "rbxassetid://9462541566",
                    ["FaceWipe"] = "rbxassetid://9462560126",
                    ["isRigid"] = true
                },
                {
                    ["Name"] = "Noogie",
                    ["Texture"] = "rbxassetid://91983066655216",
                    ["AnimationId"] = "rbxassetid://129477779301681",
                    ["HumanAnimationId"] = "rbxassetid://92480009328411",
                    ["RipFace"] = "rbxassetid://9462541566",
                    ["FaceWipe"] = "rbxassetid://9462560126",
                    ["Position"] = "0, 0, 0.1",
                    ["isRigid"] = true
                }
            },
            ["Sign"] = {
                {
                    ["Name"] = "Default",
                    ["Texture"] = "rbxassetid://000000",
                    ["Hold"] = "rbxassetid://000000",
                    ["Owned"] = true
                },
                {
                    ["Name"] = "Peek-a-boo",
                    ["Texture"] = "rbxassetid://116831202562243",
                    ["Hold"] = "rbxassetid://76189375162103"
                },
                {
                    ["Name"] = "High",
                    ["Texture"] = "rbxassetid://75712068538470",
                    ["Hold"] = "rbxassetid://126065058269181"
                },
                {
                    ["Name"] = "Shy",
                    ["Texture"] = "rbxassetid://98467710137075",
                    ["Hold"] = "rbxassetid://104961457889212"
                }
            }
        },
        ["Human Animations"] = {
            ["Handgun Animations"] = {
                {
                    ["Name"] = "Default",
                    ["AnimationId"] = "",
                    ["Owned"] = true
                },
                {
                    ["Name"] = "Gangsta",
                    ["AnimationId"] = "rbxassetid://6209073222",
                    ["Texture"] = "rbxassetid://6276681810"
                },
                {
                    ["Name"] = "Tactical",
                    ["AnimationId"] = "rbxassetid://6276535712",
                    ["Texture"] = "rbxassetid://6278535356"
                },
                {
                    ["Name"] = "One-Handed",
                    ["AnimationId"] = "rbxassetid://6276542825",
                    ["Texture"] = "rbxassetid://6276681760"
                }
            },
            ["Bat Animations"] = {
                {
                    ["Name"] = "Default",
                    ["AnimationId"] = "",
                    ["Owned"] = true
                },
                {
                    ["Name"] = "Chill",
                    ["Hold"] = "rbxassetid://6361082104",
                    ["Swing"] = "rbxassetid://5994335096",
                    ["Texture"] = "rbxassetid://6361423857"
                },
                {
                    ["Name"] = "Side-Hold",
                    ["Hold"] = "rbxassetid://11831448306",
                    ["Swing"] = "rbxassetid://5994335096",
                    ["Texture"] = "rbxassetid://11831499139"
                }
            },
            ["Branch Animations"] = {
                {
                    ["Name"] = "Default",
                    ["AnimationId"] = "",
                    ["Owned"] = true
                },
                {
                    ["Name"] = "Over Head",
                    ["Hold"] = "rbxassetid://6937425143",
                    ["Swing"] = "rbxassetid://6937457274",
                    ["Texture"] = "rbxassetid://6937793249"
                },
                {
                    ["Name"] = "360 Spin",
                    ["Hold"] = "rbxassetid://6324946170",
                    ["Swing"] = "rbxassetid://6937829359",
                    ["Texture"] = "rbxassetid://6937842516"
                }
            },
            ["Knife Animations"] = {
                {
                    ["Name"] = "Default",
                    ["AnimationId"] = "",
                    ["Texture"] = "rbxassetid://112369859302374",
                    ["Owned"] = true
                },
                {
                    ["Name"] = "Reverse",
                    ["PreHold"] = "rbxassetid://96828897480553",
                    ["Swing"] = "rbxassetid://6937487938",
                    ["Texture"] = "rbxassetid://6937793195"
                },
                {
                    ["Name"] = "Murderous",
                    ["PreHold"] = "rbxassetid://131906710914112",
                    ["Hold"] = "rbxassetid://15979585969",
                    ["Texture"] = "rbxassetid://15979705463"
                },
                {
                    ["Name"] = "Slasher",
                    ["PreHold"] = "rbxassetid://9663916205",
                    ["Swing"] = nil,
                    ["Texture"] = "rbxassetid://112369859302374",
                    ["Swing"] = { "rbxassetid://127093663810899", "rbxassetid://100824690845864" }
                }
            },
            ["Tommy Gun Animations"] = {
                {
                    ["Name"] = "Default",
                    ["Hold"] = "rbxassetid://7128259195",
                    ["Firing"] = "rbxassetid://7128259195",
                    ["Owned"] = true
                },
                {
                    ["Name"] = "Classic",
                    ["Hold"] = "rbxassetid://10069708045",
                    ["Firing"] = "rbxassetid://7128259195",
                    ["Texture"] = "rbxassetid://9666727909"
                }
            }
        },
        ["Emotes"] = {
            {
                ["Name"] = "Sit",
                ["AnimationId"] = "rbxassetid://178130996",
                ["Owned"] = true
            },
            {
                ["Name"] = "Sit 2",
                ["AnimationId"] = "rbxassetid://10004255332",
                ["Owned"] = true
            },
            {
                ["Name"] = "Sit 3",
                ["AnimationId"] = "rbxassetid://13422910638",
                ["Owned"] = true
            },
            {
                ["Name"] = "Swinging",
                ["AnimationId"] = "rbxassetid://10004216951",
                ["Owned"] = true
            },
            {
                ["Name"] = "Sit 4",
                ["AnimationId"] = "rbxassetid://133824343686689"
            },
            {
                ["Name"] = "Lean 1",
                ["AnimationId"] = "rbxassetid://101074727380770"
            },
            {
                ["Name"] = "Parrot Party",
                ["AnimationId"] = "rbxassetid://10004230170"
            },
            {
                ["Name"] = "Garry\'s Dance",
                ["AnimationId"] = "rbxassetid://10004243748"
            },
            {
                ["Name"] = "Dr33mF33t",
                ["AnimationId"] = "rbxassetid://10004251001"
            },
            {
                ["Name"] = "Distraction Dance",
                ["AnimationId"] = "rbxassetid://10004264793"
            },
            {
                ["Name"] = "Flappy",
                ["AnimationId"] = "rbxassetid://10004333283"
            },
            {
                ["Name"] = "Boston Breakdance",
                ["AnimationId"] = "rbxassetid://10004236131"
            },
            {
                ["Name"] = "Smooth Groove",
                ["AnimationId"] = "rbxassetid://13422291880"
            },
            {
                ["Name"] = "Hello",
                ["AnimationId"] = "rbxassetid://75136918940744",
                ["Sound"] = "HelloEmoteSound"
            },
            {
                ["Name"] = "Blue Shirt",
                ["AnimationId"] = "rbxassetid://89729380932946"
            },
            {
                ["Name"] = "Yoinkiest",
                ["AnimationId"] = "rbxassetid://78775813505517",
                ["Sound"] = "YSPEmoteSound"
            },
            {
                ["Name"] = "Key Ring Dangle",
                ["AnimationId"] = "rbxassetid://107301668776273",
                ["Sound"] = nil
            },
            {
                ["Name"] = "Partystep",
                ["AnimationId"] = "rbxassetid://119123300428979",
                ["Sound"] = nil
            },
            {
                ["Name"] = "Macarena",
                ["AnimationId"] = "rbxassetid://89615144099240",
                ["Sound"] = nil
            },
            {
                ["Name"] = "Jamal Dance",
                ["AnimationId"] = "rbxassetid://83750080176983",
                ["Sound"] = "JamalDanceSound"
            },
            {
                ["Name"] = "Spooky Skeletons",
                ["AnimationId"] = "rbxassetid://74531059464630",
                ["Sound"] = "SpookySkeletonsSound",
                ["Rarity"] = "Ultra"
            }
        }
    },
    ["Skins"] = {
        ["Bat"] = {
            {
                ["Name"] = "Default",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15023189747",
                ["WeaponTexture"] = "rbxassetid://54983107",
                ["ExcludeFromSpin"] = true,
                ["Owned"] = true,
                ["HideRarityTag"] = true
            },
            {
                ["Name"] = "Diamond",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://15023008115",
                ["WeaponTexture"] = "rbxassetid://6208148914"
            },
            {
                ["Name"] = "Diamond Gem",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://11118297530",
                ["WeaponTexture"] = "rbxassetid://11118306266"
            },
            {
                ["Name"] = "Goldfish",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://15023189541",
                ["WeaponTexture"] = "rbxassetid://11104152193"
            },
            {
                ["Name"] = "Coldflame",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://11118297609",
                ["WeaponTexture"] = "rbxassetid://11104152589"
            },
            {
                ["Name"] = "Flame",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://15023189637",
                ["WeaponTexture"] = "rbxassetid://6208148700"
            },
            {
                ["Name"] = "Ruby",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://15023189206",
                ["WeaponTexture"] = "rbxassetid://6694680825"
            },
            {
                ["Name"] = "Water",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://15023188994",
                ["WeaponTexture"] = "rbxassetid://6695384029"
            },
            {
                ["Name"] = "Cloudy",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://15023189826",
                ["WeaponTexture"] = "rbxassetid://7859594910"
            },
            {
                ["Name"] = "Snake",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://11118297362",
                ["WeaponTexture"] = "rbxassetid://11104152031"
            },
            {
                ["Name"] = "Pastel Rainbow",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://15023189341",
                ["WeaponTexture"] = "rbxassetid://6691329860"
            },
            {
                ["Name"] = "Zebra",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://15023188847",
                ["WeaponTexture"] = "rbxassetid://6960592126"
            },
            {
                ["Name"] = "Tiger",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://15023189074",
                ["WeaponTexture"] = "rbxassetid://7859579979"
            },
            {
                ["Name"] = "Red Snowflakes",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://79249269770409",
                ["WeaponTexture"] = "rbxassetid://89288319523417",
                ["MeshVersion"] = 4
            },
            {
                ["Name"] = "Green Snowflakes",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://125742568835473",
                ["WeaponTexture"] = "rbxassetid://124142686479148",
                ["MeshVersion"] = 4
            },
            {
                ["Name"] = "Blue Snowflakes",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://77951930315092",
                ["WeaponTexture"] = "rbxassetid://128563765194837",
                ["MeshVersion"] = 4
            },
            {
                ["Name"] = "Floral",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://16060134674",
                ["WeaponTexture"] = "rbxassetid://16035002310"
            },
            {
                ["Name"] = "Cash",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://16060134768",
                ["WeaponTexture"] = "rbxassetid://16035002679"
            },
            {
                ["Name"] = "Blue",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15023190057",
                ["WeaponTexture"] = "rbxassetid://6203043255"
            },
            {
                ["Name"] = "Green",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15023189472",
                ["WeaponTexture"] = "rbxassetid://6203043195"
            },
            {
                ["Name"] = "Orange",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15023189403",
                ["WeaponTexture"] = "rbxassetid://6203043133"
            },
            {
                ["Name"] = "Yellow",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15023188919",
                ["WeaponTexture"] = "rbxassetid://6203043005"
            },
            {
                ["Name"] = "Red",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15023189248",
                ["WeaponTexture"] = "rbxassetid://6203043076"
            },
            {
                ["Name"] = "Checkers",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15023189998",
                ["WeaponTexture"] = "rbxassetid://6208149074"
            },
            {
                ["Name"] = "Static",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15023189134",
                ["WeaponTexture"] = "rbxassetid://7859580148"
            },
            {
                ["Name"] = "Pineapple",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://17488221452",
                ["WeaponTexture"] = "rbxassetid://17487093348",
                ["MeshVersion"] = 3
            },
            {
                ["Name"] = "Watermelon",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://17488221110",
                ["WeaponTexture"] = "rbxassetid://17487092433",
                ["MeshVersion"] = 3
            },
            {
                ["Name"] = "Overgrowth",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://17488221595",
                ["WeaponTexture"] = "rbxassetid://17487093579",
                ["MeshVersion"] = 3
            },
            {
                ["Name"] = "Bubbles",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://17488221738",
                ["WeaponTexture"] = "rbxassetid://17487170778",
                ["MeshVersion"] = 3
            },
            {
                ["Name"] = "Shark",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://17488221253",
                ["WeaponTexture"] = "rbxassetid://17487092895",
                ["MeshVersion"] = 3
            },
            {
                ["Name"] = "Starry Blue",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://76795393204571",
                ["WeaponTexture"] = "rbxassetid://96414449872037",
                ["MeshVersion"] = 4
            },
            {
                ["Name"] = "Starry Red",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://102211787139577",
                ["WeaponTexture"] = "rbxassetid://83585292437866",
                ["MeshVersion"] = 4
            },
            {
                ["Name"] = "Starry Green",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://135128011252093",
                ["WeaponTexture"] = "rbxassetid://116568848962612",
                ["MeshVersion"] = 4
            },
            {
                ["Name"] = "Rubber Ducky",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://87503065161785",
                ["WeaponTexture"] = "rbxassetid://80698406807601",
                ["MeshVersion"] = 4
            },
            {
                ["Name"] = "Waffle Cone",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://134327604467041",
                ["WeaponTexture"] = "rbxassetid://100749136278525",
                ["MeshVersion"] = 4
            },
            {
                ["Name"] = "Evil Rubber Ducky",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://72615105032094",
                ["WeaponTexture"] = "rbxassetid://84961097978439",
                ["MeshVersion"] = 4
            },
            {
                ["Name"] = "Starry Night",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://123839168495785",
                ["WeaponTexture"] = "rbxassetid://100545577755563",
                ["MeshVersion"] = 4
            },
            {
                ["Name"] = "Fried Chicken",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://131481535326073",
                ["WeaponTexture"] = "rbxassetid://102371509620028",
                ["MeshName"] = "Fried Chicken",
                ["Offset"] = nil,
                ["Offset"] = CFrame.new(0, 0, 0) * CFrame.Angles(1.5707963267948966, 0, 0)
            },
            {
                ["Name"] = "Gold Plate",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://133129855211035",
                ["WeaponTexture"] = "rbxassetid://96694876024627",
                ["MeshVersion"] = 4
            },
            {
                ["Name"] = "Candy Cane",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://8229292874",
                ["WeaponTexture"] = "rbxassetid://8229131280",
                ["MeshVersion"] = 1
            },
            {
                ["Name"] = "Pumpkins",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://11430977671",
                ["WeaponTexture"] = "rbxassetid://11403661988"
            },
            {
                ["Name"] = "Webbed",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://100026282354194",
                ["WeaponTexture"] = "rbxassetid://83653604699336",
                ["MeshName"] = "Webbed",
                ["Offset"] = nil,
                ["Offset"] = CFrame.new(0, -0.0669479668, 0, 1, 0, 0, 0, 1, -1.4997599e-32, 0, -1.4997599e-32, 1)
            },
            {
                ["Name"] = "Pumpkincrest",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://103446034724207",
                ["WeaponTexture"] = "rbxassetid://116213400052802",
                ["MeshName"] = "Pumpkincrest",
                ["Offset"] = nil,
                ["Offset"] = CFrame.new(0, 0, 0) * CFrame.Angles(0, -1.5707963267948966, 0)
            },
            {
                ["Name"] = "Daisies",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://84837721020968",
                ["WeaponTexture"] = "rbxassetid://127881068591080",
                ["MeshVersion"] = 4
            },
            {
                ["Name"] = "Dandelions",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://104332901628861",
                ["WeaponTexture"] = "rbxassetid://83946758598671",
                ["MeshVersion"] = 4
            },
            {
                ["Name"] = "Wildflowers",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://107987871435107",
                ["WeaponTexture"] = "rbxassetid://104525549624921",
                ["MeshVersion"] = 4
            },
            {
                ["Name"] = "Roses",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://111439444377023",
                ["WeaponTexture"] = "rbxassetid://116219120690878",
                ["MeshVersion"] = 4
            },
            {
                ["Name"] = "Nightshade",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://97062130374407",
                ["WeaponTexture"] = "rbxassetid://90324161743238",
                ["MeshVersion"] = 4
            },
            {
                ["Name"] = "Ghost",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://100226698444698",
                ["WeaponTexture"] = "rbxassetid://00000000",
                ["MeshName"] = "Ghost",
                ["Offset"] = nil,
                ["Offset"] = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 0)
            },
            {
                ["Name"] = "Pumpkin Sprinkle",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://113913261406086",
                ["WeaponTexture"] = "rbxassetid://99426460079039"
            },
            {
                ["Name"] = "Christmas Mix",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://87739756808684",
                ["WeaponTexture"] = "rbxassetid://134768089221437",
                ["MeshVersion"] = 4
            },
            {
                ["Name"] = "Peach Rings",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://111847593843219",
                ["WeaponTexture"] = "rbxassetid://105383568361568",
                ["MeshVersion"] = 4
            }
        },
        ["Handgun"] = {
            {
                ["Name"] = "Default",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15027455853",
                ["ExcludeFromSpin"] = true,
                ["Owned"] = true,
                ["HideRarityTag"] = true
            },
            {
                ["Name"] = "Diamond",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://15027455747",
                ["WeaponTexture"] = "rbxassetid://6208148914"
            },
            {
                ["Name"] = "Flame",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://15027455645",
                ["WeaponTexture"] = "rbxassetid://6208148700"
            },
            {
                ["Name"] = "Ruby",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://15027454976",
                ["WeaponTexture"] = "rbxassetid://6694680825"
            },
            {
                ["Name"] = "Water",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://15027454609",
                ["WeaponTexture"] = "rbxassetid://6695384029"
            },
            {
                ["Name"] = "Cloudy",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://15027455974",
                ["WeaponTexture"] = "rbxassetid://7859594910"
            },
            {
                ["Name"] = "Checkers",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://15027456080",
                ["WeaponTexture"] = "rbxassetid://6208149074"
            },
            {
                ["Name"] = "Pastel Rainbow",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://15027455203",
                ["WeaponTexture"] = "rbxassetid://6691329860"
            },
            {
                ["Name"] = "Zebra",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://15027454149",
                ["WeaponTexture"] = "rbxassetid://6960592126"
            },
            {
                ["Name"] = "Static",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://15027454880",
                ["WeaponTexture"] = "rbxassetid://7859580148"
            },
            {
                ["Name"] = "Tiger",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://15027454750",
                ["WeaponTexture"] = "rbxassetid://7859579979"
            },
            {
                ["Name"] = "Red Snowflakes",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://75976144366254",
                ["WeaponTexture"] = "rbxassetid://89288319523417"
            },
            {
                ["Name"] = "Green Snowflakes",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://138679883667182",
                ["WeaponTexture"] = "rbxassetid://124142686479148"
            },
            {
                ["Name"] = "Blue Snowflakes",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://135229772175158",
                ["WeaponTexture"] = "rbxassetid://128563765194837"
            },
            {
                ["Name"] = "Floral",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://16060134233",
                ["WeaponTexture"] = "rbxassetid://16059710250"
            },
            {
                ["Name"] = "Cash",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://16060134361",
                ["WeaponTexture"] = "rbxassetid://16059710444"
            },
            {
                ["Name"] = "Blue",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15027456174",
                ["WeaponTexture"] = "rbxassetid://6203043255"
            },
            {
                ["Name"] = "Green",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15027455485",
                ["WeaponTexture"] = "rbxassetid://6203043195"
            },
            {
                ["Name"] = "Orange",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15027455337",
                ["WeaponTexture"] = "rbxassetid://6203043133"
            },
            {
                ["Name"] = "Yellow",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15027454465",
                ["WeaponTexture"] = "rbxassetid://6203043005"
            },
            {
                ["Name"] = "Red",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15027455078",
                ["WeaponTexture"] = "rbxassetid://6203043076"
            },
            {
                ["Name"] = "Pumpkins",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://11430977460",
                ["WeaponTexture"] = "rbxassetid://11403661988"
            },
            {
                ["Name"] = "Arachnid",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://123678346508086",
                ["WeaponTexture"] = "rbxassetid://103907201961612",
                ["MeshName"] = "Arachnid",
                ["Offset"] = nil,
                ["Offset"] = CFrame.new(0, -0.267261505, -0.0377057791, 0.999997854, -6.94853952e-10, 9.83730502e-7, -4.36557457e-10, 0.999997497, 7.30681631e-6, -9.82976076e-7, -7.3068145e-6, 1.00000072)
            },
            {
                ["Name"] = "Starry Blue",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://133518641332243",
                ["WeaponTexture"] = "rbxassetid://128166941308785"
            },
            {
                ["Name"] = "Starry Red",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://139045302061536",
                ["WeaponTexture"] = "rbxassetid://78366457493589"
            },
            {
                ["Name"] = "Starry Green",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://70962346989211",
                ["WeaponTexture"] = "rbxassetid://80080200155887"
            },
            {
                ["Name"] = "Rubber Ducky",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://103743166648961",
                ["WeaponTexture"] = "rbxassetid://85261598589596"
            },
            {
                ["Name"] = "Evil Rubber Ducky",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://120923327965693",
                ["WeaponTexture"] = "rbxassetid://88220389963148"
            },
            {
                ["Name"] = "Starry Night",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://100515015451786",
                ["WeaponTexture"] = "rbxassetid://100130445994440"
            },
            {
                ["Name"] = "Gold Plate",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://80705427767145",
                ["WeaponTexture"] = "rbxassetid://90837791128235"
            },
            {
                ["Name"] = "Veined Ice",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://85586891833627",
                ["WeaponTexture"] = "rbxassetid://132866303745428",
                ["MeshName"] = "Veined Ice",
                ["Offset"] = nil,
                ["Offset"] = CFrame.new()
            },
            {
                ["Name"] = "Daisies",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://79396335222962",
                ["WeaponTexture"] = "rbxassetid://126766003809302"
            },
            {
                ["Name"] = "Dandelions",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://105903887104911",
                ["WeaponTexture"] = "rbxassetid://131529664645547"
            },
            {
                ["Name"] = "Wildflowers",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://109958606471601",
                ["WeaponTexture"] = "rbxassetid://138321949044464"
            },
            {
                ["Name"] = "Roses",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://85685773608847",
                ["WeaponTexture"] = "rbxassetid://115532293954608"
            },
            {
                ["Name"] = "Nightshade",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://123575444664126",
                ["WeaponTexture"] = "rbxassetid://75554455340812"
            },
            {
                ["Name"] = "Christmas Mix",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://71251940404643",
                ["WeaponTexture"] = "rbxassetid://9762988755",
                ["MeshName"] = "Christmas Mix"
            },
            {
                ["Name"] = "Peach Rings",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://116016697954535",
                ["WeaponTexture"] = "rbxassetid://9762988755",
                ["MeshName"] = "Peach Rings"
            }
        },
        ["Knife"] = {
            {
                ["Name"] = "Default",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://11159767851",
                ["WeaponTexture"] = "rbxassetid://6646578393",
                ["Overlay"] = "rbxassetid://7844714970",
                ["ExcludeFromSpin"] = true,
                ["Owned"] = true,
                ["HideRarityTag"] = true,
                ["OverlayBG"] = true
            },
            {
                ["Name"] = "Diamond",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://6208148986",
                ["WeaponTexture"] = "rbxassetid://6547222858",
                ["Overlay"] = "rbxassetid://7844714970"
            },
            {
                ["Name"] = "Flame",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://6208148700",
                ["WeaponTexture"] = "rbxassetid://6547222763",
                ["Overlay"] = "rbxassetid://7844714970"
            },
            {
                ["Name"] = "Ruby",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://6694680825",
                ["WeaponTexture"] = "rbxassetid://6695320639",
                ["Overlay"] = "rbxassetid://7844714970"
            },
            {
                ["Name"] = "Water",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://6695384029",
                ["WeaponTexture"] = "rbxassetid://6695382218",
                ["Overlay"] = "rbxassetid://7844714970"
            },
            {
                ["Name"] = "Cloudy",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://7859594910",
                ["WeaponTexture"] = "rbxassetid://7859690429",
                ["Overlay"] = "rbxassetid://7844714970"
            },
            {
                ["Name"] = "Checkers",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://6208149074",
                ["WeaponTexture"] = "rbxassetid://6547222946",
                ["Overlay"] = "rbxassetid://7844714970"
            },
            {
                ["Name"] = "Pastel Rainbow",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://6691329860",
                ["WeaponTexture"] = "rbxassetid://6691378591",
                ["Overlay"] = "rbxassetid://7844714970"
            },
            {
                ["Name"] = "Zebra",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://6960592126",
                ["WeaponTexture"] = "rbxassetid://6960597975",
                ["Overlay"] = "rbxassetid://7844714970"
            },
            {
                ["Name"] = "Static",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://7859580148",
                ["WeaponTexture"] = "rbxassetid://7859690327",
                ["Overlay"] = "rbxassetid://7844714970"
            },
            {
                ["Name"] = "Tiger",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://7859579979",
                ["WeaponTexture"] = "rbxassetid://7859690232",
                ["Overlay"] = "rbxassetid://7844714970"
            },
            {
                ["Name"] = "Red Snowflakes",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://121079663785829",
                ["WeaponTexture"] = "rbxassetid://96941440565197",
                ["Overlay"] = "rbxassetid://7844714970"
            },
            {
                ["Name"] = "Green Snowflakes",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://105972626926517",
                ["WeaponTexture"] = "rbxassetid://72924242144178",
                ["Overlay"] = "rbxassetid://7844714970"
            },
            {
                ["Name"] = "Blue Snowflakes",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://96593630632159",
                ["WeaponTexture"] = "rbxassetid://110649837286059",
                ["Overlay"] = "rbxassetid://7844714970"
            },
            {
                ["Name"] = "Floral",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://16034992477",
                ["WeaponTexture"] = "rbxassetid://16060209910",
                ["Overlay"] = "rbxassetid://7844714970"
            },
            {
                ["Name"] = "Cash",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://16034992661",
                ["WeaponTexture"] = "rbxassetid://16060210094",
                ["Overlay"] = "rbxassetid://7844714970"
            },
            {
                ["Name"] = "Blue",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://6203043255",
                ["WeaponTexture"] = "rbxassetid://6547223023",
                ["Overlay"] = "rbxassetid://7844714970"
            },
            {
                ["Name"] = "Green",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://6203043195",
                ["WeaponTexture"] = "rbxassetid://6547222608",
                ["Overlay"] = "rbxassetid://7844714970"
            },
            {
                ["Name"] = "Orange",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://6203043133",
                ["WeaponTexture"] = "rbxassetid://6547222513",
                ["Overlay"] = "rbxassetid://7844714970"
            },
            {
                ["Name"] = "Yellow",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://6203043005",
                ["WeaponTexture"] = "rbxassetid://6547222296",
                ["Overlay"] = "rbxassetid://7844714970"
            },
            {
                ["Name"] = "Red",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://6203043076",
                ["WeaponTexture"] = "rbxassetid://6547222420",
                ["Overlay"] = "rbxassetid://7844714970"
            },
            {
                ["Name"] = "White Shard",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15028204120",
                ["WeaponTexture"] = "",
                ["MeshName"] = "White Shard"
            },
            {
                ["Name"] = "Purple Shard",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://15028204593",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Purple Shard"
            },
            {
                ["Name"] = "Green Shard",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://15028204837",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Green Shard"
            },
            {
                ["Name"] = "Blue Shard",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://15028205270",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Blue Shard"
            },
            {
                ["Name"] = "Red Shard",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://15028204280",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Red Shard"
            },
            {
                ["Name"] = "Granite Shard",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://15028205001",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Granite Shard"
            },
            {
                ["Name"] = "Laserite",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://15028204741",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Laserite"
            },
            {
                ["Name"] = "Raw Depressite",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://15028204483",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Raw Depressite"
            },
            {
                ["Name"] = "Glowing Happium",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://15028205115",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Glowing Happium"
            },
            {
                ["Name"] = "Pumpkins",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://11430977401",
                ["WeaponTexture"] = "rbxassetid://11403661988"
            },
            {
                ["Name"] = "Icicle",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://11864999681",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Icicle"
            },
            {
                ["Name"] = "Red Candy Cane",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://15687644952",
                ["WeaponTexture"] = "rbxassetid://15687466027",
                ["MeshName"] = "Candy Cane"
            },
            {
                ["Name"] = "Green Candy Cane",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://15687645072",
                ["WeaponTexture"] = "rbxassetid://15687479399",
                ["MeshName"] = "Green Candy Cane"
            },
            {
                ["Name"] = "Pineapple",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://17488227743",
                ["WeaponTexture"] = "rbxassetid://17487093200"
            },
            {
                ["Name"] = "Watermelon",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://17488227568",
                ["WeaponTexture"] = "rbxassetid://17487092285"
            },
            {
                ["Name"] = "Overgrowth",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://17488227961",
                ["WeaponTexture"] = "rbxassetid://17487093492"
            },
            {
                ["Name"] = "Bubbles",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://17488228032",
                ["WeaponTexture"] = "rbxassetid://17487093795"
            },
            {
                ["Name"] = "Shark",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://17488227653",
                ["WeaponTexture"] = "rbxassetid://17487092727"
            },
            {
                ["Name"] = "Spiderbone",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://100750118929375",
                ["WeaponTexture"] = "rbxassetid://94840547762370",
                ["MeshName"] = "Spiderbone",
                ["Offset"] = nil,
                ["Offset"] = CFrame.new(0, 0.103802204, -0.0974607468, 1, 0, 0, 0, 1, 0, 0, 0, 1)
            },
            {
                ["Name"] = "Starry Blue",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://129899024670656",
                ["WeaponTexture"] = "rbxassetid://108631271872234"
            },
            {
                ["Name"] = "Starry Red",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://121503494279019",
                ["WeaponTexture"] = "rbxassetid://123303657627037"
            },
            {
                ["Name"] = "Starry Green",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://136336672110420",
                ["WeaponTexture"] = "rbxassetid://115076965446014"
            },
            {
                ["Name"] = "Rubber Ducky",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://72474579144030",
                ["WeaponTexture"] = "rbxassetid://112898299136208"
            },
            {
                ["Name"] = "Evil Rubber Ducky",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://132250324365646",
                ["WeaponTexture"] = "rbxassetid://126392914965406"
            },
            {
                ["Name"] = "Starry Night",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://87022863149734",
                ["WeaponTexture"] = "rbxassetid://95218145624106"
            },
            {
                ["Name"] = "Gold Plate",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://139523848463285",
                ["WeaponTexture"] = "rbxassetid://137957707043751"
            },
            {
                ["Name"] = "Waffle Cone",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://72241194526025",
                ["WeaponTexture"] = "rbxassetid://119777139825391",
                ["MeshName"] = "Waffle Cone"
            },
            {
                ["Name"] = "Candy Corn",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://87144829320503",
                ["WeaponTexture"] = "rbxassetid://111856589940714",
                ["MeshName"] = "Candy Corn"
            },
            {
                ["Name"] = "Veined Ice",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://118591399481733",
                ["WeaponTexture"] = "rbxassetid://0000000",
                ["MeshName"] = "Veined Ice",
                ["Offset"] = nil,
                ["FrontStabOffset"] = nil,
                ["BackStabOffset"] = nil,
                ["Offset"] = CFrame.new(0, 0.5, 0.5) * CFrame.Angles(0, -3.141592653589793, 0),
                ["FrontStabOffset"] = CFrame.new(0, 0, -0.5) * CFrame.Angles(-0.7853981633974483, 0, 0),
                ["BackStabOffset"] = CFrame.new(0, 0, 0.5) * CFrame.Angles(0.7853981633974483, -3.141592653589793, 0)
            },
            {
                ["Name"] = "Daisies",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://130443126589820",
                ["WeaponTexture"] = "rbxassetid://102727634651853"
            },
            {
                ["Name"] = "Dandelions",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://110455875461804",
                ["WeaponTexture"] = "rbxassetid://121567088458922"
            },
            {
                ["Name"] = "Wildflowers",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://93893490645470",
                ["WeaponTexture"] = "rbxassetid://135194005875879"
            },
            {
                ["Name"] = "Roses",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://107910168358067",
                ["WeaponTexture"] = "rbxassetid://123563666123888"
            },
            {
                ["Name"] = "Nightshade",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://122262696670133",
                ["WeaponTexture"] = "rbxassetid://106719750090679"
            },
            {
                ["Name"] = "Rosethorn",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://83801426941120",
                ["WeaponTexture"] = "rbxassetid://87829987641174",
                ["MeshName"] = "Rosethorn"
            },
            {
                ["Name"] = "Ghost",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://83685764419492",
                ["WeaponTexture"] = "rbxassetid://0000000000",
                ["MeshName"] = "Ghost"
            },
            {
                ["Name"] = "Witches Broom",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://77329291020198",
                ["WeaponTexture"] = "rbxassetid://00000000",
                ["MeshName"] = "Witches Broom"
            },
            {
                ["Name"] = "Pumpkin Sprinkle",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://128756527954809",
                ["WeaponTexture"] = "rbxassetid://135194162017169"
            },
            {
                ["Name"] = "Royalblade",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://119314322675181",
                ["WeaponTexture"] = "rbxassetid://95387296523600"
            },
            {
                ["Name"] = "Gilded Icicle",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://119167791807745",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Gilded Icicle"
            },
            {
                ["Name"] = "Christmas Mix",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://85243036000066",
                ["WeaponTexture"] = "rbxassetid://97900445379895"
            },
            {
                ["Name"] = "Peach Rings",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://92026816817330",
                ["WeaponTexture"] = "rbxassetid://108652062680246"
            }
        },
        ["Shotgun"] = {
            {
                ["Name"] = "Default",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15023694868",
                ["WeaponTexture"] = "rbxassetid://7970501346",
                ["ExcludeFromSpin"] = true,
                ["Owned"] = true,
                ["HideRarityTag"] = true
            },
            {
                ["Name"] = "Diamond",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://15023694796",
                ["WeaponTexture"] = "rbxassetid://7863814302"
            },
            {
                ["Name"] = "Goldenbane",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://15023694606",
                ["WeaponTexture"] = "rbxassetid://7863811583"
            },
            {
                ["Name"] = "Blunderbuss",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://15023695071",
                ["WeaponTexture"] = "rbxassetid://7863812717"
            },
            {
                ["Name"] = "Flame",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://15023694660",
                ["WeaponTexture"] = "rbxassetid://6208148700"
            },
            {
                ["Name"] = "Ruby",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://15023694076",
                ["WeaponTexture"] = "rbxassetid://6694680825"
            },
            {
                ["Name"] = "Water",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://15023693881",
                ["WeaponTexture"] = "rbxassetid://6695384029"
            },
            {
                ["Name"] = "Cloudy",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://15023694954",
                ["WeaponTexture"] = "rbxassetid://7859594910"
            },
            {
                ["Name"] = "Checkers",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://15023695025",
                ["WeaponTexture"] = "rbxassetid://6208149074"
            },
            {
                ["Name"] = "Hazard",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://15023694490",
                ["WeaponTexture"] = "rbxassetid://7863813432"
            },
            {
                ["Name"] = "Ol\' Reliable",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://15023694439",
                ["WeaponTexture"] = "rbxassetid://7863811084"
            },
            {
                ["Name"] = "Pastel Rainbow",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://15023694321",
                ["WeaponTexture"] = "rbxassetid://6691329860"
            },
            {
                ["Name"] = "Zebra",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://15023693720",
                ["WeaponTexture"] = "rbxassetid://6960592126"
            },
            {
                ["Name"] = "Raider",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://15023694233",
                ["WeaponTexture"] = "rbxassetid://7863812140"
            },
            {
                ["Name"] = "Static",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://15023694035",
                ["WeaponTexture"] = "rbxassetid://7859580148"
            },
            {
                ["Name"] = "Tiger",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://15023693957",
                ["WeaponTexture"] = "rbxassetid://7859579979"
            },
            {
                ["Name"] = "Floral",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://16060133863",
                ["WeaponTexture"] = "rbxassetid://16034992477"
            },
            {
                ["Name"] = "Cash",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://16060133993",
                ["WeaponTexture"] = "rbxassetid://16059710444"
            },
            {
                ["Name"] = "Blue",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15023695122",
                ["WeaponTexture"] = "rbxassetid://6203043255"
            },
            {
                ["Name"] = "Green",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15023694544",
                ["WeaponTexture"] = "rbxassetid://6203043195"
            },
            {
                ["Name"] = "Orange",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15023694373",
                ["WeaponTexture"] = "rbxassetid://6203043133"
            },
            {
                ["Name"] = "Yellow",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15023693803",
                ["WeaponTexture"] = "rbxassetid://6203043005"
            },
            {
                ["Name"] = "Red",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15023694143",
                ["WeaponTexture"] = "rbxassetid://6203043076"
            },
            {
                ["Name"] = "Enforcer",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15023694735",
                ["WeaponTexture"] = "rbxassetid://9708559723"
            },
            {
                ["Name"] = "Red Snowflakes",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://70846782913358",
                ["WeaponTexture"] = "rbxassetid://89288319523417"
            },
            {
                ["Name"] = "Green Snowflakes",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://71012548909767",
                ["WeaponTexture"] = "rbxassetid://124142686479148"
            },
            {
                ["Name"] = "Blue Snowflakes",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://96087935848667",
                ["WeaponTexture"] = "rbxassetid://128563765194837"
            },
            {
                ["Name"] = "Pumpkins",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://11431005614",
                ["WeaponTexture"] = "rbxassetid://11403661988"
            },
            {
                ["Name"] = "Pineapple",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://17488231607",
                ["WeaponTexture"] = "rbxassetid://17487093069"
            },
            {
                ["Name"] = "Watermelon",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://17488231456",
                ["WeaponTexture"] = "rbxassetid://17487092170"
            },
            {
                ["Name"] = "Overgrowth",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://17488231735",
                ["WeaponTexture"] = "rbxassetid://17487093413"
            },
            {
                ["Name"] = "Waffle Cone",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://96829215706796",
                ["WeaponTexture"] = "rbxassetid://134260496439972"
            },
            {
                ["Name"] = "Bubbles",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://17488231821",
                ["WeaponTexture"] = "rbxassetid://17487093678"
            },
            {
                ["Name"] = "Shark",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://17488231525",
                ["WeaponTexture"] = "rbxassetid://17487092607"
            },
            {
                ["Name"] = "Arachnid",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://92878245574680",
                ["WeaponTexture"] = "rbxassetid://84985391357529",
                ["MeshName"] = "Arachnid",
                ["Offset"] = nil,
                ["Offset"] = CFrame.new(-0.0281457901, 0, -0.0043592453, 1, 0, 0, 0, 1, 0, 0, 0, 1)
            },
            {
                ["Name"] = "Starry Blue",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://114479172090592",
                ["WeaponTexture"] = "rbxassetid://135156277846973"
            },
            {
                ["Name"] = "Starry Red",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://119838743150402",
                ["WeaponTexture"] = "rbxassetid://120529292115412"
            },
            {
                ["Name"] = "Starry Green",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://101843212230892",
                ["WeaponTexture"] = "rbxassetid://113785928609720"
            },
            {
                ["Name"] = "Rubber Ducky",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://137802822159412",
                ["WeaponTexture"] = "rbxassetid://70447205478949"
            },
            {
                ["Name"] = "Evil Rubber Ducky",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://101715556511380",
                ["WeaponTexture"] = "rbxassetid://108575123525640"
            },
            {
                ["Name"] = "Starry Night",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://123548381966281",
                ["WeaponTexture"] = "rbxassetid://104901337394551"
            },
            {
                ["Name"] = "Gold Plate",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://83123707177620",
                ["WeaponTexture"] = "rbxassetid://133725577287548"
            },
            {
                ["Name"] = "Veined Ice",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://126164923154711",
                ["WeaponTexture"] = "rbxassetid://0000000000",
                ["MeshName"] = "Veined Ice",
                ["Offset"] = nil,
                ["Offset"] = CFrame.new()
            },
            {
                ["Name"] = "Daisies",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://130554230361626",
                ["WeaponTexture"] = "rbxassetid://78530928181185"
            },
            {
                ["Name"] = "Dandelions",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://130602621460924",
                ["WeaponTexture"] = "rbxassetid://122605269685298"
            },
            {
                ["Name"] = "Wildflowers",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://136246745360308",
                ["WeaponTexture"] = "rbxassetid://76493982913035"
            },
            {
                ["Name"] = "Roses",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://118704510450771",
                ["WeaponTexture"] = "rbxassetid://94063062891646"
            },
            {
                ["Name"] = "Nightshade",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://106962948516670",
                ["WeaponTexture"] = "rbxassetid://70857599221317"
            },
            {
                ["Name"] = "Ghost",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://74117740203212",
                ["WeaponTexture"] = "rbxassetid://0000000000",
                ["MeshName"] = "Ghost"
            },
            {
                ["Name"] = "Pumpkin Sprinkle",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://136299636045365",
                ["WeaponTexture"] = "rbxassetid://108075424195425"
            },
            {
                ["Name"] = "Steampunk",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://129288167551926",
                ["WeaponTexture"] = "rbxassetid://96040885916912",
                ["MeshName"] = "Steampunk"
            },
            {
                ["Name"] = "Christmas Mix",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://129993621774429",
                ["WeaponTexture"] = "rbxassetid://94663364027166"
            },
            {
                ["Name"] = "Peach Rings",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://98909796287060",
                ["WeaponTexture"] = "rbxassetid://87011422809633"
            }
        },
        ["Katana"] = {
            {
                ["Name"] = "Default",
                ["Rarity"] = "Common",
                ["WeaponTexture"] = "http://www.roblox.com/asset/?id=11442524",
                ["Overlay"] = "rbxassetid://7844715098",
                ["ExcludeFromSpin"] = true,
                ["Owned"] = true,
                ["HideRarityTag"] = true,
                ["OverlayBG"] = true,
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Diamond",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://11330792971",
                ["WeaponTexture"] = "rbxassetid://9845430979"
            },
            {
                ["Name"] = "Flame",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://6208148700",
                ["WeaponTexture"] = "rbxassetid://6674904005",
                ["Overlay"] = "rbxassetid://7844715098",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Ruby",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://11330792139",
                ["WeaponTexture"] = "rbxassetid://9845428789"
            },
            {
                ["Name"] = "Water",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://6695384029",
                ["WeaponTexture"] = "rbxassetid://6695382312",
                ["Overlay"] = "rbxassetid://7844715098",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Cloudy",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://11330793080",
                ["WeaponTexture"] = "rbxassetid://9845427806"
            },
            {
                ["Name"] = "Red Death",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://11330792749",
                ["WeaponTexture"] = "rbxassetid://9845426013"
            },
            {
                ["Name"] = "Checkers",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://11330793156",
                ["WeaponTexture"] = "rbxassetid://9845409211"
            },
            {
                ["Name"] = "Pastel Rainbow",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://6691329860",
                ["WeaponTexture"] = "rbxassetid://6691378668",
                ["Overlay"] = "rbxassetid://7844715098",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Zebra",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://6960592126",
                ["WeaponTexture"] = "rbxassetid://6960598728",
                ["Overlay"] = "rbxassetid://7844715098",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Static",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://11330792079",
                ["WeaponTexture"] = "rbxassetid://9845408010"
            },
            {
                ["Name"] = "Tiger",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://11330792034",
                ["WeaponTexture"] = "rbxassetid://9845406811"
            },
            {
                ["Name"] = "Noob",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://11330792818",
                ["WeaponTexture"] = "rbxassetid://9845405548"
            },
            {
                ["Name"] = "Blue",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://6203043255",
                ["WeaponTexture"] = "rbxassetid://6674922353",
                ["Overlay"] = "rbxassetid://7844715098",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Green",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://6203043195",
                ["WeaponTexture"] = "rbxassetid://6674922194",
                ["Overlay"] = "rbxassetid://7844715098",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Orange",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://6203043133",
                ["WeaponTexture"] = "rbxassetid://6674922147",
                ["Overlay"] = "rbxassetid://7844715098",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Yellow",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://6203043005",
                ["WeaponTexture"] = "rbxassetid://6674922034",
                ["Overlay"] = "rbxassetid://7844715098",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Red",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://6203043076",
                ["WeaponTexture"] = "rbxassetid://6743073162",
                ["Overlay"] = "rbxassetid://7844715098",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Red Snowflakes",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://135090200688828",
                ["WeaponTexture"] = "rbxassetid://111514328151986",
                ["Overlay"] = "rbxassetid://7844715098",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Green Snowflakes",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://90888462617338",
                ["WeaponTexture"] = "rbxassetid://127787269056891",
                ["Overlay"] = "rbxassetid://7844715098",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Blue Snowflakes",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://85683029979530",
                ["WeaponTexture"] = "rbxassetid://71212940785955",
                ["Overlay"] = "rbxassetid://7844715098",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Floral",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://16034992477",
                ["WeaponTexture"] = "rbxassetid://16060213959",
                ["Overlay"] = "rbxassetid://7844715098",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Cash",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://16034992661",
                ["WeaponTexture"] = "rbxassetid://16060214117",
                ["Overlay"] = "rbxassetid://7844715098",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Waffle Cone",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://77982607882796",
                ["WeaponTexture"] = "rbxassetid://102243964828078"
            },
            {
                ["Name"] = "Refined Black",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://11330792683",
                ["WeaponTexture"] = "rbxassetid://9845396877"
            },
            {
                ["Name"] = "Refined Blue",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://11330792588",
                ["WeaponTexture"] = "rbxassetid://9845391008"
            },
            {
                ["Name"] = "Refined Green",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://11330792552",
                ["WeaponTexture"] = "rbxassetid://9845393353"
            },
            {
                ["Name"] = "Refined Orange",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://11330792478",
                ["WeaponTexture"] = "rbxassetid://9845394590"
            },
            {
                ["Name"] = "Refined Red",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://11330792393",
                ["WeaponTexture"] = "rbxassetid://9845389166"
            },
            {
                ["Name"] = "Refined White",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://11330792315",
                ["WeaponTexture"] = "rbxassetid://9845395826"
            },
            {
                ["Name"] = "Refined Yellow",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://11330792217",
                ["WeaponTexture"] = "rbxassetid://9845392168"
            },
            {
                ["Name"] = "Wooden Bokken",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://11330791958",
                ["WeaponTexture"] = "rbxassetid://9845398268"
            },
            {
                ["Name"] = "Matrix",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://11330792898",
                ["WeaponTexture"] = "rbxassetid://9845402857"
            },
            {
                ["Name"] = "Pumpkins",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://11431023946",
                ["WeaponTexture"] = "rbxassetid://11404116205"
            },
            {
                ["Name"] = "Candy Cane",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://11876122295",
                ["WeaponTexture"] = "rbxassetid://11876103849"
            },
            {
                ["Name"] = "Arachnid",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://123984783270320",
                ["WeaponTexture"] = "rbxassetid://109991219407220",
                ["MeshName"] = "Arachnid"
            },
            {
                ["Name"] = "Starry Blue",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://106490135591827",
                ["WeaponTexture"] = "rbxassetid://124575206173837",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Starry Red",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://116909858064281",
                ["WeaponTexture"] = "rbxassetid://104223718395028",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Starry Green",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://104947019863916",
                ["WeaponTexture"] = "rbxassetid://107101156817448",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Rubber Ducky",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://132788258445701",
                ["WeaponTexture"] = "rbxassetid://115370864484343",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Evil Rubber Ducky",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://121921087175753",
                ["WeaponTexture"] = "rbxassetid://115378832217043",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Starry Night",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://126844854106092",
                ["WeaponTexture"] = "rbxassetid://121673011877032",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Gold Plate",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://114917118186100",
                ["WeaponTexture"] = "rbxassetid://110294602340421",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Daisies",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://98479562080950",
                ["WeaponTexture"] = "rbxassetid://96273029654477",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Dandelions",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://83181513611197",
                ["WeaponTexture"] = "rbxassetid://124576878563185",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Roses",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://122988709739205",
                ["WeaponTexture"] = "rbxassetid://77782628846052",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Wildflowers",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://97835965980040",
                ["WeaponTexture"] = "rbxassetid://83302377304058",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Nightshade",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://76901493921457",
                ["WeaponTexture"] = "rbxassetid://73610868865817",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Jack-o-lantern",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://131988581184215",
                ["WeaponTexture"] = "rbxassetid://124260230145392",
                ["MeshName"] = "Jack-o-lantern"
            },
            {
                ["Name"] = "Ghost",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://110442883026389",
                ["WeaponTexture"] = "rbxassetid://0000000000",
                ["MeshName"] = "Ghost"
            },
            {
                ["Name"] = "Pumpkin Sprinkle",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://72504846748693",
                ["WeaponTexture"] = "rbxassetid://107407351683137",
                ["UseLegacyMesh"] = true
            },
            {
                ["Name"] = "Gingerbread",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://130359904565491",
                ["WeaponTexture"] = "rbxassetid://00000000000",
                ["MeshName"] = "Gingerbread",
                ["Offset"] = nil,
                ["Offset"] = CFrame.Angles(1.5707963267948966, 3.141592653589793, 0)
            },
            {
                ["Name"] = "Christmas Mix",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://117838284109775",
                ["WeaponTexture"] = "rbxassetid://76183071914157"
            },
            {
                ["Name"] = "Peach Rings",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://82799829862075",
                ["WeaponTexture"] = "rbxassetid://115019713027760"
            }
        },
        ["Branch"] = {
            {
                ["Name"] = "Default",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://6330114391",
                ["WeaponTexture"] = "rbxassetid://1864435953",
                ["ExcludeFromSpin"] = true,
                ["Owned"] = true,
                ["HideRarityTag"] = true
            },
            {
                ["Name"] = "Pencil",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://16060134117",
                ["WeaponTexture"] = "rbxassetid://16059863256",
                ["MeshName"] = "Pencil"
            },
            {
                ["Name"] = "Bamboo",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://16060134865",
                ["WeaponTexture"] = "rbxassetid://16059863276",
                ["MeshName"] = "Bamboo"
            },
            {
                ["Name"] = "Cloudy",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://15023536059",
                ["WeaponTexture"] = "rbxassetid://7859594910"
            },
            {
                ["Name"] = "Cash",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://16060134542",
                ["WeaponTexture"] = "rbxassetid://16059710444"
            },
            {
                ["Name"] = "Waffle Cone",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://123685504880909",
                ["WeaponTexture"] = "rbxassetid://110332448952989"
            },
            {
                ["Name"] = "Fried Chicken",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://132736818154564",
                ["WeaponTexture"] = "rbxassetid://102371509620028",
                ["MeshName"] = "Fried Chicken"
            },
            {
                ["Name"] = "Blue",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15023536165",
                ["WeaponTexture"] = "rbxassetid://6203043255"
            },
            {
                ["Name"] = "Green",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15023535950",
                ["WeaponTexture"] = "rbxassetid://6203043195"
            },
            {
                ["Name"] = "Orange",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15023535861",
                ["WeaponTexture"] = "rbxassetid://6203043133"
            },
            {
                ["Name"] = "Yellow",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15023535491",
                ["WeaponTexture"] = "rbxassetid://6203043005"
            },
            {
                ["Name"] = "Red",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://15023535769",
                ["WeaponTexture"] = "rbxassetid://6203043076"
            },
            {
                ["Name"] = "Red Snowflakes",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://111814655271862",
                ["WeaponTexture"] = "rbxassetid://89288319523417"
            },
            {
                ["Name"] = "Green Snowflakes",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://102132820633140",
                ["WeaponTexture"] = "rbxassetid://124142686479148"
            },
            {
                ["Name"] = "Blue Snowflakes",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://94292609043377",
                ["WeaponTexture"] = "rbxassetid://128563765194837"
            },
            {
                ["Name"] = "Floral",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://16060134454",
                ["WeaponTexture"] = "rbxassetid://16034992477"
            },
            {
                ["Name"] = "Zebra",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://15023535390",
                ["WeaponTexture"] = "rbxassetid://6960592126"
            },
            {
                ["Name"] = "Static",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://15023535683",
                ["WeaponTexture"] = "rbxassetid://7859580148"
            },
            {
                ["Name"] = "Tiger",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://15023535588",
                ["WeaponTexture"] = "rbxassetid://7859579979"
            },
            {
                ["Name"] = "Pumpkins",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://11430967374",
                ["WeaponTexture"] = "rbxassetid://11430975067"
            },
            {
                ["Name"] = "Candy Cane",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://11876043921",
                ["WeaponTexture"] = "rbxassetid://11876024283"
            },
            {
                ["Name"] = "Cursed",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://81639950651871",
                ["WeaponTexture"] = "rbxassetid://106523981207024",
                ["MeshName"] = "Cursed"
            },
            {
                ["Name"] = "Nutcracker",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://85385888054179",
                ["WeaponTexture"] = "rbxassetid://76822755218731",
                ["MeshName"] = "Nutcracker"
            },
            {
                ["Name"] = "Yule Log",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://94064546034761",
                ["WeaponTexture"] = "rbxassetid://73525176210336",
                ["MeshName"] = "Yule Log"
            },
            {
                ["Name"] = "Starry Blue",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://86331125944986",
                ["WeaponTexture"] = "rbxassetid://134835991726071"
            },
            {
                ["Name"] = "Starry Red",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://104758148377576",
                ["WeaponTexture"] = "rbxassetid://96424615666103"
            },
            {
                ["Name"] = "Starry Green",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://87883876680064",
                ["WeaponTexture"] = "rbxassetid://90911250256121"
            },
            {
                ["Name"] = "Rubber Ducky",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://77885650182320",
                ["WeaponTexture"] = "rbxassetid://130745458433387"
            },
            {
                ["Name"] = "Evil Rubber Ducky",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://77726548722205",
                ["WeaponTexture"] = "rbxassetid://133560269621451"
            },
            {
                ["Name"] = "Starry Night",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://100774474239102",
                ["WeaponTexture"] = "rbxassetid://88768108933647"
            },
            {
                ["Name"] = "Gold Plate",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://102690591663830",
                ["WeaponTexture"] = "rbxassetid://121435892938258"
            },
            {
                ["Name"] = "Pumpkincrest",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://128224825416243",
                ["WeaponTexture"] = "rbxassetid://120937066588493",
                ["MeshName"] = "Pumpkincrest"
            },
            {
                ["Name"] = "Daisies",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://81520748290568",
                ["WeaponTexture"] = "rbxassetid://78530928181185"
            },
            {
                ["Name"] = "Dandelions",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://89225385517060",
                ["WeaponTexture"] = "rbxassetid://122605269685298"
            },
            {
                ["Name"] = "Wildflowers",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://92065372474553",
                ["WeaponTexture"] = "rbxassetid://76493982913035"
            },
            {
                ["Name"] = "Roses",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://74166226008672",
                ["WeaponTexture"] = "rbxassetid://94063062891646"
            },
            {
                ["Name"] = "Nightshade",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://124282177440699",
                ["WeaponTexture"] = "rbxassetid://70857599221317"
            },
            {
                ["Name"] = "Ghost",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://124933719236135",
                ["WeaponTexture"] = "rbxassetid://0000000000",
                ["MeshName"] = "Ghost"
            },
            {
                ["Name"] = "Pumpkin Sprinkle",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://98574154738340",
                ["WeaponTexture"] = "rbxassetid://131502831814706"
            },
            {
                ["Name"] = "Crane",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://110351660839835",
                ["WeaponTexture"] = "rbxassetid://86959954580275",
                ["MeshName"] = "Crane"
            },
            {
                ["Name"] = "Christmas Mix",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://97111530595646",
                ["WeaponTexture"] = "rbxassetid://70822904947820"
            },
            {
                ["Name"] = "Peach Rings",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://140141090945182",
                ["WeaponTexture"] = "rbxassetid://136723905901874"
            }
        },
        ["Spear"] = {
            {
                ["Name"] = "Default",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://13408990975",
                ["WeaponTexture"] = "rbxassetid://6646578393",
                ["ExcludeFromSpin"] = true,
                ["Owned"] = true,
                ["HideRarityTag"] = true
            },
            {
                ["Name"] = "Blue",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://13409031749",
                ["WeaponTexture"] = "rbxassetid://6547223023"
            },
            {
                ["Name"] = "Green",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://13409031666",
                ["WeaponTexture"] = "rbxassetid://6547222608"
            },
            {
                ["Name"] = "Orange",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://13409031601",
                ["WeaponTexture"] = "rbxassetid://6547222513"
            },
            {
                ["Name"] = "Yellow",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://13409032220",
                ["WeaponTexture"] = "rbxassetid://6547222296"
            },
            {
                ["Name"] = "Red",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://13409032306",
                ["WeaponTexture"] = "rbxassetid://6547222420"
            },
            {
                ["Name"] = "Red Snowflakes",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://87398355102024",
                ["WeaponTexture"] = "rbxassetid://96941440565197"
            },
            {
                ["Name"] = "Green Snowflakes",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://82748889167636",
                ["WeaponTexture"] = "rbxassetid://72924242144178"
            },
            {
                ["Name"] = "Blue Snowflakes",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://116697736436976",
                ["WeaponTexture"] = "rbxassetid://110649837286059"
            },
            {
                ["Name"] = "Pumpkins",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://11430977326",
                ["WeaponTexture"] = "rbxassetid://11403661988"
            },
            {
                ["Name"] = "Arachnid",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://103723067509448",
                ["WeaponTexture"] = "rbxassetid://91064741566800",
                ["MeshName"] = "Arachnid",
                ["Offset"] = nil,
                ["Offset"] = CFrame.new(-0.0637669563, 0.608860731, 0.539302826, 1, -5.26835819e-9, -5.26835819e-9, 5.26837018e-9, 1.00000012, 2.2649765e-6, 5.2683462e-9, -2.2649765e-6, 1.00000012)
            },
            {
                ["Name"] = "Starry Blue",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://114962619420825",
                ["WeaponTexture"] = "rbxassetid://108631271872234"
            },
            {
                ["Name"] = "Starry Red",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://137773383203896",
                ["WeaponTexture"] = "rbxassetid://123303657627037"
            },
            {
                ["Name"] = "Starry Green",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://134470093902761",
                ["WeaponTexture"] = "rbxassetid://115076965446014"
            },
            {
                ["Name"] = "Rubber Ducky",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://115458327201018",
                ["WeaponTexture"] = "rbxassetid://112898299136208"
            },
            {
                ["Name"] = "Evil Rubber Ducky",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://140022037343917",
                ["WeaponTexture"] = "rbxassetid://126392914965406"
            },
            {
                ["Name"] = "Starry Night",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://116912776741456",
                ["WeaponTexture"] = "rbxassetid://95218145624106"
            },
            {
                ["Name"] = "Gold Plate",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://116008760688187",
                ["WeaponTexture"] = "rbxassetid://137957707043751"
            },
            {
                ["Name"] = "Waffle Cone",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://114113445032288",
                ["WeaponTexture"] = "rbxassetid://98571053790623",
                ["MeshName"] = "Waffle Cone",
                ["Offset"] = nil,
                ["Offset"] = CFrame.new(0, 1.75, 1.75) * CFrame.Angles(-2.356194490192345, 0, 0)
            },
            {
                ["Name"] = "Pumpkincrest",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://71340161223842",
                ["WeaponTexture"] = "rbxassetid://117068980429332",
                ["MeshName"] = "Pumpkincrest"
            },
            {
                ["Name"] = "Long Pencil",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://129698775203485",
                ["WeaponTexture"] = "rbxassetid://108569184849361",
                ["MeshName"] = "Long Pencil",
                ["Offset"] = nil,
                ["Offset"] = CFrame.Angles(0, 0, 3.141592653589793)
            },
            {
                ["Name"] = "Daisies",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://136113800223722",
                ["WeaponTexture"] = "rbxassetid://102727634651853"
            },
            {
                ["Name"] = "Dandelions",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://73380653811659",
                ["WeaponTexture"] = "rbxassetid://121567088458922"
            },
            {
                ["Name"] = "Wildflowers",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://96103585516839",
                ["WeaponTexture"] = "rbxassetid://135194005875879"
            },
            {
                ["Name"] = "Roses",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://136273038901607",
                ["WeaponTexture"] = "rbxassetid://123563666123888"
            },
            {
                ["Name"] = "Nightshade",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://135016244188384",
                ["WeaponTexture"] = "rbxassetid://106719750090679"
            },
            {
                ["Name"] = "Ghost",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://78312475331954",
                ["WeaponTexture"] = "rbxassetid://0000000000",
                ["MeshName"] = "Ghost"
            },
            {
                ["Name"] = "Pumpkin Sprinkle",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://106268126093117",
                ["WeaponTexture"] = "rbxassetid://135194162017169"
            },
            {
                ["Name"] = "Icicle",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://124832691755609",
                ["WeaponTexture"] = "rbxassetid://000000",
                ["MeshName"] = "Icicle",
                ["Offset"] = nil,
                ["Offset"] = CFrame.new(0, 1.8, 1.8) * CFrame.Angles(-0.5235987755982988, 0, 0)
            },
            {
                ["Name"] = "Christmas Mix",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://107912085845342",
                ["WeaponTexture"] = "rbxassetid://9762988755",
                ["MeshName"] = "Christmas Mix",
                ["Offset"] = nil,
                ["Offset"] = CFrame.new(0, 1.65, 1.65, -1, -2.12813035e-7, 6.18172393e-8, 1.06770166e-7, -0.707106829, -0.707106769, 1.94192921e-7, -0.707106769, 0.707106829)
            },
            {
                ["Name"] = "Peach Rings",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://80638640762910",
                ["WeaponTexture"] = "rbxassetid://9762988755",
                ["MeshName"] = "Peach Rings",
                ["Offset"] = nil,
                ["Offset"] = CFrame.new(0, 1.65, 1.65, -1, -2.12813035e-7, 6.18172393e-8, 1.06770166e-7, -0.707106829, -0.707106769, 1.94192921e-7, -0.707106769, 0.707106829)
            }
        },
        ["Chain"] = {
            {
                ["Name"] = "Default",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://72271534506231",
                ["ExcludeFromSpin"] = true,
                ["Owned"] = true,
                ["HideRarityTag"] = true
            },
            {
                ["Name"] = "Red",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://108713568059324"
            },
            {
                ["Name"] = "White",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://94142733454797"
            },
            {
                ["Name"] = "Orange",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://100106838445692"
            },
            {
                ["Name"] = "Green",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://125368383997684"
            },
            {
                ["Name"] = "Blue",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://76467466866261"
            },
            {
                ["Name"] = "Black",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://89175458699111"
            },
            {
                ["Name"] = "Purple",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://90148075863447"
            },
            {
                ["Name"] = "Noob",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://139416240896704"
            },
            {
                ["Name"] = "Strawberry Split",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://83410012208541"
            },
            {
                ["Name"] = "Pumpkins",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://11430977555",
                ["WeaponTexture"] = "rbxassetid://11403661988"
            },
            {
                ["Name"] = "Jack-o-lantern",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://103552475602740"
            },
            {
                ["Name"] = "Ghost",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://128554598135668",
                ["WeaponTexture"] = "rbxassetid://0000000000",
                ["MeshName"] = "Ghost"
            },
            {
                ["Name"] = "Wilted Tree",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://107030001233510",
                ["IgnoreSourceOffset"] = true
            },
            {
                ["Name"] = "Christmas Mix",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://112656007922617",
                ["WeaponTexture"] = "rbxassetid://92963016211602",
                ["MeshName"] = "Christmas Mix"
            },
            {
                ["Name"] = "Peach Rings",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://97530825382412",
                ["WeaponTexture"] = "rbxassetid://84060511318875",
                ["MeshName"] = "Peach Rings"
            }
        },
        ["Packed Ice"] = {
            {
                ["Name"] = "Default",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://8352238475",
                ["WeaponTexture"] = "",
                ["MeshId"] = "",
                ["Color"] = nil,
                ["Owned"] = true,
                ["HideRarityTag"] = true,
                ["Color"] = Color3.fromRGB(152, 194, 219)
            },
            {
                ["Name"] = "Gilded",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://11864999568",
                ["WeaponTexture"] = "",
                ["MeshId"] = "",
                ["Color"] = nil,
                ["Color"] = Color3.fromRGB(239, 184, 56)
            },
            {
                ["Name"] = "Radioactive",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://15734481635",
                ["WeaponTexture"] = "",
                ["MeshId"] = "",
                ["Color"] = nil,
                ["Color"] = Color3.fromRGB(0, 255, 0)
            },
            {
                ["Name"] = "Muddy",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://15687775745",
                ["WeaponTexture"] = "",
                ["MeshId"] = "",
                ["Color"] = nil,
                ["Material"] = "Pebble",
                ["Color"] = Color3.fromRGB(105, 64, 40)
            },
            {
                ["Name"] = "Strawberry",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://112890553161374",
                ["WeaponTexture"] = "",
                ["MeshId"] = "",
                ["Color"] = nil,
                ["Material"] = "Snow",
                ["Color"] = Color3.fromRGB(254, 150, 192)
            },
            {
                ["Name"] = "Subspace",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://81902691790364",
                ["WeaponTexture"] = "",
                ["MeshId"] = "",
                ["Color"] = nil,
                ["Material"] = "Plastic",
                ["MeshName"] = "Subspace",
                ["Color"] = Color3.fromRGB(170, 85, 255)
            },
            {
                ["Name"] = "Diamondfrost",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://104049867249108",
                ["WeaponTexture"] = "",
                ["MeshId"] = "",
                ["Color"] = nil,
                ["MeshName"] = "Diamondfrost",
                ["Color"] = Color3.fromRGB(163, 162, 165)
            },
            {
                ["Name"] = "Opal",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://110123035808245",
                ["WeaponTexture"] = "",
                ["MeshId"] = "",
                ["Color"] = nil,
                ["MeshName"] = "Opal",
                ["Color"] = Color3.fromRGB(163, 162, 165)
            },
            {
                ["Name"] = "Orion",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://133702613021660",
                ["WeaponTexture"] = "",
                ["MeshId"] = "",
                ["Color"] = nil,
                ["MeshName"] = "Orion",
                ["Color"] = Color3.fromRGB(163, 162, 165)
            }
        },
        ["Sign"] = {
            {
                ["Name"] = "Default",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://11157727720",
                ["ImageColor3"] = nil,
                ["ExcludeFromSpin"] = true,
                ["Owned"] = true,
                ["HideRarityTag"] = true,
                ["MeshId"] = "",
                ["ImageColor3"] = { 0.6274509803921569, 0.37254901960784315, 0.20784313725490197 }
            },
            {
                ["Name"] = "Blue",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://11157727720",
                ["ImageColor3"] = nil,
                ["MeshId"] = "",
                ["ImageColor3"] = { 0.7176470588235294, 0.8941176470588236, 1 }
            },
            {
                ["Name"] = "Red",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://11157727720",
                ["ImageColor3"] = nil,
                ["MeshId"] = "",
                ["ImageColor3"] = { 1, 0.6274509803921569, 0.6352941176470588 }
            },
            {
                ["Name"] = "Green",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://11157727720",
                ["ImageColor3"] = nil,
                ["MeshId"] = "",
                ["ImageColor3"] = { 0.7764705882352941, 1, 0.7411764705882353 }
            },
            {
                ["Name"] = "Purple",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://11157727720",
                ["ImageColor3"] = nil,
                ["MeshId"] = "",
                ["ImageColor3"] = { 0.6666666666666666, 0.6666666666666666, 1 }
            },
            {
                ["Name"] = "Pink",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://11157727720",
                ["ImageColor3"] = nil,
                ["MeshId"] = "",
                ["ImageColor3"] = { 1, 0.6666666666666666, 1 }
            },
            {
                ["Name"] = "Diamond Plate",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://8179588917",
                ["ImageColor3"] = nil,
                ["MeshId"] = "",
                ["Material"] = "DiamondPlate",
                ["ImageColor3"] = { 0.6392156862745098, 0.6352941176470588, 0.6470588235294118 }
            },
            {
                ["Name"] = "Corroded Metal",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://8179589547",
                ["ImageColor3"] = nil,
                ["MeshId"] = "",
                ["Material"] = "CorrodedMetal",
                ["ImageColor3"] = { 0.6392156862745098, 0.6352941176470588, 0.6470588235294118 }
            },
            {
                ["Name"] = "Arrow",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://13408846500",
                ["WeaponTexture"] = "rbxassetid://250800930",
                ["MeshId"] = "rbxassetid://13408329637",
                ["GripC1"] = nil,
                ["DisplaySize"] = Vector3.new(4, 2, 0.3),
                ["Color"] = nil,
                ["DisplayC1"] = nil,
                ["AnimationId"] = "rbxassetid://13408292115",
                ["GripC1"] = CFrame.new(-1.63677216, -1.01206398, -1.13106728, 0.441366196, 0.872146785, 0.211084127, 0.173582524, -0.313776791, 0.933495402, 0.880378067, -0.375372708, -0.289879799),
                ["Color"] = Color3.new(0.761791, 0.769253, 0.769253),
                ["DisplayC1"] = CFrame.new(0, 0, 0)
            },
            {
                ["Name"] = "A-Frame",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://129044666232662",
                ["WeaponTexture"] = "rbxassetid://109697088748047",
                ["MeshId"] = "rbxassetid://80552490963221",
                ["GripC1"] = nil,
                ["DisplayC1"] = nil,
                ["PlacementC1"] = nil,
                ["GripC1"] = CFrame.new(0, -1.5, -0.5) * CFrame.Angles(-1.5707963267948966, 0, 0),
                ["DisplayC1"] = CFrame.new(0, -0.25, 0.4) * CFrame.Angles(-0.2617993877991494, 0, 0),
                ["PlacementC1"] = CFrame.new(0, -0.1, 0)
            },
            {
                ["Name"] = "Riot Shield",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://3839186656",
                ["WeaponTexture"] = "rbxassetid://127235988",
                ["MeshId"] = "rbxassetid://82265009",
                ["DisplayC1"] = nil,
                ["DisplayC1"] = CFrame.new(0, 0, 0.7)
            },
            {
                ["Name"] = "Easel",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://98648539670638",
                ["WeaponTexture"] = "rbxassetid://88340573767875",
                ["MeshId"] = "rbxassetid://128151781058170",
                ["GripC1"] = nil,
                ["DisplayC1"] = nil,
                ["PlacementC1"] = nil,
                ["GripC1"] = CFrame.new(0, -1, -0.5) * CFrame.Angles(-1.5707963267948966, 0, 0),
                ["DisplayC1"] = CFrame.new(0, -0.75, 0.25) * CFrame.Angles(-0.3490658503988659, 0, 0),
                ["PlacementC1"] = CFrame.new(0, 1, 0)
            },
            {
                ["Name"] = "Poster",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://14924558543",
                ["WeaponTexture"] = "",
                ["MeshId"] = "rbxassetid://134509086058975",
                ["DisplayC1"] = nil,
                ["DisplaySize"] = Vector3.new(3, 2.5, 0.2),
                ["Offset"] = Vector3.new(0, -1, -0.2),
                ["ImageColor3"] = nil,
                ["PlacementC1"] = nil,
                ["DisplayC1"] = CFrame.new(0, 1, 0.2),
                ["ImageColor3"] = { 1, 1, 1 },
                ["PlacementC1"] = CFrame.new(0, 0.5, 0)
            },
            {
                ["Name"] = "Snowman",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://8350497260",
                ["WeaponTexture"] = "rbxassetid://8351552053",
                ["MeshId"] = "rbxassetid://8351665544",
                ["GripC1"] = nil,
                ["DisplayC1"] = nil,
                ["Scale"] = Vector3.new(0.8, 0.8, 0.8),
                ["GripC1"] = CFrame.new(0, -1, -1) * CFrame.Angles(-1.5707963267948966, 0, 0),
                ["DisplayC1"] = CFrame.new(0, -2, 0.8)
            },
            {
                ["Name"] = "Christmas Tree",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://11876290964",
                ["WeaponTexture"] = "rbxassetid://11875729327",
                ["MeshId"] = "rbxassetid://11875729319",
                ["DisplayC1"] = nil,
                ["Scale"] = Vector3.new(0.8, 0.8, 0.8),
                ["Offset"] = Vector3.new(0, 1.5, -1),
                ["DisplayC1"] = CFrame.new(0, -2.5, 2.5)
            },
            {
                ["Name"] = "Paper Tree",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://93445791437278",
                ["WeaponTexture"] = "rbxassetid://82613548694466",
                ["MeshId"] = "rbxassetid://11875729319",
                ["DisplayC1"] = nil,
                ["Scale"] = Vector3.new(0.8, 0.8, 0.8),
                ["Offset"] = Vector3.new(0, 1.5, -1),
                ["DisplayC1"] = CFrame.new(0, -2.5, 2.5)
            },
            {
                ["Name"] = "Gingerbread Man",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://15686686551",
                ["WeaponTexture"] = "rbxassetid://15686590049",
                ["MeshId"] = "rbxassetid://15686590108",
                ["DisplayC1"] = nil,
                ["Scale"] = Vector3.new(1, 1, 1),
                ["Offset"] = Vector3.new(0, 0.5, -0.4),
                ["DisplayC1"] = CFrame.new(0, -2.25, 0.5)
            },
            {
                ["Name"] = "Stopweb",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://96072470687114",
                ["WeaponTexture"] = "rbxassetid://124824173873092",
                ["MeshId"] = "rbxassetid://111303545340107",
                ["DisplayC1"] = nil,
                ["PlacementC1"] = nil,
                ["Scale"] = Vector3.new(1, 1, 1),
                ["Offset"] = Vector3.new(0, 2.5, 0),
                ["DisplayC1"] = CFrame.new(0, -3.75, 0.1),
                ["PlacementC1"] = CFrame.new(0, -1.5, 0)
            },
            {
                ["Name"] = "Icepost",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://71782260536394",
                ["WeaponTexture"] = "rbxassetid://82322301893676",
                ["MeshId"] = "rbxassetid://103677258068473",
                ["DisplayC1"] = nil,
                ["PlacementC1"] = nil,
                ["Scale"] = Vector3.new(1, 1, 1),
                ["Offset"] = Vector3.new(0, 2, 0.05),
                ["DisplayC1"] = CFrame.new(0, -3.75, 0.1),
                ["PlacementC1"] = CFrame.new(0, -1.5, 0)
            },
            {
                ["Name"] = "Sprout",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://82086126093614",
                ["WeaponTexture"] = "rbxassetid://121148870330867",
                ["MeshId"] = "rbxassetid://82907478014643",
                ["DisplayC1"] = nil,
                ["PlacementC1"] = nil,
                ["Scale"] = Vector3.new(0.01, 0.01, 0.01),
                ["Offset"] = Vector3.new(0, 2, 0),
                ["DisplayC1"] = CFrame.new(0, -3.75, 0.1),
                ["PlacementC1"] = CFrame.new(0, -1, 0)
            },
            {
                ["Name"] = "Sapling",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://104952571808491",
                ["WeaponTexture"] = "rbxassetid://105887656556395",
                ["MeshId"] = "rbxassetid://84742346347280",
                ["DisplayC1"] = nil,
                ["PlacementC1"] = nil,
                ["Scale"] = Vector3.new(1, 1, 1),
                ["Offset"] = Vector3.new(-0.3, 2.1, 0.4),
                ["DisplayC1"] = CFrame.new(0, -3.75, 0.1),
                ["PlacementC1"] = CFrame.new(0, -1.2, 0)
            },
            {
                ["Name"] = "Tree",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://93543054359804",
                ["WeaponTexture"] = "rbxassetid://105887656556395",
                ["MeshId"] = "rbxassetid://134240934518190",
                ["DisplayC1"] = nil,
                ["PlacementC1"] = nil,
                ["Scale"] = Vector3.new(1, 1, 1),
                ["Offset"] = Vector3.new(0, 3, 0),
                ["DisplayC1"] = CFrame.new(0, -5, 2),
                ["PlacementC1"] = CFrame.new(0, -1, 0)
            },
            {
                ["Name"] = "Apple Gummy Bear",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://83675272010197",
                ["WeaponTexture"] = "rbxassetid://138601804835678",
                ["MeshId"] = "rbxassetid://73241451151612",
                ["DisplayC1"] = nil,
                ["PlacementC1"] = nil,
                ["Scale"] = Vector3.new(0.8, 0.8, 0.8),
                ["Offset"] = Vector3.new(0, 1, -0.75),
                ["DisplayC1"] = CFrame.new(0, -2, 1.25),
                ["PlacementC1"] = CFrame.new(0, -1.5, 0)
            },
            {
                ["Name"] = "Licorice Gummy Bear",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://132845969242726",
                ["WeaponTexture"] = "rbxassetid://105821144269001",
                ["MeshId"] = "rbxassetid://73241451151612",
                ["DisplayC1"] = nil,
                ["PlacementC1"] = nil,
                ["Scale"] = Vector3.new(0.8, 0.8, 0.8),
                ["Offset"] = Vector3.new(0, 1, -0.75),
                ["DisplayC1"] = CFrame.new(0, -2, 1.25),
                ["PlacementC1"] = CFrame.new(0, -1.5, 0)
            },
            {
                ["Name"] = "Orange Gummy Bear",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://129494841160925",
                ["WeaponTexture"] = "rbxassetid://76169512528985",
                ["MeshId"] = "rbxassetid://73241451151612",
                ["DisplayC1"] = nil,
                ["PlacementC1"] = nil,
                ["Scale"] = Vector3.new(0.8, 0.8, 0.8),
                ["Offset"] = Vector3.new(0, 1, -0.75),
                ["DisplayC1"] = CFrame.new(0, -2, 1.25),
                ["PlacementC1"] = CFrame.new(0, -1.5, 0)
            },
            {
                ["Name"] = "Wreath",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://106888580076286",
                ["WeaponTexture"] = "rbxassetid://91764921253103",
                ["MeshId"] = "rbxassetid://111188315445418",
                ["GripC1"] = nil,
                ["DisplayC1"] = nil,
                ["Scale"] = Vector3.new(1.5, 1.5, 1.5),
                ["GripC1"] = CFrame.new(0, -1, -1) * CFrame.Angles(-1.5707963267948966, 0, 0),
                ["DisplayC1"] = CFrame.new(0, -0.75, 0.7)
            }
        },
        ["Key"] = {
            {
                ["Name"] = "Default",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://139355815979073",
                ["WeaponTexture"] = "",
                ["ExcludeFromSpin"] = true,
                ["Owned"] = true,
                ["HideRarityTag"] = true
            },
            {
                ["Name"] = "Star",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://117000546043418",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Star",
                ["Offset"] = nil,
                ["Offset"] = CFrame.Angles(0, 0, 0)
            },
            {
                ["Name"] = "Triangle",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://87142874377646",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Triangle",
                ["Offset"] = nil,
                ["Offset"] = CFrame.Angles(0, 0, 0)
            },
            {
                ["Name"] = "Circle",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://86837501994677",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Circle",
                ["Offset"] = nil,
                ["Offset"] = CFrame.Angles(0, 0, 0)
            },
            {
                ["Name"] = "Ornate",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://140343150122833",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Ornate",
                ["Offset"] = nil,
                ["Offset"] = CFrame.Angles(0, 0, 0)
            },
            {
                ["Name"] = "Royal",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://79565306634213",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Royal",
                ["Offset"] = nil,
                ["Offset"] = CFrame.Angles(0, 0, 0)
            },
            {
                ["Name"] = "Gold",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://124789567734164",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Gold",
                ["Offset"] = nil,
                ["Offset"] = CFrame.Angles(0, 0, 0)
            },
            {
                ["Name"] = "Diamond",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://113988764132700",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Diamond",
                ["Offset"] = nil,
                ["Offset"] = CFrame.Angles(0, 0, 0)
            }
        },
        ["Red Key"] = {
            {
                ["Name"] = "Default",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://104861756634276",
                ["WeaponTexture"] = "rbxassetid://6646578393",
                ["Overlay"] = "rbxassetid://7844714970",
                ["ExcludeFromSpin"] = true,
                ["Owned"] = true,
                ["HideRarityTag"] = true,
                ["OverlayBG"] = true
            },
            {
                ["Name"] = "Star",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://93789719898090",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Star",
                ["Offset"] = nil,
                ["Offset"] = CFrame.Angles(0, 0, 0)
            },
            {
                ["Name"] = "Triangle",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://83407004301912",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Triangle",
                ["Offset"] = nil,
                ["Offset"] = CFrame.Angles(0, 0, 0)
            },
            {
                ["Name"] = "Circle",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://97022201900700",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Circle",
                ["Offset"] = nil,
                ["Offset"] = CFrame.Angles(0, 0, 0)
            },
            {
                ["Name"] = "Ornate",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://111755024404273",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Ornate",
                ["Offset"] = nil,
                ["Offset"] = CFrame.Angles(0, 0, 0)
            },
            {
                ["Name"] = "Royal",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://80045627773590",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Royal",
                ["Offset"] = nil,
                ["Offset"] = CFrame.Angles(0, 0, 0)
            },
            {
                ["Name"] = "Gold",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://90311677037848",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Gold",
                ["Offset"] = nil,
                ["Offset"] = CFrame.Angles(0, 0, 0)
            },
            {
                ["Name"] = "Diamond",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://98814251613076",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Diamond",
                ["Offset"] = nil,
                ["Offset"] = CFrame.Angles(0, 0, 0)
            }
        },
        ["Green Key"] = {
            {
                ["Name"] = "Default",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://71558501501154",
                ["WeaponTexture"] = "rbxassetid://6646578393",
                ["Overlay"] = "rbxassetid://7844714970",
                ["ExcludeFromSpin"] = true,
                ["Owned"] = true,
                ["HideRarityTag"] = true,
                ["OverlayBG"] = true
            },
            {
                ["Name"] = "Star",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://118210855698920",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Star",
                ["Offset"] = nil,
                ["Offset"] = CFrame.Angles(0, 0, 0)
            },
            {
                ["Name"] = "Triangle",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://139634247117867",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Triangle",
                ["Offset"] = nil,
                ["Offset"] = CFrame.Angles(0, 0, 0)
            },
            {
                ["Name"] = "Circle",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://82833163916192",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Circle",
                ["Offset"] = nil,
                ["Offset"] = CFrame.Angles(0, 0, 0)
            },
            {
                ["Name"] = "Ornate",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://107305638401642",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Ornate",
                ["Offset"] = nil,
                ["Offset"] = CFrame.Angles(0, 0, 0)
            },
            {
                ["Name"] = "Royal",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://82330911498735",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Royal",
                ["Offset"] = nil,
                ["Offset"] = CFrame.Angles(0, 0, 0)
            },
            {
                ["Name"] = "Gold",
                ["Rarity"] = "Ultra",
                ["Texture"] = "rbxassetid://128966912450427",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Gold",
                ["Offset"] = nil,
                ["Offset"] = CFrame.Angles(0, 0, 0)
            },
            {
                ["Name"] = "Diamond",
                ["Rarity"] = "Legendary",
                ["Texture"] = "rbxassetid://104982216879491",
                ["WeaponTexture"] = "",
                ["MeshName"] = "Diamond",
                ["Offset"] = nil,
                ["Offset"] = CFrame.Angles(0, 0, 0)
            }
        }
    },
    ["Effects"] = {
        ["Bat"] = {
            {
                ["Name"] = "Default",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://866671490",
                ["ExcludeFromSpin"] = true,
                ["Owned"] = true,
                ["HideRarityTag"] = true
            },
            {
                ["Name"] = "Shiny",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://5946093983"
            },
            {
                ["Name"] = "Candy Corn",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://1045616420"
            },
            {
                ["Name"] = "Candy Cane",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://11850599081"
            },
            {
                ["Name"] = "Blue Candy Cane",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://117425702198721"
            }
        },
        ["Katana"] = {
            {
                ["Name"] = "Default",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://866671490",
                ["ExcludeFromSpin"] = true,
                ["Owned"] = true,
                ["HideRarityTag"] = true
            },
            {
                ["Name"] = "Shiny",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://5946093983"
            },
            {
                ["Name"] = "Candy Cane",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://11850599081"
            },
            {
                ["Name"] = "Blue Candy Cane",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://117425702198721"
            }
        },
        ["Branch"] = {
            {
                ["Name"] = "Default",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://866671490",
                ["ExcludeFromSpin"] = true,
                ["Owned"] = true,
                ["HideRarityTag"] = true
            },
            {
                ["Name"] = "Shiny",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://5946093983"
            },
            {
                ["Name"] = "Candy Cane",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://11850599081"
            },
            {
                ["Name"] = "Blue Candy Cane",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://117425702198721"
            }
        },
        ["Spear"] = {
            {
                ["Name"] = "Default",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://866671490",
                ["ExcludeFromSpin"] = true,
                ["Owned"] = true,
                ["HideRarityTag"] = true
            },
            {
                ["Name"] = "Shiny",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://5946093983"
            },
            {
                ["Name"] = "Candy Cane",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://11850599081"
            },
            {
                ["Name"] = "Blue Candy Cane",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://117425702198721"
            }
        },
        ["Chain"] = {
            {
                ["Name"] = "Default",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://866671490",
                ["ExcludeFromSpin"] = true,
                ["Owned"] = true,
                ["HideRarityTag"] = true
            },
            {
                ["Name"] = "Shiny",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://5946093983"
            },
            {
                ["Name"] = "Candy Cane",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://11850599081"
            },
            {
                ["Name"] = "Blue Candy Cane",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://117425702198721"
            }
        },
        ["Handgun"] = {
            {
                ["Name"] = "Default",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://866671490",
                ["ExcludeFromSpin"] = true,
                ["Owned"] = true,
                ["HideRarityTag"] = true
            },
            {
                ["Name"] = "Shiny",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://5946093983"
            },
            {
                ["Name"] = "Candy Cane",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://11850599081"
            },
            {
                ["Name"] = "Blue Candy Cane",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://117425702198721"
            }
        },
        ["Packed Ice"] = {
            {
                ["Name"] = "Default",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://866671490",
                ["ExcludeFromSpin"] = true,
                ["Owned"] = true,
                ["HideRarityTag"] = true
            },
            {
                ["Name"] = "Shiny",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://5946093983"
            }
        },
        ["Shotgun"] = {
            {
                ["Name"] = "Default",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://866671490",
                ["ExcludeFromSpin"] = true,
                ["Owned"] = true,
                ["HideRarityTag"] = true
            },
            {
                ["Name"] = "Shiny",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://5946093983"
            },
            {
                ["Name"] = "Candy Cane",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://11850599081"
            },
            {
                ["Name"] = "Blue Candy Cane",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://117425702198721"
            }
        },
        ["Knife"] = {
            {
                ["Name"] = "Default",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://866671490",
                ["ExcludeFromSpin"] = true,
                ["Owned"] = true,
                ["HideRarityTag"] = true
            },
            {
                ["Name"] = "Shiny",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://5946093983"
            },
            {
                ["Name"] = "Candy Cane",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://11850599081"
            },
            {
                ["Name"] = "Blue Candy Cane",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://117425702198721"
            }
        },
        ["Sign"] = {
            {
                ["Name"] = "Default",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://866671490",
                ["ExcludeFromSpin"] = true,
                ["Owned"] = true,
                ["HideRarityTag"] = true
            },
            {
                ["Name"] = "Shiny",
                ["Rarity"] = "Common",
                ["Texture"] = "rbxassetid://5946093983"
            },
            {
                ["Name"] = "Winning Smile",
                ["Rarity"] = "Rare",
                ["Texture"] = "rbxassetid://616395480"
            },
            {
                ["Name"] = "Candy Cane",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://11850599081"
            },
            {
                ["Name"] = "Blue Candy Cane",
                ["Rarity"] = "Limited",
                ["Texture"] = "rbxassetid://117425702198721"
            }
        }
    }
}
v_u_5.Inventory = v6
function getAllSkins(p7) -- name: getAllSkins
    -- upvalues: (copy) v_u_5
    local v8 = {}
    for _, v9 in pairs(v_u_5.Inventory.Skins[p7]) do
        v8[v9.Name] = true
    end
    return v8
end
function getAllEffects(p10) -- name: getAllEffects
    -- upvalues: (copy) v_u_5
    local v11 = {}
    for _, v12 in pairs(v_u_5.Inventory.Effects[p10]) do
        v11[v12.Name] = true
    end
    return v11
end
local v13 = {
    ["Miscellaneous"] = {
        {
            ["Name"] = "Edit Sign",
            ["SmileCoins"] = 20,
            ["Texture"] = "rbxassetid://6241843440"
        }
    },
    ["Gifts"] = {
        ["Gift +100"] = {
            ["Name"] = "Gift +100",
            ["Image"] = "rbxassetid://6361693119",
            ["ProductId"] = 3309834465,
            ["Robux"] = 45,
            ["LayoutOrder"] = 1
        },
        ["Gift +500"] = {
            ["Name"] = "Gift +500",
            ["Image"] = "rbxassetid://6417732986",
            ["ProductId"] = 3309843323,
            ["Robux"] = 205,
            ["LayoutOrder"] = 1
        },
        ["Gift +1000"] = {
            ["Name"] = "Gift +1000",
            ["Image"] = "rbxassetid://6418429112",
            ["ProductId"] = 3309843462,
            ["Robux"] = 395,
            ["LayoutOrder"] = 1
        },
        ["Gift +5000"] = {
            ["Name"] = "Gift +5000",
            ["Image"] = "rbxassetid://6418489021",
            ["ProductId"] = 3309843555,
            ["Robux"] = 2063,
            ["LayoutOrder"] = 1
        },
        ["Gift +10000"] = {
            ["Name"] = "Gift +10000",
            ["Image"] = "rbxassetid://6418488918",
            ["ProductId"] = 3309843627,
            ["Robux"] = 3375,
            ["LayoutOrder"] = 1
        }
    },
    ["Main Weapon"] = {
        {
            ["Name"] = "Default",
            ["SmileCoins"] = 0,
            ["Texture"] = "rbxassetid://6330114435",
            ["Buyable"] = false,
            ["LocalChecker"] = true,
            ["Description"] = nil,
            ["Description"] = v_u_5.Metadata.WeaponDescriptions.Default
        },
        {
            ["Name"] = "Katana",
            ["SmileCoins"] = 1000,
            ["Texture"] = "rbxassetid://6330114335",
            ["LocalChecker"] = true,
            ["Description"] = nil,
            ["Description"] = v_u_5.Metadata.WeaponDescriptions.Katana
        },
        {
            ["Name"] = "Branch",
            ["SmileCoins"] = 1500,
            ["Texture"] = "rbxassetid://6330114391",
            ["LocalChecker"] = true,
            ["Description"] = nil,
            ["Description"] = v_u_5.Metadata.WeaponDescriptions.Branch
        },
        {
            ["Name"] = "Spear",
            ["SmileCoins"] = 3000,
            ["Texture"] = "rbxassetid://11159767698",
            ["LocalChecker"] = true,
            ["Description"] = nil,
            ["Description"] = v_u_5.Metadata.WeaponDescriptions.Spear
        },
        {
            ["Name"] = "Chain",
            ["SmileCoins"] = 3850,
            ["Texture"] = "rbxassetid://73042633",
            ["LocalChecker"] = true,
            ["Description"] = nil,
            ["Description"] = v_u_5.Metadata.WeaponDescriptions.Chain
        }
    },
    ["Modifiers"] = {
        {
            ["Name"] = "Fog",
            ["SmileCoins"] = 800,
            ["Texture"] = "rbxassetid://6241843440",
            ["LocalChecker"] = true,
            ["AnnouncePurchase"] = true,
            ["Warning"] = "WARNING: EFFECT ENDS AFTER MOUNTAIN COLLAPSE",
            ["Gamemodes"] = nil,
            ["Cooldown"] = 1200,
            ["Gamemodes"] = {
                "Main",
                "Elimination",
                "Build And Survive",
                "100 Players",
                "VC Only",
                "Pros"
            }
        },
        {
            ["Name"] = "Darkness",
            ["SmileCoins"] = 800,
            ["Texture"] = "rbxassetid://6241843440",
            ["LocalChecker"] = true,
            ["AnnouncePurchase"] = true,
            ["ImageColor3"] = nil,
            ["Warning"] = "WARNING: EFFECT ENDS AFTER MOUNTAIN COLLAPSE",
            ["Gamemodes"] = nil,
            ["Cooldown"] = 1200,
            ["ImageColor3"] = { 0.19607843137254902, 0.19607843137254902, 0.19607843137254902 },
            ["Gamemodes"] = {
                "Main",
                "Elimination",
                "100 Players",
                "VC Only",
                "Pros"
            }
        },
        {
            ["Name"] = "Mountain Stabilizer",
            ["SmileCoins"] = 350,
            ["Texture"] = "rbxassetid://10079637252",
            ["LocalChecker"] = true,
            ["AnnouncePurchase"] = true,
            ["ImageColor3"] = nil,
            ["Warning"] = "STABILIZES THE MOUNTAIN 50% LONGER",
            ["Gamemodes"] = nil,
            ["Cooldown"] = 180,
            ["ImageColor3"] = { 0.19607843137254902, 0.19607843137254902, 0.19607843137254902 },
            ["Gamemodes"] = {
                "Main",
                "100 Players",
                "VC Only",
                "Pros"
            }
        },
        {
            ["Name"] = "Earthquake",
            ["SmileCoins"] = 350,
            ["Texture"] = "rbxassetid://5379956941",
            ["LocalChecker"] = true,
            ["AnnouncePurchase"] = true,
            ["ImageColor3"] = nil,
            ["Warning"] = "DESTABILIZES MOUNTAIN BY 50%",
            ["Gamemodes"] = nil,
            ["Cooldown"] = 180,
            ["ImageColor3"] = { 0.19607843137254902, 0.19607843137254902, 0.19607843137254902 },
            ["Gamemodes"] = {
                "Main",
                "100 Players",
                "VC Only",
                "Pros"
            }
        },
        {
            ["Name"] = "Thunderstorm",
            ["SmileCoins"] = 900,
            ["Texture"] = "rbxassetid://13996983074",
            ["LocalChecker"] = true,
            ["AnnouncePurchase"] = true,
            ["Warning"] = "EFFECT STARTS NEXT ROUND",
            ["Gamemodes"] = nil,
            ["Cooldown"] = 1200,
            ["Gamemodes"] = { "Build And Survive" }
        },
        {
            ["Name"] = "Longer Day",
            ["SmileCoins"] = 500,
            ["Texture"] = "rbxassetid://16975604067",
            ["LocalChecker"] = true,
            ["AnnouncePurchase"] = true,
            ["Warning"] = "+90 Seconds of Building",
            ["Gamemodes"] = nil,
            ["Cooldown"] = 600,
            ["Gamemodes"] = { "Build And Survive" }
        },
        {
            ["Name"] = "Low Build Height",
            ["SmileCoins"] = 950,
            ["Texture"] = "rbxassetid://2388470250",
            ["LocalChecker"] = true,
            ["AnnouncePurchase"] = true,
            ["Warning"] = "Lower Max Build Height\nEFFECT STARTS NEXT ROUND",
            ["Gamemodes"] = nil,
            ["Cooldown"] = 1800,
            ["Gamemodes"] = { "Build And Survive" }
        },
        {
            ["Name"] = "Turfs",
            ["SmileCoins"] = 800,
            ["Texture"] = "rbxassetid://14364011787",
            ["LocalChecker"] = true,
            ["AnnouncePurchase"] = true,
            ["Warning"] = "Half of the map is infected",
            ["Gamemodes"] = nil,
            ["Cooldown"] = 1800,
            ["Gamemodes"] = { "Build And Survive" }
        },
        {
            ["Name"] = "Quarry",
            ["SmileCoins"] = 800,
            ["Texture"] = "rbxassetid://72301602377035",
            ["LocalChecker"] = true,
            ["AnnouncePurchase"] = true,
            ["Warning"] = "Terrain sinks below the ground\nEFFECT STARTS NEXT ROUND",
            ["Gamemodes"] = nil,
            ["Cooldown"] = 600,
            ["Gamemodes"] = { "Build And Survive" }
        }
    }
}
local v14 = {
    ["Seasonal"] = {
        {
            ["Name"] = "Halloween Crate 1",
            ["Rarity"] = "Legendary",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://6241967611",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Crates.Seasonal["Halloween Crate 1"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 15,
                ["Ultra"] = 10,
                ["Legendary"] = 5
            }
        }
    },
    ["Bat"] = {
        {
            ["Name"] = "Bat Crate 1",
            ["Rarity"] = "Legendary",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://6241967611",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Bat["Bat Crate 1"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 15,
                ["Ultra"] = 10,
                ["Legendary"] = 5
            }
        },
        {
            ["Name"] = "Bat Crate 2",
            ["Rarity"] = "Legendary",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://6241967611",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Bat["Bat Crate 2"],
            ["Rarities"] = {
                ["Common"] = 60,
                ["Rare"] = 25,
                ["Ultra"] = 10,
                ["Legendary"] = 5
            }
        },
        {
            ["Name"] = "Summer Crate",
            ["Rarity"] = "Legendary",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://6241967611",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Bat["Summer Crate"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 15,
                ["Ultra"] = 10,
                ["Legendary"] = 5
            }
        },
        {
            ["Name"] = "Spring Crate",
            ["Rarity"] = "Legendary",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://115671967506661",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Bat["Spring Crate"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 20,
                ["Ultra"] = 10,
                ["Legendary"] = 0
            }
        }
    },
    ["Spear"] = {
        {
            ["Name"] = "Spear Crate 1",
            ["Rarity"] = "Common",
            ["SmileCoins"] = 200,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://6241967611",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Spear["Spear Crate 1"] or "nothing returned",
            ["Rarities"] = {
                ["Common"] = 80,
                ["Rare"] = 20,
                ["Ultra"] = 0,
                ["Legendary"] = 0
            }
        },
        {
            ["Name"] = "Summer Crate",
            ["Rarity"] = "Legendary",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://6241967611",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Spear["Summer Crate"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 15,
                ["Ultra"] = 10,
                ["Legendary"] = 5
            }
        },
        {
            ["Name"] = "Spring Crate",
            ["Rarity"] = "Legendary",
            ["SmileCoins"] = 750,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://115671967506661",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Spear["Spring Crate"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 15,
                ["Ultra"] = 10,
                ["Legendary"] = 5
            }
        }
    },
    ["Chain"] = {
        {
            ["Name"] = "Chain Crate 1",
            ["Rarity"] = "Common",
            ["SmileCoins"] = 250,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://6241967611",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Chain["Chain Crate 1"] or "nothing returned",
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 20,
                ["Ultra"] = 10,
                ["Legendary"] = 0
            }
        }
    },
    ["Handgun"] = {
        {
            ["Name"] = "Handgun Crate 1",
            ["Rarity"] = "Common",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://6241967611",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Handgun["Handgun Crate 1"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 15,
                ["Ultra"] = 10,
                ["Legendary"] = 5
            }
        },
        {
            ["Name"] = "Handgun Crate 2",
            ["Rarity"] = "Common",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://6241967611",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Handgun["Handgun Crate 2"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 20,
                ["Ultra"] = 10,
                ["Legendary"] = 0
            }
        },
        {
            ["Name"] = "Summer Crate",
            ["Rarity"] = "Legendary",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://6241967611",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Handgun["Summer Crate"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 15,
                ["Ultra"] = 10,
                ["Legendary"] = 5
            }
        },
        {
            ["Name"] = "Spring Crate",
            ["Rarity"] = "Legendary",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://115671967506661",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Handgun["Spring Crate"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 20,
                ["Ultra"] = 10,
                ["Legendary"] = 0
            }
        }
    },
    ["Knife"] = {
        {
            ["Name"] = "Crystal Crate",
            ["Rarity"] = "Legendary",
            ["SmileCoins"] = 1000,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://15056214860",
            ["Rarities"] = nil,
            ["MaxPity"] = 60,
            ["Contents"] = v3.Skins.Knife["Crystal Crate"],
            ["Rarities"] = {
                ["Common"] = 80,
                ["Rare"] = 12,
                ["Ultra"] = 6,
                ["Legendary"] = 2
            }
        },
        {
            ["Name"] = "Knife Crate 1",
            ["Rarity"] = "Common",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://6241967611",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Knife["Knife Crate 1"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 15,
                ["Ultra"] = 10,
                ["Legendary"] = 5
            }
        },
        {
            ["Name"] = "Knife Crate 2",
            ["Rarity"] = "Common",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://6241967611",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Knife["Knife Crate 2"],
            ["Rarities"] = {
                ["Common"] = 60,
                ["Rare"] = 30,
                ["Ultra"] = 10,
                ["Legendary"] = 0
            }
        },
        {
            ["Name"] = "Summer Crate",
            ["Rarity"] = "Common",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://6241967611",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Knife["Summer Crate"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 15,
                ["Ultra"] = 10,
                ["Legendary"] = 5
            }
        },
        {
            ["Name"] = "Spring Crate",
            ["Rarity"] = "Legendary",
            ["SmileCoins"] = 1000,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://115671967506661",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Knife["Spring Crate"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 15,
                ["Ultra"] = 10,
                ["Legendary"] = 5
            }
        }
    },
    ["Shotgun"] = {
        {
            ["Name"] = "Shotgun Crate 1",
            ["Rarity"] = "Common",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://6241967611",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Shotgun["Shotgun Crate 1"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 15,
                ["Ultra"] = 10,
                ["Legendary"] = 5
            }
        },
        {
            ["Name"] = "Shotgun Crate 2",
            ["Rarity"] = "Common",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://6241967611",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Shotgun["Shotgun Crate 2"],
            ["Rarities"] = {
                ["Common"] = 50,
                ["Rare"] = 29,
                ["Ultra"] = 16,
                ["Legendary"] = 5
            }
        },
        {
            ["Name"] = "Summer Crate",
            ["Rarity"] = "Common",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://6241967611",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Shotgun["Summer Crate"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 15,
                ["Ultra"] = 10,
                ["Legendary"] = 5
            }
        },
        {
            ["Name"] = "Spring Crate",
            ["Rarity"] = "Legendary",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://115671967506661",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Shotgun["Spring Crate"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 20,
                ["Ultra"] = 10,
                ["Legendary"] = 0
            }
        }
    },
    ["Branch"] = {
        {
            ["Name"] = "Branch Crate 1",
            ["Rarity"] = "Common",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://6241967611",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Branch["Branch Crate 1"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 15,
                ["Ultra"] = 10,
                ["Legendary"] = 5
            }
        },
        {
            ["Name"] = "Branch Crate 2",
            ["Rarity"] = "Common",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://6241967611",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Branch["Branch Crate 2"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 15,
                ["Ultra"] = 10,
                ["Legendary"] = 5
            }
        },
        {
            ["Name"] = "Summer Crate",
            ["Rarity"] = "Common",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://6241967611",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Branch["Summer Crate"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 15,
                ["Ultra"] = 10,
                ["Legendary"] = 5
            }
        },
        {
            ["Name"] = "Spring Crate",
            ["Rarity"] = "Legendary",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://115671967506661",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Branch["Spring Crate"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 20,
                ["Ultra"] = 10,
                ["Legendary"] = 0
            }
        }
    },
    ["Katana"] = {
        {
            ["Name"] = "Color Crate",
            ["Rarity"] = "Common",
            ["SmileCoins"] = 250,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://11330898320",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Katana["Color Crate"],
            ["Rarities"] = {
                ["Common"] = 75,
                ["Rare"] = 20,
                ["Ultra"] = 5,
                ["Legendary"] = 0
            }
        },
        {
            ["Name"] = "Katana Crate 1",
            ["Rarity"] = "Common",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://6241967611",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Katana["Katana Crate 1"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 15,
                ["Ultra"] = 10,
                ["Legendary"] = 5
            }
        },
        {
            ["Name"] = "Katana Crate 2",
            ["Rarity"] = "Common",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://6241967611",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Katana["Katana Crate 2"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 20,
                ["Ultra"] = 10,
                ["Legendary"] = 0
            }
        },
        {
            ["Name"] = "Summer Crate",
            ["Rarity"] = "Common",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://6241967611",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Katana["Summer Crate"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 15,
                ["Ultra"] = 10,
                ["Legendary"] = 5
            }
        },
        {
            ["Name"] = "Spring Crate",
            ["Rarity"] = "Legendary",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://115671967506661",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Katana["Spring Crate"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 20,
                ["Ultra"] = 10,
                ["Legendary"] = 0
            }
        }
    },
    ["Sign"] = {
        {
            ["Name"] = "Sign Crate 1",
            ["Rarity"] = "Common",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://6241967611",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Sign["Sign Crate 1"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 15,
                ["Ultra"] = 10,
                ["Legendary"] = 5
            }
        }
    },
    ["Key"] = {
        {
            ["Name"] = "Key Crate 1",
            ["Rarity"] = "Common",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://120746849341336",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins.Key["Key Crate 1"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 15,
                ["Ultra"] = 10,
                ["Legendary"] = 5
            }
        }
    },
    ["Red Key"] = {
        {
            ["Name"] = "Red Key Crate 1",
            ["Rarity"] = "Common",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://99596214459302",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins["Red Key"]["Key Crate 1"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 15,
                ["Ultra"] = 10,
                ["Legendary"] = 5
            }
        }
    },
    ["Green Key"] = {
        {
            ["Name"] = "Green Key Crate 1",
            ["Rarity"] = "Common",
            ["SmileCoins"] = 500,
            ["Contents"] = nil,
            ["Texture"] = "rbxassetid://72295040268658",
            ["Rarities"] = nil,
            ["MaxPity"] = 25,
            ["Contents"] = v3.Skins["Green Key"]["Key Crate 1"],
            ["Rarities"] = {
                ["Common"] = 70,
                ["Rare"] = 15,
                ["Ultra"] = 10,
                ["Legendary"] = 5
            }
        }
    }
}
v13.Skins = v14
v13.Animations = {
    ["Smiler Animations"] = {
        ["Transform"] = {
            {
                ["Name"] = "Fall on the Ground",
                ["Texture"] = "rbxassetid://6276681676",
                ["SmileCoins"] = 1000
            },
            {
                ["Name"] = "Ascend",
                ["Texture"] = "rbxassetid://6360887607",
                ["SmileCoins"] = 1000
            },
            {
                ["Name"] = "Showoff",
                ["Texture"] = "rbxassetid://7853762419",
                ["SmileCoins"] = 1000
            },
            {
                ["Name"] = "Shimmy",
                ["Texture"] = "rbxasset://0000000000",
                ["SmileCoins"] = 1000
            }
        },
        ["Hold"] = {
            {
                ["Name"] = "Front Choke",
                ["Texture"] = "rbxassetid://7858951786",
                ["SmileCoins"] = 2000
            },
            {
                ["Name"] = "Pet",
                ["Texture"] = "rbxassetid://8215392578",
                ["SmileCoins"] = 2000
            },
            {
                ["Name"] = "Lunch Money",
                ["Texture"] = "rbxassetid://9110380817",
                ["SmileCoins"] = 4000
            },
            {
                ["Name"] = "Force Choke",
                ["Texture"] = "rbxassetid://13406937783",
                ["SmileCoins"] = 4500
            },
            {
                ["Name"] = "Collar Hold",
                ["Texture"] = "rbxassetid://106608099197516",
                ["SmileCoins"] = 4500
            },
            {
                ["Name"] = "Noogie",
                ["Texture"] = "rbxassetid://91983066655216",
                ["SmileCoins"] = 4500
            }
        },
        ["Sign"] = {
            {
                ["Name"] = "Peek-a-boo",
                ["Texture"] = "rbxassetid://116831202562243",
                ["SmileCoins"] = 2000
            },
            {
                ["Name"] = "High",
                ["Texture"] = "rbxassetid://75712068538470",
                ["SmileCoins"] = 2000
            },
            {
                ["Name"] = "Shy",
                ["Texture"] = "rbxassetid://98467710137075",
                ["SmileCoins"] = 2000
            }
        }
    },
    ["Human Animations"] = {
        ["Handgun Animations"] = {
            {
                ["Name"] = "Gangsta",
                ["Texture"] = "rbxassetid://6276681810",
                ["SmileCoins"] = 1000
            },
            {
                ["Name"] = "Tactical",
                ["Texture"] = "rbxassetid://6278535356",
                ["SmileCoins"] = 1000
            },
            {
                ["Name"] = "One-Handed",
                ["Texture"] = "rbxassetid://6276681760",
                ["SmileCoins"] = 1000
            }
        },
        ["Bat Animations"] = {
            {
                ["Name"] = "Chill",
                ["Texture"] = "rbxassetid://6361423857",
                ["SmileCoins"] = 1000
            },
            {
                ["Name"] = "Side-Hold",
                ["Texture"] = "rbxassetid://11831499139",
                ["SmileCoins"] = 1000
            }
        },
        ["Branch Animations"] = {
            {
                ["Name"] = "Over Head",
                ["Texture"] = "rbxassetid://6937793249",
                ["SmileCoins"] = 1000
            },
            {
                ["Name"] = "360 Spin",
                ["Texture"] = "rbxassetid://6937842516",
                ["SmileCoins"] = 1000
            }
        },
        ["Knife Animations"] = {
            {
                ["Name"] = "Reverse",
                ["Texture"] = "rbxassetid://6937793195",
                ["SmileCoins"] = 1000
            },
            {
                ["Name"] = "Murderous",
                ["Texture"] = "rbxassetid://15979705463",
                ["SmileCoins"] = 1500
            },
            {
                ["Name"] = "Slasher",
                ["Texture"] = "rbxassetid://112369859302374",
                ["SmileCoins"] = 1750
            }
        },
        ["Tommy Gun Animations"] = {
            {
                ["Name"] = "Classic",
                ["Texture"] = "rbxassetid://9666727887",
                ["SmileCoins"] = 1000
            }
        }
    },
    ["Emotes"] = {
        {
            ["Name"] = "Sit 4",
            ["AnimationId"] = "rbxassetid://133824343686689",
            ["Texture"] = "rbxassetid://000000000",
            ["SmileCoins"] = 100
        },
        {
            ["Name"] = "Lean 1",
            ["AnimationId"] = "rbxassetid://101074727380770",
            ["Texture"] = "rbxassetid://000000000",
            ["SmileCoins"] = 100
        },
        {
            ["Name"] = "Parrot Party",
            ["AnimationId"] = "rbxassetid://10004230170",
            ["Texture"] = "rbxassetid://000000000",
            ["SmileCoins"] = 500
        },
        {
            ["Name"] = "Garry\'s Dance",
            ["AnimationId"] = "rbxassetid://10004243748",
            ["Texture"] = "rbxassetid://000000000",
            ["SmileCoins"] = 500
        },
        {
            ["Name"] = "Dr33mF33t",
            ["AnimationId"] = "rbxassetid://10004251001",
            ["Texture"] = "rbxassetid://000000000",
            ["SmileCoins"] = 500
        },
        {
            ["Name"] = "Distraction Dance",
            ["AnimationId"] = "rbxassetid://10004264793",
            ["Texture"] = "rbxassetid://000000000",
            ["SmileCoins"] = 500
        },
        {
            ["Name"] = "Flappy",
            ["AnimationId"] = "rbxassetid://10004333283",
            ["Texture"] = "rbxassetid://000000000",
            ["SmileCoins"] = 500
        },
        {
            ["Name"] = "Boston Breakdance",
            ["AnimationId"] = "rbxassetid://10004236131",
            ["Texture"] = "rbxassetid://000000000",
            ["SmileCoins"] = 500
        },
        {
            ["Name"] = "Smooth Groove",
            ["AnimationId"] = "rbxassetid://13422291880",
            ["Texture"] = "rbxassetid://000000000",
            ["SmileCoins"] = 500
        },
        {
            ["Name"] = "Hello",
            ["AnimationId"] = "rbxassetid://75136918940744",
            ["Texture"] = "rbxassetid://000000000",
            ["SmileCoins"] = 1000,
            ["Sound"] = "HelloEmoteSound"
        },
        {
            ["Name"] = "Blue Shirt",
            ["AnimationId"] = "rbxassetid://89729380932946",
            ["Texture"] = "rbxassetid://000000000",
            ["SmileCoins"] = 500
        },
        {
            ["Name"] = "Yoinkiest",
            ["AnimationId"] = "rbxassetid://78775813505517",
            ["Texture"] = "rbxassetid://000000000",
            ["SmileCoins"] = 2000,
            ["Sound"] = "YSPEmoteSound"
        },
        {
            ["Name"] = "Key Ring Dangle",
            ["AnimationId"] = "rbxassetid://107301668776273",
            ["Texture"] = "rbxassetid://000000000",
            ["SmileCoins"] = 100
        },
        {
            ["Name"] = "Partystep",
            ["AnimationId"] = "rbxassetid://119123300428979",
            ["Texture"] = "rbxassetid://000000000",
            ["SmileCoins"] = 500,
            ["Sound"] = nil
        },
        {
            ["Name"] = "Macarena",
            ["AnimationId"] = "rbxassetid://89615144099240",
            ["Texture"] = "rbxassetid://000000000",
            ["SmileCoins"] = 500,
            ["Sound"] = nil
        }
    }
}
v13["Buy Currency"] = {
    {
        ["Name"] = "+100",
        ["Robux"] = 45,
        ["Texture"] = "rbxassetid://6361693119",
        ["ProductId"] = 1152470897
    },
    {
        ["Name"] = "+500",
        ["Robux"] = 205,
        ["Texture"] = "rbxassetid://6417732986",
        ["ProductId"] = 1152470953
    },
    {
        ["Name"] = "+1000",
        ["Robux"] = 395,
        ["Texture"] = "rbxassetid://6418429112",
        ["ProductId"] = 1152471011
    },
    {
        ["Name"] = "+5000",
        ["Robux"] = 1925,
        ["Texture"] = "rbxassetid://6418489021",
        ["ProductId"] = 1152471054
    },
    {
        ["Name"] = "+10000",
        ["Robux"] = 3375,
        ["Texture"] = "rbxassetid://6418488918",
        ["ProductId"] = 1152471108,
        ["TextXAlignment"] = "Left"
    }
}
v_u_5.ShopLayout = v13
function v_u_5.getSkinSKU(_, p15, p16) -- name: getSkinSKU
    return p15:lower() .. "-" .. p16:lower():gsub("%s", "-")
end
function v_u_5.getSkinNodeFromSKU(_, p17) -- name: getSkinNodeFromSKU
    -- upvalues: (copy) v_u_5
    local v18 = p17:lower()
    for v19, v20 in v_u_5.Inventory.Skins do
        for _, v21 in v20 do
            if v_u_5:getSkinSKU(v19, v21.Name) ~= v18 then
                continue
            end
            return v21, v19
        end
    end
end
function v_u_5.getEffectSKU(_, p22, p23) -- name: getEffectSKU
    return "effect-" .. string.lower(p22:gsub("%s+", "-")) .. "-" .. string.lower(p23:gsub("%s+", "-"))
end
function v_u_5.getEmoteSKU(_, p24, p25) -- name: getEmoteSKU
    return "emotes-" .. string.lower(p24:gsub("%s+", "-")) .. "-" .. string.lower(p25:gsub("%s+", "-"))
end
function v_u_5.getCrateItemFromSKU(_, p26) -- name: getCrateItemFromSKU
    -- upvalues: (copy) v_u_5
    local v27 = p26:lower()
    if v27:sub(1, 7) == "effect-" then
        for v28, v29 in v_u_5.Inventory.Effects do
            for _, v30 in v29 do
                if v_u_5:getEffectSKU(v28, v30.Name) ~= v27 then
                    continue
                end
                return {
                    ["SKU"] = nil,
                    ["Category"] = "Effects",
                    ["ItemName"] = nil,
                    ["Name"] = nil,
                    ["Node"] = nil,
                    ["SKU"] = v27,
                    ["ItemName"] = v28,
                    ["Name"] = v30.Name,
                    ["Node"] = v30
                }
            end
        end
        return nil
    end
    if v27:sub(1, 7) == "emotes-" then
        for _, v31 in v_u_5.Inventory.Animations.Emotes do
            if "emotes-" .. v31.Name:lower():gsub("%s+", "-") ~= v27 then
                continue
            end
            return {
                ["SKU"] = nil,
                ["Category"] = "Emotes",
                ["ItemName"] = nil,
                ["Name"] = nil,
                ["Node"] = nil,
                ["SKU"] = v27,
                ["ItemName"] = v31.Name,
                ["Name"] = v31.Name,
                ["Node"] = v31
            }
        end
    end
    local v32, v33 = v_u_5:getSkinNodeFromSKU(v27)
    return v32 and {
        ["SKU"] = nil,
        ["Category"] = "Skins",
        ["ItemName"] = nil,
        ["Name"] = nil,
        ["Node"] = nil,
        ["SKU"] = v27,
        ["ItemName"] = v33,
        ["Name"] = v32.Name,
        ["Node"] = v32
    } or nil
end
function v_u_5.doImplementPity(_, p34) -- name: doImplementPity
    local v35
    if p34.Rarities.Legendary == nil then
        v35 = false
    else
        v35 = p34.Rarities.Legendary > 0
    end
    return v35
end
function v_u_5.navStringToCategoryArray(_, p36) -- name: navStringToCategoryArray
    return string.split(p36, ".")
end
function v_u_5.categoryArrayToNavString(_, p37) -- name: categoryArrayToNavString
    return table.concat(p37, ".")
end
function v_u_5.getInventoryItemData(_, p38) -- name: getInventoryItemData
    -- upvalues: (copy) v_u_5
    local v39 = v_u_5.Inventory
    local v40 = p38.Primary
    local v41 = p38.Secondary
    local v42 = p38.Tertiary
    local v43 = p38.Quaternary
    local v44 = p38.Quinary
    local v45
    if v39[v40] then
        v45 = v39[v40]
        if v45[v41] and typeof(v41) == "string" then
            v45 = v45[v41]
            if v45[v42] and typeof(v42) == "string" then
                v45 = v45[v42]
                if v45[v43] and typeof(v43) == "string" then
                    v45 = v45[v43]
                    if v45[v44] and typeof(v44) == "string" then
                        v45 = v45[v44]
                    end
                end
            end
        end
    else
        v45 = nil
    end
    return v45
end
function v_u_1.MasterSearch(_, p46, p47, p48, p49) -- name: MasterSearch
    local v_u_50 = {}
    local function v_u_62(p51, p52, p53, p54) -- name: DeepSearchTable
        -- upvalues: (ref) v_u_50, (copy) v_u_62
        local v55 = pairs
        local v56
        if p54 == nil then
            v56 = p51
        else
            v56 = p51[p54] or p51
        end
        for v57, v58 in v55(v56) do
            local v59 = {}
            if p54 then
                table.insert(v59, p54)
            end
            if p52 then
                for v60, v61 in pairs(p52) do
                    v59[v60] = v61
                end
            end
            table.insert(v59, v57)
            if typeof(v57) == "string" and (v57 == p53 and typeof(v58) == "table") then
                v_u_50 = v59
            elseif typeof(v57) == "number" and (typeof(v58) == "table" and v58.Name == p53) then
                v_u_50 = v59
            else
                if typeof(v57) == "number" or typeof(v58) ~= "table" then
                    continue
                end
                v_u_62(p51[v57] or p51[p54][v57], v59, p53)
            end
        end
    end
    v_u_62(p46, p47, p48, p49)
    return v_u_50
end
function v_u_5.getPathFromName(_, p63, p64, p65) -- name: getPathFromName
    -- upvalues: (copy) v_u_1, (copy) v_u_5
    return v_u_1:MasterSearch(v_u_5[p65 or "ShopLayout"], nil, p63, p64)
end
function v_u_5.generateSkinMesh(_, p66, p67) -- name: generateSkinMesh
    local v68 = game.ServerStorage.Skins[p66][p67.MeshName]:Clone()
    if v68:IsA("BasePart") then
        v68.Massless = true
        v68.CanCollide = false
        v68.Anchored = false
    end
    v68.Name = "SkinPart"
    return v68
end
function v_u_5.generateSkinMeshForTool(_, p69, p70, p71) -- name: generateSkinMeshForTool
    -- upvalues: (copy) v_u_5, (copy) v_u_1
    local v72 = v_u_5:generateSkinMesh(p69.Name, p71)
    v72.Parent = p69
    if v72:FindFirstChild("SkinPart") then
        p70 = p69[v72.SkinPart.Value] or p70
    end
    local v73
    if v72:IsA("Model") then
        v73 = v72.PrimaryPart
    else
        v73 = v72
    end
    v_u_1:makeStat("Weld", {
        ["Part0"] = nil,
        ["Part1"] = nil,
        ["C0"] = nil,
        ["Name"] = "SkinWeld",
        ["Parent"] = nil,
        ["Part0"] = p70,
        ["Part1"] = v73,
        ["C0"] = p71.Offset or CFrame.new(),
        ["Parent"] = v73
    })
    return v72
end
function v_u_5.ApplySkin(_, p74, p75, _) -- name: ApplySkin
    -- upvalues: (copy) v_u_5, (copy) v_u_1, (copy) v_u_2
    local v76 = nil
    local v77 = nil
    local v78 = nil
    if typeof(p74) == "table" then
        v78 = p74.ItemData
        v77 = true
    elseif p74 then
        v76 = p74:FindFirstChild("Marketplace")
    end
    local v79 = p75.Name
    if typeof(v79) == "string" then
        if not (v77 or v78) then
            if p74 and (v76.Skins:FindFirstChild(v79) and v76.Skins[v79]:FindFirstChild(v76.Skins[v79].Equipped.Value)) then
                local v80 = p75:GetAttribute("Skin") or v76.Skins[v79].Equipped.Value
                for _, v81 in pairs(v_u_5.Inventory.Skins[v79]) do
                    if v81.Name ~= v80 then
                        continue
                    end
                    v78 = v81
                end
            elseif not p74 and p75:GetAttribute("Skin") then
                local v82 = p75:GetAttribute("Skin")
                for _, v83 in pairs(v_u_5.Inventory.Skins[v79]) do
                    if v83.Name ~= v82 then
                        continue
                    end
                    v78 = v83
                end
            end
        end
        local v84 = v78.WeaponTexture or v78.Texture
        local v85 = v78.MeshId or nil
        local v86 = p75:FindFirstChild("BodyAttach") or p75:FindFirstChild("Handle")
        if v79 == "Bat" then
            if p75:FindFirstChild("SkinPart") then
                p75.SkinPart:Destroy()
            end
            if v78.MeshName and game.ServerStorage.Skins[p75.Name]:FindFirstChild(v78.MeshName) then
                v_u_5:generateSkinMeshForTool(p75, v86, v78)
                p75.LegacyMesh.Transparency = 1
                v86.Transparency = 1
                p75.V3.Transparency = 1
                p75.V4.Transparency = 1
                return
            end
            if v78.MeshVersion == 1 then
                p75.LegacyMesh.Transparency = 0
                v86.Transparency = 1
                p75.V3.Transparency = 1
                p75.V4.Transparency = 1
                if v84 then
                    p75.LegacyMesh.Mesh.TextureId = v84
                    return
                end
            elseif v78.MeshVersion == 2 or not v78.MeshVersion then
                p75.LegacyMesh.Transparency = 1
                v86.Transparency = 0
                p75.V3.Transparency = 1
                p75.V4.Transparency = 1
                if v84 then
                    v86.TextureID = v84
                    return
                end
            elseif v78.MeshVersion == 3 then
                p75.LegacyMesh.Transparency = 1
                v86.Transparency = 1
                p75.V3.Transparency = 0
                p75.V4.Transparency = 1
                if v84 then
                    p75.V3.TextureID = v84
                    return
                end
            elseif v78.MeshVersion == 4 then
                p75.LegacyMesh.Transparency = 1
                v86.Transparency = 1
                p75.V4.Transparency = 0
                if v84 then
                    p75.V4.TextureID = v84
                    return
                end
            end
        elseif v79 == "Katana" then
            if p75:FindFirstChild("SkinPart") then
                p75.SkinPart:Destroy()
            end
            if v78.MeshName then
                v_u_5:generateSkinMeshForTool(p75, v86, v78)
                v86.Transparency = 1
                p75.LegacyMesh.Transparency = 1
                return
            end
            if v78.UseLegacyMesh then
                v86.Transparency = 1
                p75.LegacyMesh.Transparency = 0
                if v84 then
                    p75.LegacyMesh.Mesh.TextureId = v84
                    return
                end
            elseif not v78.UseLegacyMesh then
                v86.Transparency = 0
                p75.LegacyMesh.Transparency = 1
                if v84 then
                    v86.TextureID = v84
                    return
                end
            end
        else
            if v79 == "Branch" then
                if v84 then
                    v86.TextureID = v84
                end
                if p75:FindFirstChild("SkinPart") then
                    p75.SkinPart:Destroy()
                end
                if v78.MeshName then
                    v_u_5:generateSkinMeshForTool(p75, v86, v78)
                    v86.Transparency = 1
                else
                    v86.Transparency = 0
                end
            end
            if v79 == "Spear" then
                if p75:FindFirstChild("SkinPart") then
                    p75.SkinPart:Destroy()
                end
                local v87 = p75:FindFirstChild("Knife")
                p75.Knife.Transparency = 0
                for _, v88 in p75:GetChildren() do
                    if not v88:IsA("BasePart") or v88.Name == "Hitbox" then
                        continue
                    end
                    v88.Transparency = 0
                end
                if v78.MeshName == "Ghost" then
                    for _, v89 in p75:GetChildren() do
                        if not v89:IsA("BasePart") or v89.Name == "Hitbox" then
                            continue
                        end
                        v89.Transparency = game.ServerStorage.Skins[p75.Name][v78.MeshName].Knife.Transparency
                    end
                    return
                end
                if not v78.MeshName then
                    v86.Transparency = 0
                    v87.Transparency = 0
                    p75.Rope0.Transparency = 0
                    p75.Rope1.Transparency = 0
                    if v87 then
                        v87.Mesh.TextureId = v84 or game.ServerStorage.Tools.Weapons.Spear.Knife.Mesh.TextureId
                        v87.Mesh.MeshId = v85 or game.ServerStorage.Tools.Weapons.Spear.Knife.Mesh.MeshId
                    end
                    v87.Mesh.Scale = v78.Scale or game.ServerStorage.Tools.Weapons.Spear.Knife.Mesh.Scale
                    v87.Color = v78.Color or Color3.fromRGB(99, 95, 98)
                    v87.Material = Enum.Material[v78.Material or "Metal"]
                    return
                end
                v87.Transparency = 1
                p75.Rope0.Transparency = 1
                p75.Rope1.Transparency = 1
                v_u_5:generateSkinMeshForTool(p75, v87, v78)
                if p75.SkinPart.SkinWeld.Part0 == v86 then
                    v87.Transparency = 0
                    p75.Rope0.Transparency = 0
                    p75.Rope1.Transparency = 0
                    v86.Transparency = 1
                end
                if p75.SkinPart:FindFirstChild("RemoveKnife") then
                    p75.Knife.Transparency = 1
                end
                if p75.SkinPart:FindFirstChild("RemoveRope") then
                    p75.Rope0.Transparency = 1
                    p75.Rope1.Transparency = 1
                end
                if p75.SkinPart:FindFirstChild("RemoveHandle") then
                    v86.Transparency = 1
                    return
                end
            else
                if v79 == "Chain" then
                    if game.ServerStorage.Skins[v79]:FindFirstChild(v78.Name) then
                        local v90 = game.ServerStorage.Skins[v79][v78.Name]
                        for _, v91 in p75:GetChildren() do
                            if v91.Name ~= "SkinPart" and v91.Name ~= "Attachment" then
                                continue
                            end
                            v91:Destroy()
                        end
                        for _, v92 in v90:GetChildren() do
                            if not (v92:IsA("BasePart") and (p75:FindFirstChild(v92.Name) and p75[v92.Name]:IsA("BasePart"))) then
                                continue
                            end
                            p75[v92.Name].Material = v92.Material
                            p75[v92.Name].Color = v92.Color
                            p75[v92.Name].Transparency = v92.Transparency
                            if (not p75[v92.Name]:IsA("MeshPart") or (not v92:IsA("MeshPart") or v92.MeshId == p75[v92.Name].MeshId) and ((not v92:IsA("MeshPart") or v92.TextureID == p75[v92.Name].TextureID) and ((not v92:FindFirstChildWhichIsA("SpecialMesh") or v92:FindFirstChildWhichIsA("SpecialMesh").TextureId == p75[v92.Name].TextureID) and (not v92:FindFirstChildWhichIsA("SpecialMesh") or v92:FindFirstChildWhichIsA("SpecialMesh").MeshId == p75[v92.Name].MeshId)))) and (not p75[v92.Name]:FindFirstChildWhichIsA("SpecialMesh") or p75[v92.Name]:FindFirstChildWhichIsA("SpecialMesh").MeshId == v92:FindFirstChildWhichIsA("SpecialMesh").MeshId) then
                                continue
                            end
                            local v93 = v92:Clone()
                            v93.Name = "SkinPart"
                            v93.Parent = p75
                            local v94 = v_u_1:makeStat("Weld", {
                                ["Part0"] = p75[v92.Name],
                                ["Part1"] = v93,
                                ["C0"] = CFrame.new(),
                                ["C1"] = CFrame.new(),
                                ["Parent"] = v93
                            })
                            if v92.Name == "WeaponAttach" then
                                v94.C0 = v94.C0 * CFrame.Angles(3.141592653589793, 0, 0)
                                if p75[v92.Name]:FindFirstChildWhichIsA("SpecialMesh") and not v78.IgnoreSourceOffset then
                                    v93:FindFirstChildWhichIsA("SpecialMesh").Offset = p75[v92.Name]:FindFirstChildWhichIsA("SpecialMesh").Offset
                                end
                                for _, v95 in v92:GetChildren() do
                                    if not (v95:IsA("Weld") and v95.Part1:IsDescendantOf(v90)) then
                                        continue
                                    end
                                    local v96 = v95.Part1:Clone()
                                    v96.Parent = p75
                                    local v97 = v_u_1:makeStat("Weld", {
                                        ["Part0"] = p75[v92.Name],
                                        ["Part1"] = v96,
                                        ["C0"] = v95.C0,
                                        ["C1"] = v95.C1,
                                        ["Parent"] = p75[v92.Name]
                                    })
                                    if v78.Name == "Jack-o-lantern" then
                                        v97.C0 = CFrame.new(-0.159, -0.45, -0.03) * CFrame.Angles(0, 0, 3.141592653589793)
                                    else
                                        local _ = v78.Name == "Wilted Tree"
                                    end
                                end
                            end
                            p75[v92.Name].Transparency = 2
                        end
                    end
                    if v84 and v78.WeaponTexture == v84 then
                        v86.TextureID = v84
                        p75.ChainEnd.TextureID = v84
                        p75.WeaponAttach:FindFirstChildWhichIsA("SpecialMesh").TextureId = v84
                    else
                        v86.TextureID = ""
                        p75.ChainEnd.TextureID = ""
                        p75.WeaponAttach:FindFirstChildWhichIsA("SpecialMesh").TextureId = ""
                    end
                end
                if v79 == "Packed Ice" then
                    if p75:FindFirstChild("SkinPart") then
                        p75.SkinPart:Destroy()
                    end
                    v86.Color = v78.Color or Color3.fromRGB(152, 194, 219)
                    v86.Material = v78.Material or Enum.Material.Slate
                    v86.Transparency = 0.25
                    for _, v98 in v86:GetChildren() do
                        if v98.Name ~= "ClonedEffect" then
                            continue
                        end
                        v98:Destroy()
                    end
                    local v99
                    if v78.MeshName then
                        v99 = v_u_5:generateSkinMeshForTool(p75, v86, v78)
                    else
                        v99 = nil
                    end
                    if game.ServerStorage.Skins[v79]:FindFirstChild(v78.Name) and game.ServerStorage.Skins[v79][v78.Name]:IsA("BasePart") then
                        for _, v100 in game.ServerStorage.Skins[v79][v78.Name]:GetChildren() do
                            if v100:IsA("SurfaceAppearance") then
                                continue
                            end
                            local v101 = v100:Clone()
                            v101.Name = "ClonedEffect"
                            v101.Parent = v86
                        end
                    end
                    if v99 and v99:FindFirstChild("HideIcePart") then
                        v86.Transparency = 1
                    end
                    if v78.Name == "Diamondfrost" and not p75:FindFirstChild("IceProp") then
                        local v102 = game.ServerStorage.Misc.DiamondfrostProps
                        local v103 = v102:GetChildren()[math.random(#v102:GetChildren())]:Clone()
                        v103.Name = v103.Name .. "_IceProp"
                        if v103:IsA("Model") then
                            v103:ScaleTo(0.6666666666666666)
                        end
                        if v103:IsA("BasePart") then
                            v103.Size = v103.Size / 1.5
                        end
                        v103.Parent = p75
                        local v104 = Instance.new("Weld")
                        v104.Part0 = v86
                        local v105
                        if v103:IsA("Model") then
                            v105 = v103.PrimaryPart or v103
                        else
                            v105 = v103
                        end
                        v104.Part1 = v105
                        v104.C0 = CFrame.identity
                        v104.C1 = v104.Part1.CFrame:ToObjectSpace(v103:GetPivot())
                        v104.Name = v104.Name .. "_IceProp"
                        v104.Parent = v86
                        return
                    end
                else
                    if v79 == "Knife" then
                        if v84 then
                            v86:FindFirstChildWhichIsA("SpecialMesh").TextureId = v84
                        elseif not v84 then
                            v86:FindFirstChildWhichIsA("SpecialMesh").TextureId = game.ServerStorage.Tools.Weapons.Knife.Handle.Mesh.TextureId
                        end
                        if p75:FindFirstChild("SkinPart") then
                            p75.SkinPart:Destroy()
                        end
                        if v78.MeshName then
                            v_u_5:generateSkinMeshForTool(p75, v86, v78)
                            v86.Transparency = 1
                        else
                            if p75:FindFirstChild("SkinPart") then
                                p75.SkinPart:Destroy()
                            end
                            v86.Transparency = 0
                        end
                    end
                    if v79 == "Sniper" then
                        return
                    end
                    if v79 == "Tommy Gun" then
                        return
                    end
                    if v79 == "Handgun" then
                        local v106 = {}
                        for _, v107 in pairs(p75:GetChildren()) do
                            if not v107:IsA("BasePart") or v107.Name ~= "SkinPart" and v107.Name ~= "Slide" then
                                continue
                            end
                            table.insert(v106, v107)
                        end
                        local v108 = v78.WeaponTexture or ""
                        local v109 = v78.MeshName
                        if v109 then
                            v109 = game.ServerStorage.Skins[p75.Name]:FindFirstChild(v78.MeshName)
                        end
                        if p75:FindFirstChild("MeshSkinPart") then
                            p75.MeshSkinPart:Destroy()
                        end
                        local v110, v111
                        if v109 and v109:IsA("Folder") then
                            local v112 = v109:FindFirstChild("Slide")
                            local v113 = v109:FindFirstChild("SkinPart")
                            if v113 then
                                v113 = v113:FindFirstChildWhichIsA("Texture")
                            end
                            if v113 then
                                v110 = v113.Texture or v108
                            else
                                v110 = v108
                            end
                            v111 = nil
                            if v112 and v112:IsA("MeshPart") then
                                v111 = v112
                            elseif v112 and v112:IsA("Decal") then
                                v108 = v112.Texture
                            end
                        elseif v109 then
                            v111 = v109
                            v110 = ""
                        else
                            v110 = v108
                            v111 = v109
                        end
                        if v111 then
                            local v114
                            if v109:IsA("Folder") then
                                v114 = v111:Clone()
                                v114.Massless = true
                                v114.CanCollide = false
                                v114.Anchored = false
                                v114.Parent = p75
                                local v115 = v114:FindFirstChild("SkinPart")
                                v_u_1:makeStat("Weld", {
                                    ["Part0"] = nil,
                                    ["Part1"] = nil,
                                    ["C0"] = nil,
                                    ["Name"] = "SkinWeld",
                                    ["Parent"] = nil,
                                    ["Part0"] = v115 and p75[v115.Value] or p75.Slide,
                                    ["Part1"] = v114,
                                    ["C0"] = v78.Offset or CFrame.new(),
                                    ["Parent"] = v114
                                })
                            else
                                v114 = v_u_5:generateSkinMeshForTool(p75, p75.Slide, v78)
                            end
                            v114.Name = "MeshSkinPart"
                            p75.Slide.Transparency = 1
                            v108 = ""
                        else
                            p75.Slide.Transparency = 0
                        end
                        for _, v116 in v106 do
                            local v117
                            if v116 == p75.Slide then
                                v117 = v108
                            else
                                v117 = v110
                            end
                            if v116:IsA("MeshPart") then
                                v116.TextureID = v117
                            elseif v116:FindFirstChildWhichIsA("SpecialMesh") then
                                v116:FindFirstChildWhichIsA("SpecialMesh").TextureId = v117
                            end
                            if v116.Name ~= "SkinPart" then
                                continue
                            end
                            for _, v118 in v116:GetChildren() do
                                if not v118:IsA("Texture") then
                                    continue
                                end
                                v118.Texture = v117
                            end
                        end
                        return
                    end
                    if v79 == "Shotgun" then
                        local v119 = v78.WeaponTexture or ""
                        if p75:FindFirstChild("SkinPart") then
                            p75.SkinPart:Destroy()
                        end
                        if v78.MeshName then
                            v_u_5:generateSkinMeshForTool(p75, v86, v78)
                            v86.Transparency = 1
                            return
                        end
                        v86.Transparency = 0
                        if v119 then
                            v86.TextureID = v119
                            return
                        end
                    else
                        if v79 == "Rake" then
                            return
                        end
                        if v79 == "Water Jug" then
                            return
                        end
                        if v79 == "Shovel" then
                            return
                        end
                        if v79 == "Rusty Shovel" then
                            return
                        end
                        if v79 == "Sign" then
                            if v85 == "" then
                                v86.Transparency = 1
                                v86.Mesh.MeshId = ""
                                p75.Part.Transparency = 0
                                p75.Pole.Transparency = 0
                            elseif v85 ~= "" then
                                v86.Transparency = 0
                                if v85 then
                                    v86.Mesh.MeshId = v85
                                end
                                p75.Part.Transparency = 1
                                p75.Pole.Transparency = 1
                            end
                            v86.Mesh.TextureId = v84 or ""
                            if v78.ImageColor3 then
                                v86.Color = v_u_1:TableToRGB(v78.ImageColor3)
                                p75.Part.Color = v86.Color
                                p75.Pole.Color = v86.Color
                            end
                            v86.Material = Enum.Material[v78.Material or "Wood"]
                            p75.Part.Material = v86.Material
                            p75.Pole.Material = v86.Material
                            v86.Mesh.Scale = v78.Scale or Vector3.new(1, 1, 1)
                            v86.Mesh.Offset = v78.Offset or Vector3.new()
                            p75.Part.Size = v78.DisplaySize or game.ServerStorage.Tools.SmilerTools.Sign.Part.Size
                            if p74.Character and v_u_2:isGiant(p74.Character) then
                                local v120 = p75.Part
                                v120.Size = v120.Size * 2
                            end
                            v86.Weld.C1 = v78.DisplayC1 or CFrame.new(0, -3.75, 0)
                            return
                        end
                        if v79 == "Key" then
                            v86.Transparency = 0
                            if p75:FindFirstChild("SkinPart") then
                                p75.SkinPart:Destroy()
                            end
                            if v78.Name ~= "Default" then
                                v_u_5:generateSkinMeshForTool(p75, v86, v78)
                                v86.Transparency = 1
                            end
                        end
                    end
                end
            end
        end
    end
end
function v_u_5.ApplyEffect(_, p121, p122, p123) -- name: ApplyEffect
    -- upvalues: (copy) v_u_5
    local v124 = p121:FindFirstChild("Marketplace")
    if typeof(p122) == "string" and (typeof(p123) == "table" and v124) then
        local v125 = nil
        if v124.Effects:FindFirstChild(p122) and v124.Effects[p122]:FindFirstChild(v124.Effects[p122].Equipped.Value) then
            local v126 = v124.Effects[p122].Equipped.Value
            for _, v127 in pairs(v_u_5.Inventory.Effects[p122]) do
                if v127.Name ~= v126 then
                    continue
                end
                v125 = v127
            end
        end
        if v125 then
            local v128 = v125.Texture
            for _, v129 in p123 do
                local v130 = v129:FindFirstChild("EffectsEmitter")
                if v125.Name == "Default" then
                    if v130 then
                        v130:Destroy()
                    end
                    return
                end
                if v130 then
                    continue
                end
                local v131 = script.EffectsEmitter:Clone()
                v131.Texture = v128
                v131.Parent = v129
            end
        end
    end
end
function v_u_5.getBuyCooldown(_, p132) -- name: getBuyCooldown
    -- upvalues: (copy) v_u_4
    if game["Run Service"]:IsServer() then
        return v_u_4[p132]
    else
        return script.BuyCooldown:InvokeServer(p132)
    end
end
function v_u_5.setBuyCooldown(_, p133, p134) -- name: setBuyCooldown
    -- upvalues: (copy) v_u_4
    v_u_4[p133] = p134
end
function v_u_5.installMarketplace(_, p135) -- name: installMarketplace
    -- upvalues: (copy) v_u_5, (copy) v_u_1
    local v136 = v_u_5.Inventory
    local v137 = Instance.new("Folder")
    v137.Name = "Marketplace"
    v137.Parent = p135
    for v138, v139 in pairs(v136) do
        local v140 = Instance.new("Folder")
        v140.Name = v138
        v140.Parent = v137
        if typeof(v138) == "string" then
            for v141, v142 in pairs(v136[v138]) do
                if typeof(v141) == "string" then
                    local v143 = v_u_1:makeStat("Folder", {
                        ["Name"] = v141,
                        ["Parent"] = v140
                    })
                    for v144, v145 in pairs(v136[v138][v141]) do
                        if typeof(v144) == "string" then
                            local v146 = v_u_1:makeStat("Folder", {
                                ["Name"] = v144,
                                ["Parent"] = v143
                            })
                            for v147, v148 in pairs(v136[v138][v141][v144]) do
                                if typeof(v147) == "string" then
                                    v_u_1:makeStat("Folder", {
                                        ["Name"] = v147,
                                        ["Parent"] = v146
                                    })
                                else
                                    if typeof(v147) ~= "number" then
                                        continue
                                    end
                                    v_u_1:makeStat("BoolValue", {
                                        ["Name"] = v148.Name,
                                        ["Value"] = v148.Owned or false,
                                        ["Parent"] = v146
                                    })
                                    if v146:FindFirstChild("Equipped") then
                                        continue
                                    end
                                    v_u_1:makeStat("StringValue", {
                                        ["Name"] = "Equipped",
                                        ["Value"] = "Default",
                                        ["Parent"] = nil,
                                        ["Parent"] = v146
                                    })
                                end
                            end
                        else
                            if typeof(v144) ~= "number" then
                                continue
                            end
                            v_u_1:makeStat("BoolValue", {
                                ["Name"] = v145.Name,
                                ["Value"] = v145.Owned or false,
                                ["Parent"] = v143
                            })
                            if v143:FindFirstChild("Equipped") then
                                continue
                            end
                            v_u_1:makeStat("StringValue", {
                                ["Name"] = "Equipped",
                                ["Value"] = "Default",
                                ["Parent"] = nil,
                                ["Parent"] = v143
                            })
                        end
                    end
                else
                    if typeof(v141) ~= "number" then
                        continue
                    end
                    v_u_1:makeStat("BoolValue", {
                        ["Name"] = v142.Name,
                        ["Value"] = v142.Owned or false,
                        ["Parent"] = v140
                    })
                    if v140:FindFirstChild("Equipped") then
                        continue
                    end
                    v_u_1:makeStat("StringValue", {
                        ["Name"] = "Equipped",
                        ["Value"] = "Default",
                        ["Parent"] = nil,
                        ["Parent"] = v140
                    })
                end
            end
        else
            if typeof(v138) ~= "number" then
                continue
            end
            v_u_1:makeStat("BoolValue", {
                ["Name"] = v139.Name,
                ["Value"] = v139.Owned or false,
                ["Parent"] = v140
            })
            if v140:FindFirstChild("Equipped") then
                continue
            end
            v_u_1:makeStat("StringValue", {
                ["Name"] = "Equipped",
                ["Value"] = "Default",
                ["Parent"] = nil,
                ["Parent"] = v140
            })
        end
    end
end
if game["Run Service"]:IsServer() then
    function script.BuyCooldown.OnServerInvoke(_, p149)
        -- upvalues: (copy) v_u_4
        return v_u_4[p149]
    end
end
return v_u_5
