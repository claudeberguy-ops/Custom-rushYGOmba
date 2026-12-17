--Centur-Ion Chimerea (Rush)
local s,id=GetID()
local CENTURION=SET_CENTUR_ION or SET_CENTURION or 0x19b

function s.initial_effect(c)
	--Return a Centur-Ion monster to the Deck, then recover an Emblema card
	local e1=Effect.CreateEffect(c)
	e1:SetDescription(aux.Stringid(id,0))
	e1:SetCategory(CATEGORY_TODECK|CATEGORY_TOHAND)
	e1:SetType(EFFECT_TYPE_IGNITION)
	e1:SetRange(LOCATION_MZONE)
	e1:SetCountLimit(1)
	e1:SetTarget(s.target)
	e1:SetOperation(s.operation)
	c:RegisterEffect(e1)
end
s.listed_series={CENTURION,SET_EMBLEMA}

function s.deckfilter(c)
	return c:IsMonster() and c:IsSetCard(CENTURION) and (c:IsAbleToDeck() or c:IsAbleToExtra())
end

function s.handfilter(c)
	return c:IsSetCard(SET_EMBLEMA) and c:IsAbleToHand()
end

function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return Duel.IsExistingMatchingCard(s.deckfilter,tp,LOCATION_GRAVE,0,1,nil) end
	Duel.SetOperationInfo(0,CATEGORY_TODECK,nil,1,tp,LOCATION_GRAVE)
	Duel.SetPossibleOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_GRAVE)
end

function s.operation(e,tp,eg,ep,ev,re,r,rp)
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TODECK)
	local g=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(s.deckfilter),tp,LOCATION_GRAVE,0,1,1,nil)
	if #g==0 or Duel.SendtoDeck(g,nil,SEQ_DECKBOTTOM,REASON_EFFECT)==0 then return end
	local eligible=Duel.GetMatchingGroup(aux.NecroValleyFilter(s.handfilter),tp,LOCATION_GRAVE,0,nil)
	if #eligible==0 or not Duel.SelectYesNo(tp,aux.Stringid(id,1)) then return end
	Duel.BreakEffect()
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND)
	local sg=eligible:Select(tp,1,1,nil)
	if Duel.SendtoHand(sg,nil,REASON_EFFECT)>0 then
		Duel.ConfirmCards(1-tp,sg)
	end
end
