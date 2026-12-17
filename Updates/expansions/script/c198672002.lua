--Revendread Executor (Rush)
local s,id=GetID()
Duel.LoadScript("vendread_custom_rush.lua")
local v=VendreadCustomRush
s.listed_series={SET_VENDREAD}
s.listed_names={v.slayer_code}
function s.initial_effect(c)
	c:EnableReviveLimit()
	c:SetUniqueOnField(1,0,function(tc) return tc:IsOriginalCode(id) end,LOCATION_MZONE)
	v.become_slayer(c)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_FIELD)
	e:SetCode(EFFECT_CANNOT_BE_EFFECT_TARGET)
	e:SetRange(LOCATION_MZONE)
	e:SetTargetRange(LOCATION_MZONE,0)
	e:SetCondition(s.condition)
	e:SetTarget(function(e,tc) return tc~=c end)
	e:SetValue(aux.tgoval)
	c:RegisterEffect(e)
end
function s.condition(e)
	local c=e:GetHandler()
	return Duel.IsExistingMatchingCard(v.faceup_ritual,c:GetControler(),LOCATION_MZONE,0,1,c)
end
