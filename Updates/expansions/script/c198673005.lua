--Darklord Desire (Rush)
local s,id=GetID()
Duel.LoadScript("darklord_custom_rush.lua")
local d,r=DarklordCustomRush,RushCustomCards
s.listed_series={SET_DARKLORD}

function s.initial_effect(c)
	local limit=Effect.CreateEffect(c)
	limit:SetType(EFFECT_TYPE_SINGLE)
	limit:SetProperty(EFFECT_FLAG_CANNOT_DISABLE|EFFECT_FLAG_UNCOPYABLE)
	limit:SetCode(EFFECT_SPSUMMON_CONDITION)
	c:RegisterEffect(limit)
	aux.AddNormalSummonProcedure(c,true,true,1,1,SUMMON_TYPE_TRIBUTE,aux.Stringid(id,1),d.monster)
	r.event(c,id,EFFECT_TYPE_SINGLE|EFFECT_TYPE_TRIGGER_O,{EVENT_SUMMON_SUCCESS},CATEGORY_DESTROY,
		nil,s.target,s.operation,false,EFFECT_FLAG_CARD_TARGET|EFFECT_FLAG_DELAY)
end
function s.target(e,tp,eg,ep,ev,re,reason,rp,chk,chkc)
	if chkc then return chkc:IsControler(1-tp) and chkc:IsLocation(LOCATION_MZONE) and r.faceupEffect(chkc) end
	if chk==0 then return Duel.IsExistingTarget(r.faceupEffect,tp,0,LOCATION_MZONE,1,nil) end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
	local g=Duel.SelectTarget(tp,r.faceupEffect,tp,0,LOCATION_MZONE,1,1,nil)
	Duel.SetOperationInfo(0,CATEGORY_DESTROY,g,1,1-tp,LOCATION_MZONE)
end
function s.operation(e,tp)
	local tc=Duel.GetFirstTarget()
	local c=e:GetHandler()
	if tc and tc:IsRelateToEffect(e) and Duel.Destroy(Group.FromCards(tc):AddMaximumCheck(),REASON_EFFECT)>0
		and c:IsFaceup() and c:IsRelateToEffect(e) then
		c:UpdateAttack(-1000,RESET_EVENT|RESETS_STANDARD,c)
	end
end
