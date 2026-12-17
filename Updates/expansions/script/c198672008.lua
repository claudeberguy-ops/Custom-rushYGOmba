--Vendread Reunion (Rush)
local s,id=GetID()
Duel.LoadScript("vendread_custom_rush.lua")
local v=VendreadCustomRush
s.listed_series={SET_VENDREAD}
function s.initial_effect(c)
	v.trap(c,id,EVENT_ATTACK_ANNOUNCE,{category=CATEGORY_TODECK|CATEGORY_SPECIAL_SUMMON,
		condition=s.condition,target=s.target,operation=s.operation})
end
function s.condition(e,tp)
	return Duel.GetTurnPlayer()~=tp and Duel.GetAttacker()~=nil and Duel.GetAttackTarget()==nil
end
function s.material(c)
	return v.monster(c) and c:IsAbleToDeckOrExtraAsCost()
end
function s.summonable(c,e,tp,count)
	return v.ritual(c) and c:IsLevelBelow(count) and Duel.GetLocationCountFromEx(tp,tp,nil,c)>0
		and c:IsCanBeSpecialSummoned(e,0,tp,false,true,POS_FACEUP)
end
function s.extra_candidate(e,tp,count)
	return Duel.IsExistingMatchingCard(s.summonable,tp,LOCATION_EXTRA,0,1,nil,e,tp,count)
end
function s.returned_candidate(c,count)
	return v.ritual(c) and c:IsLevelBelow(count)
end
function s.valid_payment(mats,e,tp)
	return s.extra_candidate(e,tp,#mats) or mats:IsExists(s.returned_candidate,1,nil,#mats)
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then
		local materials=Duel.GetMatchingGroup(s.material,tp,LOCATION_GRAVE,0,nil)
		return #materials>0 and Duel.GetLocationCount(tp,LOCATION_MZONE)>0
			and Duel.IsPlayerCanSpecialSummon(tp) and s.valid_payment(materials,e,tp)
	end
	Duel.SetOperationInfo(0,CATEGORY_TODECK,nil,1,tp,LOCATION_GRAVE)
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_EXTRA)
end
function s.operation(e,tp)
	if Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 or not Duel.IsPlayerCanSpecialSummon(tp) then return end
	local materials=Duel.GetMatchingGroup(s.material,tp,LOCATION_GRAVE,0,nil)
	if #materials==0 or not s.valid_payment(materials,e,tp) then return end
	local selected=aux.SelectUnselectGroup(materials,e,tp,1,#materials,s.valid_payment,1,tp,HINTMSG_TODECK,s.valid_payment)
	if #selected==0 or not s.valid_payment(selected,e,tp) then return end
	Duel.HintSelection(selected,true)
	Duel.SendtoDeck(selected,nil,SEQ_DECKSHUFFLE,REASON_COST)
	local returned=selected:FilterCount(Card.IsLocation,nil,LOCATION_DECK|LOCATION_EXTRA)
	local tc=v.choose(tp,Duel.GetMatchingGroup(s.summonable,tp,LOCATION_EXTRA,0,nil,e,tp,returned),HINTMSG_SPSUMMON)
	if tc then Duel.SpecialSummon(tc,0,tp,tp,false,true,POS_FACEUP) end
end
