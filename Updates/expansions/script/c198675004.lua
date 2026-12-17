-- Windwitch - Freeze Bell (Rush)
local s,id=GetID()
Duel.LoadScript("rush_custom_card_helpers.lua")
local r=RushCustomCards

function s.initial_effect(c)
	r.ignition(c,id,0,s.target,s.operation,r.summoned)
end

function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	if chk==0 then return e:GetHandler():HasLevel() end
end

function s.operation(e)
	local c=e:GetHandler()
	if c:IsFaceup() and c:IsRelateToEffect(e) and c:HasLevel() then c:UpdateLevel(1,RESET_EVENT|RESETS_STANDARD,c) end
end
