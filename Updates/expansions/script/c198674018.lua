--Altergeist Manifestation (Rush)
local s,id=GetID()
Duel.LoadScript("altergeist_custom_rush.lua")
local a,r=AltergeistCustomRush,RushCustomCards
s.listed_series={SET_ALTERGEIST}

function s.initial_effect(c)
	r.event(c,id,EFFECT_TYPE_ACTIVATE,a.summons,CATEGORY_SPECIAL_SUMMON,r.anySummon,s.target,s.operation,false,EFFECT_FLAG_DELAY)
	r.event(c,id,EFFECT_TYPE_ACTIVATE,{EVENT_ATTACK_ANNOUNCE},CATEGORY_SPECIAL_SUMMON,r.opponentAttack,s.target,s.operation)
end
function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then
		return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and #r.graveGroup(tp,a.revive,nil,e,tp,POS_FACEUP)>0
	end
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_GRAVE)
end
function s.operation(e,tp)
	if Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 then return end
	local tc=r.one(tp,r.graveGroup(tp,a.revive,nil,e,tp,POS_FACEUP),HINTMSG_SPSUMMON)
	if tc then Duel.SpecialSummon(tc,0,tp,tp,false,false,POS_FACEUP) end
end
