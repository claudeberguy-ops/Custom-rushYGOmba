--Vendread Revenants (Rush)
local s,id=GetID()
Duel.LoadScript("vendread_custom_rush.lua")
local v=VendreadCustomRush
s.listed_series={SET_VENDREAD}
function s.initial_effect(c)
	v.ignition(c,id,{category=CATEGORY_SPECIAL_SUMMON,condition=v.summoned_this_turn,target=s.target,operation=s.operation})
end
function s.filter(c,e,tp)
	return c:IsLevelBelow(4) and v.revivable(c,e,tp)
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0
		and Duel.IsExistingMatchingCard(s.filter,tp,LOCATION_GRAVE,0,1,nil,e,tp) end
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_GRAVE)
end
function s.operation(e,tp)
	if Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 then return end
	local tc=v.choose(tp,Duel.GetMatchingGroup(aux.NecroValleyFilter(s.filter),tp,LOCATION_GRAVE,0,nil,e,tp),HINTMSG_SPSUMMON)
	if tc then Duel.SpecialSummon(tc,0,tp,tp,false,false,POS_FACEUP) end
end
