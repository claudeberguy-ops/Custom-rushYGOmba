--Vendread Chimera (Rush)
local s,id=GetID()
Duel.LoadScript("vendread_custom_rush.lua")
local v=VendreadCustomRush
s.listed_series={SET_VENDREAD}
function s.initial_effect(c)
	c:EnableReviveLimit()
	v.ignition(c,id,{condition=function() return c:IsStatus(STATUS_SPSUMMON_TURN) end,
		target=s.target,operation=s.operation})
end
function s.filter(c)
	return v.spell(c) and c:IsSSetable()
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.GetLocationCount(tp,LOCATION_SZONE)>0
		and Duel.IsExistingMatchingCard(s.filter,tp,LOCATION_GRAVE,0,1,nil) end
end
function s.operation(e,tp)
	if Duel.GetLocationCount(tp,LOCATION_SZONE)<=0 then return end
	local g=Duel.GetMatchingGroup(aux.NecroValleyFilter(s.filter),tp,LOCATION_GRAVE,0,nil)
	local tc=v.choose(tp,g,HINTMSG_SET)
	if tc then Duel.SSet(tp,tc) end
end
