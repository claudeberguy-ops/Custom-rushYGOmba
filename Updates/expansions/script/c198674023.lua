--Altergeist Memorygant (Rush)
local s,id=GetID()
Duel.LoadScript("altergeist_custom_rush.lua")
local a,r=AltergeistCustomRush,RushCustomCards
s.listed_series={SET_ALTERGEIST}

function s.initial_effect(c)
	a.contactFusion(c,3)
	r.ignition(c,id,CATEGORY_ATKCHANGE,s.target,s.operation)
end
function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then return #a.faceupCost(tp,e:GetHandler())>0 end
end
function s.operation(e,tp)
	local c=e:GetHandler()
	local tc=r.one(tp,a.faceupCost(tp,c),HINTMSG_TOGRAVE)
	if not tc then return end
	local atk=tc:GetAttack()
	if Duel.SendtoGrave(tc,REASON_COST)==0 or not c:IsFaceup() or not c:IsRelateToEffect(e) then return end
	c:UpdateAttack(atk,RESETS_STANDARD_PHASE_END,c)
	local second=Effect.CreateEffect(c)
	second:SetDescription(aux.Stringid(id,2))
	second:SetType(EFFECT_TYPE_SINGLE|EFFECT_TYPE_TRIGGER_O)
	second:SetCode(EVENT_BATTLE_DESTROYING)
	second:SetCondition(function(e,tp,eg,ep,ev,re,reason,rp)
		return aux.bdocon(e,tp,eg,ep,ev,re,reason,rp) and Duel.GetAttacker()==c and c:CanChainAttack()
	end)
	second:SetOperation(function() Duel.ChainAttack() end)
	second:SetReset(RESETS_STANDARD_PHASE_END)
	second:SetCountLimit(1)
	c:RegisterEffect(second)
end
