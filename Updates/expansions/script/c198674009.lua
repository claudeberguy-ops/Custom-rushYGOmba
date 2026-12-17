--Altergeist Fijialert (Rush)
local s,id=GetID()
Duel.LoadScript("altergeist_custom_rush.lua")
local a,r=AltergeistCustomRush,RushCustomCards
s.listed_series={SET_ALTERGEIST}

function s.initial_effect(c)
	local target,operation=r.standardFusion(nil,function(mc) return a.monster(mc) and r.handOrFaceup(mc) end)
	r.ignition(c,id,CATEGORY_SPECIAL_SUMMON,function(e,tp,eg,ep,ev,re,reason,rp,chk)
		if chk==0 and not Duel.IsPlayerCanDiscardDeckAsCost(tp,1) then return false end
		return target(e,tp,eg,ep,ev,re,reason,rp,chk)
	end,function(e,tp,...)
		if r.mill(tp,1) then operation(e,tp,...) end
	end)
end
