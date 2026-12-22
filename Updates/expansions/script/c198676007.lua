-- Thunder Dragon Titan (Rush)
local s,id=GetID()
Duel.LoadScript("thunder_dragon_custom_rush.lua")
local t,r=ThunderDragonCustomRush,RushCustomCards
s.listed_series={SET_THUNDER_DRAGON}

function s.initial_effect(c)
	c:EnableReviveLimit()
	Fusion.AddProcMixN(c,false,false,aux.FilterBoolFunctionEx(Card.IsSetCard,SET_THUNDER_DRAGON),3)
	aux.GlobalCheck(s,s.registerTracker)
	r.ignition(c,id,CATEGORY_DESTROY,s.target,s.operation,s.condition)
end

function s.registerTracker()
	local record=Effect.GlobalEffect()
	record:SetType(EFFECT_TYPE_FIELD|EFFECT_TYPE_CONTINUOUS)
	record:SetCode(EVENT_CHAINING)
	record:SetOperation(function(_,tp,eg,ep,ev,re)
		if Duel.IsMainPhase() and re and re:IsMonsterEffect() and t.card(re:GetHandler()) then
			local player=Duel.GetTurnPlayer()
			if not Duel.HasFlagEffect(player,id) then Duel.RegisterFlagEffect(player,id,RESET_PHASE|PHASE_END,0,1) end
		end
	end)
	Duel.RegisterEffect(record,0)
end

function s.condition(e,tp)
	return Duel.HasFlagEffect(tp,id)
end

function s.pool(tp)
	return Duel.GetMatchingGroupRush(Card.IsDestructable,tp,0,LOCATION_ONFIELD,nil)
end

function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then return #s.pool(tp)>0 end
	Duel.SetOperationInfo(0,CATEGORY_DESTROY,nil,1,1-tp,LOCATION_ONFIELD)
end

function s.operation(e,tp)
	r.destroy(e,tp,s.pool(tp))
end
