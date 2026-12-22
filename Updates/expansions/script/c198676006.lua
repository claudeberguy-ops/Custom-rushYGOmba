-- Thunder Dragonmatrix (Rush)
local s,id=GetID()
Duel.LoadScript("thunder_dragon_custom_rush.lua")
local t,r=ThunderDragonCustomRush,RushCustomCards
s.listed_names=t.fusion

function s.initial_effect(c)
	r.ignition(c,id,CATEGORY_DECKDES|CATEGORY_TOHAND,s.target,s.operation)
end

function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then return Duel.IsPlayerCanDiscardDeckAsCost(tp,3) end
	Duel.SetOperationInfo(0,CATEGORY_DECKDES,nil,0,tp,3)
	Duel.SetPossibleOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_GRAVE)
end

function s.filter(c)
	return c:IsLocation(LOCATION_GRAVE) and c:IsCode(table.unpack(t.fusion)) and c:IsAbleToHand()
end

function s.operation(e,tp)
	local milled=r.mill(tp,3)
	if not milled then return end
	local pool=milled:Filter(aux.NecroValleyFilter(s.filter),nil)
	if #pool>0 and Duel.SelectYesNo(tp,aux.Stringid(id,1)) then
		r.revealAdd(tp,r.one(tp,pool,HINTMSG_ATOHAND))
	end
end
