--Noble Knight Borz (Rush)
local s,id=GetID()
Duel.LoadScript("noble_custom_rush.lua")
local n=NobleCustomRush
s.listed_series={SET_NOBLE_ARMS}
function s.initial_effect(c)
	n.top_three(c,id,CATEGORY_TOHAND,aux.TRUE,
		function(tc) return n.arms(tc) and tc:IsAbleToHand() end,
		function(tc,tp) return Duel.SendtoHand(tc,nil,REASON_EFFECT) end)
end
