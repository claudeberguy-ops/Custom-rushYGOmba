--The First Darklord (Rush)
local s,id=GetID()
Duel.LoadScript("darklord_custom_rush.lua")
local d,r=DarklordCustomRush,RushCustomCards
s.listed_series={SET_DARKLORD}
s.listed_names={d.morningstar}

function s.initial_effect(c)
	c:EnableReviveLimit()
	local fusion=Fusion.AddProcMix(c,false,false,s.morningstar,d.monster,d.monster)[1]
	local check,choose=fusion:GetCondition(),fusion:GetOperation()
	fusion:SetCondition(function(...)
		local previous=Fusion.CheckAdditional
		Fusion.CheckAdditional=previous and aux.AND(previous,s.distinctPair) or s.distinctPair
		local valid=check(...)
		Fusion.CheckAdditional=previous
		return valid
	end)
	fusion:SetOperation(function(...)
		local previous=Fusion.CheckAdditional
		Fusion.CheckAdditional=previous and aux.AND(previous,s.distinctPair) or s.distinctPair
		choose(...)
		Fusion.CheckAdditional=previous
	end)
	local protection=Effect.CreateEffect(c)
	protection:SetType(EFFECT_TYPE_SINGLE)
	protection:SetProperty(EFFECT_FLAG_SINGLE_RANGE)
	protection:SetRange(LOCATION_MZONE)
	protection:SetCode(EFFECT_CANNOT_BE_EFFECT_TARGET)
	protection:SetValue(aux.tgoval)
	c:RegisterEffect(protection)
	r.ignition(c,id,CATEGORY_RECOVER,s.target,s.operation,s.condition)
end
function s.morningstar(c)
	return c:IsCode(d.morningstar,25451652)
end
function s.distinctPair(tp,g)
	local named=g:Filter(s.morningstar,nil):GetFirst()
	return named and aux.dncheck(g:Filter(aux.TRUE,named))
end
function s.condition(e)
	local c=e:GetHandler()
	return c:IsFusionSummoned() and c:GetMaterial():IsExists(s.morningstar,1,nil)
end
function s.total(tp)
	return Duel.GetMatchingGroupRush(Card.IsFaceup,tp,0,LOCATION_MZONE,nil):GetSum(Card.GetAttack)
end
function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	local amount=s.total(tp)
	if chk==0 then return amount>0 end
	Duel.SetOperationInfo(0,CATEGORY_RECOVER,nil,0,tp,amount)
end
function s.operation(e,tp)
	local amount=s.total(tp)
	if amount>0 then Duel.Recover(tp,amount,REASON_EFFECT) end
end
