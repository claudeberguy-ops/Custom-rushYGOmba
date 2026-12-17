--Darklord Ixchel (Rush)
local s,id=GetID()
Duel.LoadScript("darklord_custom_rush.lua")
local d=DarklordCustomRush
s.listed_series={SET_DARKLORD}

function s.initial_effect(c)
	d.copyEffect(c,id,true,0)
end
