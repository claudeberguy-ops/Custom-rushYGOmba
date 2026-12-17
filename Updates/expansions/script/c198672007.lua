--Revendread Ruler (Rush)
local s,id=GetID()
Duel.LoadScript("vendread_custom_rush.lua")
local v=VendreadCustomRush
s.listed_series={SET_VENDREAD}
s.listed_names={v.slayer_code}
function s.initial_effect(c)
	c:EnableReviveLimit()
	Fusion.AddProcMix(c,false,false,v.slayer,v.monster)
	Fusion.AddContactProc(c,s.material_group,s.contact_operation,aux.fuslimit,nil,SUMMON_TYPE_FUSION)
	v.ignition(c,id,{category=CATEGORY_SPECIAL_SUMMON,condition=s.condition,target=s.target,operation=s.operation})
end
function s.material(c)
	return c:IsFaceup() and c:IsAbleToGraveAsCost() and not c:IsMaximumModeSide()
end
function s.material_group(tp)
	return Duel.GetMatchingGroup(s.material,tp,LOCATION_MZONE,0,nil)
end
function s.contact_operation(g)
	Duel.SendtoGrave(g,REASON_COST|REASON_MATERIAL|REASON_FUSION)
end
function s.condition(e,tp)
	local c=e:GetHandler()
	return c:IsStatus(STATUS_SPSUMMON_TURN) and c:IsSummonType(SUMMON_TYPE_FUSION) and v.field_count(1-tp)>v.field_count(tp)
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return v.number_of_open_zones(tp)>0 and Duel.IsExistingMatchingCard(v.revivable,tp,LOCATION_GRAVE,0,1,nil,e,tp) end
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_GRAVE)
end
function s.operation(e,tp)
	local max=math.min(v.number_of_open_zones(tp),v.field_count(1-tp)-v.field_count(tp))
	if max<1 then return end
	local g=Duel.GetMatchingGroup(aux.NecroValleyFilter(v.revivable),tp,LOCATION_GRAVE,0,nil,e,tp)
	if #g==0 then return end
	local selected=aux.SelectUnselectGroup(g,e,tp,1,max,v.different_names,1,tp,HINTMSG_SPSUMMON)
	if #selected>0 then Duel.SpecialSummon(selected,0,tp,tp,false,false,POS_FACEUP) end
end
