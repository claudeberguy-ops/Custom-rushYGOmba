--Noble Arms - Gallatin (Rush)
local s,id=GetID()
Duel.LoadScript("noble_custom_rush.lua")
s.listed_series={SET_NOBLE_KNIGHT}
function s.initial_effect(c)
	aux.AddEquipProcedure(c,PLAYER_ALL)
	NobleCustomRush.equip_effect(c,EFFECT_UPDATE_ATTACK,1000)
end
