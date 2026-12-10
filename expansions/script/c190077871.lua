-- Emblema Oath (Centur-Ion) (Rush Duel custom)
local s,id=GetID()
local SET_CENTURION=0x19b
function s.initial_effect(c)
    local e=Effect.CreateEffect(c)
    e:SetType(EFFECT_TYPE_ACTIVATE)
    e:SetCode(EVENT_FREE_CHAIN)
    e:SetCost(s.cost)
    e:SetTarget(s.target)
    e:SetOperation(s.activate)
    c:RegisterEffect(e)
end
function s.cost(e,tp,eg,ep,ev,re,r,rp,chk)
    if chk==0 then return Duel.IsPlayerCanDiscardDeckAsCost(tp,1) end
end
function s.plfilter(c)
    return c:IsMonster() and c:IsSetCard(SET_CENTURION) and not c:IsForbidden()
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
    -- A Spell activated from the hand occupies a Spell & Trap Zone itself.
    if chk==0 then return Duel.GetLocationCount(tp,LOCATION_SZONE)>(e:GetHandler():IsLocation(LOCATION_HAND) and 1 or 0)
        and Duel.IsExistingMatchingCard(s.plfilter,tp,LOCATION_GRAVE,0,1,nil) end
end
function s.activate(e,tp)
    if not Duel.IsPlayerCanDiscardDeckAsCost(tp,1)
        or Duel.DiscardDeck(tp,1,REASON_COST)~=1 then return end
    if Duel.GetLocationCount(tp,LOCATION_SZONE)<=0 then return end
    Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TOFIELD)
    local tc=Duel.SelectMatchingCard(tp,s.plfilter,tp,LOCATION_GRAVE,0,1,1,nil):GetFirst()
    if not tc or not Duel.MoveToField(tc,tp,tp,LOCATION_SZONE,POS_FACEUP,true) then return end
    local e1=Effect.CreateEffect(e:GetHandler())
    e1:SetType(EFFECT_TYPE_SINGLE)
    e1:SetProperty(EFFECT_FLAG_CANNOT_DISABLE)
    e1:SetCode(EFFECT_CHANGE_TYPE)
    e1:SetValue(TYPE_TRAP|TYPE_CONTINUOUS)
    e1:SetReset((RESET_EVENT|RESETS_STANDARD)&~RESET_TURN_SET)
    tc:RegisterEffect(e1)
end
