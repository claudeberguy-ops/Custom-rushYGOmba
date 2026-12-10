-- Centur-Ion Legatia (Rush Duel custom)
local s,id=GetID()
local CENTUR_ION=0x19b
s.listed_series={CENTUR_ION}
function s.initial_effect(c)
    c:EnableReviveLimit()
    Synchro.AddProcedure(c,s.cimat,1,1,Synchro.NonTuner(s.cimat),1,99)
    local e=Effect.CreateEffect(c)
    e:SetType(EFFECT_TYPE_IGNITION)
    e:SetDescription(aux.Stringid(id,0))
    e:SetCategory(CATEGORY_DESTROY|CATEGORY_DRAW)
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
        and c:IsStatus(STATUS_SPSUMMON_TURN) and c:IsSummonType(SUMMON_TYPE_SYNCHRO)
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
    return c:IsFaceup() and c:IsAttackAbove(0)
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
    local g=Duel.GetMatchingGroup(s.eligible,tp,0,LOCATION_MZONE,nil)
    if chk==0 then return #g>0 and Duel.IsPlayerCanDraw(tp,1) end
    Duel.SetOperationInfo(0,CATEGORY_DESTROY,g:GetMaxGroup(Card.GetAttack),1,1-tp,LOCATION_MZONE)
    Duel.SetOperationInfo(0,CATEGORY_DRAW,nil,0,tp,1)
end
function s.operation(e,tp)
    local g=Duel.GetMatchingGroup(s.eligible,tp,0,LOCATION_MZONE,nil)
    if #g==0 then return end
    local highest=g:GetMaxGroup(Card.GetAttack)
    if #highest>1 then
        Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
        highest=highest:Select(tp,1,1,nil)
        Duel.HintSelection(highest)
    end
    if Duel.Destroy(highest,REASON_EFFECT)>0 then
        Duel.BreakEffect()
        Duel.Draw(tp,1,REASON_EFFECT)
    end
end
