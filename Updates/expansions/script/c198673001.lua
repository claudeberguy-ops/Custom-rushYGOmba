--Banishment of the Darklords (Rush)
local s,id=GetID()
Duel.LoadScript("darklord_custom_rush.lua")
local d,r=DarklordCustomRush,RushCustomCards
s.listed_series={SET_DARKLORD}

function s.initial_effect(c)
	d.spell(c,id,CATEGORY_TOHAND|CATEGORY_DECKDES,s.available,s.apply)
end
function s.available(e,tp)
	return Duel.GetFieldGroupCount(tp,LOCATION_DECK,0)>=3
end
function s.filter(c)
	return d.card(c) and not c:IsCode(id,87112784) and c:IsAbleToHand()
end
function s.apply(e,tp)
	r.excavate(e,tp,3,s.filter,function(_,p,tc) r.revealAdd(p,tc) end,true,HINTMSG_ATOHAND,false)
end
