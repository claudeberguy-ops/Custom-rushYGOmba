--Altergeist Adminia (Rush)
local s,id=GetID()
Duel.LoadScript("altergeist_custom_rush.lua")
local a,r=AltergeistCustomRush,RushCustomCards
s.listed_series={SET_ALTERGEIST}

function s.initial_effect(c)
	a.contactFusion(c,3)
	r.ignition(c,id,CATEGORY_LEAVE_GRAVE,s.target,s.operation,r.specialSummoned)
end
function s.filter(c)
	return a.trap(c) and c:IsSSetable()
end
function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then return Duel.GetLocationCount(tp,LOCATION_SZONE)>0 and #r.graveGroup(tp,s.filter,nil)>0 end
	Duel.SetOperationInfo(0,CATEGORY_LEAVE_GRAVE,nil,1,tp,LOCATION_GRAVE)
end
function s.operation(e,tp)
	if Duel.GetLocationCount(tp,LOCATION_SZONE)<=0 then return end
	local tc=r.one(tp,r.graveGroup(tp,s.filter,nil),HINTMSG_SET)
	if tc then Duel.SSet(tp,tc) end
end
