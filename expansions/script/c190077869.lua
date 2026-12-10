-- Emblema Salvation (Centur-Ion) (Rush Duel custom)
local s,id=GetID()
local PRIMUS=190077876
s.listed_names={PRIMUS}
function s.initial_effect(c)
    local e=Effect.CreateEffect(c)
    e:SetCategory(CATEGORY_TODECK)
    e:SetType(EFFECT_TYPE_ACTIVATE)
    e:SetCode(EVENT_FREE_CHAIN)
    e:SetCondition(s.condition)
    e:SetTarget(s.target)
    e:SetOperation(s.activate)
    c:RegisterEffect(e)
end
function s.primus(c)
    return c:IsFaceup() and c:IsCode(PRIMUS)
end
function s.condition(e,tp)
    return Duel.IsExistingMatchingCard(s.primus,tp,LOCATION_MZONE,0,1,nil)
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
    if chk==0 then return Duel.IsExistingMatchingCard(Card.IsAbleToDeck,tp,0,LOCATION_ONFIELD,1,nil) end
    Duel.SetOperationInfo(0,CATEGORY_TODECK,nil,1,1-tp,LOCATION_ONFIELD)
end
function s.limit(e,re,tp)
    return re:IsHasType(EFFECT_TYPE_ACTIVATE) and re:GetHandler():IsCode(id)
end
function s.activate(e,tp)
    Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TODECK)
    local g=Duel.SelectMatchingCard(tp,Card.IsAbleToDeck,tp,0,LOCATION_ONFIELD,1,1,nil)
    if #g>0 then Duel.SendtoDeck(g,nil,SEQ_DECKBOTTOM,REASON_EFFECT) end
    local lock=Effect.CreateEffect(e:GetHandler())
    lock:SetType(EFFECT_TYPE_FIELD)
    lock:SetCode(EFFECT_CANNOT_ACTIVATE)
    lock:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
    lock:SetTargetRange(1,0)
    lock:SetValue(s.limit)
    lock:SetReset(RESET_PHASE|PHASE_END)
    Duel.RegisterEffect(lock,tp)
end
