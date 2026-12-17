RushCustomCards={}
local r=RushCustomCards

function r.ignition(c,id,category,target,operation,condition,index,limit)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,index or 0))
	e:SetType(EFFECT_TYPE_IGNITION)
	e:SetRange(LOCATION_MZONE)
	e:SetCountLimit(1,limit)
	e:SetCategory(category)
	if condition then e:SetCondition(condition) end
	if target then e:SetTarget(target) end
	e:SetOperation(operation)
	c:RegisterEffect(e)
	return e
end

function r.event(c,id,type,events,category,condition,target,operation,once,property)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,0))
	e:SetType(type)
	e:SetCategory(category)
	if property then e:SetProperty(property) end
	if condition then e:SetCondition(condition) end
	if target then e:SetTarget(target) end
	e:SetOperation(operation)
	if once then e:SetCountLimit(1,id,EFFECT_COUNT_CODE_OATH) end
	for _,code in ipairs(events) do
		local effect=e:Clone()
		effect:SetCode(code)
		c:RegisterEffect(effect)
	end
end

function r.anySummon(e,tp,eg)
	return eg:IsExists(Card.IsControler,1,nil,1-tp)
end

function r.opponentAttack(e,tp)
	local attacker=Duel.GetAttacker()
	return attacker and attacker:IsControler(1-tp)
end

function r.summoned(e)
	return e:GetHandler():IsStatus(STATUS_SUMMON_TURN|STATUS_SPSUMMON_TURN)
end

function r.specialSummoned(e)
	return e:GetHandler():IsStatus(STATUS_SPSUMMON_TURN)
end

function r.faceupEffect(c)
	return c:IsFaceup() and c:IsType(TYPE_EFFECT) and c:IsNotMaximumModeSide()
end

function r.one(tp,g,hint)
	if #g==0 then return nil end
	Duel.Hint(HINT_SELECTMSG,tp,hint)
	return g:Select(tp,1,1,nil):GetFirst()
end

function r.graveGroup(tp,filter,except,...)
	return Duel.GetMatchingGroup(aux.NecroValleyFilter(filter),tp,LOCATION_GRAVE,0,except,...)
end

function r.revealAdd(tp,cards)
	if cards and Duel.SendtoHand(cards,nil,REASON_EFFECT)>0 then Duel.ConfirmCards(1-tp,cards) end
end

function r.excavate(e,tp,count,filter,finish,sendRest,hint,optional)
	if Duel.GetFieldGroupCount(tp,LOCATION_DECK,0)<count then return end
	Duel.ConfirmDecktop(tp,count)
	local revealed=Duel.GetDecktopGroup(tp,count)
	local eligible=revealed:Filter(filter,nil,e,tp)
	if #eligible>0 and (not optional or Duel.SelectYesNo(tp,aux.Stringid(e:GetHandler():GetOriginalCode(),1))) then
		local tc=r.one(tp,eligible,hint)
		Duel.DisableShuffleCheck()
		finish(e,tp,tc)
		revealed:RemoveCard(tc)
	end
	if sendRest then
		revealed:Match(Card.IsLocation,nil,LOCATION_DECK)
		if #revealed>0 then Duel.SendtoGrave(revealed,REASON_EFFECT) end
	else
		Duel.ShuffleDeck(tp)
	end
end

function r.mill(tp,count)
	if not Duel.IsPlayerCanDiscardDeckAsCost(tp,count) then return nil end
	if Duel.DiscardDeck(tp,count,REASON_COST)~=count then return nil end
	return Duel.GetOperatedGroup()
end

function r.destroy(e,tp,g)
	local tc=r.one(tp,g,HINTMSG_DESTROY)
	if tc then return Duel.Destroy(Group.FromCards(tc):AddMaximumCheck(),REASON_EFFECT) end
	return 0
end

function r.payCard(tp,g)
	local tc=r.one(tp,g,HINTMSG_TOGRAVE)
	if tc and Duel.SendtoGrave(tc,REASON_COST)>0 then return tc end
end

function r.handProc(c,id,requirement,discard)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,0))
	e:SetType(EFFECT_TYPE_FIELD)
	e:SetCode(EFFECT_SPSUMMON_PROC)
	e:SetProperty(EFFECT_FLAG_UNCOPYABLE)
	e:SetRange(LOCATION_HAND)
	e:SetCondition(function(e,sc)
		if not sc then return true end
		local tp=sc:GetControler()
		if Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 then return false end
		return requirement(tp,sc)
	end)
	if discard then
		e:SetTarget(function(e,tp,eg,ep,ev,re,reason,rp,chk,sc)
			local g=discard(tp,sc)
			if not g or #g==0 then return false end
			g:KeepAlive()
			e:SetLabelObject(g)
			return true
		end)
		e:SetOperation(function(e)
			local g=e:GetLabelObject()
			Duel.SendtoGrave(g,REASON_COST|REASON_DISCARD)
			g:DeleteGroup()
		end)
	end
	c:RegisterEffect(e)
end

function r.handOrFaceup(c)
	return c:IsAbleToGrave() and (c:IsLocation(LOCATION_HAND) or (c:IsLocation(LOCATION_MZONE) and c:IsFaceup()))
end

function r.standardFusion(fusfilter,matfilter)
	local args={fusfilter=fusfilter,matfilter=matfilter}
	return Fusion.SummonEffTG(args),Fusion.SummonEffOP(args)
end
