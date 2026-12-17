-- Windwitch - Diamond Bell (Rush)
local s,id=GetID()
Duel.LoadScript("windwitch_custom_rush.lua")
local w,r=WindwitchCustomRush,RushCustomCards
s.listed_series={SET_WINDWITCH}

function s.initial_effect(c)
	w.synchro(c)
	w.graveDamage(c,id,s.condition,function(tc) return math.floor(tc:GetAttack()/2) end)
end

function s.condition(e)
	return r.specialSummoned(e) and e:GetHandler():IsSynchroSummoned()
end
