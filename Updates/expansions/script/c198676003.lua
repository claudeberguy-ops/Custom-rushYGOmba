-- Thunder Dragonhawk (Rush)
local s,id=GetID()
Duel.LoadScript("thunder_dragon_custom_rush.lua")
local t,r=ThunderDragonCustomRush,RushCustomCards
s.listed_series={SET_THUNDER_DRAGON}

function s.initial_effect(c)
	r.ignition(c,id,CATEGORY_TODECK|CATEGORY_DRAW,s.target,s.operation)
end

function s.canShuffle(c)
	return t.card(c) and c:IsAbleToDeck()
end

function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then
		return Duel.IsPlayerCanDraw(tp) and Duel.IsExistingMatchingCard(s.canShuffle,tp,LOCATION_HAND,0,1,nil)
	end
	Duel.SetOperationInfo(0,CATEGORY_TODECK,nil,1,tp,LOCATION_HAND)
	Duel.SetPossibleOperationInfo(0,CATEGORY_DRAW,nil,0,tp,1)
end

function s.operation(e,tp)
	local candidates=Duel.GetMatchingGroup(s.canShuffle,tp,LOCATION_HAND,0,nil)
	if #candidates==0 then return end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TODECK)
	local selected=candidates:Select(tp,1,#candidates,nil)
	if Duel.SendtoDeck(selected,nil,SEQ_DECKSHUFFLE,REASON_EFFECT)==0 then return end
	local count=selected:FilterCount(Card.IsLocation,nil,LOCATION_DECK)
	if count>0 then
		Duel.BreakEffect()
		Duel.Draw(tp,count,REASON_EFFECT)
	end
end
