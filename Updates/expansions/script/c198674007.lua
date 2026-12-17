--Altergeist Marionetter (Rush)
local s,id=GetID()
Duel.LoadScript("altergeist_custom_rush.lua")
local a,r=AltergeistCustomRush,RushCustomCards
s.listed_series={SET_ALTERGEIST}

function s.initial_effect(c)
	a.excavateToHand(c,id,3,function(tc) return a.trap(tc) and tc:IsAbleToHand() end,r.summoned)
end
