-- Thunder Dragonroar (Rush)
local s,id=GetID()
Duel.LoadScript("thunder_dragon_custom_rush.lua")
local t,r=ThunderDragonCustomRush,RushCustomCards
s.listed_series={SET_THUNDER_DRAGON}

function s.initial_effect(c)
	r.ignition(c,id,CATEGORY_SPECIAL_SUMMON,s.target,s.operation)
end

function s.revive(c,e,tp)
	return t.monster(c) and c:IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP_DEFENSE)
end

function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then
		return Duel.GetLocationCount(tp,LOCATION_MZONE)>0
			and Duel.IsExistingMatchingCard(Card.IsAbleToGraveAsCost,tp,LOCATION_HAND,0,1,nil)
			and (#r.graveGroup(tp,s.revive,nil,e,tp)>0
				or Duel.IsExistingMatchingCard(function(c)
					return c:IsAbleToGraveAsCost() and s.revive(c,e,tp)
				end,tp,LOCATION_HAND,0,1,nil))
	end
	Duel.SetPossibleOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_GRAVE)
end

function s.operation(e,tp)
	local cost=Duel.GetMatchingGroup(Card.IsAbleToGraveAsCost,tp,LOCATION_HAND,0,nil)
	if not r.payCard(tp,cost) or Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 then return end
	local pool=r.graveGroup(tp,s.revive,nil,e,tp)
	if #pool==0 or not Duel.SelectYesNo(tp,aux.Stringid(id,1)) then return end
	Duel.BreakEffect()
	local tc=r.one(tp,pool,HINTMSG_SPSUMMON)
	if tc and Duel.SpecialSummon(tc,0,tp,tp,false,false,POS_FACEUP_DEFENSE)>0 and tc:IsLocation(LOCATION_MZONE) then
		aux.DelayedOperation(tc,PHASE_END,id,e,tp,s.returnHand,nil,nil,nil,aux.Stringid(id,2))
	end
end

function s.returnHand(g)
	Duel.SendtoHand(g,nil,REASON_EFFECT)
end
