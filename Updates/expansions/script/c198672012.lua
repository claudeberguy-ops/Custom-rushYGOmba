--Ravenous Vendread (Rush)
local s,id=GetID()
Duel.LoadScript("vendread_custom_rush.lua")
s.listed_series={SET_VENDREAD}
function s.initial_effect(c)
	VendreadCustomRush.ritual_spell(c,id,RITPROC_EQUAL,LOCATION_GRAVE,aux.TRUE,nil)
end
