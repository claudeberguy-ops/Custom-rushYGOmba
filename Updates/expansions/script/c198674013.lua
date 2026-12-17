--Altergeist Emulatelf (Rush)
local s,id=GetID()
Duel.LoadScript("altergeist_custom_rush.lua")
local a,r=AltergeistCustomRush,RushCustomCards
s.listed_series={SET_ALTERGEIST}

function s.initial_effect(c)
	r.event(c,id,EFFECT_TYPE_ACTIVATE,{EVENT_ATTACK_ANNOUNCE},CATEGORY_ATKCHANGE|CATEGORY_DEFCHANGE,
		a.attacked,s.target,s.operation)
end
function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then return true end
	local tc=Duel.GetAttackTarget()
	e:SetLabelObject(tc)
	tc:CreateEffectRelation(e)
end
function s.operation(e,tp)
	local tc=e:GetLabelObject()
	if not tc or not tc:IsRelateToEffect(e) or not tc:IsFaceup() then return end
	tc:UpdateAttack(1400,RESETS_STANDARD_PHASE_END,e:GetHandler())
	tc:UpdateDefense(1800,RESETS_STANDARD_PHASE_END,e:GetHandler())
end
