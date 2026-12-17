--The Sanctified Darklord (Rush)
local s,id=GetID()
Duel.LoadScript("darklord_custom_rush.lua")
local d,r=DarklordCustomRush,RushCustomCards
s.listed_series={SET_DARKLORD}

function s.initial_effect(c)
	d.trap(c,id,CATEGORY_DISABLE|CATEGORY_RECOVER,s.available,s.apply)
end
function s.filter(c)
	return r.faceupEffect(c) and not c:IsDisabled()
end
function s.available(e,tp)
	return Duel.IsExistingMatchingCard(s.filter,tp,LOCATION_MZONE,LOCATION_MZONE,1,nil)
end
function s.apply(e,tp)
	local tc=r.one(tp,Duel.GetMatchingGroup(s.filter,tp,LOCATION_MZONE,LOCATION_MZONE,nil),HINTMSG_NEGATE)
	if not tc then return end
	tc:NegateEffects(e:GetHandler(),RESETS_STANDARD_PHASE_END)
	Duel.AdjustInstantly(tc)
	if tc:IsDisabled() then Duel.Recover(tp,tc:GetAttack(),REASON_EFFECT) end
end
