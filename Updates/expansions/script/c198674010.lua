--Altergeist Peritrator (Rush)
local s,id=GetID()
Duel.LoadScript("altergeist_custom_rush.lua")
local a,r=AltergeistCustomRush,RushCustomCards
s.listed_series={SET_ALTERGEIST}

function s.initial_effect(c)
	r.ignition(c,id,CATEGORY_DRAW,s.target,s.operation)
end
function s.filter(c)
	return c:IsSetCard(SET_ALTERGEIST)
end
function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then return Duel.IsPlayerCanDraw(tp,1) and a.handCost(tp,false,s.filter) end
	Duel.SetOperationInfo(0,CATEGORY_DRAW,nil,0,tp,1)
end
function s.operation(e,tp)
	if a.handCost(tp,true,s.filter) then Duel.Draw(tp,1,REASON_EFFECT) end
end
