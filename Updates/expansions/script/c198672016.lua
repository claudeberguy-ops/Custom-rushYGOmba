--Scar of the Vendread (Rush)
local s,id=GetID()
Duel.LoadScript("vendread_custom_rush.lua")
local v=VendreadCustomRush
s.listed_series={SET_VENDREAD}
function s.initial_effect(c)
	v.ignition(c,id,{category=CATEGORY_TOHAND|CATEGORY_SEARCH,condition=v.summoned_this_turn,target=s.target,operation=s.operation})
end
function s.filter(c)
	return v.spell(c) and c:IsAbleToHand()
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.GetFieldGroupCount(tp,LOCATION_DECK,0)>=4 end
	Duel.SetPossibleOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_DECK)
end
function s.operation(e,tp)
	if Duel.GetFieldGroupCount(tp,LOCATION_DECK,0)<4 then return end
	Duel.ConfirmDecktop(tp,4)
	local spells=Duel.GetDecktopGroup(tp,4):Filter(s.filter,nil)
	if #spells>0 and Duel.SelectYesNo(tp,aux.Stringid(id,1)) then
		local selected=v.choose(tp,spells,HINTMSG_ATOHAND)
		Duel.DisableShuffleCheck()
		if selected and Duel.SendtoHand(selected,nil,REASON_EFFECT)>0 then Duel.ConfirmCards(1-tp,selected) end
	end
	Duel.ShuffleDeck(tp)
end
