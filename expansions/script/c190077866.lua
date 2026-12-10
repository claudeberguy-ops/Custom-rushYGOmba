-- Centur-Ion Trudea (Rush Duel custom)
local s,id=GetID()
local CENTUR=0x19b
s.listed_series={CENTUR}
function s.initial_effect(c)
    local e=Effect.CreateEffect(c)
    e:SetDescription(aux.Stringid(id,0))
    e:SetType(EFFECT_TYPE_IGNITION)
    e:SetRange(LOCATION_MZONE)
    e:SetCountLimit(1)
    e:SetCondition(s.condition)
    e:SetCost(s.cost)
    e:SetOperation(s.operation)
    c:RegisterEffect(e)
end
function s.condition(e,tp)
    local c=e:GetHandler()
    return Duel.GetTurnPlayer()==tp and Duel.GetCurrentPhase()==PHASE_MAIN1
        and (c:IsStatus(STATUS_SUMMON_TURN) or c:IsStatus(STATUS_SPSUMMON_TURN))
end
function s.costfilter(c)
    return c:IsAbleToGraveAsCost()
        and ((c:IsLocation(LOCATION_HAND) and c:IsSetCard(CENTUR))
            or (c:IsLocation(LOCATION_SZONE) and c:IsType(TYPE_SPELL|TYPE_TRAP)))
end
function s.cost(e,tp,eg,ep,ev,re,r,rp,chk)
    if chk==0 then
        return Duel.IsExistingMatchingCard(s.costfilter,tp,LOCATION_HAND|LOCATION_SZONE,0,1,nil)
    end
end
function s.operation(e,tp)
    -- Rush Duel pays the requirement when the effect resolves.
    Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TOGRAVE)
    local g=Duel.SelectMatchingCard(tp,s.costfilter,tp,LOCATION_HAND|LOCATION_SZONE,0,1,1,nil)
    if #g==0 or Duel.SendtoGrave(g,REASON_COST)==0 then return end
    local c=e:GetHandler()
    if not (c:IsFaceup() and c:IsRelateToEffect(e)) then return end
    local e1=Effect.CreateEffect(c)
    e1:SetType(EFFECT_TYPE_SINGLE)
    e1:SetCode(EFFECT_UPDATE_LEVEL)
    e1:SetValue(4)
    e1:SetReset(RESET_EVENT|RESETS_STANDARD|RESET_PHASE|PHASE_END)
    c:RegisterEffect(e1)
end
