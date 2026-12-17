--Vendread Daybreak (Rush)
local s,id=GetID()
Duel.LoadScript("vendread_custom_rush.lua")
local v=VendreadCustomRush
s.listed_names={v.slayer_code}
function s.initial_effect(c)
	local e=v.trap(c,id,EVENT_SUMMON_SUCCESS,{category=CATEGORY_DESTROY,condition=s.condition,target=s.target,operation=s.operation})
	local e2=e:Clone()
	e2:SetCode(EVENT_SPSUMMON_SUCCESS)
	c:RegisterEffect(e2)
end
function s.trigger(c,tp)
	return c:IsSummonPlayer(1-tp) and c:IsControler(1-tp) and v.effect_monster(c)
end
function s.condition(e,tp,eg)
	return eg:IsExists(s.trigger,1,nil,tp) and Duel.IsExistingMatchingCard(v.faceup_slayer,tp,LOCATION_MZONE,0,1,nil)
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return v.field_count(1-tp)>0 end
	Duel.SetOperationInfo(0,CATEGORY_DESTROY,nil,1,1-tp,LOCATION_ONFIELD)
end
function s.operation(e,tp)
	local g=Duel.GetMatchingGroupRush(aux.TRUE,tp,0,LOCATION_ONFIELD,nil)
	if #g==0 then return end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
	local target=g:Select(tp,1,1,nil):AddMaximumCheck()
	Duel.HintSelection(target,true)
	Duel.Destroy(target,REASON_EFFECT)
end
