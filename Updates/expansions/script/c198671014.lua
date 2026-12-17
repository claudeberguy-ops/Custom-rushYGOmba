--Noble Knight Gawayn (Rush)
local s,id=GetID()
Duel.LoadScript("noble_custom_rush.lua")
local n=NobleCustomRush
s.listed_series={SET_NOBLE_KNIGHT,SET_NOBLE_ARMS}
function s.initial_effect(c)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,1))
	e:SetType(EFFECT_TYPE_FIELD)
	e:SetCode(EFFECT_SPSUMMON_PROC)
	e:SetProperty(EFFECT_FLAG_UNCOPYABLE)
	e:SetRange(LOCATION_HAND)
	e:SetCondition(s.hand_condition)
	c:RegisterEffect(e)
	n.ignition(c,id,{category=CATEGORY_TODECK|CATEGORY_DRAW,targeted=true,
		condition=function(e) return e:GetHandler():IsStatus(STATUS_SPSUMMON_TURN) end,
		target=s.target,operation=s.operation})
end
function s.light_knight(c)
	return c:IsFaceup() and c:IsAttribute(ATTRIBUTE_LIGHT) and n.knight(c)
end
function s.hand_condition(e,c)
	if not c then return true end
	local tp=c:GetControler()
	return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and Duel.IsExistingMatchingCard(s.light_knight,tp,LOCATION_MZONE,0,1,nil)
end
function s.filter(c)
	return c:IsSetCard(SET_NOBLE_ARMS) and c:IsAbleToDeck()
end
local select_target=n.select_target(s.filter,LOCATION_GRAVE,0,HINTMSG_TODECK,CATEGORY_TODECK)
function s.target(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
	if chk==0 and not chkc and not Duel.IsPlayerCanDraw(tp,2) then return false end
	local result=select_target(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
	if chk==1 then Duel.SetOperationInfo(0,CATEGORY_DRAW,nil,0,tp,2) end
	return result
end
function s.operation(e,tp)
	local tc=Duel.GetFirstTarget()
	if tc and tc:IsRelateToEffect(e) and aux.NecroValleyFilter(s.filter)(tc)
		and Duel.SendtoDeck(tc,nil,SEQ_DECKSHUFFLE,REASON_EFFECT)>0 then
		Duel.BreakEffect()
		Duel.Draw(tp,2,REASON_EFFECT)
	end
end
