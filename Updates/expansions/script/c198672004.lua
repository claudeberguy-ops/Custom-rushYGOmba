--Vendread Scavenger (Rush)
local s,id=GetID()
Duel.LoadScript("vendread_custom_rush.lua")
local v=VendreadCustomRush
function s.initial_effect(c)
	c:EnableReviveLimit()
	v.ignition(c,id,{category=CATEGORY_ATKCHANGE,target=s.target,operation=s.operation})
end
function s.filter(c)
	return c:IsFaceup() and c:IsRace(RACE_ZOMBIE) and not c:IsMaximumModeSide() and c:IsAbleToGraveAsCost()
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(s.filter,tp,LOCATION_MZONE,0,1,e:GetHandler()) end
end
function s.operation(e,tp)
	local c=e:GetHandler()
	local material=v.choose(tp,Duel.GetMatchingGroup(s.filter,tp,LOCATION_MZONE,0,c),HINTMSG_TOGRAVE)
	if not material then return end
	local atk=material:GetAttack()
	if Duel.SendtoGrave(material,REASON_COST)>0 and material:IsLocation(LOCATION_GRAVE)
		and c:IsFaceup() and c:IsRelateToEffect(e) then c:UpdateAttack(atk,RESETS_STANDARD_PHASE_END,c) end
end
