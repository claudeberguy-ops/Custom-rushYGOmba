-- Windwitch - Winter Bell (Rush)
local s,id=GetID()
Duel.LoadScript("windwitch_custom_rush.lua")
local w,r=WindwitchCustomRush,RushCustomCards
s.listed_series={SET_WINDWITCH}

function s.initial_effect(c)
	w.synchro(c)
	w.graveDamage(c,id,r.specialSummoned,function(tc) return tc:GetLevel()*200 end)
end
