--Altergeist Multifaker (Rush)
local s,id=GetID()
Duel.LoadScript("altergeist_custom_rush.lua")
local a,r=AltergeistCustomRush,RushCustomCards
s.listed_series={SET_ALTERGEIST}

function s.initial_effect(c)
	r.ignition(c,id,CATEGORY_SPECIAL_SUMMON,s.target,s.operation,r.specialSummoned)
end
function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then return Duel.GetFieldGroupCount(tp,LOCATION_DECK,0)>=4 end
	Duel.SetPossibleOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_DECK)
end
function s.filter(c,e,tp)
	return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and a.revive(c,e,tp,POS_FACEUP_DEFENSE)
end
function s.operation(e,tp)
	r.excavate(e,tp,4,s.filter,function(_,p,tc)
		Duel.SpecialSummon(tc,0,p,p,false,false,POS_FACEUP_DEFENSE)
	end,false,HINTMSG_SPSUMMON,true)
end
