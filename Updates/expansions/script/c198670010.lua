--Centur-Ion Bonds
local s,id=GetID()
local CENTURION=SET_CENTUR_ION or SET_CENTURION or 0x19b
function s.initial_effect(c)
	local e1=Effect.CreateEffect(c)
	e1:SetCategory(CATEGORY_SPECIAL_SUMMON)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_FREE_CHAIN)
	e1:SetCost(s.cost)
	e1:SetTarget(s.target)
	e1:SetOperation(s.operation)
	c:RegisterEffect(e1)
end
s.listed_series={CENTURION}
function s.summon_filter(c,e,tp)
	return c:IsType(TYPE_SYNCHRO) and c:IsSetCard(CENTURION)
		and c:IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP)
end
function s.cost_filter(c,e,tp)
	return c:IsMonster() and c:IsSetCard(CENTURION) and c:IsAbleToDeckOrExtraAsCost()
		and Duel.IsExistingMatchingCard(aux.NecroValleyFilter(s.summon_filter),tp,LOCATION_GRAVE,0,1,c,e,tp)
end
function s.cost(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(s.cost_filter,tp,LOCATION_GRAVE,0,1,nil,e,tp) end
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 end
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_GRAVE)
end
function s.operation(e,tp)
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TODECK)
	local requirement=Duel.SelectMatchingCard(tp,s.cost_filter,tp,LOCATION_GRAVE,0,1,1,nil,e,tp)
	if #requirement==0 then return end
	Duel.HintSelection(requirement,true)
	if Duel.SendtoDeck(requirement,nil,SEQ_DECKBOTTOM,REASON_COST)==0
		or Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 then return end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
	local selected=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(s.summon_filter),tp,LOCATION_GRAVE,0,1,1,nil,e,tp)
	if #selected>0 then Duel.SpecialSummon(selected,0,tp,tp,false,false,POS_FACEUP) end
end
