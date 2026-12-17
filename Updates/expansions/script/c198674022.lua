--Altergeist Primebanshee (Rush)
local s,id=GetID()
Duel.LoadScript("altergeist_custom_rush.lua")
local a,r=AltergeistCustomRush,RushCustomCards
s.listed_series={SET_ALTERGEIST}

function s.initial_effect(c)
	a.contactFusion(c,2)
	a.excavateToHand(c,id,3,function(tc) return a.monster(tc) and tc:IsAbleToHand() end,r.specialSummoned)
end
