--Noble Knight Medraut (Rush)
local s,id=GetID()
Duel.LoadScript("noble_custom_rush.lua")
local n=NobleCustomRush
s.listed_series={SET_NOBLE_KNIGHT,SET_NOBLE_ARMS}
function s.initial_effect(c)
	n.top_three(c,id,CATEGORY_SPECIAL_SUMMON,
		function(tp) return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and Duel.IsPlayerCanSpecialSummon(tp) end,
		function(tc,e,tp) return not tc:IsCode(id,59057152) and n.revive_target(tc,e,tp,POS_FACEUP_DEFENSE) end,
		function(tc,tp) return Duel.SpecialSummon(tc,0,tp,tp,false,false,POS_FACEUP_DEFENSE) end)
end
