--Altergeist Kidolga (Rush)
local s,id=GetID()
Duel.LoadScript("altergeist_custom_rush.lua")
local a,r=AltergeistCustomRush,RushCustomCards
s.listed_series={SET_ALTERGEIST}

function s.initial_effect(c)
	a.contactFusion(c,2,true)
	r.ignition(c,id,CATEGORY_SPECIAL_SUMMON,s.target,s.operation)
end
function s.filter(c,e,tp)
	return c:IsMonster() and c:IsLevelBelow(4) and c:IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP_DEFENSE)
end
function s.pool(e,tp)
	return Duel.GetMatchingGroup(aux.NecroValleyFilter(s.filter),tp,0,LOCATION_GRAVE,nil,e,tp)
end
function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and a.handCost(tp,false) and #s.pool(e,tp)>0 end
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,1-tp,LOCATION_GRAVE)
end
function s.operation(e,tp)
	if Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 or not a.handCost(tp,true) then return end
	local tc=r.one(tp,s.pool(e,tp),HINTMSG_SPSUMMON)
	if tc and Duel.SpecialSummonStep(tc,0,tp,tp,false,false,POS_FACEUP_DEFENSE) then
		local name=Effect.CreateEffect(e:GetHandler())
		name:SetType(EFFECT_TYPE_SINGLE)
		name:SetCode(EFFECT_CHANGE_CODE)
		name:SetValue(a.assignedName)
		name:SetReset(RESET_EVENT|RESETS_STANDARD)
		tc:RegisterEffect(name)
		local set=name:Clone()
		set:SetCode(EFFECT_ADD_SETCODE)
		set:SetValue(SET_ALTERGEIST)
		tc:RegisterEffect(set)
		local lock=name:Clone()
		lock:SetCode(EFFECT_CANNOT_TRIGGER)
		lock:SetValue(1)
		tc:RegisterEffect(lock)
	end
	Duel.SpecialSummonComplete()
end
