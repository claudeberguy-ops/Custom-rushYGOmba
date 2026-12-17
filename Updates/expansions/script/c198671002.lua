--Artorigus, King of the Noble Knights (Rush)
local s,id=GetID()
Duel.LoadScript("noble_custom_rush.lua")
s.listed_series={SET_NOBLE_KNIGHT,SET_NOBLE_ARMS}
function s.initial_effect(c)
	NobleCustomRush.xyz_king(c,id,4,false,CATEGORY_DESTROY,HINTMSG_DESTROY,LOCATION_ONFIELD,
		function(tc) return tc:IsLocation(LOCATION_SZONE) or tc:IsSpellTrap() end,
		function(g) Duel.Destroy(g,REASON_EFFECT) end)
end
