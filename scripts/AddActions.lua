AddAction("LOADBLUNDERBUSS", STRINGS.ACTIONS.LOADBLUNDERBUSS, function(act)
    local gun = act.target
    gun.OnAmmo(gun, true)
    gun.SoundEmitter:PlaySound("dontstarve_DLC003/common/items/weapon/blunderbuss_load")

    local ammo = act.invobject
    if ammo.components.stackable then ammo = ammo.components.stackable:Get() end
    ammo:Remove()
    
    return true
end)
ACTIONS.LOADBLUNDERBUSS.mount_valid = true

AddComponentAction("USEITEM", "explosive", function(inst, doer, target, actions, right)
    if target:HasTag("blunderbuss") and not target:HasTag("rangedweapon") and 
        target.replica.container == nil and inst.prefab == "gunpowder" then
        table.insert(actions, ACTIONS.LOADBLUNDERBUSS)
    end
end)

local NewActions = {
    LOADBLUNDERBUSS = "give",
}

for act,state in pairs(NewActions) do
    AddStategraphActionHandler("wilson", ActionHandler(ACTIONS[act], state))
    AddStategraphActionHandler("wilson_client", ActionHandler(ACTIONS[act], state))
end