-- Windwitch - Glass Bell (Rush)
local s,id=GetID()
Duel.LoadScript("windwitch_custom_rush.lua")
local w,r=WindwitchCustomRush,RushCustomCards
s.listed_series={SET_WINDWITCH}

function s.initial_effect(c)
	r.ignition(c,id,CATEGORY_TOHAND|CATEGORY_SEARCH,s.target,s.operation,r.summoned)
end

function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then return Duel.GetFieldGroupCount(tp,LOCATION_DECK,0)>=3 end
	Duel.SetPossibleOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_DECK)
end

function s.filter(c)
	return w.monster(c) and not c:IsType(TYPE_TUNER) and c:IsAbleToHand()
end

function s.operation(e,tp)
	r.excavate(e,tp,3,s.filter,function(_,p,tc) r.revealAdd(p,tc) end,false,HINTMSG_ATOHAND,true)
end
