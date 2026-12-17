Duel.LoadScript("rush_custom_card_helpers.lua")
AltergeistCustomRush={}
local a,r=AltergeistCustomRush,RushCustomCards
a.summons={EVENT_SUMMON_SUCCESS,EVENT_SPSUMMON_SUCCESS}
a.failover=198674014
a.assignedName=198674099

function a.monster(c)
	return c:IsMonster() and c:IsSetCard(SET_ALTERGEIST)
end

function a.faceupMonster(c)
	return c:IsFaceup() and a.monster(c)
end

function a.trap(c)
	return c:IsTrap() and c:IsSetCard(SET_ALTERGEIST)
end

function a.revive(c,e,tp,position)
	return a.monster(c) and c:IsCanBeSpecialSummoned(e,0,tp,false,false,position)
end

function a.spellsTraps(tp,filter)
	return Duel.GetMatchingGroup(function(c) return c:IsSpellTrap() and filter(c) end,tp,0,LOCATION_ONFIELD,nil)
end

function a.attacked(e,tp)
	local target=Duel.GetAttackTarget()
	return target and target:IsControler(tp) and a.faceupMonster(target) and r.opponentAttack(e,tp)
end

function a.recover(c,id,filter,condition,cost)
	local function target(e,tp,eg,ep,ev,re,reason,rp,chk)
		if chk==0 then return (not cost or cost(tp,false)) and #r.graveGroup(tp,filter,nil)>0 end
		Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_GRAVE)
	end
	local function operation(e,tp)
		if cost and not cost(tp,true) then return end
		r.revealAdd(tp,r.one(tp,r.graveGroup(tp,filter,nil),HINTMSG_ATOHAND))
	end
	r.ignition(c,id,CATEGORY_TOHAND,target,operation,condition)
end

function a.handCost(tp,pay,filter)
	local candidates=Duel.GetMatchingGroup(function(c)
		return c:IsAbleToGraveAsCost() and (not filter or filter(c))
	end,tp,LOCATION_HAND,0,nil)
	if pay then return r.payCard(tp,candidates) end
	return #candidates>0
end

function a.faceupCost(tp,except)
	return Duel.GetMatchingGroup(function(c) return a.faceupMonster(c) and c:IsAbleToGraveAsCost() end,
		tp,LOCATION_MZONE,0,except)
end

function a.excavateToHand(c,id,count,filter,condition,cost,sendRest)
	local function target(e,tp,eg,ep,ev,re,reason,rp,chk)
		if chk==0 then return Duel.GetFieldGroupCount(tp,LOCATION_DECK,0)>=count and (not cost or cost(e,tp,false)) end
		Duel.SetPossibleOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_DECK)
	end
	local function operation(e,tp)
		if cost and not cost(e,tp,true) then return end
		r.excavate(e,tp,count,filter,function(_,p,tc) r.revealAdd(p,tc) end,sendRest,HINTMSG_ATOHAND,true)
	end
	r.ignition(c,id,CATEGORY_TOHAND,target,operation,condition)
end

function a.canUseFieldToGrave(c,tp)
	return a.faceupMonster(c) and c:IsLocation(LOCATION_MZONE) and c:IsAbleToGrave()
		and Duel.IsPlayerAffectedByEffect(tp,a.failover)~=nil
end

local function contactPool(tp)
	return Duel.GetMatchingGroup(function(c)
		return a.faceupMonster(c) and (c:IsAbleToDeckOrExtraAsCost() or a.canUseFieldToGrave(c,tp))
	end,tp,LOCATION_MZONE,0,nil)
end

function a.fusionMaterialOperation(g,tp,reason,deckFilter)
	local toGY=Group.CreateGroup()
	for tc in g:Iter() do
		if a.canUseFieldToGrave(tc,tp) and (not deckFilter(tc) or Duel.SelectYesNo(tp,aux.Stringid(a.failover,0))) then
			toGY:AddCard(tc)
		end
	end
	local toDeck=g-toGY
	if #toGY>0 then Duel.SendtoGrave(toGY:AddMaximumCheck(),reason) end
	if #toDeck>0 then Duel.SendtoDeck(toDeck:AddMaximumCheck(),nil,SEQ_DECKSHUFFLE,reason) end
end

function a.contactFusion(c,count,nonFusion)
	local function mat(mc,fc,sumtype,tp)
		return mc:IsSetCard(SET_ALTERGEIST,fc,sumtype,tp) and (not nonFusion or not mc:IsType(TYPE_FUSION,fc,sumtype,tp))
	end
	c:EnableReviveLimit()
	Fusion.AddProcMixN(c,false,false,mat,count)
	Fusion.AddContactProc(c,contactPool,function(g,tp)
		a.fusionMaterialOperation(g,tp,REASON_COST|REASON_MATERIAL|REASON_FUSION,Card.IsAbleToDeckOrExtraAsCost)
	end,nil,nil,SUMMON_TYPE_FUSION,nil,false)
end
