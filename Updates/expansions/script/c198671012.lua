--Noble Knight Brothers (Rush)
local s,id=GetID()
Duel.LoadScript("noble_custom_rush.lua")
local n=NobleCustomRush
s.listed_series={SET_NOBLE_KNIGHT,SET_NOBLE_ARMS}
function s.initial_effect(c)
	n.ignition(c,id,{category=CATEGORY_SPECIAL_SUMMON,targeted=true,condition=s.condition,
		target=s.target,operation=s.operation})
end
function s.condition(e)
	return e:GetHandler():IsStatus(STATUS_SUMMON_TURN) and n.armed(e)
end
function s.filter(c,e,tp)
	return n.revive_target(c,e,tp,POS_FACEUP_DEFENSE)
end
function s.different_names(g)
	return g:GetClassCount(Card.GetCode)==#g
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
	if chkc then return false end
	local max=math.min(2,Duel.GetLocationCount(tp,LOCATION_MZONE))
	if Duel.IsPlayerAffectedByEffect(tp,CARD_BLUEEYES_SPIRIT) then max=math.min(max,1) end
	if chk==0 then return max>0 and Duel.IsExistingTarget(s.filter,tp,LOCATION_GRAVE,0,1,nil,e,tp) end
	local candidates=Duel.GetMatchingGroup(s.filter,tp,LOCATION_GRAVE,0,nil,e,tp):Filter(Card.IsCanBeEffectTarget,nil,e)
	local selected=aux.SelectUnselectGroup(candidates,e,tp,1,max,s.different_names,1,tp,HINTMSG_SPSUMMON)
	Duel.SetTargetCard(selected)
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,selected,#selected,0,0)
end
function s.operation(e,tp)
	local selected=Duel.GetTargetCards(e):Filter(aux.NecroValleyFilter(s.filter),nil,e,tp)
	local max=Duel.GetLocationCount(tp,LOCATION_MZONE)
	if Duel.IsPlayerAffectedByEffect(tp,CARD_BLUEEYES_SPIRIT) then max=math.min(max,1) end
	if max<=0 or #selected==0 then return end
	if #selected>max then
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
		selected=selected:Select(tp,max,max,nil)
	end
	Duel.SpecialSummon(selected,0,tp,tp,false,false,POS_FACEUP_DEFENSE)
end
