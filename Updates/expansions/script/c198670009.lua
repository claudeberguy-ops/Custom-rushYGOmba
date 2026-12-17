--Emblema Salvation (Centur-Ion)
local s,id=GetID()
local CENTURION=SET_CENTUR_ION or SET_CENTURION or 0x19b
function s.initial_effect(c)
	local e1=Effect.CreateEffect(c)
	e1:SetCategory(CATEGORY_TODECK)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_FREE_CHAIN)
	e1:SetCondition(s.condition)
	e1:SetTarget(s.target)
	e1:SetOperation(s.operation)
	c:RegisterEffect(e1)
end
s.listed_series={CENTURION,SET_EMBLEMA}
function s.is_centurion_synchro(c)
	return c:IsFaceup() and c:IsType(TYPE_SYNCHRO) and c:IsSetCard(CENTURION)
end
function s.condition(e,tp)
	return Duel.IsExistingMatchingCard(s.is_centurion_synchro,tp,LOCATION_MZONE,0,1,nil)
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
	local candidates=Duel.GetMatchingGroupRush(Card.IsAbleToDeck,tp,0,LOCATION_ONFIELD,nil)
	if chk==0 then return #candidates>0 end
	Duel.SetOperationInfo(0,CATEGORY_TODECK,candidates,1,1-tp,LOCATION_ONFIELD)
end
function s.operation(e,tp)
	local candidates=Duel.GetMatchingGroupRush(Card.IsAbleToDeck,tp,0,LOCATION_ONFIELD,nil)
	if #candidates>0 then
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TODECK)
		local selected=candidates:Select(tp,1,1,nil):AddMaximumCheck()
		Duel.HintSelection(selected,true)
		Duel.SendtoDeck(selected,nil,SEQ_DECKBOTTOM,REASON_EFFECT)
	end
	local lock=Effect.CreateEffect(e:GetHandler())
	lock:SetType(EFFECT_TYPE_FIELD)
	lock:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
	lock:SetCode(EFFECT_CANNOT_ACTIVATE)
	lock:SetTargetRange(1,0)
	lock:SetValue(s.activation_limit)
	lock:SetReset(RESET_PHASE|PHASE_END)
	Duel.RegisterEffect(lock,tp)
end
function s.activation_limit(e,re)
	return re:IsHasType(EFFECT_TYPE_ACTIVATE) and re:GetHandler():IsCode(id,61950680)
end
