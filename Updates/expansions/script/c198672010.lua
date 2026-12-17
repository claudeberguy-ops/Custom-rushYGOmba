--Vendread Reorigin (Rush)
local s,id=GetID()
Duel.LoadScript("vendread_custom_rush.lua")
local v=VendreadCustomRush
s.listed_series={SET_VENDREAD}
s.listed_names={v.slayer_code}
function s.initial_effect(c)
	local e=v.trap(c,id,EVENT_SUMMON_SUCCESS,{category=CATEGORY_SPECIAL_SUMMON,condition=s.condition,target=s.target,operation=s.operation})
	local e2=e:Clone()
	e2:SetCode(EVENT_SPSUMMON_SUCCESS)
	c:RegisterEffect(e2)
end
function s.summoned_monster(c,tp)
	return c:IsSummonPlayer(1-tp) and c:IsControler(1-tp) and c:IsLocation(LOCATION_MZONE) and c:IsFaceup()
		and c:HasLevel() and not c:IsMaximumModeSide()
end
function s.condition(e,tp,eg)
	return eg:IsExists(s.summoned_monster,1,nil,tp)
end
function s.filter(c,e,tp)
	return c:HasLevel() and v.revivable(c,e,tp)
end
function s.fits(c,group)
	return group:IsExists(Card.IsLevelBelow,1,nil,c:GetLevel())
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then
		local g=Duel.GetMatchingGroup(s.filter,tp,LOCATION_GRAVE,0,nil,e,tp)
		return v.number_of_open_zones(tp)>0 and eg:Filter(s.summoned_monster,nil,tp):IsExists(s.fits,1,nil,g)
	end
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_GRAVE)
end
function s.operation(e,tp,eg)
	local max=v.number_of_open_zones(tp)
	if max<1 then return end
	local g=Duel.GetMatchingGroup(aux.NecroValleyFilter(s.filter),tp,LOCATION_GRAVE,0,nil,e,tp)
	local choices=eg:Filter(s.summoned_monster,nil,tp):Filter(s.fits,nil,g)
	local tc=choices:GetFirst()
	if #choices>1 then tc=v.choose(tp,choices,HINTMSG_FACEUP) end
	if not tc then return end
	local selected=aux.SelectUnselectGroup(g,e,tp,1,max,function(sg) return sg:GetSum(Card.GetLevel)<=tc:GetLevel() end,1,tp,HINTMSG_SPSUMMON)
	if #selected==0 or Duel.SpecialSummon(selected,0,tp,tp,false,false,POS_FACEUP)==0 then return end
	if Duel.GetOperatedGroup():IsExists(v.faceup_slayer,1,nil) and tc:IsFaceup() and tc:IsCanTurnSet() then
		Duel.BreakEffect()
		Duel.ChangePosition(tc,POS_FACEDOWN_DEFENSE)
	end
end
