-- Centur-Ion Auxila (Rush Duel custom)
local s,id=GetID()
local CENTUR_ION=0x19b
s.listed_series={CENTUR_ION}
function s.initial_effect(c)
    c:EnableReviveLimit()
    Synchro.AddProcedure(c,s.cimat,1,1,Synchro.NonTuner(nil),1,99)
    local e=Effect.CreateEffect(c)
    e:SetType(EFFECT_TYPE_IGNITION)
    e:SetDescription(aux.Stringid(id,0))
    e:SetCategory(CATEGORY_TOHAND)
    e:SetRange(LOCATION_MZONE)
    e:SetCountLimit(1)
    e:SetCondition(s.turncon)
    e:SetTarget(s.target)
    e:SetOperation(s.operation)
    c:RegisterEffect(e)
end
function s.cimat(c,sc,st,tp)
    return c:IsSetCard(CENTUR_ION,sc,st,tp)
end
function s.turncon(e,tp)
    local c=e:GetHandler()
    return Duel.GetTurnPlayer()==tp and Duel.GetCurrentPhase()==PHASE_MAIN1
        and c:IsStatus(STATUS_SPSUMMON_TURN) and c:IsSummonType(SUMMON_TYPE_SYNCHRO)
end
function s.eligible(c)
    return c:IsMonster() and c:IsSetCard(CENTUR_ION) and c:IsAbleToHand()
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
    if chk==0 then return Duel.IsExistingMatchingCard(s.eligible,tp,LOCATION_GRAVE,0,1,nil) end
    Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_GRAVE)
end
function s.operation(e,tp)
    Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND)
    local g=Duel.SelectMatchingCard(tp,s.eligible,tp,LOCATION_GRAVE,0,1,1,nil)
    if #g==0 then return end
    if Duel.SendtoHand(g,nil,REASON_EFFECT)>0 and g:GetFirst():IsLocation(LOCATION_HAND) then
        Duel.ConfirmCards(1-tp,g)
    end
end
