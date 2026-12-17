--Noble Knight Bedwyr (Rush)
local s,id=GetID()
Duel.LoadScript("noble_custom_rush.lua")
local n=NobleCustomRush
s.listed_series={SET_NOBLE_ARMS}
function s.initial_effect(c)
	n.ignition(c,id,{category=CATEGORY_TOHAND,targeted=true,
		condition=function(e) return e:GetHandler():IsStatus(STATUS_SUMMON_TURN|STATUS_SPSUMMON_TURN) end,
		target=n.select_target(s.filter,LOCATION_GRAVE,0,HINTMSG_ATOHAND,CATEGORY_TOHAND),operation=s.operation})
end
function s.filter(c)
	return n.arms(c) and c:IsAbleToHand()
end
function s.operation(e)
	local tc=Duel.GetFirstTarget()
	if tc and tc:IsRelateToEffect(e) and aux.NecroValleyFilter(s.filter)(tc) then Duel.SendtoHand(tc,nil,REASON_EFFECT) end
end
