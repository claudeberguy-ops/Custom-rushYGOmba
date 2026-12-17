--Vendread Nights (Rush)
local s,id=GetID()
Duel.LoadScript("vendread_custom_rush.lua")
local v=VendreadCustomRush
s.listed_series={SET_VENDREAD}
function s.initial_effect(c)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_ACTIVATE)
	e:SetCode(EVENT_FREE_CHAIN)
	c:RegisterEffect(e)
	local attack=Effect.CreateEffect(c)
	attack:SetType(EFFECT_TYPE_FIELD)
	attack:SetCode(EFFECT_EXTRA_ATTACK_MONSTER)
	attack:SetRange(LOCATION_FZONE)
	attack:SetTargetRange(LOCATION_MZONE,LOCATION_MZONE)
	attack:SetTarget(function(e,tc) return v.faceup_ritual(tc) end)
	attack:SetValue(1)
	c:RegisterEffect(attack)
end
