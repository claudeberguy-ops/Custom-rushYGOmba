--Darklord Rebellion (Rush)
local s,id=GetID()
Duel.LoadScript("darklord_custom_rush.lua")
local d,r=DarklordCustomRush,RushCustomCards
s.listed_series={SET_DARKLORD}

function s.initial_effect(c)
	d.trap(c,id,CATEGORY_DESTROY,s.available,s.apply)
end
function s.pool(tp)
	return Duel.GetMatchingGroupRush(Card.IsDestructable,tp,LOCATION_ONFIELD,LOCATION_ONFIELD,nil)
end
function s.available(e,tp)
	return #s.pool(tp)>0
end
function s.apply(e,tp)
	r.destroy(e,tp,s.pool(tp))
end
