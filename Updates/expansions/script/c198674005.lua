--Altergeist Silquitous (Rush)
local s,id=GetID()
Duel.LoadScript("altergeist_custom_rush.lua")
local a,r=AltergeistCustomRush,RushCustomCards
s.listed_series={SET_ALTERGEIST}

function s.initial_effect(c)
	a.recover(c,id,function(tc) return a.trap(tc) and tc:IsAbleToHand() end,r.specialSummoned)
end
