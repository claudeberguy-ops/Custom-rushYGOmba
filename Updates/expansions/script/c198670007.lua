--Stand Up Centur-Ion!
local s,id=GetID()
local CENTURION=SET_CENTUR_ION or SET_CENTURION or 0x19b
function s.initial_effect(c)
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_FREE_CHAIN)
	c:RegisterEffect(e1)
	--Protect each Centur-Ion Synchro that has another Centur-Ion alongside it.
	local e2=Effect.CreateEffect(c)
	e2:SetType(EFFECT_TYPE_FIELD)
	e2:SetCode(EFFECT_INDESTRUCTABLE_EFFECT)
	e2:SetRange(LOCATION_FZONE)
	e2:SetTargetRange(LOCATION_MZONE,0)
	e2:SetTarget(s.protection_target)
	e2:SetValue(aux.indoval)
	c:RegisterEffect(e2)
end
s.listed_series={CENTURION}
function s.faceup_centurion(c)
	return c:IsFaceup() and c:IsSetCard(CENTURION)
end
function s.protection_target(e,c)
	return s.faceup_centurion(c) and c:IsType(TYPE_SYNCHRO)
		and Duel.IsExistingMatchingCard(s.faceup_centurion,e:GetHandlerPlayer(),LOCATION_MZONE,0,1,c)
end
