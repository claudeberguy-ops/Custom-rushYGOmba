--Centur-Ion Phalanx
local s,id=GetID()
local CENTURION=SET_CENTUR_ION or SET_CENTURION or 0x19b
function s.initial_effect(c)
	local e1=Effect.CreateEffect(c)
	e1:SetCategory(CATEGORY_ATKCHANGE)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_ATTACK_ANNOUNCE)
	e1:SetCondition(s.condition)
	e1:SetOperation(s.operation)
	c:RegisterEffect(e1)
end
s.listed_series={CENTURION}
function s.condition(e,tp)
	local attacker=Duel.GetAttacker()
	return attacker and attacker:IsControler(1-tp)
end
function s.is_centurion_synchro(c)
	return c:IsFaceup() and c:IsType(TYPE_SYNCHRO) and c:IsSetCard(CENTURION)
end
function s.operation(e,tp)
	if Duel.IsExistingMatchingCard(s.is_centurion_synchro,tp,LOCATION_MZONE,0,1,nil) then
		Duel.NegateAttack()
		return
	end
	local opposing_monsters=Duel.GetMatchingGroupRush(Card.IsFaceup,tp,0,LOCATION_MZONE,nil)
	for monster in opposing_monsters:Iter() do
		local attack=Effect.CreateEffect(e:GetHandler())
		attack:SetType(EFFECT_TYPE_SINGLE)
		attack:SetCode(EFFECT_UPDATE_ATTACK)
		attack:SetValue(-1500)
		attack:SetReset(RESETS_STANDARD_PHASE_END)
		monster:RegisterEffect(attack)
	end
end
