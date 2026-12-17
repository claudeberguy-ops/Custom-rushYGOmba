--Noble Arms - Caliburn (Rush)
local s,id=GetID()
Duel.LoadScript("noble_custom_rush.lua")
local n=NobleCustomRush
s.listed_series={SET_NOBLE_KNIGHT}
function s.initial_effect(c)
	aux.AddEquipProcedure(c,PLAYER_ALL)
	n.equip_effect(c,EFFECT_UPDATE_ATTACK,500)
	n.ignition(c,id,{range=LOCATION_SZONE,category=CATEGORY_RECOVER,condition=n.equipped_knight,
		target=function(e,tp,eg,ep,ev,re,r,rp,chk)
			if chk==0 then return true end
			Duel.SetOperationInfo(0,CATEGORY_RECOVER,nil,0,tp,500)
		end,
		operation=function(e,tp)
			if c:IsRelateToEffect(e) and n.equipped_knight(e) then Duel.Recover(tp,500,REASON_EFFECT) end
		end})
end
