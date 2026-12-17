--Sacred Noble Knight of King Artorigus (Rush)
local s,id=GetID()
Duel.LoadScript("noble_custom_rush.lua")
s.listed_series={SET_NOBLE_KNIGHT,SET_NOBLE_ARMS}
function s.initial_effect(c)
	NobleCustomRush.xyz_king(c,id,5,false,CATEGORY_DESTROY,HINTMSG_DESTROY,LOCATION_MZONE,
		function(tc) return tc:IsFaceup() and tc:IsType(TYPE_EFFECT) and not tc:IsMaximumModeSide() end,
		function(g) Duel.Destroy(g,REASON_EFFECT) end)
end
