--Darklord Enchantment (Rush)
local s,id=GetID()
Duel.LoadScript("darklord_custom_rush.lua")
local d,r=DarklordCustomRush,RushCustomCards
s.listed_series={SET_DARKLORD}

function s.initial_effect(c)
	d.trap(c,id,CATEGORY_CONTROL,s.available,s.apply)
end
function s.pool(tp)
	return Duel.GetMatchingGroup(function(c) return c:IsFaceup() and not c:IsMaximumMode() and c:IsControlerCanBeChanged() end,
		tp,0,LOCATION_MZONE,nil)
end
function s.available(e,tp)
	return #s.pool(tp)>0 and (Duel.GetLocationCount(tp,LOCATION_MZONE)>0
		or Duel.IsExistingMatchingCard(function(c) return c:IsFaceup() and d.monster(c) and c:IsAbleToGraveAsCost() end,tp,LOCATION_MZONE,0,1,nil))
end
function s.apply(e,tp)
	if Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 then return end
	local tc=r.one(tp,s.pool(tp),HINTMSG_CONTROL)
	if tc then Duel.GetControl(tc,tp,PHASE_END,1) end
end
