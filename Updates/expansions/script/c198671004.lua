--Noble Arms - Arfeudutyr (Rush)
local s,id=GetID()
Duel.LoadScript("noble_custom_rush.lua")
local n=NobleCustomRush
s.listed_series={SET_NOBLE_KNIGHT}
function s.initial_effect(c)
	aux.AddEquipProcedure(c,PLAYER_ALL)
	n.ignition(c,id,{range=LOCATION_SZONE,category=CATEGORY_DESTROY|CATEGORY_ATKCHANGE,targeted=true,
		condition=s.condition,target=n.select_target(Card.IsFacedown,0,LOCATION_ONFIELD,HINTMSG_DESTROY,CATEGORY_DESTROY),
		operation=s.operation})
end
function s.condition(e)
	local tc=n.equipped_knight(e)
	return tc and tc:IsAttackAbove(500)
end
function s.operation(e)
	local tc=n.equipped_knight(e)
	local target=Duel.GetFirstTarget()
	if not e:GetHandler():IsRelateToEffect(e) or not tc or not tc:IsAttackAbove(500) or tc:IsImmuneToEffect(e) then return end
	if tc:UpdateAttack(-500,RESET_EVENT|RESETS_STANDARD,e:GetHandler())==-500
		and target and target:IsRelateToEffect(e) and target:IsFacedown() then Duel.Destroy(target,REASON_EFFECT) end
end
