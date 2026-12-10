-- Centur-Ion the Emet VIII (Rush Duel custom)
local s,id=GetID()
local CENTUR_ION=0x19b
s.listed_series={CENTUR_ION}
function s.initial_effect(c)
    c:EnableReviveLimit()
    Synchro.AddProcedure(c,s.cimat,1,1,Synchro.NonTuner(s.cimat),1,99)
    local e=Effect.CreateEffect(c)
    e:SetType(EFFECT_TYPE_IGNITION)
    e:SetDescription(aux.Stringid(id,0))
    e:SetCategory(CATEGORY_ATKCHANGE)
    e:SetRange(LOCATION_MZONE)
    e:SetCountLimit(1)
    e:SetCondition(s.turncon)
    e:SetCost(s.atkcost)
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
        and c:IsStatus(STATUS_SPSUMMON_TURN)
end
function s.atkcost(e,tp,eg,ep,ev,re,r,rp,chk)
    local c=e:GetHandler()
    if chk==0 then return c:GetAttackAnnouncedCount()==0 end
    local ec=Effect.CreateEffect(c)
    ec:SetDescription(3206)
    ec:SetType(EFFECT_TYPE_SINGLE)
    ec:SetCode(EFFECT_CANNOT_ATTACK)
    ec:SetProperty(EFFECT_FLAG_CANNOT_DISABLE|EFFECT_FLAG_OATH|EFFECT_FLAG_CLIENT_HINT)
    ec:SetReset(RESETS_STANDARD_PHASE_END)
    c:RegisterEffect(ec)
end
function s.eligible(c)
    return c:IsFaceup() and c:IsSetCard(CENTUR_ION) and c:IsSummonType(SUMMON_TYPE_SPECIAL)
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
    if chk==0 then return Duel.IsExistingMatchingCard(s.eligible,tp,LOCATION_MZONE,LOCATION_MZONE,1,nil) end
end
function s.operation(e,tp)
    Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATKDEF)
    local g=Duel.SelectMatchingCard(tp,s.eligible,tp,LOCATION_MZONE,LOCATION_MZONE,1,1,nil)
    local tc=g:GetFirst()
    if not tc then return end
    local ec=Effect.CreateEffect(e:GetHandler())
    ec:SetType(EFFECT_TYPE_SINGLE)
    ec:SetCode(EFFECT_UPDATE_ATTACK)
    ec:SetValue(1000)
    ec:SetReset(RESETS_STANDARD_PHASE_END)
    tc:RegisterEffect(ec)
end
