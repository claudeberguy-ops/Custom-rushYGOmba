--Altergeist Haunted Rock (Rush)
local s,id=GetID()
Duel.LoadScript("altergeist_custom_rush.lua")
local a,r=AltergeistCustomRush,RushCustomCards
s.listed_series={SET_ALTERGEIST}

function s.initial_effect(c)
	r.event(c,id,EFFECT_TYPE_ACTIVATE,{EVENT_FREE_CHAIN},CATEGORY_DESTROY,nil,s.target,s.operation)
end
function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then
		return Duel.IsExistingMatchingCard(a.faceupMonster,tp,LOCATION_MZONE,0,1,nil)
			and Duel.IsPlayerCanDiscardDeckAsCost(tp,1) and #a.spellsTraps(tp,Card.IsDestructable)>0
	end
	Duel.SetOperationInfo(0,CATEGORY_DESTROY,nil,1,1-tp,LOCATION_ONFIELD)
end
function s.operation(e,tp)
	if r.mill(tp,1) then r.destroy(e,tp,a.spellsTraps(tp,Card.IsDestructable)) end
end
