--Until Noble Arms are Needed Once Again (Rush)
local s,id=GetID()
Duel.LoadScript("noble_custom_rush.lua")
local n=NobleCustomRush
s.listed_series={SET_NOBLE_KNIGHT,SET_NOBLE_ARMS}
function s.initial_effect(c)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_ACTIVATE)
	e:SetCode(EVENT_ATTACK_ANNOUNCE)
	e:SetCategory(CATEGORY_SPECIAL_SUMMON)
	e:SetCondition(s.condition)
	e:SetTarget(s.target)
	e:SetOperation(s.operation)
	c:RegisterEffect(e)
end
function s.condition(e,tp)
	return Duel.GetTurnPlayer()==1-tp and Duel.GetAttackTarget()==nil
end
function s.arm_count(tp)
	return Duel.GetMatchingGroupCount(Card.IsSetCard,tp,LOCATION_GRAVE,0,nil,SET_NOBLE_ARMS)
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then
		local count=s.arm_count(tp)
		return count>0 and Duel.GetFieldGroupCount(tp,LOCATION_DECK,0)>=count
			and Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and Duel.IsPlayerCanSpecialSummon(tp)
	end
	Duel.SetPossibleOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_DECK)
end
function s.filter(c,e,tp)
	return n.knight(c) and c:IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP_ATTACK)
end
function s.operation(e,tp)
	local count=s.arm_count(tp)
	if count==0 or Duel.GetFieldGroupCount(tp,LOCATION_DECK,0)<count then return end
	Duel.ConfirmDecktop(tp,count)
	local candidates=Duel.GetDecktopGroup(tp,count):Filter(s.filter,nil,e,tp)
	local max=Duel.GetLocationCount(tp,LOCATION_MZONE)
	if Duel.IsPlayerAffectedByEffect(tp,CARD_BLUEEYES_SPIRIT) then max=math.min(max,1) end
	if max<=0 or #candidates==0 then return end
	if #candidates>max then
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
		candidates=candidates:Select(tp,max,max,nil)
	end
	Duel.DisableShuffleCheck()
	for tc in candidates:Iter() do
		if Duel.SpecialSummonStep(tc,0,tp,tp,false,false,POS_FACEUP_ATTACK) then
			for _,code in ipairs({EFFECT_INDESTRUCTABLE_BATTLE,EFFECT_INDESTRUCTABLE_EFFECT}) do
				local p=Effect.CreateEffect(e:GetHandler())
				p:SetType(EFFECT_TYPE_SINGLE)
				p:SetCode(code)
				p:SetValue(1)
				p:SetReset(RESETS_STANDARD_PHASE_END)
				tc:RegisterEffect(p)
			end
		end
	end
	Duel.SpecialSummonComplete()
end
