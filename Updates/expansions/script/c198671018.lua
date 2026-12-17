--Sacred Noble Knight of King Custennin (Rush)
local s,id=GetID()
Duel.LoadScript("noble_custom_rush.lua")
s.listed_series={SET_NOBLE_KNIGHT,SET_NOBLE_ARMS}
function s.initial_effect(c)
	NobleCustomRush.xyz_king(c,id,4,true,CATEGORY_TOHAND,HINTMSG_RTOHAND,LOCATION_ONFIELD,
		function(tc) return tc:IsAbleToHand() and not tc:IsMaximumModeSide() end,
		function(g) Duel.SendtoHand(g,nil,REASON_EFFECT) end)
end
