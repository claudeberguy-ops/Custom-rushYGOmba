--Altergeist Dragvirion (Rush)
local s,id=GetID()
Duel.LoadScript("altergeist_custom_rush.lua")
local a,r=AltergeistCustomRush,RushCustomCards
s.listed_series={SET_ALTERGEIST}

function s.initial_effect(c)
	c:EnableReviveLimit()
	Synchro.AddProcedure(c,aux.FilterBoolFunctionEx(Card.IsSetCard,SET_ALTERGEIST),1,1,Synchro.NonTuner(nil),1,99)
	r.ignition(c,id,CATEGORY_SPECIAL_SUMMON,s.target,s.operation)
end
function s.revive(c,e,tp,code)
	return not c:IsCode(code) and a.revive(c,e,tp,POS_FACEUP)
end
function s.payable(c,e,tp)
	return #r.graveGroup(tp,s.revive,nil,e,tp,c:GetCode())>0
end
function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then return a.faceupCost(tp,nil):IsExists(s.payable,1,nil,e,tp) end
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_GRAVE)
end
function s.operation(e,tp)
	local cost=r.one(tp,a.faceupCost(tp,nil):Filter(s.payable,nil,e,tp),HINTMSG_TOGRAVE)
	if not cost then return end
	local code=cost:GetCode()
	if Duel.SendtoGrave(cost,REASON_COST)==0 or Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 then return end
	local tc=r.one(tp,r.graveGroup(tp,s.revive,nil,e,tp,code),HINTMSG_SPSUMMON)
	if tc then Duel.SpecialSummon(tc,0,tp,tp,false,false,POS_FACEUP) end
end
