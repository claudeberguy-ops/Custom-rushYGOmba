--Darklord Uprising (Rush)
local s,id=GetID()
Duel.LoadScript("darklord_custom_rush.lua")
local d,r=DarklordCustomRush,RushCustomCards
s.listed_series={SET_DARKLORD}

function s.initial_effect(c)
	local target,operation=r.standardFusion(d.card,function(mc)
		return mc:IsLocation(LOCATION_HAND|LOCATION_MZONE) and mc:IsAbleToGrave()
	end)
	d.spell(c,id,CATEGORY_SPECIAL_SUMMON,
		function(e,tp) return target(e,tp,nil,0,0,nil,0,0,0) end,
		function(e,tp) operation(e,tp,nil,0,0,nil,0,0) end)
end
