--Personal Spoofing (Rush)
local s,id=GetID()
Duel.LoadScript("altergeist_custom_rush.lua")
local a,r=AltergeistCustomRush,RushCustomCards
s.listed_series={SET_ALTERGEIST}

function s.initial_effect(c)
	r.event(c,id,EFFECT_TYPE_ACTIVATE,a.summons,CATEGORY_TODECK|CATEGORY_DRAW,s.condition,s.target,s.operation,false,EFFECT_FLAG_DELAY)
end
function s.condition(e,tp,eg)
	return Duel.IsTurnPlayer(1-tp) and r.anySummon(e,tp,eg)
end
function s.filter(c)
	return a.monster(c) and c:IsAbleToDeck() and not c:IsPublic()
end
function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	local draw=6-Duel.GetFieldGroupCount(tp,LOCATION_HAND,0)
	if chk==0 then
		return draw>0 and Duel.IsPlayerCanDraw(tp,draw) and Duel.IsExistingMatchingCard(s.filter,tp,LOCATION_HAND,0,1,nil)
	end
	Duel.SetOperationInfo(0,CATEGORY_DRAW,nil,0,tp,draw)
end
function s.operation(e,tp)
	local tc=r.one(tp,Duel.GetMatchingGroup(s.filter,tp,LOCATION_HAND,0,nil),HINTMSG_CONFIRM)
	if not tc then return end
	Duel.ConfirmCards(1-tp,tc)
	if Duel.SendtoDeck(tc,nil,SEQ_DECKBOTTOM,REASON_EFFECT)==0 then return end
	local draw=5-Duel.GetFieldGroupCount(tp,LOCATION_HAND,0)
	if draw>0 then Duel.Draw(tp,draw,REASON_EFFECT) end
end
