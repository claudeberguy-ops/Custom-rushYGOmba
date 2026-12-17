--Altergeist Pixiel (Rush)
local s,id=GetID()
Duel.LoadScript("altergeist_custom_rush.lua")
local a=AltergeistCustomRush
s.listed_series={SET_ALTERGEIST}

function s.initial_effect(c)
	a.excavateToHand(c,id,3,function(tc) return a.monster(tc) and tc:IsAbleToHand() end,nil,s.cost,true)
end
function s.cost(e,tp,pay)
	local c=e:GetHandler()
	if not c:IsFaceup() or not c:IsControler(tp) or not c:IsLocation(LOCATION_MZONE) or not c:IsAbleToGraveAsCost() then return false end
	return not pay or (c:IsRelateToEffect(e) and Duel.SendtoGrave(c,REASON_COST)>0)
end
