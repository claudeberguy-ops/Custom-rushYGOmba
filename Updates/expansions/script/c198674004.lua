--Altergeist Pookuery (Rush)
local s,id=GetID()
Duel.LoadScript("altergeist_custom_rush.lua")
local a=AltergeistCustomRush
s.listed_series={SET_ALTERGEIST}

function s.initial_effect(c)
	a.recover(c,id,function(tc) return a.monster(tc) and tc:IsAbleToHand() end,nil,a.handCost)
end
