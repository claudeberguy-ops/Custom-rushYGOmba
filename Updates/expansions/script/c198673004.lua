--Darklord Contact (Rush)
local s,id=GetID()
Duel.LoadScript("darklord_custom_rush.lua")
local d,r=DarklordCustomRush,RushCustomCards
s.listed_series={SET_DARKLORD}

function s.initial_effect(c)
	d.spell(c,id,CATEGORY_SPECIAL_SUMMON,s.available,s.apply,s.mill)
end
function s.mill(tp,pay)
	if pay then return r.mill(tp,1) end
	return Duel.IsPlayerCanDiscardDeckAsCost(tp,1)
end
function s.available(e,tp)
	return Duel.GetLocationCount(tp,LOCATION_MZONE)>0
		and #r.graveGroup(tp,d.revive,nil,e,tp,POS_FACEUP_DEFENSE)>0
end
function s.apply(e,tp,source,milled)
	if Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 then return end
	local excluded=type(milled)=="Group" and milled:GetFirst() or nil
	local tc=r.one(tp,r.graveGroup(tp,d.revive,excluded,e,tp,POS_FACEUP_DEFENSE),HINTMSG_SPSUMMON)
	if tc then Duel.SpecialSummon(tc,0,tp,tp,false,false,POS_FACEUP_DEFENSE) end
end
