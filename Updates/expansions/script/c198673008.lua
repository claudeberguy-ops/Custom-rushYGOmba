--Darklord Morningstar (Rush)
local s,id=GetID()
Duel.LoadScript("darklord_custom_rush.lua")
local d,r=DarklordCustomRush,RushCustomCards
s.listed_series={SET_DARKLORD}

function s.initial_effect(c)
	r.event(c,id,EFFECT_TYPE_SINGLE|EFFECT_TYPE_TRIGGER_O,{EVENT_SUMMON_SUCCESS},CATEGORY_SPECIAL_SUMMON,
		function(e) return e:GetHandler():IsTributeSummoned() end,s.target,s.operation,false,EFFECT_FLAG_DELAY)
end
function s.max(tp)
	local count=math.min(Duel.GetLocationCount(tp,LOCATION_MZONE),
		Duel.GetMatchingGroupCount(r.faceupEffect,tp,0,LOCATION_MZONE,nil))
	if Duel.IsPlayerAffectedByEffect(tp,CARD_BLUEEYES_SPIRIT) then return math.min(1,count) end
	return count
end
function s.pool(e,tp)
	return Duel.GetMatchingGroup(aux.NecroValleyFilter(d.revive),tp,LOCATION_HAND|LOCATION_GRAVE,0,nil,e,tp,POS_FACEUP)
end
function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then return s.max(tp)>0 and #s.pool(e,tp)>0 end
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_HAND|LOCATION_GRAVE)
end
function s.operation(e,tp)
	local g=s.pool(e,tp)
	local max=s.max(tp)
	if #g==0 or max<=0 then return end
	local selected=aux.SelectUnselectGroup(g,e,tp,1,max,aux.dncheck,1,tp,HINTMSG_SPSUMMON)
	if #selected>0 then Duel.SpecialSummon(selected,0,tp,tp,false,false,POS_FACEUP) end
end
