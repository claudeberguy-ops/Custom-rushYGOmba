-- Windwitch Chimes (Rush)
local s,id=GetID()
Duel.LoadScript("windwitch_custom_rush.lua")
local w,r=WindwitchCustomRush,RushCustomCards
s.listed_series={SET_WINDWITCH}

function s.initial_effect(c)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,0))
	e:SetCategory(CATEGORY_SPECIAL_SUMMON)
	e:SetType(EFFECT_TYPE_ACTIVATE)
	e:SetCode(EVENT_FREE_CHAIN)
	e:SetCost(w.oath(id,function(tc) return tc:IsAttribute(ATTRIBUTE_WIND) end))
	e:SetTarget(s.target)
	e:SetOperation(s.operation)
	c:RegisterEffect(e)
end

function s.revive(c,e,tp,code)
	return w.monster(c) and not c:IsCode(code) and c:IsAttribute(ATTRIBUTE_WIND)
		and c:IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP_DEFENSE)
end

function s.fieldChoice(c,e,tp)
	return w.faceupMonster(c) and #r.graveGroup(tp,s.revive,nil,e,tp,c:GetCode())>0
end

function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then
		return Duel.GetLocationCount(tp,LOCATION_MZONE)>0
			and Duel.IsExistingMatchingCard(s.fieldChoice,tp,LOCATION_MZONE,0,1,nil,e,tp)
	end
	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_GRAVE)
end

function s.operation(e,tp)
	if Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 then return end
	local options=Duel.GetMatchingGroup(s.fieldChoice,tp,LOCATION_MZONE,0,nil,e,tp)
	local own=r.one(tp,options,HINTMSG_FACEUP)
	if not own then return end
	Duel.HintSelection(own,true)
	local tc=r.one(tp,r.graveGroup(tp,s.revive,nil,e,tp,own:GetCode()),HINTMSG_SPSUMMON)
	if tc then Duel.SpecialSummon(tc,0,tp,tp,false,false,POS_FACEUP_DEFENSE) end
end
