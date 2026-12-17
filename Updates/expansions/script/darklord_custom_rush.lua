Duel.LoadScript("rush_custom_card_helpers.lua")
DarklordCustomRush={copies={}}
local d=DarklordCustomRush
local r=RushCustomCards
d.events={EVENT_SUMMON_SUCCESS,EVENT_SPSUMMON_SUCCESS}
d.morningstar=198673008

function d.card(c)
	return c:IsSetCard(SET_DARKLORD)
end

function d.monster(c)
	return c:IsMonster() and d.card(c)
end

function d.discardSummon(c,id,count)
	local function filter(tc) return d.card(tc) and tc:IsDiscardable() end
	r.handProc(c,id,
		function(tp,sc) return Duel.IsExistingMatchingCard(filter,tp,LOCATION_HAND,0,count,sc) end,
		function(tp,sc)
			Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DISCARD)
			return Duel.SelectMatchingCard(tp,filter,tp,LOCATION_HAND,0,count,count,sc)
		end)
end

function d.revive(c,e,tp,position)
	return d.monster(c) and c:IsCanBeSpecialSummoned(e,0,tp,false,false,position)
end

local function copyFilter(c,e,tp)
	local copy=d.copies[c:GetOriginalCode()]
	return d.card(c) and c:IsSpellTrap() and c:IsAbleToDeck() and copy and copy.available(e,tp,c)
end

function d.copyEffect(c,id,draw,desc)
	local function target(e,tp,eg,ep,ev,re,reason,rp,chk,chkc)
		if chkc then return chkc:IsControler(tp) and chkc:IsLocation(LOCATION_GRAVE) and copyFilter(chkc,e,tp) end
		if chk==0 then
			return (not draw or Duel.IsPlayerCanDraw(tp,1))
				and Duel.IsExistingTarget(aux.NecroValleyFilter(copyFilter),tp,LOCATION_GRAVE,0,1,nil,e,tp)
		end
		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TARGET)
		local g=Duel.SelectTarget(tp,aux.NecroValleyFilter(copyFilter),tp,LOCATION_GRAVE,0,1,1,nil,e,tp)
		Duel.SetOperationInfo(0,CATEGORY_TODECK,g,1,tp,LOCATION_GRAVE)
		if draw then Duel.SetPossibleOperationInfo(0,CATEGORY_DRAW,nil,0,tp,1) end
	end
	local function operation(e,tp)
		local tc=Duel.GetFirstTarget()
		if not tc or not tc:IsRelateToEffect(e) or not aux.NecroValleyFilter(aux.TRUE)(tc) then return end
		d.copies[tc:GetOriginalCode()].apply(e,tp,tc)
		if tc:IsRelateToEffect(e) then
			Duel.BreakEffect()
			if Duel.SendtoDeck(tc,nil,SEQ_DECKSHUFFLE,REASON_EFFECT)>0 and draw then
				Duel.BreakEffect()
				Duel.Draw(tp,1,REASON_EFFECT)
			end
		end
	end
	local e=r.ignition(c,id,draw and CATEGORY_TODECK|CATEGORY_DRAW or CATEGORY_TODECK,target,operation,nil,desc,id)
	e:SetProperty(EFFECT_FLAG_CARD_TARGET)
	e:SetCost(Cost.PayLP(1000))
end

function d.spell(c,id,category,available,apply,cost)
	d.copies[id]={available=available,apply=apply}
	local function target(e,tp,eg,ep,ev,re,reason,rp,chk)
		if chk==0 then return (not cost or cost(tp)) and available(e,tp,c) end
		Duel.SetPossibleOperationInfo(0,category,nil,1,tp,0)
	end
	local function operation(e,tp)
		local paid=not cost or cost(tp,true)
		if paid then apply(e,tp,c,paid) end
	end
	r.event(c,id,EFFECT_TYPE_ACTIVATE,{EVENT_FREE_CHAIN},category,nil,target,operation,true)
end

local function trapCost(c)
	return d.monster(c) and c:IsAbleToGraveAsCost() and (c:IsLocation(LOCATION_HAND) or c:IsFaceup())
end

function d.trap(c,id,category,available,apply)
	d.copies[id]={available=available,apply=apply}
	local function target(e,tp,eg,ep,ev,re,reason,rp,chk)
		if chk==0 then
			return Duel.IsExistingMatchingCard(trapCost,tp,LOCATION_HAND|LOCATION_MZONE,0,1,nil) and available(e,tp,c)
		end
		Duel.SetPossibleOperationInfo(0,category,nil,1,tp,0)
	end
	local function operation(e,tp)
		if r.payCard(tp,Duel.GetMatchingGroup(trapCost,tp,LOCATION_HAND|LOCATION_MZONE,0,nil)) then
			Duel.BreakEffect()
			apply(e,tp,c)
		end
	end
	r.event(c,id,EFFECT_TYPE_ACTIVATE,d.events,category,r.anySummon,target,operation,true,EFFECT_FLAG_DELAY)
end
