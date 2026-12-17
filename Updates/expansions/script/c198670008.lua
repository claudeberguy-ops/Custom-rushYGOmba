--Wake Up Centur-Ion!
local s,id=GetID()
local CENTURION=SET_CENTUR_ION or SET_CENTURION or 0x19b
function s.initial_effect(c)
	local e1=Effect.CreateEffect(c)
	e1:SetCategory(CATEGORY_SPECIAL_SUMMON|CATEGORY_ATKCHANGE|CATEGORY_DEFCHANGE)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_FREE_CHAIN)
	e1:SetCost(s.cost)
	e1:SetTarget(s.target)
	e1:SetOperation(s.operation)
	c:RegisterEffect(e1)
end
s.listed_series={CENTURION}
function s.cost(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsPlayerCanDiscardDeckAsCost(tp,3) end
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and Duel.IsPlayerCanSpecialSummon(tp) end
	Duel.SetPossibleOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_GRAVE)
end
function s.summon_filter(c,e,tp)
	return c:IsLocation(LOCATION_GRAVE) and c:IsMonster() and c:IsSetCard(CENTURION)
		and c:IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP)
end
function s.operation(e,tp,eg,ep,ev,re,r,rp)
	--Rush Duel requirements are paid during resolution.
	if Duel.DiscardDeck(tp,3,REASON_COST)~=3 or Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 then return end
	local candidates=Duel.GetOperatedGroup():Filter(aux.NecroValleyFilter(s.summon_filter),nil,e,tp)
	if #candidates==0 then return end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
	local target=candidates:Select(tp,1,1,nil):GetFirst()
	if Duel.SpecialSummonStep(target,0,tp,tp,false,false,POS_FACEUP) then
		local attack=Effect.CreateEffect(e:GetHandler())
		attack:SetType(EFFECT_TYPE_SINGLE)
		attack:SetCode(EFFECT_SET_ATTACK)
		attack:SetValue(0)
		attack:SetReset(RESET_EVENT|RESETS_STANDARD)
		target:RegisterEffect(attack)
		local defense=attack:Clone()
		defense:SetCode(EFFECT_SET_DEFENSE)
		target:RegisterEffect(defense)
	end
	Duel.SpecialSummonComplete()
end
