AddStategraphPostInit("wilson", function(inst)
	local old_attack = inst.actionhandlers[ACTIONS.ATTACK].deststate
	inst.actionhandlers[ACTIONS.ATTACK].deststate = function(inst, action, ...)
		if not (inst.sg:HasStateTag("attack") and action.target == inst.sg.statemem.attacktarget or inst.components.health:IsDead()) then
			local weapon = inst.components.combat ~= nil and inst.components.combat:GetWeapon() or nil
			if weapon and weapon:HasTag("blunderbuss") and weapon:HasTag("rangedweapon") then
				return "blunderbuss"
			end
		end
		return old_attack(inst, action, ...)
	end
end)

AddStategraphPostInit("wilson_client", function(inst)
	local old_attack = inst.actionhandlers[ACTIONS.ATTACK].deststate
	inst.actionhandlers[ACTIONS.ATTACK].deststate = function(inst, action, ...)
		if not (inst.sg:HasStateTag("attack") and action.target == inst.sg.statemem.attacktarget or IsEntityDead(inst)) then
			local equip = inst.replica.inventory:GetEquippedItem(EQUIPSLOTS.HANDS)
			if equip and equip:HasTag("blunderbuss") and equip:HasTag("rangedweapon") then
				return "blunderbuss"
			end
		end
		return old_attack(inst, action, ...)
	end
end)

AddComponentPostInit("container", function(self)
	local old_OnUpdate = self.OnUpdate
	function self:OnUpdate(dt)
		if self.inst:HasTag("blunderbuss") then
			if self.inst:HasTag("rangedweapon") then
				if self:IsEmpty() then 
					self.inst.OnAmmo(self.inst, false) 
				end
			else
				if not self:IsEmpty() then
					self.inst.SoundEmitter:PlaySound("dontstarve_DLC003/common/items/weapon/blunderbuss_load")
					self.inst.OnAmmo(self.inst, true)
				end
			end
		end
		old_OnUpdate(self, dt)
	end
end)