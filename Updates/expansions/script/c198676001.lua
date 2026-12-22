-- Thunder Dragonlord (Rush)
local s,id=GetID()
Duel.LoadScript("thunder_dragon_custom_rush.lua")
local t,r=ThunderDragonCustomRush,RushCustomCards
s.listed_series={SET_THUNDER_DRAGON}

function s.initial_effect(c)
	local legend=Effect.CreateEffect(c)
	legend:SetType(EFFECT_TYPE_SINGLE)
	legend:SetProperty(EFFECT_FLAG_CANNOT_DISABLE|EFFECT_FLAG_UNCOPYABLE)
	legend:SetCode(EFFECT_IS_LEGEND or 160212041)
	c:RegisterEffect(legend)
	aux.AddNormalSummonProcedure(c,true,true,1,1,SUMMON_TYPE_TRIBUTE,aux.Stringid(id,0),s.tribute)
	r.ignition(c,id,0,s.target,s.operation,nil,1)
end

function s.tribute(c)
	return t.monster(c) and c:IsLevel(6,7)
end

function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then return Duel.IsPlayerCanDiscardDeckAsCost(tp,1) end
end

function s.operation(e,tp)
	local c=e:GetHandler()
	if not r.mill(tp,1) or not c:IsFaceup() or not c:IsRelateToEffect(e) then return end
	local protection=Effect.CreateEffect(c)
	protection:SetType(EFFECT_TYPE_SINGLE)
	protection:SetCode(EFFECT_INDESTRUCTABLE_EFFECT)
	protection:SetValue(function(_,re) return re:IsTrapEffect() end)
	protection:SetReset(RESETS_STANDARD_PHASE_END)
	c:RegisterEffect(protection)
end
