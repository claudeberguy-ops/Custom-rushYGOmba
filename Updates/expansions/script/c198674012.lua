--Altergeist Revitalization (Rush)
local s,id=GetID()
Duel.LoadScript("altergeist_custom_rush.lua")
local a,r=AltergeistCustomRush,RushCustomCards
s.listed_series={SET_ALTERGEIST}

function s.initial_effect(c)
	r.event(c,id,EFFECT_TYPE_ACTIVATE,{EVENT_ATTACK_ANNOUNCE},CATEGORY_SPECIAL_SUMMON,
		r.opponentAttack,s.target,s.operation)
end
function s.synMaterial(c)
	return c:IsMonster() and c:IsAbleToDeck()
end
function s.fusionMaterial(c,tp)
	return c:IsMonster() and (c:IsLocation(LOCATION_GRAVE) and c:IsAbleToDeck() or a.canUseFieldToGrave(c,tp))
end
function s.pool(e,tp)
	local syn=r.graveGroup(tp,s.synMaterial,nil)
	local fusion=r.graveGroup(tp,s.fusionMaterial,nil,tp)
	fusion:Merge(Duel.GetMatchingGroup(a.canUseFieldToGrave,tp,LOCATION_MZONE,0,nil,tp))
	local eligible=Duel.GetMatchingGroup(function(c)
		if not a.monster(c) then return false end
		if c:IsType(TYPE_SYNCHRO) then return c:IsSynchroSummonable(nil,syn) end
		return c:IsType(TYPE_FUSION) and c:IsCanBeSpecialSummoned(e,SUMMON_TYPE_FUSION,tp,false,false)
			and c:CheckFusionMaterial(fusion,nil,tp,e)
	end,tp,LOCATION_EXTRA,0,nil)
	return eligible,syn,fusion
end
function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	local g=s.pool(e,tp)
	if chk==0 then return #g>0 end
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_EXTRA)
end
function s.operation(e,tp)
	local g,syn,fusion=s.pool(e,tp)
	local tc=r.one(tp,g,HINTMSG_SPSUMMON)
	if not tc then return end
	if tc:IsType(TYPE_SYNCHRO) then
		Synchro.Send=5
		Duel.SynchroSummon(tp,tc,nil,syn)
	else
		local selected=Duel.SelectFusionMaterial(tp,tc,fusion,nil,tp,e)
		if #selected==0 then return end
		tc:SetMaterial(selected)
		a.fusionMaterialOperation(selected,tp,REASON_EFFECT|REASON_MATERIAL|REASON_FUSION,
			function(mc) return mc:IsLocation(LOCATION_GRAVE) and mc:IsAbleToDeck() end)
		if Duel.SpecialSummon(tc,SUMMON_TYPE_FUSION,tp,tp,false,false,POS_FACEUP)>0 then tc:CompleteProcedure() end
	end
end
