-- Windwitch - Ice Bell (Rush)
local s,id=GetID()
Duel.LoadScript("windwitch_custom_rush.lua")
local w,r=WindwitchCustomRush,RushCustomCards

function s.initial_effect(c)
	local e=r.ignition(c,id,CATEGORY_DAMAGE,s.target,s.operation,r.summoned)
	e:SetCost(w.oath(id,s.allowed))
end

function s.allowed(c,fromExtra)
	return not fromExtra or (c:IsAttribute(ATTRIBUTE_WIND) and c:IsLevelAbove(5))
end

function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then return true end
	Duel.SetOperationInfo(0,CATEGORY_DAMAGE,nil,0,1-tp,500)
end

function s.operation(e,tp)
	Duel.Damage(1-tp,500,REASON_EFFECT)
end
