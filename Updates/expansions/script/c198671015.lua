--Noble Knight Iyvanne (Rush)
local s,id=GetID()
Duel.LoadScript("noble_custom_rush.lua")
local n=NobleCustomRush
s.listed_series={SET_NOBLE_KNIGHT,SET_NOBLE_ARMS}
function s.initial_effect(c)
	n.ignition(c,id,{category=CATEGORY_SPECIAL_SUMMON,condition=n.armed,targeted=true,
		target=n.select_target(n.revive_target,LOCATION_GRAVE,0,HINTMSG_SPSUMMON,CATEGORY_SPECIAL_SUMMON),
		operation=s.operation})
end
function s.operation(e,tp)
	local c=e:GetHandler()
	local tc=Duel.GetFirstTarget()
	if not tc or not tc:IsRelateToEffect(e) or not aux.NecroValleyFilter(n.revive_target)(tc,e,tp) then return end
	if Duel.SpecialSummon(tc,0,tp,tp,false,false,POS_FACEUP)>0
		and c:IsRelateToEffect(e) and c:IsFaceup() and c:HasLevel() and tc:HasLevel()
		and Duel.SelectYesNo(tp,aux.Stringid(id,1)) then
		Duel.BreakEffect()
		c:UpdateLevel(1,RESET_EVENT|RESETS_STANDARD,c)
		tc:UpdateLevel(1,RESET_EVENT|RESETS_STANDARD,c)
	end
end
