--Altergeist Hexstia (Rush)
local s,id=GetID()
Duel.LoadScript("altergeist_custom_rush.lua")
local a,r=AltergeistCustomRush,RushCustomCards
s.listed_series={SET_ALTERGEIST}

function s.initial_effect(c)
	a.contactFusion(c,2)
	r.ignition(c,id,CATEGORY_DESTROY,s.target,s.operation,r.specialSummoned)
end
function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then return Duel.IsPlayerCanDiscardDeckAsCost(tp,1) end
	Duel.SetPossibleOperationInfo(0,CATEGORY_DESTROY,nil,1,1-tp,LOCATION_ONFIELD)
end
function s.operation(e,tp)
	local sent=r.mill(tp,1)
	if sent and sent:IsExists(function(c) return c:IsLocation(LOCATION_GRAVE) and a.monster(c) end,1,nil) then
		r.destroy(e,tp,a.spellsTraps(tp,Card.IsDestructable))
	end
end
