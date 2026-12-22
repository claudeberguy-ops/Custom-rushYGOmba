-- Twin-Headed Thunder Dragon (Rush)
local s,id=GetID()
Duel.LoadScript("thunder_dragon_custom_rush.lua")
local t=ThunderDragonCustomRush
s.listed_names=t.dragon

function s.initial_effect(c)
	c:EnableReviveLimit()
	Fusion.AddProcMix(c,false,false,t.dragon,t.dragon)
end
