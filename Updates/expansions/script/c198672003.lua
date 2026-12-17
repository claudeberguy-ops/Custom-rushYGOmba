--Avendread Savior (Rush)
local s,id=GetID()
Duel.LoadScript("vendread_custom_rush.lua")
local v=VendreadCustomRush
s.listed_series={SET_VENDREAD}
s.listed_names={v.slayer_code}
function s.initial_effect(c)
	c:EnableReviveLimit()
	v.become_slayer(c)
	v.ignition(c,id,{category=CATEGORY_TOHAND|CATEGORY_ATKCHANGE,target=s.target,operation=s.operation})
end
function s.filter(c)
	return v.monster(c) and c:HasLevel() and not c:IsType(TYPE_RITUAL|TYPE_EXTRA) and c:IsAbleToHandAsCost()
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(s.filter,tp,LOCATION_GRAVE,0,1,nil)
		and Duel.IsExistingMatchingCard(v.effect_monster,tp,0,LOCATION_MZONE,1,nil) end
	Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_GRAVE)
end
function s.operation(e,tp)
	local material=v.choose(tp,Duel.GetMatchingGroup(s.filter,tp,LOCATION_GRAVE,0,nil),HINTMSG_ATOHAND)
	if not material then return end
	local level=material:GetLevel()
	if Duel.SendtoHand(material,nil,REASON_COST)==0 or not material:IsLocation(LOCATION_HAND) then return end
	Duel.ConfirmCards(1-tp,material)
	local tc=v.choose(tp,Duel.GetMatchingGroup(v.effect_monster,tp,0,LOCATION_MZONE,nil),HINTMSG_FACEUP)
	if tc then tc:UpdateAttack(-200*level,RESETS_STANDARD_PHASE_END,e:GetHandler()) end
end
