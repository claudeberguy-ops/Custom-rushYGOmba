--Altergeist Malwisp (Rush)
local s,id=GetID()
Duel.LoadScript("altergeist_custom_rush.lua")
local a,r=AltergeistCustomRush,RushCustomCards
s.listed_series={SET_ALTERGEIST}

function s.initial_effect(c)
	r.event(c,id,EFFECT_TYPE_SINGLE|EFFECT_TYPE_TRIGGER_O,{EVENT_SUMMON_SUCCESS},
		CATEGORY_SPECIAL_SUMMON,nil,s.target,s.operation,false,EFFECT_FLAG_DELAY)
end
function s.filter(c,e,tp)
	return c:IsLevelBelow(4) and a.revive(c,e,tp,POS_FACEUP_DEFENSE)
end
function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then
		return Duel.IsPlayerCanDiscardDeckAsCost(tp,1) and Duel.GetLocationCount(tp,LOCATION_MZONE)>0
	end
	Duel.SetPossibleOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_GRAVE)
end
function s.operation(e,tp)
	if not r.mill(tp,1) or Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 then return end
	local tc=r.one(tp,r.graveGroup(tp,s.filter,nil,e,tp),HINTMSG_SPSUMMON)
	if tc then Duel.SpecialSummon(tc,0,tp,tp,false,false,POS_FACEUP_DEFENSE) end
end
