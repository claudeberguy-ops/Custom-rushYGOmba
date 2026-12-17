-- Windwitch - Blizzard Bell (Rush)
local s,id=GetID()
Duel.LoadScript("windwitch_custom_rush.lua")
local w,r=WindwitchCustomRush,RushCustomCards
s.listed_series={SET_WINDWITCH}

function s.initial_effect(c)
	local normal=Effect.CreateEffect(c)
	normal:SetDescription(aux.Stringid(id,0))
	normal:SetType(EFFECT_TYPE_SINGLE)
	normal:SetProperty(EFFECT_FLAG_CANNOT_DISABLE|EFFECT_FLAG_UNCOPYABLE)
	normal:SetCode(EFFECT_SUMMON_PROC)
	normal:SetCondition(s.noTribute)
	normal:SetValue(1)
	c:RegisterEffect(normal)
	r.ignition(c,id,CATEGORY_TOGRAVE|CATEGORY_DAMAGE,s.target,s.operation,s.condition,1)
end

function s.noTribute(e,c,minc,zone)
	if c==nil then return true end
	local tp=c:GetControler()
	return minc==0 and c:GetLevel()>4 and Duel.GetFieldGroupCount(tp,LOCATION_MZONE,0)==0
		and Duel.GetLocationCount(tp,LOCATION_MZONE,tp,LOCATION_REASON_TOFIELD,zone)>0
end

function s.condition(e,tp)
	return e:GetHandler():IsStatus(STATUS_SUMMON_TURN)
		and Duel.IsExistingMatchingCard(w.faceupMonster,tp,LOCATION_MZONE,0,1,nil)
end

function s.target(e,tp,eg,ep,ev,re,reason,rp,chk)
	local c=e:GetHandler()
	if chk==0 then return c:IsFaceup() and c:IsAbleToGrave() end
	Duel.SetOperationInfo(0,CATEGORY_TOGRAVE,c,1,tp,LOCATION_MZONE)
	Duel.SetOperationInfo(0,CATEGORY_DAMAGE,nil,0,1-tp,500)
end

function s.operation(e,tp)
	local c=e:GetHandler()
	if c:IsFaceup() and c:IsRelateToEffect(e) and Duel.SendtoGrave(c,REASON_EFFECT)>0
		and c:IsLocation(LOCATION_GRAVE) then Duel.Damage(1-tp,500,REASON_EFFECT) end
end
