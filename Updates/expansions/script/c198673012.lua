--Darklord Ukoback (Rush)
local s,id=GetID()
Duel.LoadScript("darklord_custom_rush.lua")
local d,r=DarklordCustomRush,RushCustomCards
s.listed_series={SET_DARKLORD}

function s.initial_effect(c)
	r.event(c,id,EFFECT_TYPE_SINGLE|EFFECT_TYPE_TRIGGER_O,d.events,CATEGORY_TOGRAVE,nil,s.target,s.operation,false,EFFECT_FLAG_DELAY)
end
function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then return Duel.GetFieldGroupCount(tp,LOCATION_DECK,0)>=4 end
	Duel.SetPossibleOperationInfo(0,CATEGORY_TOGRAVE,nil,1,tp,LOCATION_DECK)
end
function s.filter(c)
	return d.card(c) and c:IsAbleToGrave()
end
function s.operation(e,tp)
	r.excavate(e,tp,4,s.filter,function(_,p,tc) Duel.SendtoGrave(tc,REASON_EFFECT) end,false,HINTMSG_TOGRAVE,false)
end
