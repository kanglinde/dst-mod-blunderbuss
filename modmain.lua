GLOBAL.setmetatable(env,{__index=function(t,k) return GLOBAL.rawget(GLOBAL,k) end})

PrefabFiles = { "blunderbuss" }

Assets = {
    Asset("ANIM", "anim/player_actions_speargun.zip" ),
    Asset("ANIM", "anim/player_mount_actions_speargun.zip"),

    Asset("SOUNDPACKAGE", "sound/dontstarve_DLC003.fev"),
    Asset("SOUND", "sound/DLC003_sfx.fsb"),
}

modimport("scripts/AddStrings")
modimport("scripts/AddRecipes")
modimport("scripts/AddActions")
modimport("scripts/AddStates")
modimport("scripts/AddStates_client")
modimport("scripts/AddPostInit")

TUNING.AMMOSLOT = GetModConfigData("ammo_slot")

local params = {}
params.blunderbuss = {
    widget = {
        slotpos = {Vector3(0,   32 + 4,  0)},
        animbank = "ui_cookpot_1x2",
        animbuild = "ui_cookpot_1x2",
        pos = Vector3(0, 15, 0),
    },
    usespecificslotsforitems = true,
    type = "hand_inv",
}
params.blunderbuss.itemtestfn = function(container, item, slot)
    return item.prefab == "gunpowder"
end

local containers = require("containers")
local old_widgetsetup = containers.widgetsetup
function containers.widgetsetup(container, prefab, data)
    local t = params[prefab or container.inst.prefab]
    if t ~= nil then
        for k, v in pairs(t) do
            container[k] = v
        end
        container:SetNumSlots(container.widget.slotpos ~= nil and #container.widget.slotpos or 0)
    else
        old_widgetsetup(container, prefab, data)
    end
end