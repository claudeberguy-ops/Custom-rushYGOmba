--Vendread Battlelord (Rush)
local s,id=GetID()
Duel.LoadScript("vendread_custom_rush.lua")
local v=VendreadCustomRush
s.listed_series={SET_VENDREAD}
function s.initial_effect(c)
	c:EnableReviveLimit()
	v.ignition(c,id,{target=s.target,operation=s.operation})
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsPlayerCanDiscardDeckAsCost(tp,1) end
end
function s.operation(e,tp)
	if Duel.DiscardDeck(tp,1,REASON_COST)~=1 then return end
	local protection=Effect.CreateEffect(e:GetHandler())
	protection:SetType(EFFECT_TYPE_FIELD)
	protection:SetCode(EFFECT_INDESTRUCTABLE_EFFECT)
	protection:SetTargetRange(LOCATION_MZONE,LOCATION_MZONE)
	protection:SetTarget(function(e,c) return v.faceup_ritual(c) end)
	protection:SetValue(function(e,re) return re and re:IsTrapEffect() end)
	protection:SetReset(RESET_PHASE|PHASE_END)
	Duel.RegisterEffect(protection,tp)
end
