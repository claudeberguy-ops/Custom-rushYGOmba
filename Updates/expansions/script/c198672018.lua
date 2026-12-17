--Vendread Core (Rush)
local s,id=GetID()
Duel.LoadScript("vendread_custom_rush.lua")
local v=VendreadCustomRush
s.listed_series={SET_VENDREAD}
function s.initial_effect(c)
	v.ignition(c,id,{target=s.target,operation=s.operation})
end
function s.filter(c)
	return c:IsFacedown() and v.ritual(c) and c:HasLevel()
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return e:GetHandler():HasLevel() and Duel.IsExistingMatchingCard(s.filter,tp,LOCATION_EXTRA,0,1,nil) end
end
function s.operation(e,tp)
	local c=e:GetHandler()
	local revealed=v.choose(tp,Duel.GetMatchingGroup(s.filter,tp,LOCATION_EXTRA,0,nil),HINTMSG_CONFIRM)
	if not revealed then return end
	Duel.ConfirmCards(1-tp,revealed)
	if c:IsFaceup() and c:IsRelateToEffect(e) and c:HasLevel() then c:UpdateLevel(revealed:GetLevel(),RESET_EVENT|RESETS_STANDARD,c) end
end
