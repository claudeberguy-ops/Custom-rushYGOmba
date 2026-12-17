--Condemned Darklord (Rush)
local s,id=GetID()
Duel.LoadScript("darklord_custom_rush.lua")
local d,r=DarklordCustomRush,RushCustomCards
s.listed_series={SET_DARKLORD}

function s.initial_effect(c)
	c:EnableReviveLimit()
	Fusion.AddProcMix(c,false,false,d.monster,d.monster)
	r.ignition(c,id,CATEGORY_DRAW|CATEGORY_RECOVER,s.target,s.operation)
end
function s.costfilter(c)
	return d.card(c) and c:IsAbleToDeckOrExtraAsCost()
end
function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then return Duel.IsPlayerCanDraw(tp,1) and #r.graveGroup(tp,s.costfilter,nil)>0 end
	Duel.SetOperationInfo(0,CATEGORY_DRAW,nil,0,tp,1)
end
function s.operation(e,tp)
	local tc=r.one(tp,r.graveGroup(tp,s.costfilter,nil),HINTMSG_TODECK)
	if not tc then return end
	local level=d.monster(tc) and tc:GetLevel() or 0
	if Duel.SendtoDeck(tc,nil,SEQ_DECKSHUFFLE,REASON_COST)==0 then return end
	if Duel.Draw(tp,1,REASON_EFFECT)>0 and level>0 then Duel.Recover(tp,level*500,REASON_EFFECT) end
end
