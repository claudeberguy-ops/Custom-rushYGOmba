--Noble Arms - Clarent (Rush)
local s,id=GetID()
Duel.LoadScript("noble_custom_rush.lua")
local n=NobleCustomRush
s.listed_series={SET_NOBLE_KNIGHT}
function s.initial_effect(c)
	aux.AddEquipProcedure(c,PLAYER_ALL)
	n.ignition(c,id,{range=LOCATION_SZONE,condition=n.equipped_knight,cost=s.cost,operation=s.operation})
end
function s.cost(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.CheckLPCost(tp,500) end
	Duel.PayLPCost(tp,500)
end
function s.operation(e)
	local c=e:GetHandler()
	local tc=n.equipped_knight(e)
	if not c:IsRelateToEffect(e) or not tc then return end
	local a=Effect.CreateEffect(c)
	a:SetType(EFFECT_TYPE_SINGLE)
	a:SetCode(EFFECT_DIRECT_ATTACK)
	a:SetReset(RESETS_STANDARD_PHASE_END)
	tc:RegisterEffect(a)
end
