--Centur-Ion True Awakening
local s,id=GetID()
local CENTURION=SET_CENTUR_ION or SET_CENTURION or 0x19b
function s.initial_effect(c)
	if Duel.IsDuelType(DUEL_INVERTED_QUICK_PRIORITY) then
		aux.GlobalCheck(s,s.allow_rush_trap_response)
	end
	local e1=Effect.CreateEffect(c)
	e1:SetCategory(CATEGORY_NEGATE|CATEGORY_DESTROY)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_CHAINING)
	e1:SetProperty(EFFECT_FLAG_DAMAGE_STEP|EFFECT_FLAG_DAMAGE_CAL)
	e1:SetCondition(s.condition)
	e1:SetTarget(s.target)
	e1:SetOperation(s.operation)
	c:RegisterEffect(e1)
	--This activation negates the immediately preceding link.
	local flags,flags2=e1:GetProperty()
	e1:SetProperty(flags&~EFFECT_FLAG_DELAY,flags2)
end
s.listed_series={CENTURION}
function s.allow_rush_trap_response()
	local set_chain_limit=Duel.SetChainLimit
	Duel.SetChainLimit=function(predicate)
		if predicate==aux.FALSE then
			--While a continuous event is executing, chain index 0 identifies that event's effect.
			local reason=Duel.GetChainInfo(0,CHAININFO_TRIGGERING_EFFECT)
			if reason and reason:GetCode()==EVENT_CHAINING
				and reason:GetType()==(EFFECT_TYPE_FIELD|EFFECT_TYPE_ACTIONS|EFFECT_TYPE_CONTINUOUS)
				and reason:IsHasProperty(EFFECT_FLAG_FIELD_ONLY)
				and reason:GetOwner():GetOriginalCode()==0 then
				local current=Duel.GetChainInfo(Duel.GetCurrentChain(),CHAININFO_TRIGGERING_EFFECT)
				--The Rush rule blocks all responses to a Trap Card activation.
				if current and current:IsHasType(EFFECT_TYPE_ACTIVATE) and current:IsTrapEffect() then
					predicate=s.rush_chain_limit
				end
			end
		end
		return set_chain_limit(predicate)
	end
end
function s.rush_chain_limit(candidate)
	return candidate:IsHasType(EFFECT_TYPE_ACTIVATE) and candidate:GetHandler():IsOriginalCode(id)
end
function s.is_centurion_synchro(c)
	return c:IsFaceup() and c:IsType(TYPE_SYNCHRO) and c:IsSetCard(CENTURION)
end
function s.condition(e,tp,eg,ep,ev,re,r,rp)
	return rp==1-tp and ev==Duel.GetCurrentChain() and re:IsHasType(EFFECT_TYPE_ACTIVATE)
		and (re:IsSpellEffect() or re:IsTrapEffect()) and Duel.IsChainNegatable(ev)
		and Duel.IsExistingMatchingCard(s.is_centurion_synchro,tp,LOCATION_MZONE,0,1,nil)
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return true end
	local activated=re:GetHandler()
	Duel.SetOperationInfo(0,CATEGORY_NEGATE,activated,1,0,0)
	if activated:IsRelateToEffect(re) and activated:IsDestructable() then
		Duel.SetOperationInfo(0,CATEGORY_DESTROY,activated,1,0,0)
	end
end
function s.destruction_filter(c)
	return c:IsSpellTrap() or c:IsLocation(LOCATION_STZONE)
		or (c:IsFaceup() and c:IsType(TYPE_EFFECT))
end
function s.operation(e,tp,eg,ep,ev,re,r,rp)
	local activated=re:GetHandler()
	if not Duel.NegateActivation(ev) or not activated:IsRelateToEffect(re)
		or Duel.Destroy(activated,REASON_EFFECT)==0 then return end
	local candidates=Duel.GetMatchingGroupRush(s.destruction_filter,tp,0,LOCATION_ONFIELD,nil)
	if #candidates==0 or not Duel.SelectYesNo(tp,aux.Stringid(id,0)) then return end
	Duel.BreakEffect()
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
	local selected=candidates:Select(tp,1,1,nil):AddMaximumCheck()
	Duel.HintSelection(selected,true)
	Duel.Destroy(selected,REASON_EFFECT)
end
