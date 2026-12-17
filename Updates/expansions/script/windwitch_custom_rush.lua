Duel.LoadScript("rush_custom_card_helpers.lua")
WindwitchCustomRush={}
local w=WindwitchCustomRush
local r=RushCustomCards

function w.monster(c)
	return c:IsMonster() and c:IsSetCard(SET_WINDWITCH)
end

function w.faceupMonster(c)
	return c:IsFaceup() and w.monster(c)
end

function w.synchro(c)
	c:EnableReviveLimit()
	Synchro.AddProcedure(c,nil,1,1,Synchro.NonTunerEx(Card.IsAttribute,ATTRIBUTE_WIND),1,99)
end

function w.oath(id,allowed)
	Duel.AddCustomActivityCounter(id,ACTIVITY_SPSUMMON,function(c)
		return allowed(c,c:IsSummonLocation(LOCATION_EXTRA))
	end)
	return function(e,tp,eg,ep,ev,re,reason,rp,chk)
		if chk==0 then return Duel.GetCustomActivityCount(id,tp,ACTIVITY_SPSUMMON)==0 end
		local limit=Effect.CreateEffect(e:GetHandler())
		limit:SetDescription(aux.Stringid(id,1))
		limit:SetType(EFFECT_TYPE_FIELD)
		limit:SetProperty(EFFECT_FLAG_PLAYER_TARGET|EFFECT_FLAG_OATH|EFFECT_FLAG_CLIENT_HINT)
		limit:SetCode(EFFECT_CANNOT_SPECIAL_SUMMON)
		limit:SetTargetRange(1,0)
		limit:SetTarget(function(_,c) return not allowed(c,c:IsLocation(LOCATION_EXTRA)) end)
		limit:SetReset(RESET_PHASE|PHASE_END)
		Duel.RegisterEffect(limit,tp)
	end
end

function w.graveDamage(c,id,condition,amount)
	local function filter(tc)
		return w.monster(tc) and amount(tc)>0
	end
	local function target(e,tp,eg,ep,ev,re,reason,rp,chk)
		if chk==0 then return Duel.IsExistingMatchingCard(filter,tp,LOCATION_GRAVE,0,1,nil) end
		Duel.SetOperationInfo(0,CATEGORY_DAMAGE,nil,0,1-tp,0)
	end
	local function operation(e,tp)
		local g=Duel.GetMatchingGroup(filter,tp,LOCATION_GRAVE,0,nil)
		local tc=r.one(tp,g,HINTMSG_FACEUP)
		if tc then Duel.Damage(1-tp,amount(tc),REASON_EFFECT) end
	end
	r.ignition(c,id,CATEGORY_DAMAGE,target,operation,condition)
end
