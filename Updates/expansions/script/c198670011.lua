--Emblema Oath (Centur-Ion)
local s,id=GetID()
local CENTURION=SET_CENTUR_ION or SET_CENTURION or 0x19b
function s.initial_effect(c)
	local e1=Effect.CreateEffect(c)
	e1:SetCategory(CATEGORY_TODECK)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_FREE_CHAIN)
	e1:SetCost(s.cost)
	e1:SetTarget(s.target)
	e1:SetOperation(s.operation)
	c:RegisterEffect(e1)
end
s.listed_series={CENTURION,SET_EMBLEMA}
function s.cost(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsPlayerCanDiscardDeckAsCost(tp,1) end
end
function s.deck_filter(c)
	return c:IsMonster() and c:IsSetCard(CENTURION) and c:IsAbleToDeck()
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then
		return Duel.IsExistingMatchingCard(aux.NecroValleyFilter(s.deck_filter),tp,LOCATION_GRAVE,0,1,nil)
	end
	Duel.SetOperationInfo(0,CATEGORY_TODECK,nil,1,tp,LOCATION_GRAVE)
end
function s.operation(e,tp)
	if Duel.DiscardDeck(tp,1,REASON_COST)~=1 then return end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TODECK)
	local selected=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(s.deck_filter),tp,LOCATION_GRAVE,0,1,1,nil)
	if #selected==0 then return end
	Duel.HintSelection(selected,true)
	Duel.SendtoDeck(selected,nil,SEQ_DECKTOP,REASON_EFFECT)
end
