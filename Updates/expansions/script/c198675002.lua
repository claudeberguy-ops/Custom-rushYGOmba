-- Windwitch - Crystal Bell (Rush)
local s,id=GetID()
Duel.LoadScript("windwitch_custom_rush.lua")
local w,r=WindwitchCustomRush,RushCustomCards
local winter=198675008
s.listed_names={winter,14577226}
s.listed_series={SET_WINDWITCH}

function s.initial_effect(c)
	c:EnableReviveLimit()
	Fusion.AddProcMix(c,false,false,{winter,14577226},aux.FilterBoolFunctionEx(Card.IsSetCard,SET_WINDWITCH))
	r.ignition(c,id,CATEGORY_SPECIAL_SUMMON,s.target,s.operation,r.specialSummoned)
end

function s.winter(c,e,tp)
	return c:IsCode(winter,14577226) and c:IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP)
end

function s.low(c,e,tp)
	return w.monster(c) and not c:IsCode(winter,14577226) and c:IsLevelBelow(4)
		and c:IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP)
end

function s.enoughZones(tp)
	return Duel.GetLocationCount(tp,LOCATION_MZONE)>=2 and Duel.IsPlayerCanSpecialSummonCount(tp,2)
end

function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then
		return s.enoughZones(tp) and #r.graveGroup(tp,s.winter,nil,e,tp)>0 and #r.graveGroup(tp,s.low,nil,e,tp)>0
	end
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,2,tp,LOCATION_GRAVE)
end

function s.operation(e,tp)
	if not s.enoughZones(tp) then return end
	local winters=r.graveGroup(tp,s.winter,nil,e,tp)
	local lower=r.graveGroup(tp,s.low,nil,e,tp)
	if #winters==0 or #lower==0 then return end
	local first=r.one(tp,winters,HINTMSG_SPSUMMON)
	local second=r.one(tp,lower,HINTMSG_SPSUMMON)
	if first and second then Duel.SpecialSummon(Group.FromCards(first,second),0,tp,tp,false,false,POS_FACEUP) end
end
