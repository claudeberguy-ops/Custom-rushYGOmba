--Altergeist Kunquery (Rush)
local s,id=GetID()
Duel.LoadScript("rush_custom_card_helpers.lua")

function s.initial_effect(c)
	RushCustomCards.handProc(c,id,function(tp)
		return Duel.IsExistingMatchingCard(RushCustomCards.faceupEffect,tp,0,LOCATION_MZONE,1,nil)
	end)
end
