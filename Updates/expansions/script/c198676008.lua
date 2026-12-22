-- Thunder Dragon Colossus (Rush)
local s,id=GetID()
Duel.LoadScript("thunder_dragon_custom_rush.lua")
local t=ThunderDragonCustomRush
s.listed_names=t.dark

function s.initial_effect(c)
	c:EnableReviveLimit()
	Fusion.AddProcMix(c,false,false,t.dark,t.dark)
	local limit=Effect.CreateEffect(c)
	limit:SetType(EFFECT_TYPE_FIELD)
	limit:SetCode(EFFECT_CANNOT_TO_HAND)
	limit:SetRange(LOCATION_MZONE)
	limit:SetTargetRange(LOCATION_DECK,LOCATION_DECK)
	c:RegisterEffect(limit)
end
