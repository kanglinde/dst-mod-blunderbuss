local TIMEOUT = 2

local NewStates = 
{
    State{
        name = "blunderbuss",
        tags = {"attack", "notalking", "abouttoattack"},
        server_states = {"blunderbuss"},
     
        onenter = function(inst)
            local buffaction = inst:GetBufferedAction()
            local target = buffaction ~= nil and buffaction.target or nil
            inst.sg.statemem.target = target
            inst.sg.statemem.target_position = target and Vector3(target.Transform:GetWorldPosition())

            inst.components.locomotor:Stop()
            inst.replica.combat:StartAttack()
            inst.AnimState:PlayAnimation("speargun")

            if target and target:IsValid() then
                inst:FacePoint(target.Transform:GetWorldPosition())
            end

            inst:PerformPreviewBufferedAction()
            inst.sg:SetTimeout(TIMEOUT)
        end,

        ontimeout = function(inst)
            inst:ClearBufferedAction()
            inst.sg:GoToState("idle", true)
        end,
     
        timeline=
        {
            TimeEvent(12*FRAMES, function(inst) inst.sg:RemoveStateTag("abouttoattack") end),
            TimeEvent(20*FRAMES, function(inst) inst.sg:RemoveStateTag("attack") end),
        },

        events=
        {
            EventHandler("animover", function(inst)
                inst.sg:GoToState("idle")
            end),
        },

        onexit = function(inst)
            if inst.sg:HasStateTag("abouttoattack") then
                inst.replica.combat:CancelAttack()
            end
        end,
    }
}

for _,state in pairs(NewStates) do
    AddStategraphState("wilson_client", state)
end