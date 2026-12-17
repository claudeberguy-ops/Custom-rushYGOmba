--Altergeist Camouflage (Rush)
local s,id=GetID()
Duel.LoadScript("altergeist_custom_rush.lua")
local a,r=AltergeistCustomRush,RushCustomCards
s.listed_series={SET_ALTERGEIST}

function s.initial_effect(c)
	r.event(c,id,EFFECT_TYPE_ACTIVATE,{EVENT_ATTACK_ANNOUNCE},0,s.condition,s.target,s.operation)
end
function s.condition(e,tp)
	return a.attacked(e,tp) and Duel.GetAttackTarget():IsAttackPos()
end
function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then return Duel.IsPlayerCanDiscardDeckAsCost(tp,1) end
	local tc=Duel.GetAttackTarget()
	e:SetLabelObject(tc)
	tc:CreateEffectRelation(e)
end
function s.operation(e,tp)
	local tc=e:GetLabelObject()
	if not r.mill(tp,1) or not tc or not tc:IsRelateToEffect(e) then return end
	local protect=Effect.CreateEffect(e:GetHandler())
	protect:SetType(EFFECT_TYPE_SINGLE)
	protect:SetCode(EFFECT_INDESTRUCTABLE_BATTLE)
	protect:SetValue(1)
	protect:SetReset(RESETS_STANDARD_PHASE_END)
	tc:RegisterEffect(protect)
end
