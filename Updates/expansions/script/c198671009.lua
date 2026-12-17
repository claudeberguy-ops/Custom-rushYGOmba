--Noble Arms of Destiny (Rush)
local s,id=GetID()
Duel.LoadScript("noble_custom_rush.lua")
local n=NobleCustomRush
s.listed_series={SET_NOBLE_KNIGHT}
function s.initial_effect(c)
	aux.AddEquipProcedure(c,PLAYER_ALL)
	n.equip_effect(c,EFFECT_UPDATE_ATTACK,500)
	n.equip_effect(c,EFFECT_INDESTRUCTABLE_COUNT,s.protection,1)
end
function s.protection(e,re,r,rp)
	return r&REASON_BATTLE~=0 or (r&REASON_EFFECT~=0 and rp~=e:GetHandlerPlayer())
end
