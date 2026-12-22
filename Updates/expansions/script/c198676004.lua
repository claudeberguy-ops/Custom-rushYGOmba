-- Thunder Dragon (Rush)
local s,id=GetID()
Duel.LoadScript("thunder_dragon_custom_rush.lua")
local t=ThunderDragonCustomRush
s.listed_names=t.dragon
s.listed_series={SET_THUNDER_DRAGON}

function s.initial_effect(c)
	t.search(c,id,t.dragon)
end
