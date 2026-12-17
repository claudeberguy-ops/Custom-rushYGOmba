--Altergeist Meluseek (Rush)
local s,id=GetID()
Duel.LoadScript("altergeist_custom_rush.lua")
local a,r=AltergeistCustomRush,RushCustomCards
s.listed_series={SET_ALTERGEIST}

function s.initial_effect(c)
	r.ignition(c,id,CATEGORY_TOHAND,s.target,s.operation,r.summoned)
end
function s.fusion(c)
	return a.faceupMonster(c) and c:IsType(TYPE_FUSION)
end
function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then
		return Duel.IsExistingMatchingCard(s.fusion,tp,LOCATION_MZONE,0,1,nil) and #a.spellsTraps(tp,Card.IsAbleToHand)>0
	end
	Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,1-tp,LOCATION_ONFIELD)
end
function s.operation(e,tp)
	if not Duel.IsExistingMatchingCard(s.fusion,tp,LOCATION_MZONE,0,1,nil) then return end
	local tc=r.one(tp,a.spellsTraps(tp,Card.IsAbleToHand),HINTMSG_RTOHAND)
	if tc then Duel.SendtoHand(tc,nil,REASON_EFFECT) end
end
