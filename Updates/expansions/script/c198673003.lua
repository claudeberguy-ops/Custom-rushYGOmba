--Darklord Amdusc (Rush)
local s,id=GetID()
Duel.LoadScript("darklord_custom_rush.lua")
local d=DarklordCustomRush
s.listed_series={SET_DARKLORD}

function s.initial_effect(c)
	d.discardSummon(c,id,1)
	d.copyEffect(c,id,false,2)
end
