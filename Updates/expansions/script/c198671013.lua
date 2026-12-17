--Noble Knight Drystan (Rush)
local s,id=GetID()
Duel.LoadScript("noble_custom_rush.lua")
local n=NobleCustomRush
s.listed_series={SET_NOBLE_ARMS}
function s.initial_effect(c)
	n.ignition(c,id,{category=CATEGORY_ATKCHANGE,condition=n.armed,targeted=true,
		target=n.select_target(s.filter,0,LOCATION_MZONE,HINTMSG_FACEUP,CATEGORY_ATKCHANGE),
		operation=s.operation})
end
function s.filter(c)
	return c:IsFaceup() and c:IsType(TYPE_EFFECT) and c:HasLevel() and not c:IsMaximumModeSide()
end
function s.operation(e)
	local tc=Duel.GetFirstTarget()
	if tc and tc:IsRelateToEffect(e) and tc:IsFaceup() and tc:HasLevel() then
		tc:UpdateAttack(-tc:GetLevel(),RESETS_STANDARD_PHASE_END|RESET_SELF_TURN,e:GetHandler())
	end
end
