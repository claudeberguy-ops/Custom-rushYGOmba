--Revendread Evolution (Rush)
local s,id=GetID()
Duel.LoadScript("vendread_custom_rush.lua")
s.listed_series={SET_VENDREAD}
function s.initial_effect(c)
	VendreadCustomRush.ritual_spell(c,id,RITPROC_EQUAL,LOCATION_HAND|LOCATION_MZONE,
		function(tc) return tc:IsLevel(7,8) end,nil)
end
