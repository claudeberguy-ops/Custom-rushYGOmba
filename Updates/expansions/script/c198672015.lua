--Vendread Houndhorde (Rush)
local s,id=GetID()
Duel.LoadScript("vendread_custom_rush.lua")
local v=VendreadCustomRush
s.listed_series={SET_VENDREAD}
function s.initial_effect(c)
	v.ignition(c,id,{category=CATEGORY_DESTROY,condition=s.condition,targeted=true,target=s.target,operation=s.operation})
end
function s.condition(e,tp)
	return v.summoned_this_turn(e) and Duel.IsExistingMatchingCard(v.faceup_ritual,tp,LOCATION_MZONE,0,1,nil)
end
function s.filter(c)
	return c:IsLocation(LOCATION_SZONE) or c:IsSpellTrap()
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
	if chkc then return chkc:IsOnField() and chkc:IsControler(1-tp) and s.filter(chkc) end
	if chk==0 then return Duel.IsExistingTarget(s.filter,tp,0,LOCATION_ONFIELD,1,nil) end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
	local g=Duel.SelectTarget(tp,s.filter,tp,0,LOCATION_ONFIELD,1,1,nil)
	Duel.SetOperationInfo(0,CATEGORY_DESTROY,g,1,0,0)
end
function s.operation(e)
	local c=Duel.GetFirstTarget()
	if c and c:IsRelateToEffect(e) then Duel.Destroy(c,REASON_EFFECT) end
end
