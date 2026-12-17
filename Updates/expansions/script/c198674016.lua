--Altergeist Protocol (Rush)
local s,id=GetID()
Duel.LoadScript("altergeist_custom_rush.lua")
local a,r=AltergeistCustomRush,RushCustomCards
s.listed_series={SET_ALTERGEIST}

function s.initial_effect(c)
	r.event(c,id,EFFECT_TYPE_ACTIVATE,a.summons,CATEGORY_DESTROY,nil,s.target,s.operation,false,EFFECT_FLAG_DELAY)
end
function s.filter(c,tp)
	return c:IsControler(1-tp) and c:IsLocation(LOCATION_MZONE) and r.faceupEffect(c)
end
function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then return eg:IsExists(s.filter,1,nil,tp) and #a.faceupCost(tp,nil)>0 end
	Duel.SetOperationInfo(0,CATEGORY_DESTROY,eg:Filter(s.filter,nil,tp),1,1-tp,LOCATION_MZONE)
end
function s.operation(e,tp,eg)
	if #eg==0 or not r.payCard(tp,a.faceupCost(tp,nil)) then return end
	Duel.BreakEffect()
	r.destroy(e,tp,eg:Filter(s.filter,nil,tp))
end
