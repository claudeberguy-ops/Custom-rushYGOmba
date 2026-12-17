--Revendread Origin (Rush)
local s,id=GetID()
Duel.LoadScript("vendread_custom_rush.lua")
s.listed_series={SET_VENDREAD}
function s.initial_effect(c)
	VendreadCustomRush.ritual_spell(c,id,RITPROC_GREATER,LOCATION_HAND|LOCATION_MZONE,
		function(tc) return tc:IsLevelBelow(6) end,5)
end
