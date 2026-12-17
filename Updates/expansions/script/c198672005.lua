--Revendread Slayer (Rush)
local s,id=GetID()
Duel.LoadScript("vendread_custom_rush.lua")
local v=VendreadCustomRush
s.listed_series={SET_VENDREAD}
function s.initial_effect(c)
	c:EnableReviveLimit()
	v.ignition(c,id,{category=CATEGORY_ATKCHANGE|CATEGORY_TODECK,target=s.target,operation=s.operation})
end
function s.zombie(c)
	return c:IsMonster() and c:IsRace(RACE_ZOMBIE) and c:IsAbleToDeckOrExtraAsCost()
end
function s.filter(c)
	return v.spell(c) and c:IsAbleToDeck()
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(s.zombie,tp,LOCATION_GRAVE,0,1,nil) end
	Duel.SetPossibleOperationInfo(0,CATEGORY_TODECK,nil,1,tp,LOCATION_GRAVE)
end
function s.operation(e,tp)
	local c=e:GetHandler()
	local material=v.choose(tp,Duel.GetMatchingGroup(s.zombie,tp,LOCATION_GRAVE,0,nil),HINTMSG_TODECK)
	if not material or Duel.SendtoDeck(material,nil,SEQ_DECKBOTTOM,REASON_COST)==0
		or not c:IsFaceup() or not c:IsRelateToEffect(e) then return end
	if c:UpdateAttack(300,RESETS_STANDARD_PHASE_END,c)<=0 then return end
	local spells=Duel.GetMatchingGroup(aux.NecroValleyFilter(s.filter),tp,LOCATION_GRAVE,0,nil)
	if #spells==0 or not Duel.SelectYesNo(tp,aux.Stringid(id,1)) then return end
	Duel.BreakEffect()
	local tc=v.choose(tp,spells,HINTMSG_TODECK)
	if tc then
		Duel.HintSelection(tc,true)
		Duel.SendtoDeck(tc,nil,SEQ_DECKTOP,REASON_EFFECT)
	end
end
