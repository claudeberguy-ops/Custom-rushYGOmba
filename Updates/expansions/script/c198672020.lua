--Vendread Striges (Rush)
local s,id=GetID()
Duel.LoadScript("vendread_custom_rush.lua")
local v=VendreadCustomRush
s.listed_series={SET_VENDREAD}
function s.initial_effect(c)
	v.ignition(c,id,{category=CATEGORY_DRAW,target=s.target,operation=s.operation})
end
function s.filter(c,tp)
	return c:IsSetCard(SET_VENDREAD) and c:IsAbleToGraveAsCost()
		and (not v.spell(c) or Duel.IsPlayerCanDraw(tp,2))
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsPlayerCanDraw(tp,1) and Duel.IsExistingMatchingCard(s.filter,tp,LOCATION_HAND,0,1,nil,tp) end
	Duel.SetOperationInfo(0,CATEGORY_DRAW,nil,0,tp,1)
	Duel.SetPossibleOperationInfo(0,CATEGORY_DRAW,nil,0,tp,1)
end
function s.operation(e,tp)
	local discard=v.choose(tp,Duel.GetMatchingGroup(s.filter,tp,LOCATION_HAND,0,nil,tp),HINTMSG_TOGRAVE)
	if not discard or Duel.SendtoGrave(discard,REASON_COST)==0 or not discard:IsLocation(LOCATION_GRAVE) then return end
	Duel.Draw(tp,1,REASON_EFFECT)
	if v.spell(discard) then
		Duel.BreakEffect()
		Duel.Draw(tp,1,REASON_EFFECT)
	end
end
