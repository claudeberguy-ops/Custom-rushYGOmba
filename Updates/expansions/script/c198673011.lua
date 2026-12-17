--Darklord Superbia (Rush)
local s,id=GetID()
Duel.LoadScript("darklord_custom_rush.lua")
local d=DarklordCustomRush
s.listed_series={SET_DARKLORD}
s.listed_names={id}

function s.initial_effect(c)
	RushCustomCards.event(c,id,EFFECT_TYPE_SINGLE|EFFECT_TYPE_TRIGGER_O,{EVENT_SPSUMMON_SUCCESS},CATEGORY_SPECIAL_SUMMON,
		function(e) return e:GetHandler():IsSummonLocation(LOCATION_GRAVE) end,
		s.target,s.operation,false,EFFECT_FLAG_DELAY|EFFECT_FLAG_CARD_TARGET)
end
function s.filter(c,e,tp)
	return not c:IsCode(id,11260714) and d.revive(c,e,tp,POS_FACEUP)
end
function s.target(e,tp,eg,ep,ev,re,reason,rp,chk,chkc)
	if chkc then return chkc:IsControler(tp) and chkc:IsLocation(LOCATION_GRAVE) and s.filter(chkc,e,tp) end
	if chk==0 then
		return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and Duel.IsExistingTarget(aux.NecroValleyFilter(s.filter),tp,LOCATION_GRAVE,0,1,nil,e,tp)
	end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
	local g=Duel.SelectTarget(tp,aux.NecroValleyFilter(s.filter),tp,LOCATION_GRAVE,0,1,1,nil,e,tp)
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,g,1,tp,LOCATION_GRAVE)
end
function s.operation(e,tp)
	local tc=Duel.GetFirstTarget()
	if tc and tc:IsRelateToEffect(e) and aux.NecroValleyFilter(s.filter)(tc,e,tp) then
		Duel.SpecialSummon(tc,0,tp,tp,false,false,POS_FACEUP)
	end
end
