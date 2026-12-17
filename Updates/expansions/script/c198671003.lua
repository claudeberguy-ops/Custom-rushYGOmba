--Last Chapter of the Noble Knights (Rush)
local s,id=GetID()
Duel.LoadScript("noble_custom_rush.lua")
local n=NobleCustomRush
s.listed_series={SET_NOBLE_KNIGHT,SET_NOBLE_ARMS}
function s.initial_effect(c)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_ACTIVATE)
	e:SetCode(EVENT_FREE_CHAIN)
	e:SetCategory(CATEGORY_SPECIAL_SUMMON|CATEGORY_EQUIP)
	e:SetProperty(EFFECT_FLAG_CARD_TARGET)
	e:SetCondition(s.condition)
	e:SetTarget(s.target)
	e:SetOperation(s.operation)
	c:RegisterEffect(e)
end
function s.condition(e,tp)
	return Duel.GetFieldGroupCount(tp,LOCATION_MZONE,0)==0 and Duel.GetFieldGroupCount(tp,0,LOCATION_MZONE)>0
end
function s.arms_filter(c,tc,tp)
	return aux.NecroValleyFilter(n.arm_from_gy)(c,tc,tp)
end
function s.monster_filter(c,e,tp)
	return aux.NecroValleyFilter(n.revive_target)(c,e,tp)
		and Duel.IsExistingTarget(s.arms_filter,tp,LOCATION_GRAVE,0,1,nil,c,tp)
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
	if chkc then return false end
	if chk==0 then
		local occupied_on_activation=e:GetHandler():IsLocation(LOCATION_HAND) and 1 or 0
		return Duel.GetLocationCount(tp,LOCATION_SZONE)>occupied_on_activation
			and Duel.IsExistingTarget(s.monster_filter,tp,LOCATION_GRAVE,0,1,nil,e,tp)
	end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
	local tc=Duel.SelectTarget(tp,s.monster_filter,tp,LOCATION_GRAVE,0,1,1,nil,e,tp):GetFirst()
	e:SetLabelObject(tc)
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_EQUIP)
	local g=Duel.SelectTarget(tp,s.arms_filter,tp,LOCATION_GRAVE,0,1,1,nil,tc,tp)
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,tc,1,0,0)
	Duel.SetOperationInfo(0,CATEGORY_EQUIP,g,1,0,0)
end
function s.operation(e,tp)
	local tc=e:GetLabelObject()
	local targets=Duel.GetChainInfo(0,CHAININFO_TARGET_CARDS)
	if not tc or not targets or not tc:IsRelateToEffect(e) or not aux.NecroValleyFilter(n.revive_target)(tc,e,tp) then return end
	local arm=targets:GetFirst()
	if arm==tc then arm=targets:GetNext() end
	if Duel.SpecialSummon(tc,0,tp,tp,false,false,POS_FACEUP)>0 and arm and arm:IsRelateToEffect(e)
		and s.arms_filter(arm,tc,tp) then n.equip(tp,arm,tc) end
end
