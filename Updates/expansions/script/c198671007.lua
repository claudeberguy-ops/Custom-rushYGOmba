--Noble Arms - Excaliburn (Rush)
local s,id=GetID()
Duel.LoadScript("noble_custom_rush.lua")
local n=NobleCustomRush
s.listed_series={SET_NOBLE_KNIGHT}
function s.initial_effect(c)
	aux.AddEquipProcedure(c,PLAYER_ALL)
	n.equip_effect(c,EFFECT_UPDATE_ATTACK,500)
	n.equip_effect(c,EFFECT_CANNOT_BE_EFFECT_TARGET,aux.tgoval)
end
